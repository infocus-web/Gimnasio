-- 0069 · Molinete: 15 segundos entre pasada y pasada, y QR que cambia cada 15 segundos (04/12/2026)
--  · El QR del socio y del equipo se renueva cada 15 s (antes 30 s). La app y la web toman el
--    tiempo de get_checkin_token (refresh_in_seconds), así que no hace falta cambiar nada en ellas.
--  · turnstile_scan: la misma persona puede volver a pasar por el molinete a los 15 s (antes 60 s).
--    Vale para socios, equipo e invitados. Huella y cara las controla el lector.
--  (Aplicada en Supabase el 04/12/2026.)

update public.organizations set qr_step_seconds = 15;

CREATE OR REPLACE FUNCTION public.turnstile_scan(p_kiosk_token text, p_qr text, p_unlock bigint DEFAULT NULL::bigint)
 RETURNS jsonb
 LANGUAGE plpgsql
 SECURITY DEFINER
 SET search_path TO ''
AS $function$
declare
  d          public.access_devices;
  v_org      public.organizations;
  v_parts    text[];
  v_step     bigint;
  v_now_step bigint;
  m          public.members;
  v_allowed  boolean;
  v_reason   text;
  v_last     public.access_commands;
  v_online   boolean;
  v_cmd      public.access_commands;
  v_unlock   bigint;
  v_chk      jsonb;
  v_pass     public.day_passes;
  v_entry    public.day_pass_entries;
  v_st       public.staff;
  v_sentry   public.staff_entries;
