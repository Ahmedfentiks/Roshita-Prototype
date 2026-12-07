# Roshita — final audit and change report (before commit)

Branch `NewFeatures`, base commit `abd9483`. **Nothing is committed, staged or pushed.**

**How to read this.** Changes are measured against `abd9483`, so they cover all three rounds: (1) refactor, pharmacist redesign and search views; (2) first `lib.zip` restructure; (3) this final audit. The file-by-file entries for sections A–D are in [REFACTOR_REPORT_FILES.md](REFACTOR_REPORT_FILES.md). Total: **633 files** (211 modified, 285 created, 107 renamed, 30 deleted; +19,297 / −12,992 lines).

**One correction to "identical to the current app".** Compared with **where this audit started**, all 502 captured images are identical. Compared with the **last commit**, the app is *not* identical everywhere, because round 1 changed it on request: the pharmacist redesign, the three search views, the drug screens, and a search button on four patient and doctor screens.

---

## Part 1 — Pre-commit verification report

### 1. Coding style compliance

I wrote a rule check that parses all 631 non-translation Dart files in `lib/`. At the start of this audit it found real gaps that my previous report had missed or only partly disclosed.

| Rule from `lib.zip` | Found at audit start | Now |
|---|---|---|
| Dependencies injected by named argument | 114 positional constructors among cubits, repositories, data sources and use cases | 132 classes converted (this count includes widgets); 3 exceptions |
| `super.key` first (57 of 57 in `lib.zip`) | 247 constructors had it last | All 247 moved |
| View owns the page frame | 13 views had the frame in the body | Fixed. Shared layout widgets are now created by the view |
| `usecases/` holds only use cases | 15 other files | 0 |
| One use case per file | 1 file with several classes | 0 |
| File named after its widget | 2 | 1 (`main.dart`) |
| Every tab page is a `View` | Doctor home tab was a plain widget | `DoctorDashboardView` + body |

**Status by section** (the same rules apply to all):

| Section | View/ViewBody | Cubit folders | Data layer layout | Named injection | Exceptions |
|---|---|---|---|---|---|
| Patient (home, profile, prescriptions, medications, reminders, assistant) | Yes | Yes | Yes | Yes, except `NavigationBarCubit` | unused `ClaimPrescriptionCubit` |
| Doctor | Yes; shell like `HomeView` | Yes | Yes | Yes, except `DoctorTabCubit` | none other |
| Pharmacist | Yes; shell like `HomeView` | Yes | Yes | Yes, except `PharmacistTabCubit` | none other |
| Admin | Yes; shell like `HomeView` | Yes | Yes | Yes | none |
| Search, settings, authentication, shared | Yes | Yes | Yes | Yes | none |

**The 5 items the rule check still reports, all deliberate:**
1. The Admin, Doctor and Pharmacist home shells have no `…ViewBody`. They hold the shell and tab switch directly, like the patient `HomeView` and `lib.zip`'s `HomeView`.
2. The three tab cubits keep a positional optional start value, which goes straight to `Cubit`'s positional constructor. It is a value, not a dependency.
3. `PharmacistLoadView` sits in `widgets/`: it is a reusable state widget, like the shared `LoadStateView`, not a page.
4. `main.dart` holds `RoshitaApp`, as in `lib.zip`.
5. Nothing imports `ClaimPrescriptionCubit`. It was already unused in `abd9483`. I kept it.

**Dependency rule:** no `domain/` file imports Flutter, `data/` or `presentation/`; no `presentation/` file imports `data/`; no `data/` file imports `presentation/`; no feature calls `getIt`. Full compliance is **not** claimed for these two points: `core/errors/failures.dart` and `GetReferralUseCase` use the error-kind type from `core/utils/network`, and `core/functions/edit_prescription_item.dart` is wiring code that imports feature classes.

**Where the code still differs from `lib.zip`** (see section F).

### 2. Admin refactor confirmation

- `domain/`: every declaration is **unchanged** (11) or differs **only in constructor/argument style** (6). `data/`: all 3 are style-only.
- Quoted strings in Admin `data/` (65) and `domain/` (3) are the same as in `abd9483`.
- API path strings across **all** remote data sources: 48 before, 48 now, none added or removed.
- **59 Admin captures are identical to `abd9483`**, and their logged routes and API requests (method, path, query, body), including approve, reject and erase, are identical.
- `admin_test.dart`: 25 passed.
- Detail in section G.

