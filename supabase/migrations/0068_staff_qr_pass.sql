-- =====================================================================
-- QR de ingreso del equipo (dueño, administración, recepción, profes, buffet)
--  · Cada integrante activo del equipo tiene un QR dinámico en el panel (Mi pase).
--  · Mismo esquema que el QR del socio: cambia cada qr_step_seconds y va firmado
--    con un secreto propio de esa persona → una captura de pantalla no sirve.
--  · El molinete lo deja pasar a cualquier hora mientras la cuenta esté activa
--    (sin cuota ni horario de plan). Si se bloquea a la persona, deja de entrar.
--  · Los ingresos del equipo quedan en staff_entries (aparte de los check-ins de socios).
--  Formato del QR:  s1.<staff_id>.<paso>.<firma>
-- =====================================================================

-- Secreto por integrante del equipo (nadie lo lee desde la app: solo las funciones)
create table if not exists public.staff_secrets (
  staff_id   uuid primary key references public.staff (id) on delete cascade,
  qr_secret  bytea not null default extensions.gen_random_bytes(32),
  created_at timestamptz not null default now()
);
alter table public.staff_secrets enable row level security;
revoke all on public.staff_secrets from public, anon, authenticated;

insert into public.staff_secrets (staff_id) select id from public.staff on conflict do nothing;

create or replace function private.staff_secret_on_insert() returns trigger
language plpgsql security definer set search_path = '' as $$
begin
  insert into public.staff_secrets (staff_id) values (new.id) on conflict do nothing;
  return new;
end $$;
drop trigger if exists staff_secret_on_insert on public.staff;
create trigger staff_secret_on_insert after insert on public.staff
  for each row execute function private.staff_secret_on_insert();

create or replace function private.staff_qr_signature(p_staff uuid, p_step bigint) returns text
language sql stable security definer set search_path = '' as $$
  select left(encode(extensions.hmac(convert_to('staff:' || p_staff::text || ':' || p_step::text, 'UTF8'),
                                     s.qr_secret, 'sha256'), 'hex'), 32)
    from public.staff_secrets s where s.staff_id = p_staff
$$;
revoke execute on function private.staff_qr_signature(uuid, bigint) from public, anon, authenticated;

-- Ingresos del equipo por el molinete
create table if not exists public.staff_entries (
  id          bigint generated always as identity primary key,
  org_id      uuid not null references public.organizations (id) on delete cascade,
  staff_id    uuid not null references public.staff (id) on delete cascade,
  location_id uuid references public.locations (id) on delete set null,
  device_id   uuid references public.access_devices (id) on delete set null,
  unlock_id   bigint,
  created_at  timestamptz not null default now()
);
create index if not exists staff_entries_org_created_idx on public.staff_entries (org_id, created_at desc);
create index if not exists staff_entries_staff_created_idx on public.staff_entries (staff_id, created_at desc);
alter table public.staff_entries enable row level security;
revoke all on public.staff_entries from public, anon;
grant select on public.staff_entries to authenticated;

drop policy if exists staff_entries_read on public.staff_entries;
create policy staff_entries_read on public.staff_entries for select to authenticated
  using (
    private.has_permission(org_id, 'staff.manage')
    or staff_id in (select s.id from public.staff s where s.user_id = (select auth.uid()))
  );

-- QR del integrante del equipo que tiene la sesión abierta
create or replace function public.get_staff_checkin_token(p_org_id uuid)
returns jsonb
language plpgsql security definer set search_path = '' as $$
declare
  v_staff  public.staff;
  v_step_s int;
  v_step   bigint;
begin
  if auth.uid() is null then raise exception 'NOT_AUTHENTICATED'; end if;
  select * into v_staff from public.staff where user_id = auth.uid() and org_id = p_org_id;
  if v_staff.id is null then raise exception 'FORBIDDEN'; end if;
  if not v_staff.active then raise exception 'STAFF_INACTIVE'; end if;

  insert into public.staff_secrets (staff_id) values (v_staff.id) on conflict do nothing;
  select qr_step_seconds into v_step_s from public.organizations where id = v_staff.org_id;
  v_step := floor(extract(epoch from now()) / v_step_s)::bigint;
  return jsonb_build_object(
    'token', 's1.' || v_staff.id || '.' || v_step || '.' || private.staff_qr_signature(v_staff.id, v_step),
    'expires_at', to_timestamp((v_step + 1) * v_step_s),
    'refresh_in_seconds', v_step_s
  );
