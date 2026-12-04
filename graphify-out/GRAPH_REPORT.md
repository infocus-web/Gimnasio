# Graph Report - Gimnasio  (2026-12-04)

## Corpus Check
- 535 files · ~5,608,010 words
- Verdict: corpus is large enough that graph structure adds value.

## Summary
- 3713 nodes · 9723 edges · 261 communities (174 shown, 33 thin omitted)
- Extraction: 100% EXTRACTED · 0% INFERRED · 0% AMBIGUOUS · INFERRED: 1 edges (avg confidence: 0.85)
- Token cost: 0 input · 0 output

## Graph Freshness
- Built from commit: `827f6137`
- Run `git rev-parse HEAD` and compare to check if the graph is stale.
- Run `graphify update .` after code changes (no API cost).

## Community Hubs (Navigation)
- buffet/actions.ts
- server.ts
- agente.py
- 0028_engagement.sql
- mercadopago.ts
- 0005_platform_core.sql
- createClient
- signup-actions.ts
- member-context.ts
- pizarra/page.tsx
- 0031_floor_owner.sql
- padron/page.tsx
- Portal.tsx
- getPublicGym
- camaras.py
- AssessmentView.tsx
- TurnstileKiosk.tsx
- negocio/page.tsx
- errorText
- dbMessage
- _lib.ts
- socios/[memberId]/page.tsx
- formObject
- inter.py
- expo
- 0001_init.sql
- 0029_access_plus.sql
- 0030_payments_mp.sql
- 0040_trainer_panel.sql
- MemberDetail.tsx
- ReceptionScreen.tsx
- 0039_friend_promos.sql
- 0036_retention_assessments.sql
- src/components/ui.tsx
- 0006_scheduling_bookings.sql
- ActiveWorkout.tsx
- 0014_payments_schedule_mfa.sql
- 0052_buffet.sql
- getAdminContext
- next
- [machineId]/page.tsx
- SignupForm.tsx
- VideoRTC
- app-ios/package.json
- public.payment_ledger
- public.payment_ledger
- assessment-actions.ts
- Button
- dependencies
- index.tsx
- ConfirmAction.tsx
- promo.ts
- context.ts
- intermediario.py
- platform.ts
- [sessionId]/page.tsx
- 0007_training_automation.sql
- App.tsx
- app-ios/src/components/ui.tsx
- AuthProvider.tsx
- public.org_report
- platform/package.json
- steps
- pases/page.tsx
- PassScreen.tsx
- 0013_admin_panel.sql
- 0020_access_devices.sql
- package.json
- bookings/route.ts
- compilerOptions
- compilerOptions
- routine/route.ts
- payments/actions.ts
- health/route.ts
- 0018_audit_fixes.sql
- inscripcion/page.tsx
- dependencies
- scoring.ts
- public.turnstile_scan
- compilerOptions
- Aperturas
- StrengthProgress.tsx
- Servicio
- labels.ts
- shared.ts
- billing-actions.ts
- [...path]/route.ts
- 0050_tv_pair_and_class_boards.sql
- dependencies
- PeakHours.tsx
- aplicar_0032_0033.sql
- 0038_public_signup.sql
- clases.tsx
- HelpVideoButton.tsx
- ref_lucide_react
- public.class_sessions_availability
- 0033_product_costs.sql
- retention-actions.ts
- TodayLive.tsx
- public.access_devices
- 0041_member_password_login.sql
- compilerOptions
- CLAUDE.md
- SoundEngine
- private.link_user_by_email
- Dashboard.tsx
- public.floor_tv_settings
- social.ts
- _claude_tmp/YoScreen.tsx
- login/page.tsx
- TvScreen.tsx
- ScheduleForms.tsx
- test.check
- public.agent_call
- scenario_engagement.sql
- theme.ts
- useActionForm
- 0034_trainer_tools.sql
- public.public_gym_profile
- public.members
- private.member_access_allowed
- public.public_today
- app-ios/tsconfig.json
- pantalla-tv-descartada/page.tsx
- scripts
- .oxlintrc.json
- scripts
- ReportCharts.tsx
- @supabase/ssr
- scripts
- public.message_outbox
- public.member_delete
- stub_supabase.sql
- public.turnstile_scan
- 0042_signup_link_on_confirm.sql
- vercel.json
- public.access_device_query_users
- useMember
- platform/vercel.json
- 0044_kiosk_pair_code.sql
- 0048_kiosk_slides.sql
- maquina/[code]/page.tsx
- private.member_file_allowed
- test.qr
- tsconfig.json
- access_forget_member_bio
- access_on_billing
- access_on_member
- access_on_membership
- access_on_membership_member
- members_assign_pin
- 0009_migrate_legacy_data.sql
- run_v2.sh
- scenario_product_costs.sql
- public.floor_settings
- public.buffet_items
- public.members
- public.engagement_settings
- public.kiosk_slides
- public.settings
- storage.buckets
- public.organizations
- public.workout_programs
- public.products
- public.workout_programs
- public.floor_settings
- public.members
- public.floor_settings
- public.buffet_items
- [org]/page.tsx
- Hijo
- os
- AdminNav.tsx
- private.mp_surcharge
- Cámaras (PC del gimnasio)
- public.rename_room
- progression.test.ts
- Card
- public.rename_room
- createAdminClient
- formatMoney
- period.ts
- 0068_staff_qr_pass.sql
- App de iPhone "Evolution Fitness": cómo publicarla en el App Store
- Publicar la app "Evolution Fitness" en Google Play y en el App Store
- KioskSlidesManager.tsx
- access-plus/actions.ts
- signature.ts
- scale-csv.ts
- _claude_tmp/staff-account-actions.ts
- windows.ts
- database.types.ts
- pantallas/page.tsx
- pase-diario/route.ts
- template-actions.ts
- RatesForm.tsx
- planes/page.tsx
- Intermediario del lector (PC del gimnasio)
- Intermediario del lector (PC del gimnasio)
- createClient
- confirm/page.tsx
- tailwindcss
- equipo/clave/page.tsx
- StaffLoginForm.tsx
- ReceptionScanner.tsx
- _claude_tmp/LoginForm.tsx
- cuenta/clave/page.tsx

## God Nodes (most connected - your core abstractions)
1. `createClient()` - 302 edges
2. `getAdminContext` - 208 edges
3. `next` - 152 edges
4. `react` - 135 edges
5. `useActionForm()` - 117 edges
6. `dbMessage()` - 105 edges
7. `createAdminClient()` - 70 edges
8. `ActionState` - 69 edges
9. `Notice()` - 65 edges
10. `SubmitButton()` - 61 edges

## Surprising Connections (you probably didn't know these)
- `@supabase/supabase-js@^2.117.2` --declares--> `@supabase/supabase-js`  [EXTRACTED]
  platform/package.json → package.json
