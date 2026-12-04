'use client'

import Link from 'next/link'
import type { Route } from 'next'
import { usePathname } from 'next/navigation'
import { QrCode } from 'lucide-react'

/**
 * Botón fijo "Mi pase" (celular): el equipo entra y sale todo el tiempo,
 * así que el QR del molinete tiene que estar a un toque desde cualquier pantalla.
 * Va abajo a la izquierda (a la derecha está "¿Cómo se usa?"). En la compu está el ícono de arriba.
 */
export function StaffPassButton({ href }: { href: string }) {
  const pathname = usePathname()
  if (pathname === href) return null // ya está mostrando el pase
  return (
    <Link
      href={href as Route}
      style={{ bottom: 'calc(1.25rem + env(safe-area-inset-bottom))' }}
        className="fixed left-5 z-30 inline-flex min-h-[56px] items-center gap-2 rounded-full bg-white px-5 text-base font-bold text-black shadow-[0_8px_30px_rgba(0,0,0,0.5)] transition-transform active:scale-[0.97] focus-visible:outline-none focus-visible:ring-2 focus-visible:ring-brand motion-reduce:transition-none lg:hidden"
    >
      <QrCode className="h-6 w-6" aria-hidden="true" /> Mi pase
    </Link>
  )
}
