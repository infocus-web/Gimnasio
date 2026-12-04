# Publicar la app "Evolution Fitness" en Google Play y en el App Store

Es **una sola app** para iPhone y Android: está en `D:\PROYECTOS\Gimnasio\app-ios` (Expo).
Se compila en los servidores de Expo (EAS), así que **no hace falta una Mac**.

| | Google Play (Android) | App Store (iPhone) |
|---|---|---|
| Cuenta | Google Play Console, **personal** — USD 25, una sola vez | Apple Developer, **persona (Individual)** — USD 99 por año |
| Aprobación de la cuenta | Verificación de identidad: de horas a algunos días | 1 o 2 días |
| Antes de publicar | **Prueba cerrada: 12 personas durante 14 días seguidos** | Prueba con TestFlight (sin mínimo) |
| Revisión de la app | Unos días | 1 a 3 días |

**Tiempo total estimado:** iPhone ~1 semana. Android ~3 semanas (por la prueba de 14 días).
Conviene arrancar las dos cuentas **hoy mismo**, porque las aprobaciones corren en paralelo.

---

## Paso 0 · Lo que hacés vos (cuentas y pagos)

Todo esto lo hacés con tus datos: yo no puedo crear cuentas, pagar ni escribir contraseñas.

1. **Expo** (gratis): https://expo.dev → *Sign up*.
2. **Google Play Console**: https://play.google.com/console/signup
   - Tipo de cuenta: **Personal** (a tu nombre).
   - Pagás USD 25 con tarjeta y verificás tu identidad (DNI) y un celular Android.
   - Google pide que el celular Android tenga instalada la app **Play Console** para verificar.
3. **Apple Developer**: https://developer.apple.com/programs/enroll
   - Tu Apple ID con verificación en dos pasos activada → **Individual** → USD 99.

Avisame cuando cada una quede aprobada y seguimos.

## Paso 1 · Socio de prueba para los revisores (lo hacemos juntos)

Google y Apple prueban la app con una cuenta que les damos. Si no ven el QR, la rechazan.
En el panel creamos un socio de prueba (por ejemplo `revision.apps@evolutiongym.fitness`) con **un plan activo por 6 meses**.

## Paso 2 · Compilar las dos apps (PowerShell en tu PC)

```powershell
cd D:\PROYECTOS\Gimnasio\app-ios
npm install
npx eas-cli@latest login
npx eas-cli@latest init
npx eas-cli@latest build --platform all --profile production
```