- `confirm()` --calls--> `createClient()`  [EXTRACTED]
  platform/src/app/auth/confirm/page.tsx → platform/src/lib/supabase/server.ts
- `assignRoutine()` --calls--> `errorText()`  [EXTRACTED]
  src/pages/admin/MemberDetail.tsx → src/components/ui.tsx
- `manualCheckin()` --calls--> `errorText()`  [EXTRACTED]
  src/pages/admin/MemberDetail.tsx → src/components/ui.tsx
- `toggleActive()` --calls--> `errorText()`  [EXTRACTED]
  src/pages/admin/MemberDetail.tsx → src/components/ui.tsx

## Import Cycles
- None detected.

## Communities (261 total, 33 thin omitted)

### Community 0 - "buffet/actions.ts"
Cohesion: 0.06
Nodes (81): BuffetSettingsPage(), metadata, asInput(), BuffetCartaPage(), Item, metadata, asInput(), BuffetMenuPage() (+73 more)

### Community 1 - "server.ts"
Cohesion: 0.10
Nodes (34): AssessmentPage(), metadata, metadata, StudentsPage(), EncuestasPage(), metadata, npsTone(), PERIODS (+26 more)

### Community 2 - "agente.py"
Cohesion: 0.07
Nodes (39): base64, datetime, hashlib, json, logging, logging_handlers, socket, cargar_json() (+31 more)

### Community 3 - "0028_engagement.sql"
Cohesion: 0.05
Nodes (42): isl, lateral, private.engagement_on_membership_member, private.engagement_on_org, private.engagement_on_payment, runs, membership_members_engagement, organizations_engagement_seed (+34 more)

### Community 4 - "mercadopago.ts"
Cohesion: 0.12
Nodes (31): dynamic, esc(), GET(), dynamic, GET(), json(), POST(), cancelPreapproval() (+23 more)

### Community 5 - "0005_platform_core.sql"
Cohesion: 0.07
Nodes (46): public.members_create_secret, public.members_guard, public.membership_members_guard, public.memberships_emit_events, public.staff_guard, members_create_secret, members_guard, members_touch (+38 more)

### Community 6 - "createClient"
Cohesion: 0.17
Nodes (26): metadata, ProgramsPage(), metadata, GET(), addProgramExercise(), addWorkoutDay(), assignProgram(), assignProgramToMany() (+18 more)

### Community 7 - "signup-actions.ts"
Cohesion: 0.12
Nodes (20): dynamic, ExistingMemberPage(), Db, isStoragePath(), MEMBER_BUCKET, saveMemberPhoto(), signedUrl(), checkSignupDuplicate() (+12 more)

### Community 8 - "member-context.ts"
Cohesion: 0.16
Nodes (16): GuestPass, GuestsScreen(), Quota, ymd(), GuestsPage(), metadata, MemberAppLayout(), PASS_STATUS (+8 more)

### Community 9 - "pizarra/page.tsx"
Cohesion: 0.05
Nodes (83): BoardPage(), metadata, metadata, dynamic, json(), POST(), dynamic, json() (+75 more)

### Community 10 - "0031_floor_owner.sql"
Cohesion: 0.06
Nodes (31): public.program_exercises, public.program_workouts, machines_touch, private.can_manage_floor(), private.machine_code(), public.ai_routine_create_draft(), public.ai_routine_usage(), public.ai_usage_log (+23 more)

### Community 11 - "padron/page.tsx"
Cohesion: 0.40
Nodes (5): F(), PadronForm(), Submit(), metadata, PadronPage()

### Community 12 - "Portal.tsx"
Cohesion: 0.11
Nodes (32): QrImage(), cx(), Spinner(), VideoPlayer(), videoThumb(), WeekSchedule(), fmtDateLong(), fmtTime() (+24 more)

### Community 13 - "getPublicGym"
Cohesion: 0.14
Nodes (18): DeleteAccountPage(), metadata, revalidate, generateMetadata(), metadata, TurnstilePage(), viewport, generateMetadata() (+10 more)

### Community 14 - "camaras.py"
Cohesion: 0.15
Nodes (26): subprocess, aqui(), asistente(), b64url(), b64url_decode(), configurar(), copiar_programas(), desinstalar() (+18 more)

### Community 15 - "AssessmentView.tsx"
Cohesion: 0.23
Nodes (13): ASSESSMENT_COLUMNS, AssessmentRow, AssessmentView(), BAR, fmtDate(), toAssessmentRow(), AreaKey, AREAS (+5 more)

### Community 16 - "TurnstileKiosk.tsx"
Cohesion: 0.17
Nodes (18): AD_SLIDES, call(), cookieName(), deniedText(), IdleScreen(), load(), pickVoice(), readCookie() (+10 more)

### Community 17 - "negocio/page.tsx"
Cohesion: 0.22
Nodes (13): DashboardBody(), metadata, n(), TABS, Delta(), Heatmap(), Kpi(), PeakVsClasses() (+5 more)

### Community 18 - "errorText"
Cohesion: 0.12
Nodes (38): Badge(), confirmDelete(), errorText(), Field(), Loading(), uploadMedia(), RoutineItem, Activities() (+30 more)

### Community 19 - "dbMessage"
Cohesion: 0.08
Nodes (48): metadata, adjustMembershipEnd(), assignPlan(), BILLING_PERMS, cancelInvitation(), createMember(), DELETE_MESSAGES, deleteMember() (+40 more)

### Community 20 - "_lib.ts"
Cohesion: 0.21
Nodes (32): GET, POST, Member, METHOD, sendBirthday(), sendExpired(), sendReceipt(), sendReminder() (+24 more)

### Community 21 - "socios/[memberId]/page.tsx"
Cohesion: 0.09
Nodes (45): ReferidosPage(), metadata, PlanHoursForm(), ScaleImportState, Action, AssessmentForm(), Num(), ScaleReadingForm() (+37 more)

### Community 22 - "formObject"
Cohesion: 0.15
Nodes (33): ActivitiesPage(), metadata, GridPage(), metadata, metadata, formObject(), WEEKDAYS, addEquipment() (+25 more)

### Community 23 - "inter.py"
Cohesion: 0.16
Nodes (25): asistente(), comando_aviso(), config_path(), configurar(), configurar_energia(), copiar_exe(), desinstalar(), detener() (+17 more)

### Community 24 - "expo"
Cohesion: 0.06
Nodes (35): backgroundColor, backgroundImage, foregroundImage, monochromeImage, adaptiveIcon, package, predictiveBackGestureEnabled, usesNonExemptEncryption (+27 more)

### Community 25 - "0001_init.sql"
Cohesion: 0.08
Nodes (27): public.after_payment_delete, public.member_routines, public.protect_profile_role, public.routine_items, public.routines, members_touch, on_auth_user_created, payments_after_delete (+19 more)

