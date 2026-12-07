---
name: roshita-conventions
description: Requirements, architecture, coding conventions and build quirks of the Roshita Flutter app. Use this before writing, changing, reviewing, testing or building any code in this repository, including new screens or features, UI taken from the design, cubits, repositories, routes, text, colors, assets, or a failing flutter test or build, even when the request does not mention conventions. Where a generic Flutter or Dart skill disagrees with this one, follow this one.
---

# Roshita conventions

Roshita is a Flutter medication companion app with patient, pharmacist, doctor
and administrator experiences, on the Roshita (SmartDrugChecker) REST API. The
administrator approves pharmacist and doctor licences. Doctors link with
patients and prescribe; pharmacists open a prescription with the patient's
access code, record paper prescriptions and dispense; either proposes an
alternative drug, which a doctor decides. Role paths live in `lib/app/`
(`pharmacist_routes`, `doctor_routes`, and `clinical_routes` for the
prescription, safety and alternatives screens both share).

## What the project owner asks for

- Recreate the provided design closely: layout, colors, typography, spacing.
- Keep the existing coding style and structure. Existing code may be changed
  when that is needed to work correctly, without breaking the architecture.
- Follow Clean Architecture, with each feature in its own folder.
- Keep code modular and reusable, without duplication.
- When asked to fix errors, fix only the errors and leave the design as it is.
  This was said about the splash screen: do not restyle it unless asked.

## Features

`splash`, `onboarding`, `authentication`, `home`, `patient_profile`,
`prescriptions`, `prescription_scanner`, `drug_safety`, `medications`,
`medication_reminders`, `prescription_history`, `ai_assistant`,
`alternative_medications`, `pharmacist`, `doctor`, `admin`, `notifications`,
`settings`.

A feature folder that holds only `.gitkeep` files has not been built yet.

## Architecture

```
lib/app/        app widget, theme, router
lib/core/       theme, utils, widgets, errors, storage, shared cubits
lib/features/<feature>/
  domain/       entities, repos (interfaces), usecases
  data/         datasources, models, repos (implementations)
  presentation/ manager (cubits), views, views/widgets
```

- Domain code is plain Dart: no Flutter imports and nothing from `data/`.
- Add a use case when there is real logic, such as validation or work across two
  repositories. A cubit may call a repository interface directly otherwise.
- Data sources throw. Repositories wrap calls in `guard()` and return
  `Either<Failure, T>` from `dartz`. `guard()` turns an `ApiException` into a
  `ServerFailure`, and `context.l10n.describe(failure)` shows the server's own
  message, else localized copy for the kind of error.
- Every request goes through `ApiClient` in `lib/core/network/`: it adds the
  JWT from the `TokenStore`, maps errors, and fires `sessionExpired` on 401,
  which signs the user out. Dates read from the database have no `Z` and are
  UTC: parse them with `Json.utc`, and calendar dates with `Json.date`.
- State management is `flutter_bloc` with Cubits. Reuse `SubmissionCubit` for
  one-time form actions, and `LoadCubit<T>` with `LoadStateView<T>` for a screen
  that loads one thing. States extend `Equatable`.
- Register dependencies against their domain interface in
  `lib/core/utils/service_locator.dart`.
- For a new screen, add a path constant and a `GoRoute` in
  `lib/app/router.dart` and provide its cubit there. A path missing from
  `_publicPaths` sends signed-out visitors to log in. The account role is
  chosen only inside the sign up screen, and onboarding is shown on first use.
- Use `package:roshita/...` imports.

## UI

- Look in `lib/core/widgets/` before writing a new widget.
- Colors come from `context.colors` so that light and dark both work. The design
  palette is in `lib/core/theme/app_colors.dart`, where each `...Dark` constant
  is the owner's dark value for the light color of the same name. Use constants
  directly only for a color that must not change with the theme. Do not put new
  hex values in feature widgets without a reason from the design.
