'use client'

import { useCallback, useEffect, useRef, useState } from 'react'
import QRCode from 'qrcode'
import { AlertCircle, Clock, RefreshCw, ShieldCheck } from 'lucide-react'
import { createClient } from '@/lib/supabase/client'

/** Se pide el código nuevo unos segundos antes de que venza, para que nunca quede inválido en pantalla. */
const REFRESH_EARLY_SECONDS = 3
const MIN_REFRESH_SECONDS = 10

type Token = { token: string; refreshInSeconds: number }

/**
 * QR de ingreso del equipo (dueño, administración, recepción, profes, buffet).
 * Cambia solo cada pocos segundos: una captura de pantalla no sirve.
 * El molinete lo acepta a cualquier hora mientras la cuenta esté activa.
 */
export function StaffQrPass({
  orgId,
  orgName,
  name,
  roleLabel,
}: {
  orgId: string
  orgName: string
  name: string
  roleLabel: string
}) {
  const supabase = useRef(createClient()).current
  const [token, setToken] = useState<Token | null>(null)
  const [qr, setQr] = useState('')
  const [error, setError] = useState<string | null>(null)
  const [secondsLeft, setSecondsLeft] = useState(0)
  const seq = useRef(0)

  const refresh = useCallback(async () => {
    const mine = ++seq.current
    for (let attempt = 0; attempt < 3; attempt++) {
      try {
        const { data, error: err } = await supabase
          .rpc('get_staff_checkin_token', { p_org_id: orgId })
          .abortSignal(AbortSignal.timeout(8000))
        if (mine !== seq.current) return
        if (!err && data) {
          const d = data as { token: string; refresh_in_seconds: number }
          setToken({ token: d.token, refreshInSeconds: Number(d.refresh_in_seconds) || 30 })
          setError(null)
          return
        }
        if (err?.message?.includes('STAFF_INACTIVE')) {
          setError('Tu cuenta del equipo está bloqueada. Hablá con administración.')
          return
        }
      } catch {
        /* error de red: se reintenta */
      }
      await new Promise((r) => setTimeout(r, 1500))
    }
    if (mine === seq.current) setError('Revisá la conexión a internet y probá de nuevo.')
  }, [supabase, orgId])

  useEffect(() => {
    void refresh()
  }, [refresh])

  // Imagen del QR (mientras se genera la nueva, queda la anterior)
  useEffect(() => {
    let alive = true
    if (!token?.token) return
    QRCode.toDataURL(token.token, { width: 320, margin: 1, color: { dark: '#edcc36', light: '#09090b' }, errorCorrectionLevel: 'M' })
      .then((url) => alive && setQr(url))
      .catch(() => {})
    return () => {
      alive = false
    }
  }, [token?.token])

  // Cuenta regresiva y renovación automática
  useEffect(() => {
    if (!token) return
    const total = Math.max(MIN_REFRESH_SECONDS, Math.round(token.refreshInSeconds))
    const start = performance.now()
    let asked = false
    const tick = () => {
      const left = Math.max(0, Math.ceil(total - (performance.now() - start) / 1000))
      setSecondsLeft(left)
      if (!asked && left <= REFRESH_EARLY_SECONDS) {
        asked = true
        void refresh()
      }
    }
    tick()
    const id = setInterval(tick, 1000)
    const onVisible = () => document.visibilityState === 'visible' && tick()
    document.addEventListener('visibilitychange', onVisible)
    return () => {
      clearInterval(id)
      document.removeEventListener('visibilitychange', onVisible)
    }
  }, [token, refresh])

  return (
    <div className="mx-auto w-full max-w-sm space-y-3.5">
      <div className="rounded-3xl border-2 border-[#edcc36]/50 bg-zinc-950 p-5 shadow-[0_0_30px_rgba(237,204,54,0.2)]">
        <div className="mb-4 flex items-center justify-between gap-2 border-b border-zinc-900 pb-3">
          <div className="min-w-0">
            <div className="truncate text-sm font-extrabold text-white">{orgName}</div>
            <div className="text-[11px] text-zinc-400">Pase del equipo</div>
          </div>
          <span className="inline-flex shrink-0 items-center gap-1 rounded-lg border border-[#edcc36]/50 bg-[#edcc36]/15 px-2.5 py-1 text-[10px] font-bold text-[#edcc36]">
            <ShieldCheck className="h-3 w-3" aria-hidden="true" /> {roleLabel}
          </span>
        </div>

        <p className="mb-3 truncate text-center text-base font-bold text-white">{name}</p>

        <div className="mx-auto grid h-60 w-60 place-items-center rounded-2xl border-2 border-zinc-800 bg-[#09090b] p-3">
          {error ? (
            <div role="alert" className="space-y-2 p-2 text-center">
              <AlertCircle className="mx-auto h-8 w-8 text-red-400" aria-hidden="true" />
              <p className="text-xs leading-snug text-zinc-300">{error}</p>
            </div>
          ) : qr ? (
            // eslint-disable-next-line @next/next/no-img-element
            <img src={qr} alt="Código QR de ingreso del equipo" className="h-full w-full rounded-lg object-contain p-1" />
          ) : (
            <p className="text-xs text-zinc-400">Generando código…</p>
          )}
        </div>

        {token && !error && (
          <div className="mt-3 space-y-2 text-center">
            <div className="flex items-center justify-between rounded-xl border border-zinc-900 bg-black/50 px-3 py-1.5 text-xs text-zinc-400">
              <span className="flex items-center gap-1.5">
                <Clock className="h-3.5 w-3.5 text-[#edcc36]" aria-hidden="true" /> Se renueva en
              </span>
              <span className="font-mono font-bold tabular-nums text-[#edcc36]">{secondsLeft} s</span>
            </div>
            <p className="px-1 text-[11px] leading-snug text-zinc-400">
              Mostralo en la tablet del molinete. Se renueva solo: las capturas de pantalla no sirven.
            </p>
          </div>
        )}
      </div>

      <button
        type="button"
        onClick={() => void refresh()}
        className="flex min-h-[44px] w-full items-center justify-center gap-2 rounded-2xl border border-zinc-800 bg-zinc-950 px-4 py-3 text-sm text-zinc-300 transition-colors hover:border-[#edcc36]/40 hover:text-[#edcc36]"
      >
        <RefreshCw className="h-4 w-4 text-[#edcc36]" aria-hidden="true" /> Actualizar código ahora
      </button>
    </div>
  )
}