### Community 26 - "0029_access_plus.sql"
Cohesion: 0.06
Nodes (15): private.day_pass_refresh(), private.gym_occupancy_calc(), public.member_issue_guest_pass(), public.turnstile_scan(), anon, authenticated, public, public.access_commands (+7 more)

### Community 27 - "0030_payments_mp.sql"
Cohesion: 0.10
Nodes (31): public.online_sale_settings, payment_intents_touch, private.assign_plan_core(), private.cash_shift_start(), private.cash_shift_totals(), private.record_payment_core(), private.settle_day_pass(), products_touch (+23 more)

### Community 28 - "0040_trainer_panel.sql"
Cohesion: 0.09
Nodes (29): message_templates_touch, private.can_edit_class(), private.my_staff_id(), private.notify_session_change(), private.series_conflict(), private.series_validate(), public.apply_series_to_future(), public.book_class() (+21 more)

### Community 29 - "MemberDetail.tsx"
Cohesion: 0.14
Nodes (27): Modal(), fmtDate(), fmtDateTime(), fmtMoney(), METHOD_LABEL, todayISO(), callApi(), Checkin (+19 more)

### Community 30 - "ReceptionScreen.tsx"
Cohesion: 0.18
Nodes (14): DENIED, Entry, fmtDay(), fmtTime(), GuestEntry, METHOD, Quick, RawResult (+6 more)

### Community 31 - "0039_friend_promos.sql"
Cohesion: 0.11
Nodes (28): public.member_referral_codes, public.plan_class_types, public.referrals, private.cross_allows(), private.friend_partner(), private.friend_promo(), private.member_plan_ok(), private.resolve_membership_for_class() (+20 more)

### Community 32 - "0036_retention_assessments.sql"
Cohesion: 0.09
Nodes (21): public.challenge_participants, public.challenges, private.challenge_board(), private.challenge_settle_one(), private.is_coach(), private.survey_pending(), public.challenge_admin_list(), public.challenge_settle() (+13 more)

### Community 33 - "src/components/ui.tsx"
Cohesion: 0.12
Nodes (22): Avatar(), Empty(), StatusBadge(), statusStyles, Toast, ToastCtx, useToast(), Variant (+14 more)

### Community 34 - "0006_scheduling_bookings.sql"
Cohesion: 0.16
Nodes (27): public.class_sessions_guard, public.member_secrets, class_sessions_guard, private.promote_waitlist(), private.resolve_membership_for_class(), public.book_class(), public.bookings, public.cancel_booking() (+19 more)

### Community 35 - "ActiveWorkout.tsx"
Cohesion: 0.20
Nodes (19): EntrenarPage(), metadata, WorkoutScreen(), ActiveWorkout(), fmtClock(), fmtKg(), kgFormatter, PlateCalculator() (+11 more)

### Community 36 - "0014_payments_schedule_mfa.sql"
Cohesion: 0.11
Nodes (26): public.role_permissions, public.staff_permission_overrides, private.has_permission(), private.org_midnight(), public.admin_assign_plan(), public.apply_series_to_future(), public.cancel_session(), public.end_series() (+18 more)

### Community 37 - "0052_buffet.sql"
Cohesion: 0.09
Nodes (16): buffet_items_touch, buffet_orders_touch, buffet_settings_touch, public.buffet_items, public.buffet_menu, public.buffet_order_items, public.buffet_orders, public.buffet_payouts (+8 more)

### Community 38 - "getAdminContext"
Cohesion: 0.10
Nodes (38): AccessPage(), metadata, METHOD, CamerasPage(), dynamic, metadata, Site, HistorialPage() (+30 more)

### Community 39 - "next"
Cohesion: 0.05
Nodes (28): nextConfig, addDays(), AgendaWeek(), metadata, mondayOf(), metadata, MyClassesPage(), Stat() (+20 more)

### Community 40 - "[machineId]/page.tsx"
Cohesion: 0.30
Nodes (8): MachinePage(), metadata, metadata, PostersPage(), MachineForm(), PrintButton(), machineUrl(), qrSvg()

### Community 41 - "SignupForm.tsx"
Cohesion: 0.16
Nodes (16): PagarPage(), GymHome(), PaymentFormInner(), money(), PriceInput(), cashDiscountPct(), cashPrice(), NO_CASH_DISCOUNT (+8 more)

### Community 42 - "VideoRTC"
Cohesion: 0.15
Nodes (5): CameraPlayer(), defineElement(), PlayerEl, CamerasView(), VideoRTC

### Community 43 - "app-ios/package.json"
Cohesion: 0.08
Nodes (24): devDependencies, @types/react, typescript, main, name, overrides, react-dom, private (+16 more)

### Community 44 - "public.payment_ledger"
Cohesion: 0.17
Nodes (11): payments_force_recorder, public.payment_ledger, public.void_payment(), private.payments_force_recorder, public.billing_accounts, public.invoices, public.members, public.membership_plans (+3 more)

### Community 45 - "public.payment_ledger"
Cohesion: 0.17
Nodes (11): payments_force_recorder, public.payment_ledger, public.void_payment(), private.payments_force_recorder, public.billing_accounts, public.invoices, public.members, public.membership_plans (+3 more)

### Community 46 - "assessment-actions.ts"
Cohesion: 0.21
Nodes (13): metadata, StudentPage(), addScaleReading(), assessmentSchema, coach(), deleteAssessment(), importScaleCsv(), int() (+5 more)

### Community 47 - "Button"
Cohesion: 0.17
Nodes (19): react-router-dom, Button(), AdminLayout(), NAV, PendingAccess(), AuthCtx, AuthState, SettingsCtx (+11 more)

### Community 48 - "dependencies"
Cohesion: 0.08
Nodes (24): dependencies, expo, expo-apple-authentication, expo-brightness, expo-constants, expo-crypto, expo-font, @expo-google-fonts/dm-sans (+16 more)

### Community 49 - "index.tsx"
Cohesion: 0.15
Nodes (17): RootNavigator(), SinPlan(), CuentaScreen(), PaseScreen(), useScannerMode(), FamilyPicker(), useAuth(), formatDate() (+9 more)

### Community 50 - "ConfirmAction.tsx"
Cohesion: 0.13
Nodes (24): metadata, PHASE, RetosPage(), ChallengesScreen(), toggle(), metadata, RetosPage(), ActionButton() (+16 more)

### Community 51 - "promo.ts"
Cohesion: 0.22
Nodes (15): dynamic, GET(), ScreensPage(), kioskSlideUrl(), SlideTexts, isPromoOrientation(), isPromoPosition(), isPromoStyle() (+7 more)

### Community 52 - "context.ts"
Cohesion: 0.11
Nodes (26): ComunicacionPage(), metadata, metadata, metadata, StaffPassPage(), metadata, ReglasPage(), metadata (+18 more)

