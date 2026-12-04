-- =====================================================================
-- 0067 · Avisos automáticos cuando el molinete deja de funcionar
--
-- system_health_tick() (lo llama /api/cron/health cada 3 minutos):
--   · intermediario de la PC sin señales hace más de 3 minutos  → incidente 'agent_offline'
--   · tablet del molinete sin señales hace más de 5 minutos      → incidente 'kiosk_offline'
--   · cuando vuelve a responder, el incidente se cierra solo.
-- El cron manda un email al dueño al abrirse y otro al resolverse (una sola vez cada uno),
-- y el panel muestra un cartel mientras haya incidentes abiertos.
-- =====================================================================

create table if not exists public.system_incidents (
  id                    bigint generated always as identity primary key,
  org_id                uuid not null references public.organizations (id) on delete cascade,
  device_id             uuid references public.access_devices (id) on delete cascade,
  kind                  text not null check (kind in ('agent_offline', 'kiosk_offline')),
  since                 timestamptz,                       -- última señal antes del corte
  detected_at           timestamptz not null default now(),
  resolved_at           timestamptz,
  notified_at           timestamptz,
  resolved_notified_at  timestamptz,
  detail                jsonb not null default '{}'::jsonb
);
create unique index if not exists system_incidents_open_uq
  on public.system_incidents (device_id, kind) where resolved_at is null;
create index if not exists system_incidents_org_idx on public.system_incidents (org_id, detected_at desc);

alter table public.system_incidents enable row level security;
grant select on public.system_incidents to authenticated;
drop policy if exists system_incidents_select on public.system_incidents;
create policy system_incidents_select on public.system_incidents for select to authenticated
  using ((select private.has_permission(org_id, 'org.manage')) or (select private.has_permission(org_id, 'checkins.manage')));

-- Abre / cierra incidentes según la última señal de cada molinete
create or replace function public.system_health_tick() returns jsonb
language plpgsql security definer set search_path = '' as $$
declare
  d record;
  v_agent_seen timestamptz;
  v_kiosk_seen timestamptz;
  v_opened int := 0;
  v_closed int := 0;
  v_n int;
begin
  for d in
    select id, org_id, name, info from public.access_devices where active
  loop
    -- Intermediario de la PC (solo si alguna vez se vinculó)
    if d.info ? 'agent_token_at' then
      v_agent_seen := nullif(d.info ->> 'agent_seen_at', '')::timestamptz;
      if v_agent_seen is null or v_agent_seen < now() - interval '3 minutes' then
        insert into public.system_incidents (org_id, device_id, kind, since, detail)
        values (d.org_id, d.id, 'agent_offline', v_agent_seen,
                jsonb_build_object('device', d.name, 'pc', d.info -> 'agent' ->> 'pc', 'ip', d.info ->> 'agent_ip'))
        on conflict (device_id, kind) where resolved_at is null do nothing;
        get diagnostics v_n = row_count; v_opened := v_opened + v_n;
      else
        update public.system_incidents set resolved_at = now()
         where device_id = d.id and kind = 'agent_offline' and resolved_at is null;
        get diagnostics v_n = row_count; v_closed := v_closed + v_n;
      end if;
    end if;

    -- Tablet del molinete
    if d.info ? 'kiosk_token_at' then
      v_kiosk_seen := nullif(d.info ->> 'kiosk_seen_at', '')::timestamptz;
      if v_kiosk_seen is null or v_kiosk_seen < now() - interval '5 minutes' then
        insert into public.system_incidents (org_id, device_id, kind, since, detail)
        values (d.org_id, d.id, 'kiosk_offline', v_kiosk_seen, jsonb_build_object('device', d.name))
        on conflict (device_id, kind) where resolved_at is null do nothing;
        get diagnostics v_n = row_count; v_opened := v_opened + v_n;
      else
        update public.system_incidents set resolved_at = now()
         where device_id = d.id and kind = 'kiosk_offline' and resolved_at is null;
        get diagnostics v_n = row_count; v_closed := v_closed + v_n;
      end if;
    end if;
  end loop;

  -- Si el molinete se pausó o se borró, sus incidentes abiertos se cierran
  update public.system_incidents i set resolved_at = now()
   where i.resolved_at is null
     and not exists (select 1 from public.access_devices a where a.id = i.device_id and a.active);

  return jsonb_build_object('opened', v_opened, 'closed', v_closed);
end $$;

-- Avisos pendientes de mandar (apertura y resolución), con el email de los dueños de cada gimnasio
create or replace function public.system_incidents_pending() returns jsonb
language sql stable security definer set search_path = '' as $$
  select coalesce(jsonb_agg(x order by x ->> 'detected_at'), '[]'::jsonb) from (
    select jsonb_build_object(
      'id', i.id,
      'phase', case when i.notified_at is null then 'open' else 'resolved' end,
      'kind', i.kind,
      'since', i.since,
      'detected_at', i.detected_at,
      'resolved_at', i.resolved_at,
      'detail', i.detail,
      'org_name', o.name,
      'org_slug', o.slug,
      'timezone', o.timezone,
      'pending_commands', (select count(*) from public.access_commands c
                            where c.device_id = i.device_id and c.status = 'pending'),
      'emails', (select coalesce(jsonb_agg(distinct u.email), '[]'::jsonb)
                   from public.staff s join auth.users u on u.id = s.user_id
                  where s.org_id = i.org_id and s.active and s.role = 'owner' and u.email is not null)
    ) as x
    from public.system_incidents i
    join public.organizations o on o.id = i.org_id
    where i.notified_at is null
       or (i.resolved_at is not null and i.resolved_notified_at is null)
  ) t;
$$;

-- Marca un aviso como enviado. Un incidente que se resolvió antes de avisar
-- (corte de menos de un ciclo) se marca de una sin mandar nada.
create or replace function public.system_incident_mark(p_id bigint, p_phase text) returns void
language sql security definer set search_path = '' as $$
  update public.system_incidents
     set notified_at = coalesce(notified_at, now()),
         resolved_notified_at = case when p_phase = 'resolved' then now() else resolved_notified_at end
   where id = p_id;
$$;

revoke execute on function public.system_health_tick(), public.system_incidents_pending(), public.system_incident_mark(bigint, text)
  from public, anon, authenticated;
grant execute on function public.system_health_tick(), public.system_incidents_pending(), public.system_incident_mark(bigint, text)
  to service_role;