end $$;
revoke execute on function public.get_staff_checkin_token(uuid) from public, anon;
grant execute on function public.get_staff_checkin_token(uuid) to authenticated;

-- ---------------------------------------------------------------------
-- Molinete: suma el QR del equipo a turnstile_scan.
-- Se reescribe la función tal como está en la base (igual que 0055), agregando
-- el bloque del equipo antes del QR del socio. El resto no cambia.
-- ---------------------------------------------------------------------
do $mig$
declare
  v_def   text;
  v_decl  constant text := '  v_entry    public.day_pass_entries;';
  v_mark  constant text := '  -- ---------- QR de la app del socio';
  v_block text;
begin
  select pg_get_functiondef('public.turnstile_scan(text,text,bigint)'::regprocedure) into v_def;
  if v_def like '%QR del equipo (dueño%' then
    return;  -- ya aplicada
  end if;
  if position(v_decl in v_def) = 0 or position(v_mark in v_def) = 0 then
    raise exception 'turnstile_scan no tiene la forma esperada: revisar a mano';
  end if;

  v_block := $blk$  -- ---------- QR del equipo (dueño, administración, recepción, profes, buffet) ----------
  if left(trim(p_qr), 3) = 's1.' then
    v_parts := string_to_array(trim(p_qr), '.');
    if coalesce(array_length(v_parts, 1), 0) <> 4
       or v_parts[2] !~ '^[0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12}$' or v_parts[3] !~ '^[0-9]{1,12}$' then
      return jsonb_build_object('status', 'ok', 'allowed', false, 'reason', 'QR_INVALID', 'opener_online', v_online);
    end if;
    v_step     := v_parts[3]::bigint;
    v_now_step := floor(extract(epoch from now()) / v_org.qr_step_seconds)::bigint;
    if v_step not in (v_now_step, v_now_step - 1)
       or private.staff_qr_signature(v_parts[2]::uuid, v_step) is distinct from v_parts[4] then
      return jsonb_build_object('status', 'ok', 'allowed', false, 'reason', 'QR_EXPIRED_OR_INVALID', 'opener_online', v_online);
    end if;
    select * into v_st from public.staff where id = v_parts[2]::uuid and org_id = d.org_id;
    if not found or not v_st.active then
      return jsonb_build_object('status', 'ok', 'allowed', false, 'reason', 'STAFF_INACTIVE', 'opener_online', v_online, 'staff', true);
    end if;
    if not v_online then
      return jsonb_build_object('status', 'ok', 'allowed', false, 'reason', 'TURNSTILE_OFFLINE', 'opener_online', false,
                                'first_name', split_part(v_st.display_name, ' ', 1), 'staff', true);
    end if;
    -- Sigue frente a la cámara con el mismo QR: no se abre otra vez
    select * into v_sentry from public.staff_entries
     where staff_id = v_st.id and device_id = d.id and created_at > now() - interval '60 seconds'
     order by id desc limit 1;
    if v_sentry.id is not null then
      return jsonb_build_object('status', 'ok', 'allowed', true, 'duplicate', true, 'opener_online', v_online, 'staff', true,
                                'first_name', split_part(v_st.display_name, ' ', 1), 'unlock_id', v_sentry.unlock_id);
    end if;
    v_unlock := private.access_queue(d.id, d.org_id, null, null, 'unlock', 'UNLOCK 1');
    insert into public.staff_entries (org_id, staff_id, location_id, device_id, unlock_id)
    values (d.org_id, v_st.id, d.location_id, d.id, v_unlock);
    insert into public.domain_events (org_id, type, payload)
    values (d.org_id, 'staff.entry', jsonb_build_object('staff_id', v_st.id, 'source', 'turnstile_qr', 'device_id', d.id, 'command_id', v_unlock));
    return jsonb_build_object('status', 'ok', 'allowed', true, 'opener_online', v_online, 'staff', true,
                              'first_name', split_part(v_st.display_name, ' ', 1), 'unlock_id', v_unlock);
  end if;

$blk$;

  v_def := replace(v_def, v_decl, v_decl || E'\n  v_st       public.staff;\n  v_sentry   public.staff_entries;');
  v_def := replace(v_def, v_mark, v_block || v_mark);
  execute v_def;
end $mig$;