### Community 53 - "intermediario.py"
Cohesion: 0.14
Nodes (27): ctypes, shutil, asistente(), comando_aviso(), config_path(), configurar(), configurar_energia(), copiar_exe() (+19 more)

### Community 54 - "platform.ts"
Cohesion: 0.17
Nodes (18): ClassesScreen(), KNOWN_ERRORS, ClasesPage(), metadata, capitalize(), ClassSchedule(), ClassScheduleProps, equipmentNoun() (+10 more)

### Community 55 - "[sessionId]/page.tsx"
Cohesion: 0.12
Nodes (26): metadata, SessionPage(), STATUS, EditSessionForm(), logWhatsappMessage(), BookForMemberForm(), CancelSessionForm(), TRAINER_MEMBER_FILTERS (+18 more)

### Community 56 - "0007_training_automation.sql"
Cohesion: 0.16
Nodes (21): public.domain_events, public.seed_default_workflows, organizations_seed_workflows, public.automation_runs, public.automation_steps, public.automation_workflows, public.body_metrics, public.enqueue_inactivity_events() (+13 more)

### Community 57 - "App.tsx"
Cohesion: 0.16
Nodes (19): Activities, AdminLayout, App(), Dashboard, Exercises, MemberDetail, Members, Payments (+11 more)

### Community 58 - "app-ios/src/components/ui.tsx"
Cohesion: 0.27
Nodes (13): Button(), Card(), Field(), LinkText(), Notice(), Screen(), styles, Title() (+5 more)

### Community 59 - "AuthProvider.tsx"
Cohesion: 0.12
Nodes (18): AuthProvider(), AuthState, Ctx, FamilyMember, MemberState, Org, CheckinToken, useCheckinToken() (+10 more)

### Community 60 - "public.org_report"
Cohesion: 0.10
Nodes (21): lapsed, revenue, signups, public.coach_client_overview, public.mark_attendance(), public.org_report(), months, public.bookings (+13 more)

### Community 61 - "platform/package.json"
Cohesion: 0.11
Nodes (21): @types/node@^24.13.6, @types/qrcode@^1.5.6, @types/react-dom@^19.2.7, typescript@~6.0.2, @types/node, @types/qrcode, @types/react-dom, typescript (+13 more)

### Community 62 - "steps"
Cohesion: 0.10
Nodes (20): jobs, windows-exe, name, on, push, workflow_dispatch, branches, paths (+12 more)

### Community 63 - "pases/page.tsx"
Cohesion: 0.19
Nodes (13): FILTERS, metadata, PassesPage(), PAY, InfoTip(), PassActionState, AccessSettingsForm(), IssuePassForm() (+5 more)

### Community 64 - "PassScreen.tsx"
Cohesion: 0.14
Nodes (20): metadata, PassScreen(), wait(), MembershipBanner(), MembershipBannerProps, formatPeriodEnd(), getPassStatus(), isNoMembership() (+12 more)

### Community 65 - "0013_admin_panel.sql"
Cohesion: 0.12
Nodes (16): public.permissions, public.staff_invitations_guard, on_auth_user_link, private.link_user_by_email(), public.admin_create_member(), public.link_existing_user(), public.staff_guard(), public.staff_invitations (+8 more)

### Community 66 - "0020_access_devices.sql"
Cohesion: 0.10
Nodes (3): public.access_commands, public.access_device_log, public.adms_poll()

### Community 67 - "package.json"
Cohesion: 0.14
Nodes (18): devDependencies, oxlint@^1.81.0, @tailwindcss/vite@^4.3.3, @types/react@^19.2.18, vite@^8.3.0, @vitejs/plugin-react@^6.1.1, engines, node (+10 more)

### Community 68 - "bookings/route.ts"
Cohesion: 0.17
Nodes (16): DELETE(), dynamic, runtime, dynamic, POST(), runtime, BookingResult, bookingResultSchema (+8 more)

### Community 69 - "compilerOptions"
Cohesion: 0.10
Nodes (19): compilerOptions, allowJs, esModuleInterop, incremental, isolatedModules, jsx, lib, module (+11 more)

### Community 70 - "compilerOptions"
Cohesion: 0.10
Nodes (19): compilerOptions, allowArbitraryExtensions, allowImportingTsExtensions, erasableSyntaxOnly, jsx, lib, module, moduleDetection (+11 more)

### Community 71 - "routine/route.ts"
Cohesion: 0.15
Nodes (19): dynamic, json(), maxDuration, POST(), assessmentPromptText(), aiExercise, aiRoutine, buildPrompt() (+11 more)

### Community 72 - "payments/actions.ts"
Cohesion: 0.10
Nodes (35): OnlinePage(), refundText(), metadata, VenderPage(), dynamic, metadata, Options, whatsappLink() (+27 more)

### Community 74 - "health/route.ts"
Cohesion: 0.14
Nodes (23): buildMessage(), duration(), dynamic, esc(), GET(), json(), maxDuration, minutesBetween() (+15 more)

### Community 75 - "0018_audit_fixes.sql"
Cohesion: 0.12
Nodes (17): public.end_series(), public.expire_memberships(), public.member_directory, public.record_payment(), public.staff_contacts(), public.billing_accounts, public.bookings, public.class_series (+9 more)

### Community 76 - "inscripcion/page.tsx"
Cohesion: 0.15
Nodes (13): platform_src_app_globals, metadata, SITE, viewport, dynamic, Wordmark(), display, text (+5 more)

### Community 77 - "dependencies"
Cohesion: 0.17
Nodes (12): html5-qrcode@^2.3.8, html5-qrcode, dependencies, html5-qrcode@^2.3.8, next@^16.3.6, react@^19.3.0, react-is@^19.3.0, server-only@^0.0.1 (+4 more)

### Community 78 - "scoring.ts"
Cohesion: 0.16
Nodes (17): AreaScore, AssessmentScores, avg(), BALANCE, BODY_FAT, byAge(), clamp(), Level (+9 more)

### Community 79 - "public.turnstile_scan"
Cohesion: 0.18
Nodes (15): private.member_gym_allowed(), public.adms_poll(), public.agent_call(), public.turnstile_scan(), public.access_commands, public.access_device_users, public.access_devices, public.billing_accounts (+7 more)

### Community 80 - "compilerOptions"
Cohesion: 0.12
Nodes (16): compilerOptions, allowImportingTsExtensions, erasableSyntaxOnly, lib, module, moduleDetection, noEmit, noFallthroughCasesInSwitch (+8 more)

### Community 81 - "Aperturas"
Cohesion: 0.31
Nodes (4): Aperturas, conectar(), Aperturas pedidas por la tablet del molinete (QR). Se ejecutan al instante; no…, conn: conexión ya abierta (dentro de un ciclo). Un corte con el lector se…