- Text uses the `Styles` getters named after the Figma text styles, such as
  `titleSemiBold` or `smallParagraphRegular`, with `.copyWith(color: ...)`.
  `caption` and `micro` cover small print that is not in the Figma list.
- User-facing text goes in both `lib/l10n/app_en.arb` and `app_ar.arb` and is
  read through `context.l10n`. Run `flutter gen-l10n` after editing them.
- The Appearance screen switches between English and Arabic, so layouts must
  work right to left: use `start` and `end` (`PositionedDirectional`,
  `AlignmentDirectional`, `EdgeInsetsDirectional`). Keep codes and IDs left to
  right, use `textDirectionOf` for user content, and format dates with
  `context.formatDate` and `context.formatTime`. Do not add letter spacing to
  text that can be Arabic.
- Assets live in `assets/<feature>/images` or `icons`. Add a constant to
  `AssetsData` and declare the folder in `pubspec.yaml`.
- Check new screens at 320 and 390 logical pixels wide, in dark mode, in Arabic
  and with large system text. `test/app_flow_test.dart` does this for the
  screens it lists. There is no in-app text size setting.

## Where generic skills do not fit

- Architecture: some Flutter guides use MVVM with `ChangeNotifier` and group
  files by type. Keep the structure above.
- Localization is already set up. Do not add `synthetic-package` or import from
  `package:flutter_gen`.
- `dio` is the HTTP client, wrapped by `ApiClient`. Examples that use
  `package:http` need translating.
- `mockito`, `mocktail` and `bloc_test` are not installed. Tests answer HTTP
  with `FakeApi` (a Dio adapter in `test/helpers/fake_api.dart`) and
  `SampleBackend`, whose responses follow the API reference, and use an
  in-memory store, token store and `FakeReminderScheduler`. They never reach
  the real server; `test/live_api_test.dart` makes read-only calls to it when
  run with `ROSHITA_LIVE=1`. Ask before adding a package.
- Lints come from `package:flutter_lints/flutter.yaml`. Do not replace that with
  a sample `analysis_options.yaml`. Preview with `dart fix --dry-run` first.
- `static-security` mentions "VGE Standards" files that are not part of this
  install, so apply its Core Standards. Packages it recommends are suggestions
  that need the owner's approval.

## Health data and sample services

- The API is the source of truth for accounts, the medical profile, conditions
  and allergies, prescriptions, dispensing, safety analysis, alternatives,
  doctor and patient links, licence approvals and the AI chat.
- What the API has no endpoint for stays local, as the owner chose: the
  prescription photo reading (`Sample...` data source), the support forms
  (send nothing), deleting an account (only clears the device and signs out),
  and the list of medications a patient says they take. Say so when it affects
  a result.
- The API has no notifications either. The inbox is put together from what the
  server lists for the signed in role (`features/notifications/domain/usecases`).
  A notification is read only when the user opens it or marks it, and can be
  removed (with undo). Only the read and removed IDs are stored, apart for each
  account: removing changes nothing on the server. The inbox is read
  when a home opens or is returned to, when the app is resumed and on pull to
  refresh. When a part cannot be read the inbox says so, and it is called empty
  only when every part was read. The server lists no requests a pharmacist
  sent, so a declined one cannot be shown.
- Reminders are kept per account on the device and scheduled with
  `flutter_local_notifications` in the device time zone. `SyncRemindersUseCase`
  reschedules them after every change, on log in and out, and when
  notification settings change.
- A reminder repeats every day, or only on the days of its `ReminderPeriod`
  (first and last day included, at most a year, saved with the reminder).
  Every-day reminders use the OS daily repeat. A period reminder gets one
  notification per dose for the next 14 days, renewed whenever the app runs, and
  at most 60 notifications wait at once (iOS keeps 64). Taking a dose records
  the medicine's name and the time it was said (`reminders.<owner>.last`), which
  the home's "Last Taken" shows, and the alarm then shows the next doses. The
  schedule screen lists the next 14 days of one medicine.