- `login` y `init` se hacen una sola vez (`init` agrega el `projectId` en `app.json`: es normal).
- **Android:** cuando pregunte por la clave de firma (*keystore*), decí **"Generate new keystore"**: Expo la guarda y la maneja sola. **No uses** la clave vieja de `app-android\` (era de la versión web de octubre).
- **iPhone:** te pide el Apple ID de la cuenta de desarrollador. Decí **sí** a crear certificados y perfiles.
- Tarda 15–30 minutos. Al final da dos links: un `.aab` (Android) y un `.ipa` (iPhone).

---

## ANDROID · Google Play

### A1 · Crear la app en Play Console
*Crear app* → Nombre **Evolution Fitness** · Idioma **Español (Latinoamérica)** · **App** · **Gratis**.

### A2 · Subir la primera versión a la prueba cerrada
La primera subida a Google Play se hace **a mano** (después se puede automatizar).
1. Bajá el `.aab` del link de Expo.
2. *Pruebas → Prueba cerrada → Crear pista* (ej.: "Socios y equipo") → *Crear versión* → subí el `.aab`.
3. Aceptá **Firma de apps de Play** (recomendado).
4. *Testers*: creá una lista con los **emails de Gmail** de al menos **15 personas** (12 es el mínimo; con 15 hay margen por si alguno se va).
   Ideal: el equipo del gym (9 personas) + socios de confianza con Android.
5. Copiá el **link de participación** y mandalo por WhatsApp. Cada persona tiene que:
   - abrir el link con su Gmail → **"Convertirse en tester"**,
   - instalar la app **desde Google Play** (no sirve el APK por WhatsApp),
   - **abrirla algunas veces durante los 14 días** (Google mira que la usen de verdad).

### A3 · Ficha de la tienda (mientras corren los 14 días)
| Campo | Qué poner |
|---|---|
| Nombre | Evolution Fitness |
| Descripción breve (80) | Tu QR de ingreso, tu cuota y tus clases de Evolution Fitness GYM. |
| Descripción completa | Ingresá a Evolution Fitness GYM (Pilar) con el QR de la app, mirá el estado y el vencimiento de tu cuota, y reservá o cancelá tus clases. Si tenés grupo familiar, elegís para quién es el QR o la reserva. App exclusiva para socios del gimnasio. |
| Ícono | 512×512 (lo genero yo) |
| Gráfico de funciones | 1024×500 (lo genero yo) |
| Capturas | 2 a 8 del celular: Mi QR, Clases, Mi cuenta (las sacamos de la app de prueba) |
| Categoría | Salud y bienestar |
| Email de contacto | el del gimnasio |
| Política de privacidad | https://evolutiongym.fitness/privacidad |

### A4 · Formularios de "Contenido de la app"
- **Acceso a la app:** "Todas o algunas funciones están restringidas" → cargá el email y la contraseña del **socio de prueba**.
- **Anuncios:** No contiene anuncios.
- **Clasificación de contenido:** cuestionario → categoría "Utilidad / Productividad" → sin violencia, sin apuestas, etc. Sale "Apto para todo público".
- **Público objetivo:** 18 años o más.
- **Seguridad de los datos:** se recopilan **Nombre, Email e ID de usuario**, para **Funcionalidad de la app** y **Gestión de la cuenta**; cifrados en tránsito; **no se comparten** con terceros; el usuario **puede pedir que se borren**.
- **Eliminación de la cuenta:** URL → https://evolutiongym.fitness/borrar-cuenta
- **App de salud:** No (es acceso y reservas, no datos médicos).
- **Servicios financieros / Gobierno / Noticias:** No.

### A5 · Pedir el acceso a producción (día 15)
*Panel → Solicitar acceso a producción*. Google pregunta cómo fue la prueba: respondé con lo que pasó (cuántos la usaron, qué se corrigió). Tarda unos días. Después: *Producción → Crear versión → usar la misma del test → Enviar a revisión*.

> **Ojo con la app vieja:** la versión web de octubre (`evolutiongym.fitness/descargas/evolution-fitness.apk`) usa el mismo nombre de paquete pero otra firma. Quien la tenga instalada tiene que **desinstalarla** antes de instalar la de Google Play. Cuando la app esté publicada, cambiamos ese link de descarga por el de Google Play.

---

## IPHONE · App Store

Seguí la guía detallada `GUIA-APP-STORE.md` (en esta misma carpeta), desde el **Paso 2** (configurar Supabase) en adelante. En resumen:

1. Supabase: agregar `evolutiongym://auth` en *Redirect URLs* y activar **Apple** con el Client ID `fitness.evolutiongym.app`.
2. `npx eas-cli@latest submit --platform ios --latest` → aparece en **TestFlight**.
3. Probarla en tu iPhone con TestFlight (ingresar, **pasar por el molinete con el QR**, reservar una clase).
4. Ficha del App Store + privacidad + **cuenta del socio de prueba** → **Enviar a revisión**.
5. URL para borrar la cuenta (si la piden): https://evolutiongym.fitness/borrar-cuenta

---

## Versiones nuevas (después de publicada)

```powershell
cd D:\PROYECTOS\Gimnasio\app-ios
npx eas-cli@latest build --platform all --profile production
npx eas-cli@latest submit --platform ios --latest
```
Android: subí el `.aab` nuevo en Play Console (o configuramos el envío automático con una "cuenta de servicio" de Google).
El número de compilación sube solo. Si cambiás `"version"` en `app.json` (ej. `1.1.0`), las tiendas lo muestran como versión nueva.