### Community 82 - "StrengthProgress.tsx"
Cohesion: 0.24
Nodes (12): metadata, ProgresoPage(), ProgressScreen(), ActiveWorkoutProps, dayKeyFormatter, localDayKey(), StrengthProgress(), StrengthProgressProps (+4 more)

### Community 83 - "Servicio"
Cohesion: 0.18
Nodes (5): escribir_go2rtc(), Portero, puerto_abierto(), Servicio, una_sola_instancia()

### Community 84 - "labels.ts"
Cohesion: 0.15
Nodes (15): dynamic, metadata, PublicPass, PublicPassPage(), STATUS_TEXT, viewport, ACCESS_REASON_SHORT, OCCUPANCY (+7 more)

### Community 85 - "shared.ts"
Cohesion: 0.09
Nodes (27): FILTERS, metadata, metadata, YoPage(), AchievementsCard(), addDays(), fmtTs(), fmtYmd() (+19 more)

### Community 86 - "billing-actions.ts"
Cohesion: 0.27
Nodes (9): emptyToUndef(), METHODS, planSchema, recordPayment(), savePlan(), saveRates(), PERIOD_MAP, PeriodKey (+1 more)

### Community 87 - "[...path]/route.ts"
Cohesion: 0.20
Nodes (18): Ctx, deviceIp(), dynamic, GET, handle(), POST, same(), text() (+10 more)

### Community 88 - "0050_tv_pair_and_class_boards.sql"
Cohesion: 0.16
Nodes (8): public.class_boards, public.floor_tv_pair_claim(), public.tv_board_hide(), public.tv_board_timer(), public.tv_pair_requests, public.tv_pair_start(), public.floor_settings, public.organizations

### Community 89 - "dependencies"
Cohesion: 0.14
Nodes (14): dependencies, lucide-react@^1.47.0, qrcode@^1.5.4, react@^19.2.8, react-dom@^19.2.8, react-router-dom@^7.18.4, @supabase/supabase-js@^2.117.1, lucide-react (+6 more)

### Community 90 - "PeakHours.tsx"
Cohesion: 0.23
Nodes (13): BAR_CLASS, DAY_LABELS, fmtAvg(), hourOf(), hoursForDay(), levelOf(), minutesOf(), OccupancyLevel (+5 more)

### Community 91 - "aplicar_0032_0033.sql"
Cohesion: 0.15
Nodes (9): private.is_org_admin(), product_costs_touch, public.product_costs, public.sale_item_costs, public.organizations, public.products, public.sale_items, public.staff (+1 more)

### Community 92 - "0038_public_signup.sql"
Cohesion: 0.19
Nodes (12): private.settle_signup(), public.payment_intent_create_signup(), public.payment_intent_settle(), public.public_signup_plans(), auth.users, public.locations, public.members, public.membership_plans (+4 more)

### Community 93 - "clases.tsx"
Cohesion: 0.26
Nodes (10): BookingStatus, ClasesScreen(), ClassCard(), dayKey(), dayLabel(), formatWindow(), Session, timeLabel() (+2 more)

### Community 94 - "HelpVideoButton.tsx"
Cohesion: 0.44
Nodes (7): HELP_VIDEOS, HelpVideo, helpVideoFor(), helpVideoPoster(), helpVideoSrc(), ROUTES, HelpVideoButton()

### Community 95 - "ref_lucide_react"
Cohesion: 0.07
Nodes (36): metadata, RefundInfo, SOURCE, STATUS, DAYS, EMPTY, Action, BareAction (+28 more)

### Community 96 - "public.class_sessions_availability"
Cohesion: 0.20
Nodes (10): public.class_sessions_availability, public.peak_hours(), public.session_equipment_map(), public.bookings, public.checkins, public.class_sessions, public.class_types, public.equipment (+2 more)

### Community 97 - "0033_product_costs.sql"
Cohesion: 0.17
Nodes (9): private.is_org_admin(), product_costs_touch, public.product_costs, public.sale_item_costs, public.organizations, public.products, public.sale_items, public.staff (+1 more)

### Community 98 - "retention-actions.ts"
Cohesion: 0.38
Nodes (9): cancelChallenge(), challengeSchema, errorText(), FORBIDDEN, manager(), saveChallenge(), setNpsEnabled(), settleChallenge() (+1 more)

### Community 99 - "TodayLive.tsx"
Cohesion: 0.29
Nodes (8): getPublicToday(), PublicToday, PublicTodayClass, classHref(), hhmm(), LEVEL, spotsLabel(), TodayLive()

### Community 100 - "public.access_devices"
Cohesion: 0.24
Nodes (11): private.access_device_for_admin(), private.access_push_user(), private.access_reconcile(), private.access_touch(), public.access_device_users, public.access_devices, public.access_templates, public.adms_push() (+3 more)

### Community 101 - "0041_member_password_login.sql"
Cohesion: 0.20
Nodes (7): private.login_attempts, private.signup_passwords, public.member_email_by_document(), public.signup_password_hash(), auth.users, public.members, public.payment_intents

### Community 102 - "compilerOptions"
Cohesion: 0.18
Nodes (10): compilerOptions, lib, module, moduleResolution, noEmit, skipLibCheck, strict, target (+2 more)

### Community 106 - "private.link_user_by_email"
Cohesion: 0.29
Nodes (9): public.staff_invitations, private.link_user_by_email(), public.staff_requests, public.submit_staff_request(), auth.users, public.billing_accounts, public.members, public.organizations (+1 more)

### Community 107 - "Dashboard.tsx"
Cohesion: 0.38
Nodes (8): BarChart(), Card(), PageHeader(), daysLeftText(), PayMethod, Dashboard(), Stat(), Stats

### Community 108 - "public.floor_tv_settings"
Cohesion: 0.20
Nodes (7): public.floor_tv_settings(), public.bookings, public.class_sessions, public.class_types, public.organizations, public.rooms, public.staff

### Community 109 - "social.ts"
Cohesion: 0.25
Nodes (8): Ingresar(), signInWithApple(), signInWithGoogle(), SocialResult, AUTH_REDIRECT, expo-apple-authentication, expo-crypto, expo-web-browser

### Community 110 - "_claude_tmp/YoScreen.tsx"
Cohesion: 0.33
Nodes (5): addDays(), fmtTs(), fmtYmd(), FreezeCard(), tsYmd()

### Community 111 - "login/page.tsx"
Cohesion: 0.23
Nodes (10): GET(), LoginForm(), Mode, safeNext(), LoginPage(), metadata, metadata, MfaPage() (+2 more)

### Community 112 - "TvScreen.tsx"
Cohesion: 0.19
Nodes (9): ClassesSlide(), LEVEL, load(), NowSlide(), save(), Slide, time(), TvScreen() (+1 more)

