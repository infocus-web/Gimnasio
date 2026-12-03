'use client'

import { useEffect, useState, type FocusEvent } from 'react'
import { Minus, Plus } from 'lucide-react'

/*
 * Campos de tiempo y número cómodos para los profes (celular o PC):
 * - Al tocar el campo se selecciona todo: lo que escribís reemplaza al número anterior.
 * - Mientras escribís no se corrige nada; recién al salir del campo se ajusta al mínimo/máximo.
 * - Botones − / + y atajos (20s, 30s, 1 min…) para no tener que escribir.
 */

const clamp = (n: number, lo: number, hi: number) => Math.min(hi, Math.max(lo, n))
const onlyDigits = (s: string, max: number) => s.replace(/\D/g, '').slice(0, max)
const pad2 = (n: number) => String(n).padStart(2, '0')

export function formatDuration(s: number): string {
  if (s < 60) return `${s}s`
  const m = Math.floor(s / 60)
  const r = s % 60
  return r ? `${m}:${pad2(r)}` : `${m} min`
}

const box =
  'min-h-[44px] rounded-xl border border-zinc-700 bg-black text-center text-lg font-semibold tabular-nums text-white focus:border-[#edcc36] focus:outline-none focus:ring-2 focus:ring-[#edcc36]/30'

function StepButton({ label, onClick, disabled, children }: { label: string; onClick: () => void; disabled?: boolean; children: React.ReactNode }) {
  return (
    <button
      type="button"
      aria-label={label}
      onClick={onClick}
      disabled={disabled}
      className="grid min-h-[44px] w-11 shrink-0 place-items-center rounded-xl border border-zinc-700 text-zinc-200 active:bg-zinc-800 disabled:opacity-30"
    >
      {children}
    </button>
  )
}

/** Duración en minutos y segundos (valor en segundos). */
export function DurationField({
  id,
  label,
  seconds,
  onChange,
  min,
  max,
  step = 5,
  presets = [],
}: {
  id: string
  label: string
  seconds: number
  onChange: (s: number) => void
  min: number
  max: number
  step?: number
  presets?: number[]
}) {
  const [mm, setMm] = useState(String(Math.floor(seconds / 60)))
  const [ss, setSs] = useState(pad2(seconds % 60))
  const [editing, setEditing] = useState(false)

  // Si el valor cambia desde afuera (botones, atajos), actualizar lo que se ve.
  useEffect(() => {
    if (editing) return
    setMm(String(Math.floor(seconds / 60)))
    setSs(pad2(seconds % 60))
  }, [seconds, editing])

  const totalOf = (m: string, s: string) => (Number(m) || 0) * 60 + (Number(s) || 0)
  const update = (m: string, s: string) => {
    setMm(m)
    setSs(s)
    onChange(clamp(totalOf(m, s), min, max))
  }
  // Al salir del grupo (no al pasar de minutos a segundos) se normaliza lo escrito.
  const onGroupBlur = (e: FocusEvent<HTMLDivElement>) => {
    if (e.currentTarget.contains(e.relatedTarget as Node | null)) return
    const v = clamp(totalOf(mm, ss), min, max)
    setEditing(false)
    onChange(v)
    setMm(String(Math.floor(v / 60)))
    setSs(pad2(v % 60))
  }
  const bump = (d: number) => onChange(clamp(seconds + d, min, max))

  return (
    <div className="space-y-1.5">
      <span id={`${id}-label`} className="block text-xs text-zinc-400">
        {label} <span className="text-zinc-600">(min : seg)</span>
      </span>
      <div className="flex items-center gap-1.5">
        <StepButton label={`Restar ${step} segundos`} onClick={() => bump(-step)} disabled={seconds <= min}>
          <Minus className="h-4 w-4" aria-hidden="true" />
        </StepButton>
        <div role="group" aria-labelledby={`${id}-label`} className="flex items-center gap-1" onFocus={() => setEditing(true)} onBlur={onGroupBlur}>
          <input
            id={id}
            type="text"
            inputMode="numeric"
            autoComplete="off"
            aria-label="Minutos"
            value={mm}
            onFocus={(e) => e.target.select()}
            onChange={(e) => update(onlyDigits(e.target.value, 3), ss)}
            className={`${box} w-14`}
          />
          <span className="text-lg font-bold text-zinc-500">:</span>
          <input
            type="text"
            inputMode="numeric"
            autoComplete="off"
            aria-label="Segundos"
            value={ss}
            onFocus={(e) => e.target.select()}
            onChange={(e) => update(mm, onlyDigits(e.target.value, 2))}
            className={`${box} w-14`}
          />
        </div>
        <StepButton label={`Sumar ${step} segundos`} onClick={() => bump(step)} disabled={seconds >= max}>
          <Plus className="h-4 w-4" aria-hidden="true" />
        </StepButton>
      </div>
      {presets.length > 0 && (
        <div className="flex flex-wrap gap-1.5">
          {presets.map((p) => (
            <button
              key={p}
              type="button"
              onClick={() => onChange(clamp(p, min, max))}
              aria-pressed={seconds === p}
              className={`min-h-[36px] rounded-lg border px-2.5 text-xs ${seconds === p ? 'border-[#edcc36] bg-[#edcc36]/10 font-semibold text-white' : 'border-zinc-700 text-zinc-400'}`}
            >
              {formatDuration(p)}
            </button>
          ))}
        </div>
      )}
    </div>
  )
}

/** Número entero simple (ej. rondas) con − / +. */
export function StepperField({
  id,
  label,
  value,
  onChange,
  min,
  max,
}: {
  id: string
  label: string
  value: number
  onChange: (n: number) => void
  min: number
  max: number
}) {
  const [draft, setDraft] = useState(String(value))
  const [editing, setEditing] = useState(false)
  useEffect(() => {
    if (!editing) setDraft(String(value))
  }, [value, editing])

  return (
    <div className="space-y-1.5">
      <label htmlFor={id} className="block text-xs text-zinc-400">
        {label}
      </label>
      <div className="flex items-center gap-1.5">
        <StepButton label={`Restar 1 a ${label}`} onClick={() => onChange(clamp(value - 1, min, max))} disabled={value <= min}>
          <Minus className="h-4 w-4" aria-hidden="true" />
        </StepButton>
        <input
          id={id}
          type="text"
          inputMode="numeric"
          autoComplete="off"
          value={draft}
          onFocus={(e) => {
            setEditing(true)
            e.target.select()
          }}
          onChange={(e) => {
            const d = onlyDigits(e.target.value, String(max).length)
            setDraft(d)
            if (d) onChange(clamp(Number(d), min, max))
          }}
          onBlur={() => {
            const v = clamp(Number(draft) || min, min, max)
            setEditing(false)
            setDraft(String(v))
            onChange(v)
          }}
          className={`${box} w-14`}
        />
        <StepButton label={`Sumar 1 a ${label}`} onClick={() => onChange(clamp(value + 1, min, max))} disabled={value >= max}>
          <Plus className="h-4 w-4" aria-hidden="true" />
        </StepButton>
      </div>
    </div>
  )
}