begin
  if coalesce(p_kiosk_token, '') !~ '^[0-9a-f]{48}$' then return jsonb_build_object('status', 'unauthorized'); end if;
  select * into d from public.access_devices
   where kiosk_token_hash = encode(extensions.digest(p_kiosk_token, 'sha256'), 'hex');
  if not found then return jsonb_build_object('status', 'unauthorized'); end if;
  select * into v_org from public.organizations where id = d.org_id;

  -- Esta fila funciona también como candado: dos lecturas a la vez del mismo molinete se ordenan acá
  update public.access_devices set info = info || jsonb_build_object('kiosk_seen_at', now()) where id = d.id;
  v_online := d.active and d.agent_token_hash is not null
              and coalesce((d.info ->> 'agent_seen_at')::timestamptz > now() - interval '45 seconds', false);

  -- ¿Abrió? (la tablet pregunta hasta que el intermediario confirma)
  if p_unlock is not null then
    select * into v_cmd from public.access_commands where id = p_unlock and device_id = d.id and kind = 'unlock';
    return jsonb_build_object('status', 'ok', 'unlock',
      case when v_cmd.id is null then 'unknown' when v_cmd.status = 'ok' then 'opened'
           when v_cmd.status in ('error', 'superseded') then 'failed' else 'waiting' end);
  end if;

  if p_qr is null then      -- latido de la tablet (molinete conectado + concurrencia, sin nombres)
    return jsonb_build_object('status', 'ok', 'opener_online', v_online, 'device', d.name,
                              'occupancy', private.gym_occupancy_calc(d.org_id));
  end if;

  -- ---------- Pase de un día / invitado ----------
  if left(trim(p_qr), 3) = 'p1.' then
    v_chk := private.day_pass_check(d.org_id, p_qr);
    if v_chk ->> 'pass_id' is null then
      return jsonb_build_object('status', 'ok', 'allowed', false, 'reason', v_chk ->> 'reason', 'opener_online', v_online, 'guest', true);
    end if;
    select * into v_pass from public.day_passes where id = (v_chk ->> 'pass_id')::uuid for update;
    perform private.day_pass_refresh(v_pass.id);
    select * into v_pass from public.day_passes where id = v_pass.id;

    -- sigue frente a la cámara: la última entrada de este pase en este molinete (que no falló)
    select e.* into v_entry from public.day_pass_entries e
      left join public.access_commands c on c.id = e.unlock_id
     where e.pass_id = v_pass.id and e.device_id = d.id and not e.failed
       and coalesce(c.status, 'ok') in ('pending', 'sent', 'ok')
       and e.created_at > now() - interval '15 seconds'
     order by e.id desc limit 1;
    if v_entry.id is not null and v_entry.created_at > now() - interval '15 seconds' then
      return jsonb_build_object('status', 'ok', 'allowed', true, 'duplicate', true, 'opener_online', v_online, 'guest', true,
                                'first_name', v_chk ->> 'first_name', 'unlock_id', v_entry.unlock_id);
    end if;
    if v_entry.id is not null then
      return jsonb_build_object('status', 'ok', 'allowed', false, 'reason', 'RECENT_ENTRY', 'opener_online', v_online,
                                'guest', true, 'first_name', v_chk ->> 'first_name');
    end if;

    v_reason := case when v_pass.revoked_at is not null then 'PASS_REVOKED'
                     when now() < v_pass.valid_from then 'PASS_NOT_YET_VALID'
                     when now() >= v_pass.valid_until then 'PASS_EXPIRED'
                     when v_pass.entries_used >= v_pass.max_entries then 'PASS_USED_UP' end;
    if v_reason is not null then
      return jsonb_build_object('status', 'ok', 'allowed', false, 'reason', v_reason, 'opener_online', v_online,
                                'guest', true, 'first_name', v_chk ->> 'first_name');
    end if;
    if not v_online then
      return jsonb_build_object('status', 'ok', 'allowed', false, 'reason', 'TURNSTILE_OFFLINE', 'opener_online', false,
                                'guest', true, 'first_name', v_chk ->> 'first_name');
    end if;

    v_unlock := private.access_queue(d.id, d.org_id, null, null, 'unlock', 'UNLOCK 1');
    insert into public.day_pass_entries (org_id, pass_id, location_id, device_id, method, unlock_id)
    values (d.org_id, v_pass.id, d.location_id, d.id, 'qr', v_unlock);
    update public.day_passes set entries_used = entries_used + 1 where id = v_pass.id;
    insert into public.domain_events (org_id, type, member_id, payload)
    values (d.org_id, 'day_pass.entry', v_pass.invited_by_member,
            jsonb_build_object('pass_id', v_pass.id, 'kind', v_pass.kind, 'source', 'turnstile_qr', 'device_id', d.id));
    return jsonb_build_object('status', 'ok', 'allowed', true, 'opener_online', v_online, 'guest', true,
                              'first_name', v_chk ->> 'first_name', 'unlock_id', v_unlock,
                              'entries_left', v_pass.max_entries - v_pass.entries_used - 1);
  end if;

  -- ---------- QR del equipo (dueño, administración, recepción, profes, buffet) ----------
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
    select * into v_sentry from public.staff_entries
     where staff_id = v_st.id and device_id = d.id and created_at > now() - interval '15 seconds'
     order by id desc limit 1;
    if v_sentry.id is not null and v_sentry.created_at > now() - interval '15 seconds' then
      return jsonb_build_object('status', 'ok', 'allowed', true, 'duplicate', true, 'opener_online', v_online, 'staff', true,
                                'first_name', split_part(v_st.display_name, ' ', 1), 'unlock_id', v_sentry.unlock_id);
    end if;
    if v_sentry.id is not null then   -- ya entró hace menos de 15 segundos
      return jsonb_build_object('status', 'ok', 'allowed', false, 'reason', 'RECENT_ENTRY', 'opener_online', v_online,
                                'staff', true, 'first_name', split_part(v_st.display_name, ' ', 1));
    end if;
    v_unlock := private.access_queue(d.id, d.org_id, null, null, 'unlock', 'UNLOCK 1');
    insert into public.staff_entries (org_id, staff_id, location_id, device_id, unlock_id)
    values (d.org_id, v_st.id, d.location_id, d.id, v_unlock);
    insert into public.domain_events (org_id, type, payload)
    values (d.org_id, 'staff.entry', jsonb_build_object('staff_id', v_st.id, 'source', 'turnstile_qr', 'device_id', d.id, 'command_id', v_unlock));
    return jsonb_build_object('status', 'ok', 'allowed', true, 'opener_online', v_online, 'staff', true,
                              'first_name', split_part(v_st.display_name, ' ', 1), 'unlock_id', v_unlock);
  end if;

  -- ---------- QR de la app del socio (mismo formato y firma que get_checkin_token / checkin_scan) ----------
  v_parts := string_to_array(trim(p_qr), '.');
  if coalesce(array_length(v_parts, 1), 0) <> 4 or v_parts[1] <> 'v1'
     or v_parts[2] !~ '^[0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12}$' or v_parts[3] !~ '^[0-9]{1,12}$' then
    return jsonb_build_object('status', 'ok', 'allowed', false, 'reason', 'QR_INVALID', 'opener_online', v_online);
  end if;
  v_step     := v_parts[3]::bigint;
  v_now_step := floor(extract(epoch from now()) / v_org.qr_step_seconds)::bigint;
  if v_step not in (v_now_step, v_now_step - 1)
     or private.qr_signature(v_parts[2]::uuid, v_step) is distinct from v_parts[4] then
    return jsonb_build_object('status', 'ok', 'allowed', false, 'reason', 'QR_EXPIRED_OR_INVALID', 'opener_online', v_online);
  end if;
  select * into m from public.members where id = v_parts[2]::uuid and org_id = d.org_id;
  if not found then
    return jsonb_build_object('status', 'ok', 'allowed', false, 'reason', 'MEMBER_NOT_FOUND', 'opener_online', v_online);
  end if;

  -- Molinete sin intermediario conectado (o pausado): no se registra nada, que pase por recepción
  if not v_online then
    return jsonb_build_object('status', 'ok', 'allowed', false, 'reason', 'TURNSTILE_OFFLINE', 'opener_online', false,
                              'first_name', m.first_name);
  end if;

  v_reason  := private.member_gym_access(m.id, now());
  v_allowed := v_reason is null;

  -- Última apertura de este socio en este molinete que no falló (una que no abrió no cuenta)
  select c.* into v_last from public.access_commands c
   where c.device_id = d.id and c.kind = 'unlock' and c.member_id = m.id and c.status in ('pending', 'sent', 'ok')
     and c.created_at > now() - interval '15 seconds'
   order by c.id desc limit 1;

  if v_allowed and v_last.id is not null and v_last.created_at > now() - interval '15 seconds' then
    -- sigue frente a la cámara con el mismo QR: no se abre otra vez ni se registra nada
    return jsonb_build_object('status', 'ok', 'allowed', true, 'duplicate', true, 'opener_online', v_online,
                              'first_name', m.first_name, 'unlock_id', v_last.id);
  end if;
  if v_allowed and v_last.id is not null then
    v_allowed := false;
    v_reason  := 'RECENT_ENTRY';
  end if;

  -- Rechazos: uno solo por minuto por socio (la tablet relee el mismo QR mientras está frente a la cámara)
  if not v_allowed and exists (select 1 from public.checkins c where c.member_id = m.id and not c.allowed
                                 and c.method = 'qr' and c.location_id = d.location_id
                                 and c.created_at > now() - interval '60 seconds') then
    return jsonb_build_object('status', 'ok', 'allowed', false, 'reason', v_reason, 'opener_online', v_online,
                              'first_name', m.first_name,
                              'access_windows', case when v_reason = 'OUTSIDE_PLAN_HOURS' then private.member_access_windows(m.id) end);
  end if;

  perform set_config('app.access_sync', 'on', true);
  insert into public.checkins (org_id, location_id, member_id, method, allowed, reason, created_at)
  values (d.org_id, d.location_id, m.id, 'qr', v_allowed, v_reason, now());
  insert into public.domain_events (org_id, type, member_id, payload)
  values (d.org_id, case when v_allowed then 'checkin.allowed' else 'checkin.denied' end, m.id,
          jsonb_build_object('source', 'turnstile_qr', 'device_id', d.id, 'location_id', d.location_id, 'reason', v_reason));

  if v_allowed then
    update public.members set last_checkin_at = now() where id = m.id;
    v_unlock := private.access_queue(d.id, d.org_id, m.access_pin, m.id, 'unlock', 'UNLOCK 1');
  end if;
  -- (las aperturas viejas se limpian con el resto de la cola: access_cleanup, 30 días)

  return jsonb_build_object('status', 'ok', 'allowed', v_allowed, 'reason', v_reason, 'opener_online', v_online,
                            'first_name', m.first_name, 'unlock_id', v_unlock,
                            'access_windows', case when v_reason = 'OUTSIDE_PLAN_HOURS' then private.member_access_windows(m.id) end);
end $function$;