### Community 113 - "ScheduleForms.tsx"
Cohesion: 0.16
Nodes (16): metadata, RoomsPage(), EQUIPMENT_KINDS, equipmentLabel(), isKnownEquipmentKind(), LABELS, Action, BareAction (+8 more)

### Community 114 - "test.check"
Cohesion: 0.22
Nodes (8): public.access_templates, public.access_commands, public.access_device_users, public.access_devices, public.checkins, public.members, public.organizations, test.check()

### Community 115 - "public.agent_call"
Cohesion: 0.22
Nodes (7): public.adms_poll(), public.agent_call(), public.access_commands, public.access_device_users, public.access_devices, public.members, v_pin

### Community 116 - "scenario_engagement.sql"
Cohesion: 0.22
Nodes (8): public.membership_members, public.membership_plans, public.memberships, public.message_outbox, public.organizations, test.eng_end(), test.eng_member(), test.eng_msgs()

### Community 117 - "theme.ts"
Cohesion: 0.24
Nodes (8): CalendarIcon(), P, QrIcon(), UserIcon(), colors, fonts, expo-haptics, react-native-svg

### Community 118 - "useActionForm"
Cohesion: 0.04
Nodes (55): ProgramBuilder(), AgentPanel(), Bare, CopyValue(), DeviceButtons(), EnrollForm(), KioskPanel(), OpenTurnstileButton() (+47 more)

### Community 119 - "0034_trainer_tools.sql"
Cohesion: 0.25
Nodes (6): private.assignment_not_draft, private.program_draft_guard, private.assignment_not_draft(), program_assignments_not_draft, public.workout_programs, workout_programs_draft_guard

### Community 120 - "public.public_gym_profile"
Cohesion: 0.25
Nodes (7): public.public_gym_profile(), public.class_series, public.class_types, public.locations, public.membership_plans, public.organizations, public.rooms

### Community 121 - "public.members"
Cohesion: 0.25
Nodes (8): private.access_on_billing(), private.access_punch(), private.members_assign_pin(), public.access_enroll(), public.access_forget_pin(), public.access_link_pin(), public.checkins, public.members

### Community 122 - "private.member_access_allowed"
Cohesion: 0.25
Nodes (8): private.access_on_membership(), private.member_access_allowed(), public.billing_accounts, public.bookings, public.class_sessions, public.membership_members, public.membership_plans, public.memberships

### Community 123 - "public.public_today"
Cohesion: 0.25
Nodes (7): public.public_today(), public.bookings, public.class_sessions, public.class_types, public.organizations, public.rooms, public.staff

### Community 124 - "app-ios/tsconfig.json"
Cohesion: 0.29
Nodes (6): compilerOptions, paths, strict, extends, include, expo/tsconfig.base

### Community 125 - "pantalla-tv-descartada/page.tsx"
Cohesion: 0.33
Nodes (4): metadata, viewport, FALLBACK, SignageScreen()

### Community 126 - "scripts"
Cohesion: 0.33
Nodes (6): scripts, android, ios, start, typecheck, web

### Community 127 - ".oxlintrc.json"
Cohesion: 0.33
Nodes (5): plugins, rules, react/only-export-components, react/rules-of-hooks, $schema

### Community 128 - "scripts"
Cohesion: 0.33
Nodes (6): scripts, build, dev, lint, preview, typecheck

### Community 129 - "ReportCharts.tsx"
Cohesion: 0.40
Nodes (5): recharts@^3.10.1, monthLabel(), MonthlyBars(), MONTHS, recharts

### Community 130 - "@supabase/ssr"
Cohesion: 0.40
Nodes (5): @supabase/ssr@^0.12.7, config, proxy(), tenantFromHost(), @supabase/ssr

### Community 131 - "scripts"
Cohesion: 0.33
Nodes (6): scripts, build, db:types, dev, start, typecheck

### Community 132 - "public.message_outbox"
Cohesion: 0.33
Nodes (5): public.message_outbox, public, public.members, public.organizations, public.staff

### Community 133 - "public.member_delete"
Cohesion: 0.33
Nodes (4): public.member_delete(), public.access_device_users, public.members, public.staff

### Community 134 - "stub_supabase.sql"
Cohesion: 0.33
Nodes (3): auth.users, storage.buckets, storage.objects

### Community 135 - "public.turnstile_scan"
Cohesion: 0.05
Nodes (32): anon, auth.users, authenticated, public, public.access_commands, public.billing_accounts, public.checkins, public.day_pass_entries (+24 more)

### Community 136 - "0042_signup_link_on_confirm.sql"
Cohesion: 0.50
Nodes (3): on_auth_user_confirmed_link, on_auth_user_link, public.handle_user_link

### Community 137 - "vercel.json"
Cohesion: 0.40
Nodes (4): crons, framework, rewrites, $schema

### Community 139 - "public.access_device_query_users"
Cohesion: 0.50
Nodes (4): pg_extension, public.access_device_query_users(), public.access_unknown_devices, public.access_unknown_nearby()

### Community 140 - "useMember"
Cohesion: 0.20
Nodes (11): HorariosPage(), metadata, PeakHoursScreen(), LiveOccupancy(), Ctx, MemberState, useMember(), SurveyPrompt() (+3 more)

### Community 141 - "platform/vercel.json"
Cohesion: 0.50
Nodes (3): crons, framework, $schema

### Community 146 - "maquina/[code]/page.tsx"
Cohesion: 0.19
Nodes (13): dynamic, ExerciseCard(), fmtDay(), fmtSets(), MachineQrPage(), metadata, AI_DAILY_LIMIT, DashboardTotals (+5 more)

### Community 218 - "[org]/page.tsx"
Cohesion: 0.13
Nodes (15): NAV, revalidate, IosInstallButton(), Step(), REVEAL_BOOT, RevealObserver(), SplitWords(), Extra (+7 more)

### Community 220 - "os"
Cohesion: 0.32
Nodes (6): os, sys, time, Prueba: ¿el lector abre el molinete a pedido desde la red? Le manda al lector…, Prueba de SOLO LECTURA del lector ZKTeco MB360 por la red local (puerto 4370).…, zk

### Community 221 - "AdminNav.tsx"
Cohesion: 0.29
Nodes (9): AdminNav(), ICONS, SectionTabs(), Permission, AdminSection, findActiveTab(), SectionCtx, SectionIcon (+1 more)

### Community 223 - "Cámaras (PC del gimnasio)"
Cohesion: 0.33
Nodes (5): Calidad y conexión, Cámaras (PC del gimnasio), El .exe, Instalación, Qué hace

### Community 224 - "public.rename_room"
Cohesion: 0.40
Nodes (4): public.rename_room(), public.class_series, public.class_sessions, public.rooms

