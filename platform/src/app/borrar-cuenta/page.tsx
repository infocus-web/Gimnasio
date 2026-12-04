import type { Metadata } from 'next'
import { getPublicGym } from '@/features/public/profile'
import { LegalPage, contactLine } from '@/features/legal/LegalPage'

export const metadata: Metadata = {
  title: 'Borrar mi cuenta',
  description: 'Cómo borrar tu cuenta de la app de Evolution Fitness GYM y qué datos se eliminan.',
}
export const revalidate = 3600

/** Página que piden Google Play y el App Store: cómo borrar la cuenta, también sin la app. */
export default async function DeleteAccountPage() {
  const gym = await getPublicGym('evolution')
  const name = gym?.name ?? 'Evolution Fitness GYM'
  const contact = contactLine(gym?.profile.email, gym?.profile.whatsapp)

  return (
    <LegalPage title="Borrar mi cuenta" updated="4 de diciembre de 2026">
      <p>Podés borrar tu cuenta de la app de {name} cuando quieras. Hay dos formas:</p>

      <h2>Desde la app</h2>
      <ol>
        <li>Abrí la app e ingresá con tu cuenta.</li>
        <li>Andá a la pestaña <strong>Mi cuenta</strong>.</li>
        <li>Tocá <strong>Borrar cuenta</strong> y confirmá.</li>
      </ol>
      <p>La cuenta se borra en el momento y se cierra la sesión.</p>

      <h2>Sin la app</h2>
      <p>
        Escribinos {contact} desde el email de tu cuenta y pedinos que la borremos. Lo hacemos dentro de los 10 días y te
        confirmamos por el mismo medio.
      </p>

      <h2>Qué se borra y qué se guarda</h2>
      <ul>
        <li>
          Se borra tu usuario de la app: tu email de ingreso, tu contraseña y la conexión con Google o Apple. Desde ese momento ya
          no podés ingresar.
        </li>
        <li>
          Tu ficha de socio, tus pagos y tu historial de ingresos quedan guardados en el gimnasio, sin conexión con ninguna
          cuenta, porque los necesitamos para la contabilidad y la ley nos obliga a conservar los comprobantes de pago.
        </li>
        <li>
          Si además querés que borremos tus datos personales de la ficha (nombre, DNI, celular, fecha de nacimiento), pedilo{' '}
          {contact} y lo hacemos, salvo lo que la ley nos obligue a guardar.
        </li>
      </ul>
      <p>
        Más detalles en la <a href="/privacidad">política de privacidad</a>.
      </p>
    </LegalPage>
  )
}
