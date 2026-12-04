import type { NextRequest } from 'next/server'
import { createAdminClient } from '@/lib/supabase/admin'
import { emailConfigured, publicBaseUrl, sendEmail } from '@/features/engagement/email'

/**
 * Vigía del molinete (Vercel Cron, cada 3 minutos).
 *   GET con "Authorization: Bearer <CRON_SECRET>"
 * 1. system_health_tick(): abre un incidente si el intermediario de la PC o la tablet
 *    dejaron de dar señales, y lo cierra cuando vuelven.
 * 2. Manda un email al dueño cuando se abre y otro cuando se resuelve (una vez cada uno).
 */
export const dynamic = 'force-dynamic'
export const maxDuration = 60

const json = (body: unknown, status = 200) => Response.json(body, { status, headers: { 'Cache-Control': 'no-store' } })

interface Pending {
  id: number
  phase: 'open' | 'resolved'
  kind: 'agent_offline' | 'kiosk_offline'
  since: string | null
  detected_at: string
  resolved_at: string | null
  detail: { device?: string; pc?: string; ip?: string }
  org_name: string
  org_slug: string
  timezone: string
  pending_commands: number
  emails: string[]
}

const NAMES = {
  agent_offline: 'el intermediario de la PC del molinete',
  kiosk_offline: 'la tablet del molinete',
}

function esc(s: string) {
  return s.replace(/&/g, '&amp;').replace(/</g, '&lt;').replace(/>/g, '&gt;').replace(/"/g, '&quot;')
}

function when(iso: string | null, tz: string) {
  if (!iso) return 'nunca se conectó'
  return new Date(iso).toLocaleString('es-AR', { timeZone: tz, day: '2-digit', month: '2-digit', hour: '2-digit', minute: '2-digit' })
}

function minutesBetween(a: string | null, b: string) {
  if (!a) return null
  return Math.max(0, Math.round((new Date(b).getTime() - new Date(a).getTime()) / 60_000))
}

function duration(min: number | null) {
  if (min === null) return ''
  if (min < 60) return `${min} min`
  const h = Math.floor(min / 60)
  return `${h} h ${min % 60} min`
}

function buildMessage(p: Pending) {
  const device = p.detail.device ?? 'Molinete'
  const what = NAMES[p.kind]
  let subject: string
  let lines: string[]
  if (p.phase === 'open') {
    subject = `⚠️ ${device}: sin conexión`
    lines = [
      `Se cortó ${what}. La última señal fue ${when(p.since, p.timezone)}.`,
      p.kind === 'agent_offline'
        ? 'Mientras siga así, el molinete no abre con el botón del panel, ni con QR, y los socios nuevos no se cargan en el lector.'
        : 'Mientras siga así, los socios no pueden entrar con el QR en la tablet.',
      ...(p.pending_commands > 0 ? [`Hay ${p.pending_commands} cambios esperando para cargarse en el lector.`] : []),
      'Qué revisar en el gimnasio:',
      ...(p.kind === 'agent_offline'
        ? [
            `1. Que la notebook de recepción${p.detail.pc ? ` (${p.detail.pc})` : ''} esté prendida, con la tapa abierta y con internet.`,
            '2. Esperar 1 minuto: el intermediario arranca solo con Windows.',
            '3. Si no vuelve, abrir C:\\Evolution\\Intermediario\\IntermediarioEvolution.exe.',
          ]
        : ['1. Que la tablet esté prendida, cargando y con wifi.', '2. Abrir la app "Molinete Evolution".']),
      'Te avisamos de nuevo cuando vuelva a funcionar.',
    ]
  } else {
    const mins = minutesBetween(p.since ?? p.detected_at, p.resolved_at ?? p.detected_at)
    subject = `✅ ${device}: volvió a funcionar`
    lines = [
      `Se recuperó ${what} ${when(p.resolved_at, p.timezone)}.`,
      ...(mins !== null ? [`Estuvo sin conexión ${duration(mins)}.`] : []),
    ]
  }
  const panelUrl = `${publicBaseUrl()}/${p.org_slug}/admin/accesos`
  const html = `<!doctype html><html lang="es"><head><meta charset="utf-8"><meta name="viewport" content="width=device-width,initial-scale=1"></head>
<body style="margin:0;padding:24px 12px;background:#000;font-family:Arial,Helvetica,sans-serif">
<table role="presentation" width="100%" cellpadding="0" cellspacing="0" style="max-width:520px;margin:0 auto;background:#0b0b0c;border:1px solid #27272a;border-radius:20px">
<tr><td style="background:${p.phase === 'open' ? '#b91c1c' : '#15803d'};padding:14px 24px;border-radius:20px 20px 0 0">
<p style="margin:0;font-size:13px;font-weight:800;letter-spacing:.08em;text-transform:uppercase;color:#fff">${esc(p.org_name)} · Aviso del sistema</p></td></tr>
<tr><td style="padding:24px">
<h1 style="margin:0 0 16px;font-size:21px;color:#fff">${esc(subject)}</h1>
${lines.map((l) => `<p style="margin:0 0 10px;font-size:15px;line-height:1.5;color:#e4e4e7">${esc(l)}</p>`).join('')}
<a href="${esc(panelUrl)}" style="display:inline-block;margin-top:10px;background:#edcc36;color:#000;font-weight:800;font-size:15px;text-decoration:none;padding:12px 22px;border-radius:12px">Ver Accesos en el panel</a>
</td></tr></table></body></html>`
  const text = `${subject}\n\n${lines.join('\n')}\n\nPanel: ${panelUrl}`
  return { subject, html, text }
}

export async function GET(req: NextRequest) {
  const secret = process.env.CRON_SECRET
  if (!secret) return json({ status: 'cron_not_configured' }, 503)
  if (req.headers.get('authorization') !== `Bearer ${secret}`) return json({ status: 'unauthorized' }, 401)
  if (!process.env.SUPABASE_SECRET_KEY) return json({ status: 'server_not_configured' }, 503)

  const admin = createAdminClient()
  const tick = await admin.rpc('system_health_tick')
  if (tick.error) {
    console.error('[cron/health] tick', tick.error.message)
    return json({ status: 'error' }, 500)
  }

  const { data, error } = await admin.rpc('system_incidents_pending')
  if (error) {
    console.error('[cron/health] pending', error.message)
    return json({ status: 'error' }, 500)
  }
  const pending = (data ?? []) as unknown as Pending[]
  if (!emailConfigured()) return json({ status: 'email_not_configured', tick: tick.data, pending: pending.length })

  let sent = 0
  for (const p of pending) {
    // Se cortó y volvió entre dos revisiones: no vale la pena avisar
    if (p.phase === 'open' && p.resolved_at) {
      await admin.rpc('system_incident_mark', { p_id: p.id, p_phase: 'resolved' })
      continue
    }
    const to = (process.env.ALERT_EMAIL ? [process.env.ALERT_EMAIL] : p.emails).filter(Boolean)
    if (to.length === 0) {
      await admin.rpc('system_incident_mark', { p_id: p.id, p_phase: p.phase })
      continue
    }
    const msg = buildMessage(p)
    let ok = true
    for (const email of to) {
      const r = await sendEmail({ to: email, ...msg, idempotencyKey: `incident-${p.id}-${p.phase}-${email}` })
      if (!r.ok) {
        ok = false
        console.error('[cron/health] email', r.error)
      }
    }
    if (ok) {
      await admin.rpc('system_incident_mark', { p_id: p.id, p_phase: p.phase })
      sent++
    }
  }
  return json({ status: 'ok', tick: tick.data, sent })
}