### Community 225 - "progression.test.ts"
Cohesion: 0.18
Nodes (12): fmt(), LastSet, LoadSuggestion, parseRepRange(), roundLoad(), suggestLoad(), down, fit (+4 more)

### Community 226 - "Card"
Cohesion: 0.22
Nodes (13): metadata, ScaleImportPage(), ScaleImportForm(), Card(), compress(), DAYS, Gallery(), ImageSlot() (+5 more)

### Community 227 - "public.rename_room"
Cohesion: 0.40
Nodes (4): public.rename_room(), public.class_series, public.class_sessions, public.rooms

### Community 228 - "createAdminClient"
Cohesion: 0.08
Nodes (37): @supabase/supabase-js, ACTIONS, dynamic, json(), POST(), dynamic, json(), POST() (+29 more)

### Community 229 - "formatMoney"
Cohesion: 0.12
Nodes (25): CierrePage(), metadata, Totals, addDays(), fmtDay(), GananciasPage(), metadata, asPrice() (+17 more)

### Community 230 - "period.ts"
Cohesion: 0.47
Nodes (9): addDays(), d(), daysBetween(), firstOfMonth(), lastOfMonth(), Period, PeriodKey, resolvePeriod() (+1 more)

### Community 233 - "0068_staff_qr_pass.sql"
Cohesion: 0.20
Nodes (9): private.staff_secret_on_insert, public.locations, private.staff_qr_signature(), public.staff_entries, public.staff_secrets, public.access_devices, public.organizations, public.staff (+1 more)

### Community 234 - "App de iPhone "Evolution Fitness": cómo publicarla en el App Store"
Cohesion: 0.20
Nodes (9): App de iPhone "Evolution Fitness": cómo publicarla en el App Store, Para probar en la PC mientras se programa (opcional), Paso 1 · Cuenta de desarrollador de Apple (una sola vez), Paso 2 · Configurar Supabase (2 cosas, 3 minutos), Paso 3 · Subir la web (ya está el código), Paso 4 · Compilar la app (desde la PC, en PowerShell), Paso 5 · Subirla a App Store Connect y probarla con TestFlight, Paso 6 · Ficha del App Store y envío a revisión (+1 more)

### Community 235 - "Publicar la app "Evolution Fitness" en Google Play y en el App Store"
Cohesion: 0.15
Nodes (12): A1 · Crear la app en Play Console, A2 · Subir la primera versión a la prueba cerrada, A3 · Ficha de la tienda (mientras corren los 14 días), A4 · Formularios de "Contenido de la app", A5 · Pedir el acceso a producción (día 15), ANDROID · Google Play, IPHONE · App Store, Paso 0 · Lo que hacés vos (cuentas y pagos) (+4 more)

### Community 236 - "KioskSlidesManager.tsx"
Cohesion: 0.26
Nodes (9): KIOSK_BUCKET, KioskSlideEditor(), KioskSlide, KioskSlidesManager(), toJpeg(), VIDEO_TYPES, PromoSlideData, highlight() (+1 more)

### Community 238 - "access-plus/actions.ts"
Cohesion: 0.11
Nodes (19): metadata, WebPage(), issueDayPass(), METHODS, revokeDayPass(), saveAccessSettings(), savePlanHours(), toCents() (+11 more)

### Community 239 - "signature.ts"
Cohesion: 0.29
Nodes (9): mpManifest(), MpSignatureInput, parseMpSignature(), signMpManifest(), base, manifest, v1, verifyMpSignature() (+1 more)

### Community 240 - "scale-csv.ts"
Cohesion: 0.31
Nodes (9): MATCHERS, norm(), ParsedScale, parseScaleCsv(), parseScaleDate(), ScaleRow, splitLine(), toNumber() (+1 more)

### Community 241 - "_claude_tmp/staff-account-actions.ts"
Cohesion: 0.38
Nodes (9): createSchema, createStaffAccount(), deleteStaff(), generatePassword(), isExclusiveStaffAccount(), isThisGymOnlyAccount(), loadTarget(), resetStaffPassword() (+1 more)

### Community 242 - "windows.ts"
Cohesion: 0.42
Nodes (8): AccessWindow, formatDays(), formatWindows(), formatWindowsShort(), hourish(), parseWindows(), SHORT, shortTime()

### Community 243 - "database.types.ts"
Cohesion: 0.20
Nodes (9): CompositeTypes, Constants, Database, DatabaseWithoutInternals, DefaultSchema, Enums, Tables, TablesInsert (+1 more)

### Community 244 - "pantallas/page.tsx"
Cohesion: 0.19
Nodes (21): MachinesPage(), metadata, metadata, addKioskSlide(), deleteKioskSlide(), done(), guard(), moveKioskSlide() (+13 more)

### Community 246 - "pase-diario/route.ts"
Cohesion: 0.36
Nodes (8): dynamic, ERR, esc(), GET(), getOffer(), Offer, page(), POST()

### Community 247 - "template-actions.ts"
Cohesion: 0.36
Nodes (7): metadata, TemplatesPage(), deleteTemplate(), quickSaveTemplate(), refresh(), saveTemplate(), schema

### Community 248 - "RatesForm.tsx"
Cohesion: 0.22
Nodes (6): FREQS, OnlineCtx, Period, PERIODS, RateOption, RatesForm()

### Community 249 - "planes/page.tsx"
Cohesion: 0.32
Nodes (7): metadata, PlansPage(), SignupPage(), periodOf(), RateGroup, RateOther, getCashDiscount

### Community 250 - "Intermediario del lector (PC del gimnasio)"
Cohesion: 0.33
Nodes (5): Aviso al apagar y energía, Importante, Instalación (una vez), Intermediario del lector (PC del gimnasio), Modos

### Community 251 - "Intermediario del lector (PC del gimnasio)"
Cohesion: 0.33
Nodes (5): Aviso al apagar y energía, Importante, Instalación (una vez), Intermediario del lector (PC del gimnasio), Modos

### Community 252 - "createClient"
Cohesion: 0.62
Nodes (4): MfaScreen(), Props, SignOutButton(), createClient()

### Community 253 - "confirm/page.tsx"
Cohesion: 0.40
Nodes (5): ConfirmPage(), confirm(), metadata, safeNext(), TYPES

### Community 254 - "tailwindcss"
Cohesion: 0.67
Nodes (3): tailwindcss@^4.3.3, tailwindcss, tailwindcss@^4.3.3

### Community 256 - "equipo/clave/page.tsx"
Cohesion: 0.53
Nodes (4): ChangePasswordForm(), ChangePasswordPage(), metadata, safeNext()

### Community 257 - "StaffLoginForm.tsx"
Cohesion: 0.53
Nodes (4): metadata, StaffLoginPage(), safeNext(), StaffLoginForm()

### Community 258 - "ReceptionScanner.tsx"
Cohesion: 0.47
Nodes (4): ReceptionScannerProps, CheckinResult, sound, ref_html5_qrcode

