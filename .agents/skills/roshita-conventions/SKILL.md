---
name: roshita-conventions
description: Requirements, architecture, coding conventions and build quirks of the Roshita Flutter app. Use this before writing, changing, reviewing, testing or building any code in this repository, including new screens or features, UI taken from the design, cubits, repositories, routes, text, colors, assets, or a failing flutter test or build, even when the request does not mention conventions. Where a generic Flutter or Dart skill disagrees with this one, follow this one.
---

# Roshita conventions

Roshita is a Flutter medication companion app. The patient experience is the
part built so far; pharmacist and doctor roles are planned.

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
`prescriptions`, `prescription_scanner`, `medication_review`, `drug_safety`,
`medications`, `medication_reminders`, `prescription_history`,
`medical_reports`, `ai_assistant`, `alternative_medications`, `pharmacist`,
`doctor`, `notifications`, `settings`.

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
  `Either<Failure, T>` from `dartz`.
- State management is `flutter_bloc` with Cubits. Reuse `SubmissionCubit` for
  one-time form actions, and `LoadCubit<T>` with `LoadStateView<T>` for a screen
  that loads one thing. States extend `Equatable`.
- Register dependencies against their domain interface in
  `lib/core/utils/service_locator.dart`.
- For a new screen, add a path constant and a `GoRoute` in
  `lib/app/router.dart` and provide its cubit there. A path missing from
  `_publicPaths` sends signed-out visitors to role selection.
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
- `dio` is the declared HTTP client, although nothing calls an API yet. Examples
  that use `package:http` need translating.
- `mockito`, `mocktail` and `bloc_test` are not installed. The tests use fake
  data sources and an in-memory store. Ask before adding a package.
- Lints come from `package:flutter_lints/flutter.yaml`. Do not replace that with
  a sample `analysis_options.yaml`. Preview with `dart fix --dry-run` first.
- `static-security` mentions "VGE Standards" files that are not part of this
  install, so apply its Core Standards. Packages it recommends are suggestions
  that need the owner's approval.

## Health data and sample services

- There is no backend. Classes named `Fake...DataSource` stand in for services,
  and support forms send nothing. Say so when it affects a result.
- The assistant's replies are scripted and include a sample dosing answer. Do
  not add invented medical advice. It must be replaced before real use.
- Never store passwords.
- The medical profile and the saved session are in a Hive box with no
  encryption. Treat this as an open issue when touching storage, and do not
  describe the data as protected.

## Building and testing on the Windows development machine

These were observed in November 2026; check that they still apply.

- Use `C:\FlutterRoshitaSDK\bin\flutter.bat`. Another SDK on `PATH` sits under a
  folder with a space in its name, which breaks Dart native build hooks.
- `flutter test` fails there because the native hook in `hive_ce_flutter` 2.6.0
  needs a Windows C++ compiler. To test without touching the project, copy
  `lib`, `test`, `assets`, `pubspec.yaml`, `pubspec.lock`, `l10n.yaml` and
  `analysis_options.yaml` to a temporary folder with no spaces, then add
  `dependency_overrides:` with `hive_ce_flutter: 2.3.4` to that copy. Ask before
  changing the real dependency. Report that results came from the copy.
- In widget tests, call `setUpDependencies()` from `test/helpers/test_app.dart`.
  It turns off font downloads. Pump fixed durations where a spinner or countdown
  would keep `pumpAndSettle` from finishing.
- A release web build stripped Font Awesome solid icons, which showed as empty
  boxes while debug tests passed. Prefer Material icons or SVG assets.