### 3. UI comparison results

| Comparison | Images | Result |
|---|---|---|
| A. Final code vs the start of this audit | 502 (492 screen captures + 10 splash frames) | **All identical**; route and request log identical |
| B. Final code vs commit `abd9483`, for screens not meant to change | 282 (272 + 10 splash) | 270 identical; **12 differ**, all expected |

The 12 differences are patient Prescriptions, patient Medications, doctor My Patients and doctor Prescriptions, each in light, dark and tall. In every one, all differing pixels (1,879–1,884) are inside one 48×48 square at the top right (x 326–373): the search button. Request logs for comparison B are identical apart from the error flags those 12 expected failures set.

**A flaw I found in my own comparison test.** It called `takeException()` right after each screenshot, which swallowed a failed comparison, so the test reported "passed". The original-commit run exposed this: it "passed" even though four screens had to differ. Earlier "identical" results were still valid, because each mismatch also writes an error flag into the request log, and those logs were identical with zero flags. I fixed the test so a mismatch fails it, then reran both comparisons; the table shows the results after the fix.

### 4. Features verified

By automated tests and/or captures: sign in (success, wrong password, role routing), sign-up forms for three roles, password-reset request and check-email page, onboarding, splash, patient home, profile, profile setup (first step), prescriptions and safety, medications, reminders and alarm, assistant page, patient ID and QR, pharmacist access, doctor links, doctor review and alternatives, prescribing form, pharmacist lookup/access/profile/record/dispense/safety/reports/scanning, Admin queue, filters, approve, reject, erase, log out, settings pages, and role redirects.

Captures show states; they do not prove every interaction. Interactions are covered where a test performs them.

### 5. API integration status

| Check | Result |
|---|---|
| Live public checks (condition search, allergen search, unknown-account login, drug search refused without sign-in) | 4 passed on the final code |
| Deployed Swagger (checked in round 1, 2026-11-30) | listed 94 operations, including the pharmacist ones. Not rechecked in this audit |
| Signed-in endpoints | tested **only against the in-memory fake server** |
| API changes since `abd9483` | no new or removed path strings. Round 1 added the optional `search` query on approved patients, reads `products` from drug details, and calls existing drug endpoints from new screens |

### 6. Remaining mock or local behaviour (all preserved)

| Feature | Behaviour | Evidence |
|---|---|---|
| Notification inbox | two local samples | `sample_features_test.dart`: no request |
| Contact Us / Report an Issue | simulated; nothing is sent | new test: no request; success dialog captured |
| Delete Account | removes this device's reminders and signs out; **account stays on the server** | new test: no request; reminders cleared |
| Prescription photo reading | only the practice pictures are "read"; real photos are typed in | new test and `app_flow_test.dart`; capture of the sample result |
| Reminders, appearance and notification settings | stored on the device | `reminders_test.dart` |
| FAQs | bundled text | captures |
| Medications a patient says they take | kept on the device | unchanged code |

### 7. Failed and skipped tests

- **Final run: 217 passed, 0 failed, 4 skipped.** The 4 skipped are `live_api_test.dart`, which runs only with `ROSHITA_LIVE=1`. Run that way, all 4 passed.
- No previously passing test failed during this audit.
- Failures I caused while working, all fixed: my constructor tool's first run left compile errors (it skipped classes that had doc comments); my new `sample_features_test.dart` first called two methods with wrong arguments; one optional constructor argument was briefly made required.
- The 12 failures in comparison B are the expected visual differences above.

**Incident during this audit.** While restoring a snapshot after the tool bug, `rm -rf lib test` stopped on a folder my shell was sitting in, after it had already emptied `lib/` and `test/`. I restored both from the snapshot taken just before the tool ran and confirmed with `diff -r` that they matched it exactly (639 and 17 files) before continuing. Nothing outside those two folders was affected. All final checks ran after the restore.

### 8. Remaining issues and limitations

See section K.

### 9. Final build status

`flutter build apk --debug` **succeeded** on the final code (`build/app/outputs/flutter-apk/app-debug.apk`). Release, iOS and web builds were **not** run.