### Community 259 - "_claude_tmp/LoginForm.tsx"
Cohesion: 0.50
Nodes (3): LoginForm(), Mode, safeNext()

### Community 260 - "cuenta/clave/page.tsx"
Cohesion: 0.50
Nodes (3): MemberPasswordForm(), MemberPasswordPage(), metadata

## Knowledge Gaps
- **674 isolated node(s):** `Paso 0 · Lo que hacés vos (cuentas y pagos)`, `Paso 1 · Socio de prueba para los revisores (lo hacemos juntos)`, `Paso 2 · Compilar las dos apps (PowerShell en tu PC)`, `A1 · Crear la app en Play Console`, `A2 · Subir la primera versión a la prueba cerrada` (+669 more)
  These have ≤1 connection - possible missing edges or undocumented components. (Counts symbols only; 1328 node(s) total have ≤1 connection when file, concept and rationale nodes are included.)
- **33 thin communities (<3 nodes) omitted from report** — run `graphify query` to explore isolated nodes.

## Suggested Questions
_Questions this graph is uniquely positioned to answer:_

- **Why does `react` connect `ref_lucide_react` to `equipo/clave/page.tsx`, `StaffLoginForm.tsx`, `ReceptionScanner.tsx`, `_claude_tmp/LoginForm.tsx`, `cuenta/clave/page.tsx`, `buffet/actions.ts`, `signup-actions.ts`, `member-context.ts`, `pizarra/page.tsx`, `useMember`, `Portal.tsx`, `AssessmentView.tsx`, `TurnstileKiosk.tsx`, `errorText`, `socios/[memberId]/page.tsx`, `MemberDetail.tsx`, `ReceptionScreen.tsx`, `src/components/ui.tsx`, `ActiveWorkout.tsx`, `SignupForm.tsx`, `VideoRTC`, `app-ios/package.json`, `Button`, `index.tsx`, `ConfirmAction.tsx`, `promo.ts`, `context.ts`, `platform.ts`, `[sessionId]/page.tsx`, `App.tsx`, `app-ios/src/components/ui.tsx`, `AuthProvider.tsx`, `pases/page.tsx`, `PassScreen.tsx`, `StrengthProgress.tsx`, `shared.ts`, `PeakHours.tsx`, `[org]/page.tsx`, `clases.tsx`, `HelpVideoButton.tsx`, `Card`, `TodayLive.tsx`, `formatMoney`, `Dashboard.tsx`, `KioskSlidesManager.tsx`, `_claude_tmp/YoScreen.tsx`, `login/page.tsx`, `TvScreen.tsx`, `ScheduleForms.tsx`, `useActionForm`, `RatesForm.tsx`, `createClient`, `pantalla-tv-descartada/page.tsx`?**
  _High betweenness centrality (0.090) - this node is a cross-community bridge._
- **Why does `next` connect `next` to `equipo/clave/page.tsx`, `StaffLoginForm.tsx`, `server.ts`, `_claude_tmp/LoginForm.tsx`, `cuenta/clave/page.tsx`, `buffet/actions.ts`, `createClient`, `signup-actions.ts`, `member-context.ts`, `pizarra/page.tsx`, `padron/page.tsx`, `useMember`, `getPublicGym`, `negocio/page.tsx`, `maquina/[code]/page.tsx`, `dbMessage`, `socios/[memberId]/page.tsx`, `formObject`, `ReceptionScreen.tsx`, `ActiveWorkout.tsx`, `getAdminContext`, `[machineId]/page.tsx`, `assessment-actions.ts`, `ConfirmAction.tsx`, `context.ts`, `platform.ts`, `[sessionId]/page.tsx`, `platform/package.json`, `pases/page.tsx`, `PassScreen.tsx`, `bookings/route.ts`, `routine/route.ts`, `payments/actions.ts`, `health/route.ts`, `inscripcion/page.tsx`, `dependencies`, `StrengthProgress.tsx`, `labels.ts`, `shared.ts`, `[...path]/route.ts`, `[org]/page.tsx`, `AdminNav.tsx`, `ref_lucide_react`, `Card`, `retention-actions.ts`, `createAdminClient`, `formatMoney`, `_claude_tmp/YoScreen.tsx`, `login/page.tsx`, `access-plus/actions.ts`, `ScheduleForms.tsx`, `pantallas/page.tsx`, `pantalla-tv-descartada/page.tsx`, `pase-diario/route.ts`, `template-actions.ts`, `planes/page.tsx`, `createClient`, `confirm/page.tsx`?**
  _High betweenness centrality (0.079) - this node is a cross-community bridge._
- **Why does `createClient()` connect `createClient` to `equipo/clave/page.tsx`, `server.ts`, `buffet/actions.ts`, `cuenta/clave/page.tsx`, `signup-actions.ts`, `member-context.ts`, `pizarra/page.tsx`, `getPublicGym`, `negocio/page.tsx`, `maquina/[code]/page.tsx`, `dbMessage`, `socios/[memberId]/page.tsx`, `formObject`, `getAdminContext`, `next`, `[machineId]/page.tsx`, `SignupForm.tsx`, `assessment-actions.ts`, `ConfirmAction.tsx`, `promo.ts`, `context.ts`, `[sessionId]/page.tsx`, `pases/page.tsx`, `bookings/route.ts`, `routine/route.ts`, `payments/actions.ts`, `inscripcion/page.tsx`, `labels.ts`, `shared.ts`, `billing-actions.ts`, `[org]/page.tsx`, `ref_lucide_react`, `retention-actions.ts`, `TodayLive.tsx`, `createAdminClient`, `formatMoney`, `access-plus/actions.ts`, `login/page.tsx`, `ScheduleForms.tsx`, `pantallas/page.tsx`, `pase-diario/route.ts`, `template-actions.ts`, `useActionForm`, `planes/page.tsx`, `confirm/page.tsx`?**
  _High betweenness centrality (0.056) - this node is a cross-community bridge._
- **What connects `Paso 0 · Lo que hacés vos (cuentas y pagos)`, `Paso 1 · Socio de prueba para los revisores (lo hacemos juntos)`, `Paso 2 · Compilar las dos apps (PowerShell en tu PC)` to the rest of the system?**
  _674 weakly-connected nodes found - possible documentation gaps or missing edges._
- **Should `buffet/actions.ts` be split into smaller, more focused modules?**
  _Cohesion score 0.06206140350877193 - nodes in this community are weakly interconnected._
- **Should `server.ts` be split into smaller, more focused modules?**
  _Cohesion score 0.10359408033826638 - nodes in this community are weakly interconnected._
- **Should `agente.py` be split into smaller, more focused modules?**
  _Cohesion score 0.07317073170731707 - nodes in this community are weakly interconnected._