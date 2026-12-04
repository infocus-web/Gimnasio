import type { Metadata } from 'next'
import { getAdminContext, ROLE_LABELS } from '@/features/admin/context'
import { StaffQrPass } from '@/features/admin/StaffQrPass'

export const metadata: Metadata = { title: 'Mi pase' }

/** QR de ingreso por el molinete para cualquier integrante del equipo (dueño incluido). */
export default async function StaffPassPage({ params }: PageProps<'/[org]/admin/mi-pase'>) {
  const { org: slug } = await params
  const ctx = await getAdminContext(slug)
  if (!ctx) return null // sin sesión de staff: el layout ya muestra el aviso

  return (
    <div className="mx-auto max-w-md space-y-4 py-2">
      <div className="text-center">
        <h1 className="text-xl font-bold text-white">Mi pase de ingreso</h1>
        <p className="mt-1 text-sm text-zinc-400">
          Mostrá este código en la tablet del molinete para entrar. Funciona a cualquier hora mientras tu cuenta del equipo esté activa.
        </p>
      </div>
      <StaffQrPass
        orgId={ctx.org.id}
        orgName={ctx.org.name}
        name={ctx.staff.display_name}
        roleLabel={ROLE_LABELS[ctx.staff.role] ?? 'Equipo'}
      />
    </div>
  )
}