---

## Part 2 — Detailed change report

### A–D. Files modified, created, renamed, deleted, and per-file detail

All in [REFACTOR_REPORT_FILES.md](REFACTOR_REPORT_FILES.md). A and D are merged into one entry per file, to avoid listing each file twice. Each entry gives what it held before, its declarations now with a comparison result, what changed, why, the `lib.zip` rule, runtime effect, how it was checked, and whether this audit touched it. Rename and delete pairing follows git's similarity detection, so a split file can appear as "renamed" to one of its pieces and "created" for the others.

**Declaration comparison, whole project (`lib/` and `test/`):**

| Result | Declarations |
|---|---|
| Unchanged | 354 |
| Identifiers renamed only | 17 |
| Constructor/argument style only | 287 |
| Views split, and the bodies taken from them | 63 + 88 |
| Code changed | 43 |
| New | 76 |
| No longer exist | 3: `_LookupMethod`, `_PharmacistPatientsTabState` (both from the Find Patient and Patients redesign) and `ImageSourceTile` (upload redesign) |

The comparison matches by name after known renames. "Style only" ignores punctuation, `required`, `this`, `const`, argument labels and `super.key`; it is evidence, not a proof of equal behaviour. For split views I also compared the text strings and translation keys of view plus body with the original: **57 of 64 match exactly**; the 7 that differ are redesigned pharmacist screens.

### E. Architecture changes