- A dose can also be skipped on purpose (kept like taken doses, never counted as
  taken or as the last dose), an alarm can be snoozed for 5, 10, 15 or 30
  minutes (the notification's button is always 10), and every reminder can be
  paused until a day (`ReminderPause`, per account): nothing is due or rings
  before that day, and an old date is no pause, so they resume by themselves.
  The use cases read all of this through `RemindersRepo.getDay`.
- A dose nobody answered rings again 3 times, 5 minutes apart. These are one
  time notifications for doses due within 23 hours 45 minutes (so no time of day
  has two doses waiting, as their IDs depend on it), put in place only while the
  app is in the background and cancelled when it returns; answered or silenced
  doses get none. A medicine's "Add to Reminder" button fills in times from its
  frequency text (`timesFromFrequency`) and the period from the course dates.
- Every answer, from the alarm or the home's "Mark as Taken", goes through
  `AnswerAlarmUseCase`: it keeps the answer first, then tells the scheduler
  (`stop`), which puts everything in place again. A dose answered ahead of its
  time then starts from tomorrow (daily), is cancelled (period, snooze) or is
  not shown in the app. Do not call `RemindersRepo.markTaken` from a screen.
- Android can start the app again with the notification it was first opened
  from. `ResolveLaunchAlarmUseCase` shows a launch alarm only when it is within
  an hour of its dose, the dose is not answered, and that ring (follow-ups and
  snoozes carry a `ring` in their payload) was not shown before.
- While the app is on screen a reminder is shown by the app itself (the alarm
  page) and its notification is held back: `ForegroundAlarms` cancels the due
  notification 10 seconds ahead, rings 1 second after the time, and everything is
  scheduled again when the app is hidden (`setInForeground`).
- The chat sends messages to an external AI service only after the user
  accepts the disclaimer. Do not add invented medical advice.
- Never store passwords. The JWT is in `flutter_secure_storage`. The saved
  session details, reminders and settings are in a Hive box with no
  encryption: do not describe them as protected.
- Registration returns no token: the user verifies the email with the link the
  server sends (a web page finishes it), and professionals then wait for the
  administrator. Password resets also finish on a web page.

- A safety check that could not complete is never shown as safe, and an
  unknown status from the server counts as not checked. Only a doctor decides
  an alternative, a rejection needs a note, and only an approved alternative
  can be dispensed. Dispensing never passes what is left. Keep these rules in
  the use cases.
- Nobody can create an administrator from the app: sign up refuses the role, a
  stored session can never claim it, it is not remembered, and its password
  cannot be reset. Only the administrator may list or decide applications, and
  approving one whose checks did not all pass takes an explicit confirmation.
  Keep these rules in the use cases and the account service.
- No licence card is uploaded and no registry is asked, so every check of a
  real application is "Not checked" and approving it needs the explicit
  confirmation. The server lists only applications still waiting and has no
  "ask for a clearer photo" state.
- The doctor screens follow the original design: Home, Reports, Patients and
  Profile, then report details, clinical decision, substitution review, final
  decision, reject and submitted. A report is a pharmacist's alternative
  suggestion. The server only approves or rejects it: "Substitute drug"
  approves, "Approve as written" and "Reject" reject it with a note that says
  which, and "Modify dose" is shown as unavailable. A substituted drug cannot
  be safety checked, so the doctor confirms having checked it.
- Waiting reports come from `alternative-suggestions/pending-review`. The
  server lists no past decisions: they are found in the linked patients'
  prescriptions, by the doctor's name, and the screens say so. A count that
  could not be read is never shown as zero, and decisions keep the rules above.
  The server gives a doctor no patient age, allergies or conditions.
- Pages that show server data can be pulled to refresh (`onRefresh` on
  `ScrollableContent` or `FooterScrollView`). Forms and searches are left
  alone.
- The administrator has Verify, Erasure and Profile. The Users and Drug DB
  pages were removed at the owner's request: the API cannot list or suspend
  accounts and has no drug database to manage. Verify shows every doctor and
  pharmacist. The server lists only waiting applications, so the data source
  also asks for accounts by number until ten in a row are unused, up to 300;
  replace that when the server offers a full list. An unknown verification
  status is shown as unknown and allows no decision.
- Erasing a walk-in patient's details cannot be undone. It takes a reason and a
  confirmation, in the use case too. The pages never show those details.
- There are no push notifications. Do not write text that says a decision or
  request notifies anyone. The API reference only promises access request
  emails.
- The pharmacist screens follow artboards PH01 to PH20 of the design canvas.
  Their own calls live in `features/pharmacist`. The API handoff said the
  deployed server lacked these endpoints, but its Swagger listed them when
  checked later. Where a route is missing the app says so. Never fill such a
  screen with sample data.
- A patient has two IDs. Doctors use the numeric patient profile ID. Pharmacy
  endpoints take the account ID from `GET /api/users/me/qr`, which the patient's
  ID screen draws as the QR code and offers to copy. The patient answers and
  removes pharmacists on the Pharmacist Access screen; what accepting shares is
  said before the choice.
- Finding or scanning a patient grants nothing, and an unknown access status
  grants nothing. A profile that did not arrive is an error, never an empty
  record. Recent patients and sent requests stay in memory only.
- What the design shows and the API cannot do is left out or worded truthfully:
  choosing a doctor, cancelling a request, a 24 hour access window, severity
  counts, body measurements and prices. A report to a doctor is an alternative
  suggestion, which the server routes.

## Building and testing on the Windows development machine

These were observed in November 2026; check that they still apply.

- The SDK is at `C:\sdk\flutter` (on the PATH as `flutter`). Keep it in a
  folder without spaces, since a space breaks Dart native build hooks.
- `flutter test` runs in the project itself (checked on 29 November 2026).
- Release builds keep `android/app/proguard-rules.pro`, which scheduled
  notifications need.
- In widget tests, call `setUpDependencies()` from `test/helpers/test_app.dart`.
  It turns off font downloads. Pump fixed durations where a spinner or countdown
  would keep `pumpAndSettle` from finishing.
- A release web build stripped Font Awesome solid icons, which showed as empty
  boxes while debug tests passed. Prefer Material icons or SVG assets.

## API integration notes

- Sessions: login returns a refresh token; `ApiClient` renews before expiry or on a 401 with no `code`, sharing one refresh. Only a 401/403 from refresh ends the session; offline does not.
- Inbox is `GET /api/notifications` (ids prefixed `server:`), falling back to the composed inbox. Pushes use FCM tokens via `PushRegistrar`.
- Egyptian catalog items are prescribed by `egyptianDrugProductId`; `drugBankId` is sent null.
- Google Sign-In needs `GOOGLE_WEB_CLIENT_ID` (`GoogleConfig`); buttons stay hidden without it. Use `GoogleTokenSource` (not `GoogleIdentity`, a package name).
- Register new use cases in `service_locator.dart`; the sessions tests caught `GoogleAccountUseCase` missing.
- Admin panel: four tabs (Dashboard, Users, Verify, More). Erasure requests, the audit log and an account page open above the shell. Lists the server pages use `PagedCubit`. The JSON of the dashboard charts and the audit list is not spelled out in guides/Admin-Panel.md; `AdminPanelRemote` reads it tolerantly, so check it against the real server.
- Patient ID is the GUID (`patientId`); lists show `shortId(...)`, copy buttons give the whole ID.
- A medicine is titled by its Egyptian product name in bold, then the Arabic name, then ingredients. Server notifications reach the phone through `NoticeShower` (the reminder scheduler owns the one notifications plugin). The live API was checked on 2026-12-07 at /swagger/v1/swagger.json and is current with the docs; the deployment notes in the docs lag behind.
