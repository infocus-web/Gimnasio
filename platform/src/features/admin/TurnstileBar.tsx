'use client'

import { useCallback, useEffect, useRef, useState, useTransition } from 'react'
import { DoorOpen, Loader2 } from 'lucide-react'
import type { ActionState } from './errors'
import type { TurnstileStatus } from './access-actions'

type OpenAction = (slug: string, deviceId: string, prev: ActionState) => Promise<ActionState>
type StatusAction = (slug: string) => Promise<TurnstileStatus[] | null>

const POLL_MS = 10_000

/**
 * Barra fija del panel: indicador discreto "En línea / Sin conexión" + botón "Abrir molinete".
 * Se muestra en todas las pantallas del panel para quien tiene permiso de recepción.
 */
export function TurnstileBar({
  slug,
  initial,
  open,
  status,
  compact = false,
}: {
  slug: string
  initial: TurnstileStatus[]
  open: OpenAction
  status: StatusAction
  compact?: boolean
}) {
  const [devices, setDevices] = useState<TurnstileStatus[]>(initial)
  const [netOk, setNetOk] = useState(true)
  const [checking, setChecking] = useState(false)
  const [busy, setBusy] = useState<string | null>(null)
  const [notice, setNotice] = useState<{ ok: boolean; text: string } | null>(null)
  const [, startTransition] = useTransition()
  const timer = useRef<ReturnType<typeof setTimeout> | null>(null)

  const refresh = useCallback(async () => {
    if (typeof navigator !== 'undefined' && !navigator.onLine) {
      setNetOk(false)
      return
    }
    setChecking(true)
    try {
      const next = await status(slug)
      setNetOk(true)
      if (next) setDevices(next)
    } catch {
      setNetOk(false) // no llegamos al servidor: se cortó internet de la recepción
    } finally {
      setChecking(false)
    }
  }, [slug, status])

  useEffect(() => {
    refresh()
    const id = setInterval(refresh, POLL_MS)
    const on = () => refresh()
    const off = () => setNetOk(false)
    window.addEventListener('online', on)
    window.addEventListener('offline', off)
    document.addEventListener('visibilitychange', on)
    return () => {
      clearInterval(id)
      window.removeEventListener('online', on)
      window.removeEventListener('offline', off)
      document.removeEventListener('visibilitychange', on)
    }
  }, [refresh])

  function showNotice(n: { ok: boolean; text: string }) {
    setNotice(n)
    if (timer.current) clearTimeout(timer.current)
    timer.current = setTimeout(() => setNotice(null), 6000)
  }

  function doOpen(d: TurnstileStatus) {
    setBusy(d.id)
    startTransition(async () => {
      try {
        const res = await open(slug, d.id, {})
        showNotice({ ok: !!res?.ok, text: res?.message ?? (res?.ok ? 'Molinete abierto.' : 'No se pudo abrir.') })
      } catch {
        showNotice({ ok: false, text: 'Sin conexión con el sistema. Revisá internet y probá de nuevo.' })
      } finally {
        setBusy(null)
        refresh()
      }
    })
  }

  if (devices.length === 0) return null

  const allOnline = netOk && devices.every((d) => d.online)
  const someOnline = netOk && devices.some((d) => d.online)
  const label = !netOk
    ? 'Sin internet'
    : allOnline
      ? 'En línea'
      : someOnline
        ? 'Parcial'
        : 'Molinete desconectado'
  const dot = allOnline ? 'bg-emerald-400' : someOnline ? 'bg-amber-400' : 'bg-red-500'
  const tip = !netOk
    ? 'Esta compu no llega al sistema. Revisá el wifi / internet.'
    : devices
        .map((d) =>
          `${d.name}: ${d.online ? 'conectado' : d.seenAt ? `sin conexión desde ${new Date(d.seenAt).toLocaleTimeString('es-AR', { hour: '2-digit', minute: '2-digit' })}` : 'nunca se conectó'}`,
        )
        .join(' · ') + (allOnline ? '' : ' — Revisá que la PC del molinete esté prendida y con internet.')

  return (
    <div className="relative flex items-center gap-2">
      <button
        type="button"
        onClick={refresh}
        title={tip}
        aria-label={`Estado del sistema: ${label}. ${tip}`}
        className={`inline-flex min-h-[36px] items-center gap-1.5 rounded-full border px-3 text-xs font-medium transition-colors ${
          allOnline
            ? 'border-emerald-500/30 bg-emerald-500/10 text-emerald-200 hover:bg-emerald-500/20'
            : someOnline
              ? 'border-amber-500/40 bg-amber-500/10 text-amber-200 hover:bg-amber-500/20'
              : 'border-red-500/40 bg-red-500/10 text-red-200 hover:bg-red-500/20'
        }`}
      >
        <span className="relative flex h-2 w-2">
          {allOnline && <span className={`absolute inline-flex h-full w-full animate-ping rounded-full ${dot} opacity-60`} />}
          <span className={`relative inline-flex h-2 w-2 rounded-full ${dot}`} />
        </span>
        {checking && !allOnline ? <Loader2 className="h-3 w-3 animate-spin" aria-hidden="true" /> : null}
        {compact && allOnline ? null : <span>{label}</span>}
      </button>

      {devices.map((d) => (
        <button
          key={d.id}
          type="button"
          onClick={() => doOpen(d)}
          disabled={busy !== null}
          className="btn-tac inline-flex min-h-[40px] items-center gap-2 bg-brand px-4 text-sm text-black disabled:opacity-60"
        >
          {busy === d.id ? <Loader2 className="h-4 w-4 animate-spin" aria-hidden="true" /> : <DoorOpen className="h-4 w-4" aria-hidden="true" />}
          {compact ? (devices.length > 1 ? d.name : 'Abrir') : devices.length > 1 ? `Abrir ${d.name}` : 'Abrir molinete'}
        </button>
      ))}

      {notice && (
        <div
          role="status"
          className={`absolute right-0 top-full z-50 mt-2 w-72 rounded-xl border p-3 text-sm shadow-xl ${
            notice.ok ? 'border-emerald-500/40 bg-[#0f2a1c] text-emerald-100' : 'border-red-500/40 bg-[#2a1111] text-red-100'
          }`}
        >
          {notice.text}
        </div>
      )}
    </div>
  )
}