**Layers (all rounds).** The project already had data, domain and presentation layers; they were reorganised, not rewritten.
- Route-file logic became `GetReminderUseCase`, `CompareDrugsUseCase` and `GetReferralUseCase`.
- Views and widgets no longer call `getIt`.
- New `features/search/` (domain + presentation; it reuses other features' repository interfaces, so it has no data layer).

**Layout now:**
```
lib/main.dart                      RoshitaApp
lib/core/errors | functions | utils | widgets
lib/core/manager/<name>/           shared cubits
lib/core/utils/routes.dart, role_routes/, theme/, network/, storage/
features/<f>/domain/entities | repos[/<name>] | usecases | helpers
features/<f>/data/datasource/local|remote, models, repos[/<name>]
features/<f>/presentation/manager/<name>/<name>_cubit.dart (+ _state.dart part)
features/<f>/presentation/views/<x>_view.dart, helpers/, widgets/<x>_view_body.dart
```

**This audit:**
- *Frames:* four sign-in views now create `AuthLayout`; the two Admin record views create `AdminRecordPage` and pass the record to the body; medication and prescription details views own `NavyTheme` and `AppScaffold`; profile setup and alarm views own `PopScope` and the scaffold; the three role shells moved back into their views (three pass-through bodies deleted).
- *Domain:* failures and their error enums are together in `entities/`; rules and search helpers, recent-activity merging and the in-memory patient list moved to `domain/helpers/`; `validateAccount` has its own helper; `RoleSearch` is `RoleSearchUseCase`; `RegisterProfessionalUseCase` has a matching file name; `ProfileFailure` left its use case file.
- *Constructors:* named injection with fields named after the dependency (for example `_repo` → `pharmacistRepo`). Three vague names were improved by hand: `requestLink`, `readTexts`, `readOwner`. These fields are now public, as in `lib.zip`, which exposes them more than the previous private fields did.

**Widgets and Cubits (earlier rounds).** Multi-widget files were split to one widget per file (a private painter stays with its widget); grouped cubit and use case files were split; cubits have their own folders with `part` state files. Repository interfaces stay in `domain/`; features with several repositories have one folder each.

### F. Coding style by area, and what still differs

| Area | What was done |
|---|---|
| Patient | Views split into View/ViewBody; named injection; cubit folders; data sources renamed `XLocal`/`XRemote`; domain tidied |
| Doctor | Same, plus `DoctorDashboardView`, `DoctorPatientsView`, shell in the view |
| Pharmacist | Same, plus redesign widgets and `views/helpers` for scan parsing |
| Admin | Same, plus the record pages in `lib.zip`'s view-reads, body-shows form |
| Shared | `lib/app/` removed; routes, theme, network and storage under `core/utils`; helpers one per file |

**Remaining differences from `lib.zip`.** These are *not* "exact" matches:
1. **State classes.** `lib.zip` uses `XInitial/XLoading/XSuccess/XFailure` families. Several cubits here keep a single state class with a status value (chat, scan, onboarding, profile setup, search, drug search), and many share `SubmissionState`. Changing this would rewrite state logic.
2. **JSON models.** `lib.zip` parses JSON in `data/models/`. Here only authentication and prescriptions have model classes; other remote data sources map JSON to entities inline. Moving that parsing is a data-layer change I did not make, to keep Admin and other API handling untouched.
3. **Error handling.** `lib.zip` data sources can return `Either`; here they throw and repositories wrap them in `guard()`.
4. **Dependency registration** uses repository interfaces, not concrete `…Impl` types.
5. **Domain layer and use cases** exist here (Clean Architecture); `lib.zip` has none. Use cases follow the same injection style.
6. **Behaviour patterns not copied:** app-wide providers in `main`, loading from `initState`, hard-coded English text.
7. **Files:** routes are `routes.dart` plus one file per role; shared cubits stay in `core/manager`; the theme and network folders sit inside `core/utils`.
8. Wording helpers in `views/helpers` are extension files with several methods each.

### G. Admin changes — separate breakdown

Explicit confirmation, with the evidence for each:

| Statement | Basis |
|---|---|
| Admin UI/UX not changed | 59 captures identical to `abd9483` (light, tall, dark, Arabic and action states: queue, filters, loading, error, approve, reject, refusal, erase confirm and result, log out) |
| Business logic not changed | domain declarations unchanged or style-only; `admin_test.dart` rule tests pass |
| API integrations and endpoints not changed | same path strings and data-source strings; identical request log |
| Models and data behaviour preserved | entities unchanged apart from style; data source and repositories style-only |
| Navigation and flows preserved | identical route log; navigation tests pass |
| No features added or removed | no Admin declaration disappeared except two private helpers that were renamed (`_refused`, `_number`) |

Limits: the Admin captures use sample data, and no live administrator account was used.

Structural changes: use cases split one per file; data sources renamed; one folder per repository; tab pages renamed to `…View` and split; record pages restructured (this audit); shell kept in `AdminHomeView`; the pass-through `AdminHomeViewBody` removed; named constructors; helpers moved to `views/helpers`; `admin_page.dart` split into `AdminHeader` and `AdminRecordPage`; `person_card.dart` split into three widgets.

| File (final path, or old path if deleted) | Change | Declaration results |
|---|---|---|
| `lib/core/utils/role_routes/admin_routes.dart` | renamed from `admin_routes.dart` | 1 constructor/argument style only |
| `lib/features/admin/data/datasource/remote/admin_remote.dart` | renamed from `admin_remote_data_source.dart` | 1 constructor/argument style only |
| `lib/features/admin/data/repos/erasure_repo/erasure_repo_impl.dart` | renamed from `erasure_repo_impl.dart` | 1 constructor/argument style only |
| `lib/features/admin/data/repos/licence_review_repo/licence_review_repo_impl.dart` | renamed from `licence_review_repo_impl.dart` | 1 constructor/argument style only |
| `lib/features/admin/domain/repos/erasure_repo/erasure_repo.dart` | renamed from `erasure_repo.dart` | 1 unchanged |
| `lib/features/admin/domain/repos/licence_review_repo/licence_review_repo.dart` | renamed from `licence_review_repo.dart` | 1 unchanged |
| `lib/features/admin/domain/usecases/erase_walk_in_use_case.dart` | created | 1 constructor/argument style only |
| `lib/features/admin/domain/usecases/erasure_use_cases.dart` | deleted (split) | moved to `erase_walk_in_use_case.dart`, `get_erasure_requests_use_case.dart`, `get_erasure_request_use_case.dart` |
| `lib/features/admin/domain/usecases/get_applicant_use_case.dart` | created | 1 constructor/argument style only |
| `lib/features/admin/domain/usecases/get_applicants_use_case.dart` | created | 1 unchanged; 1 constructor/argument style only |
| `lib/features/admin/domain/usecases/get_erasure_request_use_case.dart` | created | 1 constructor/argument style only |
| `lib/features/admin/domain/usecases/get_erasure_requests_use_case.dart` | created | 1 unchanged; 1 constructor/argument style only |
| `lib/features/admin/domain/usecases/licence_review_use_cases.dart` | deleted (split) | moved to `get_applicants_use_case.dart`, `get_applicant_use_case.dart`, `review_applicant_use_case.dart` |
| `lib/features/admin/domain/usecases/review_applicant_use_case.dart` | created | 1 constructor/argument style only |
| `lib/features/admin/presentation/manager/admin_tab/admin_tab_cubit.dart` | renamed from `admin_tab_cubit.dart` | 1 unchanged |
| `lib/features/admin/presentation/manager/admin_tab/admin_tab_state.dart` | created | 1 unchanged |
| `lib/features/admin/presentation/views/admin_home_view.dart` | modified | 1 identifiers renamed only |
| `lib/features/admin/presentation/views/admin_profile_view.dart` | created | 1 split into View + ViewBody |
| `lib/features/admin/presentation/views/applicant_review_view.dart` | modified | 1 code changed |
| `lib/features/admin/presentation/views/erasure_detail_view.dart` | created | 1 code changed |
| `lib/features/admin/presentation/views/erasure_view.dart` | created | 1 split into View + ViewBody |
| `lib/features/admin/presentation/views/helpers/admin_labels.dart` | renamed from `admin_labels.dart` | 2 unchanged |
| `lib/features/admin/presentation/views/helpers/erasure_number.dart` | created | 1 unchanged |
| `lib/features/admin/presentation/views/verification_queue_view.dart` | created | 1 split into View + ViewBody |
| `lib/features/admin/presentation/views/widgets/admin_header.dart` | created | 1 constructor/argument style only |
| `lib/features/admin/presentation/views/widgets/admin_profile_view_body.dart` | renamed from `admin_profile_tab.dart` | 1 body taken out of its view |
| `lib/features/admin/presentation/views/widgets/admin_record_page.dart` | renamed from `admin_page.dart` | 1 constructor/argument style only |
| `lib/features/admin/presentation/views/widgets/admin_theme.dart` | modified | 1 constructor/argument style only |
| `lib/features/admin/presentation/views/widgets/applicant_review_view_body.dart` | created | 1 code changed; 1 identifiers renamed only |
| `lib/features/admin/presentation/views/widgets/empty_list_note.dart` | modified | 1 constructor/argument style only |
| `lib/features/admin/presentation/views/widgets/erasure_detail_view_body.dart` | renamed from `erasure_views.dart` | 1 unchanged; 1 code changed; 1 constructor/argument style only |
| `lib/features/admin/presentation/views/widgets/erasure_view_body.dart` | created | 1 body taken out of its view |
| `lib/features/admin/presentation/views/widgets/licence_card_preview.dart` | modified | 1 constructor/argument style only |
| `lib/features/admin/presentation/views/widgets/licence_check_rows.dart` | modified | 1 constructor/argument style only |
| `lib/features/admin/presentation/views/widgets/name_and_role.dart` | created | 1 constructor/argument style only |
| `lib/features/admin/presentation/views/widgets/person_card.dart` | modified | 1 constructor/argument style only |
| `lib/features/admin/presentation/views/widgets/person_header_card.dart` | created | 1 constructor/argument style only |
| `lib/features/admin/presentation/views/widgets/review_stats.dart` | modified | 1 unchanged; 1 constructor/argument style only |
| `lib/features/admin/presentation/views/widgets/verification_queue_view_body.dart` | renamed from `verification_queue_tab.dart` | 2 body taken out of its view; 2 unchanged |
| `test/admin_test.dart` | modified | 13 unchanged |


### H. Preserved functionality

Verified as listed in Part 1 items 4–6. **Intentionally changed in round 1** (pharmacist redesign), so not "preserved as it was":
- Reports moved from a fifth tab to **Recent Activities → See All**.
- The patient name filter on the Patients tab moved into pharmacist search.
- The code/QR switch on Find Patient became one field plus a scan button.
- Greeting by time of day and the app logo were replaced by the new header.
- Find Patient shows the result inline instead of opening the access page immediately; the page is still one tap away.

**Could not be fully verified:** real camera and QR scanning, real photo picking, scheduled notifications and full-screen alarms on a phone, email links, the live assistant, and every signed-in endpoint on the live server.

### I. Testing results

**Commands run on the final code:**
```
dart format --output=none --set-exit-if-changed lib test     # 651 files, 0 changed
flutter analyze                                              # No issues found
flutter test                                                 # 217 passed, 4 skipped, 0 failed
ROSHITA_LIVE=1 flutter test test/live_api_test.dart          # 4 passed
flutter build apk --debug                                    # succeeded
```
Temporary comparison tests, removed afterwards:
```
SHOT_DIR=<baseline> flutter test test/zz_parity_test.dart --update-goldens   # at audit start
SHOT_DIR=<baseline> flutter test test/zz_parity_test.dart                    # after changes
flutter test test/zz_orig_test.dart                                          # on a copy of abd9483, then on the final code
```
The rule check and constructor tools are Dart `analyzer` scripts kept outside the project; `pubspec.yaml` was not changed by them.

| Test file | Passed |
|---|---|
| `app_flow_test.dart` | 49 |
| `admin_test.dart` | 25 |
| `search_test.dart` | 24 |
| `api_and_auth_test.dart` | 23 |
| `clinical_test.dart` | 20 |
| `pharmacist_test.dart` | 20 |
| `reminders_test.dart` | 20 |
| `doctor_reviews_test.dart` | 19 |
| `pharmacist_access_test.dart` | 13 |
| `sample_features_test.dart` | 4 |
| `live_api_test.dart` | 4 skipped by default |

At `abd9483` the suite had 179 passing tests and 4 skipped.

**Existing tests whose expectations changed (round 1):** `pharmacist_test.dart` now follows the inline Find Patient flow, presses "Create Clinical Report" instead of "Report to Doctor", and expects the "not on the server" message twice on the home instead of once. `pharmacist_access_test.dart` presses the new search button. In rounds 2–3, tests changed only for new file paths, class names and constructor style.

**Search view results:**

| Check | Patient | Doctor | Pharmacist |
|---|---|---|---|
| Results, and opening one | Pass | Pass | Results pass; ID-lookup shortcut pass |
| Loading | Pass (new) | Pass (new) | Pass (new) |
| Empty list | Pass (new) | Pass (new) | Pass (new) |
| Server error and retry | Pass | Pass (new) | Pass (new) |
| API use | `prescriptions/my`; drug search | `my-patients`; `created-by-me` | approved patients with `search`; `created-by-me`; drug search |

Also passing: one-letter drug queries are not sent; a failed list is not cached as empty; a slow older answer never replaces a newer one (new); a patient cannot open the pharmacist search. Loading, empty and error tests use each role's **first** list; the other filters share the same widgets but were not each failed on purpose. Tapping each result type is not individually tested.

No confirmed search defect needed a code change.

### J. Visual verification

**Method.** A temporary widget test opens each screen with a fake server and fixed data, performs actions, and compares pixels exactly. Looks: light 390×844; tall 390×1900; dark 390×844 for action states; Arabic light 390×844 and dark Arabic 320×700 for states without actions (actions press English labels). Splash: 10 frames. Each baseline was first compared with itself to confirm it repeats.

**Limits.** Tests render text with Roboto, not the app's Poppins (font downloads are off), so this shows *no change*, not how it looks on a device. Photos not bundled with the app do not render. Page transitions, keyboard behaviour and animations other than splash frames are not compared. Large system text is covered by the existing layout tests, not by these pictures. Redesigned pharmacist and new search screens have no original to compare with; their match to your design images is approximate (the images were small).

**Screens and states captured:**

| Group | Captured states (`*` = also compared with the original commit) |
|---|---|
| Admin (18) | `applicant`\*, `applicant_approve`\*, `applicant_checked`\*, `applicant_missing`\*, `applicant_refused`\*, `applicant_reject_empty`\*, `applicant_rejected`\*, `erase_confirm`\*, `erased`\*, `erasure`\*, `erasure_missing`\*, `erasure_tab`\*, `filter_pharmacists`\*, `home`\*, `home_error`\*, `home_loading`\*, `logout`\*, `profile`\* |
| Patient (28) | `alarm`\*, `chat`\*, `delete_dialog`\*, `doctors`\*, `drug`, `home`\*, `id`\*, `logout_dialog`\*, `medical_profile`\*, `medication`\*, `medications`\*, `new_reminder`\*, `notifications`\*, `pharmacists`\*, `prescriptions`\*, `profile`\*, `reminder`\*, `reminders`\*, `rx`\*, `safety`\*, `search`, `search_drug_wait`, `search_drugs`, `search_empty`, `search_error`, `search_loading`, `search_meds`, `search_none` |
| Pharmacist (48) | `access_Authorized`, `access_None`, `access_Pending`, `access_Revoked`, `access_requests`, `alert`, `alt_search`, `alt_search_picked`, `alternatives`, `alternatives_loaded`, `compare`, `dispense`, `dispensed`, `guide`, `home`, `item_alternatives`, `item_form`, `lookup`, `lookup_found`, `lookup_missing`, `lookup_sent`, `open`, `patient`, `patient_medications`, `patient_prescriptions`, `patients`, `prescriptions`, `profile`, `record`, `report`, `report_sent`, `reports`, `rx`, `rx_cancel`, `safety`, `scan_code`, `scan_patient`, `scan_rx`, `scan_rx_picked`, `scan_rx_unreadable`, `search`, `search_empty`, `search_error`, `search_loading`, `search_reports`, `search_rx`, `send_report`, `send_report_errors` |
| Doctor (18) | `home`\*, `item_alternatives`\*, `link`\*, `patient`\*, `patients`\*, `prescribe`\*, `prescriptions`\*, `profile`\*, `propose`\*, `review`\*, `reviews`\*, `rx`\*, `safety`\*, `search`, `search_empty`, `search_error`, `search_loading`, `search_rx` |
| Settings and support (8) | `about`\*, `account`\*, `appearance`\*, `contact`\*, `faqs`\*, `help`\*, `notification_settings`\*, `report`\* |
| Sample features, dialogs, sign-in flows (10) | `contact_errors`\*, `contact_sent`\*, `delete_done`\*, `faq_open`\*, `login_flow`, `login_wrong`\*, `logout_done`\*, `report_errors`\*, `report_menu`\*, `scan_sample` |
| Entry, sign-up, onboarding, splash (12) | `check_email`\*, `forgot`\*, `login`\*, `login_errors`\*, `onboarding_1`\*, `onboarding_2`\*, `onboarding_3`\*, `profile_setup`\*, `signup`\*, `signup_doctor`\*, `signup_pharmacist`\*, `splash frames`\* |


**Result:** the final UI matches the start of this audit in every capture. It matches `abd9483` in every compared capture except the four search buttons.

### K. Remaining issues and limitations

**Search**
1. Local filters see only what the app loads: up to 1,000 prescriptions (10 pages of 100); up to 500 approved patients, reports or one patient's prescriptions (5 pages of 100). The first two caps are covered by new tests.
2. Drug search returns only the first 20 matches; there is no "load more".
3. Local filtering is a case-insensitive substring match. Arabic letter variants and accents are not normalised.
4. Patient "Medications" lists medications from prescriptions only, not the ones the patient added to their profile.
5. Lists are read once per search screen. Patient results refresh by pull or retry; doctor and pharmacist screens also refresh after some pages close.
6. A spinner shows for the 350 ms typing pause, even for local filtering.
7. Edge case found by reading the code, not reproduced: if you refresh while a first load is still running and the older answer arrives last, the cached list can keep the older data until the next refresh. The shown results still come from the newest search. I did not change it, since I could not tie it to a user-visible fault.

**Code**
8. `ClaimPrescriptionCubit` is unused (already so in `abd9483`). Its use case and repository method remain registered; your API reference lists the claim endpoints as removed.
9. The style differences in section F.
10. The `roshita-conventions` skill still describes the old paths and pharmacist design. I did not edit it without your approval.
11. This report and its appendix are new untracked files in `reports/`. **Exclude that folder from the commit** unless you want it in the repository.

**Needs manual testing before release**
- Each role with a real account on a physical Android phone.
- Camera, QR scan, gallery, notifications and the full-screen alarm.
- Admin approve, reject and erase against test records only (erasing cannot be undone).
- Arabic and dark mode on a device with the real font.
- A release build; iOS and web if you ship them.
