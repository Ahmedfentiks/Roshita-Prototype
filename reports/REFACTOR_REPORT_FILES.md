# Appendix — every changed file (compared with commit abd9483)

633 files: 211 modified, 285 created, 107 renamed, 30 deleted.
Entries are generated from `git` and from a syntax-tree comparison of declarations, plus written notes for new or changed logic.
"Unchanged / renamed / style only" are results of that comparison. "Code changed" counts changed source lines after renames.

## A + D. Modified files

### admin

#### `lib/features/admin/presentation/views/admin_home_view.dart` — +10/−9
- **Before:** `AdminHomeView`
- **Now:** identifiers renamed only: `AdminHomeView`
- **Changed:** The shell (refresh on return, admin theme, tab bar, tab switch) is back in the view, and the pass-through `AdminHomeViewBody` was removed. Import lines updated.
- **Why:** The patient `HomeView` and `lib.zip`'s `HomeView` hold the shell and tab switch directly.
- **lib.zip rule:** consistency of imports and call sites
- **Runtime effect:** None intended.
- **Checked by:** `flutter analyze` clean; full test suite incl. `admin_test.dart`; the 59 Admin captures are identical to the original commit.
- **Touched in this final audit:** no

#### `lib/features/admin/presentation/views/applicant_review_view.dart` — +6/−209
- **Before:** `ApplicantReviewView`, `_Review`, `_ReviewState`
- **Now:** code changed: `ApplicantReviewView` (+3/−2 lines)
- **Changed:** The view now builds `AdminRecordPage<LicenceApplicant>` itself (title and builder) and passes the loaded applicant to `ApplicantReviewViewBody`. The pass-through body that only built the page frame is gone. `super.key` moved to the front of the parameter list. Import lines updated.
- **Why:** `lib.zip` views handle the load states and hand the data to the body (`TopLeaguesView` → `TopLeaguesViewBody`). All 57 such constructors in `lib.zip` list it first.
- **lib.zip rule:** `super.key` first
- **Runtime effect:** None intended.
- **Checked by:** `flutter analyze` clean; full test suite incl. `admin_test.dart`; the 59 Admin captures are identical to the original commit.
- **Touched in this final audit:** no

#### `lib/features/admin/presentation/views/widgets/admin_theme.dart` — +2/−2
- **Before:** `AdminTheme`
- **Now:** constructor/argument style only: `AdminTheme`
- **Changed:** `super.key` moved to the front of the parameter list. Import lines updated.
- **Why:** All 57 such constructors in `lib.zip` list it first.
- **lib.zip rule:** `super.key` first
- **Runtime effect:** None: declarations are unchanged apart from names or argument style.
- **Checked by:** `flutter analyze` clean; full test suite incl. `admin_test.dart`; the 59 Admin captures are identical to the original commit.
- **Touched in this final audit:** no

#### `lib/features/admin/presentation/views/widgets/empty_list_note.dart` — +2/−2
- **Before:** `EmptyListNote`
- **Now:** constructor/argument style only: `EmptyListNote`
- **Changed:** Constructor takes named arguments, and its callers match: `EmptyListNote`. Import lines updated.
- **Why:** `lib.zip` injects by named argument with descriptive field names.
- **lib.zip rule:** named injection
- **Runtime effect:** None: declarations are unchanged apart from names or argument style.
- **Checked by:** `flutter analyze` clean; full test suite incl. `admin_test.dart`; the 59 Admin captures are identical to the original commit.
- **Touched in this final audit:** no

#### `lib/features/admin/presentation/views/widgets/licence_card_preview.dart` — +2/−2
- **Before:** `LicenceCardPreview`
- **Now:** constructor/argument style only: `LicenceCardPreview`
- **Changed:** `super.key` moved to the front of the parameter list. Import lines updated.
- **Why:** All 57 such constructors in `lib.zip` list it first.
- **lib.zip rule:** `super.key` first
- **Runtime effect:** None: declarations are unchanged apart from names or argument style.
- **Checked by:** `flutter analyze` clean; full test suite incl. `admin_test.dart`; the 59 Admin captures are identical to the original commit.
- **Touched in this final audit:** no

#### `lib/features/admin/presentation/views/widgets/licence_check_rows.dart` — +3/−3
- **Before:** `LicenceCheckRows`
- **Now:** constructor/argument style only: `LicenceCheckRows`
- **Changed:** `super.key` moved to the front of the parameter list. Import lines updated.
- **Why:** All 57 such constructors in `lib.zip` list it first.
- **lib.zip rule:** `super.key` first
- **Runtime effect:** None: declarations are unchanged apart from names or argument style.
- **Checked by:** `flutter analyze` clean; full test suite incl. `admin_test.dart`; the 59 Admin captures are identical to the original commit.
- **Touched in this final audit:** no

#### `lib/features/admin/presentation/views/widgets/person_card.dart` — +5/−72
- **Before:** `PersonCard`, `PersonHeaderCard`, `_NameAndRole`
- **Now:** constructor/argument style only: `PersonCard`
- **Changed:** Import lines updated.
- **Why:** Follows the files it depends on to their new places and constructor style.
- **lib.zip rule:** consistency of imports and call sites
- **Runtime effect:** None: declarations are unchanged apart from names or argument style.
- **Checked by:** `flutter analyze` clean; full test suite incl. `admin_test.dart`; the 59 Admin captures are identical to the original commit.
- **Touched in this final audit:** no

#### `lib/features/admin/presentation/views/widgets/review_stats.dart` — +3/−3
- **Before:** `ReviewStat`, `ReviewStats`
- **Now:** unchanged: `ReviewStat`; constructor/argument style only: `ReviewStats`
- **Changed:** `super.key` moved to the front of the parameter list. Import lines updated.
- **Why:** All 57 such constructors in `lib.zip` list it first.
- **lib.zip rule:** `super.key` first
- **Runtime effect:** None: declarations are unchanged apart from names or argument style.
- **Checked by:** `flutter analyze` clean; full test suite incl. `admin_test.dart`; the 59 Admin captures are identical to the original commit.
- **Touched in this final audit:** no

### ai_assistant

#### `lib/features/ai_assistant/data/repos/assistant_repo_impl.dart` — +5/−5
- **Before:** `AssistantRepoImpl`
- **Now:** constructor/argument style only: `AssistantRepoImpl`
- **Changed:** Constructor takes named arguments, and its callers match: `AssistantRepoImpl` (fields `_remote`→`assistantRemote`). Import lines updated.
- **Why:** `lib.zip` injects by named argument with descriptive field names.
- **lib.zip rule:** named injection
- **Runtime effect:** None: declarations are unchanged apart from names or argument style.
- **Checked by:** `flutter analyze` clean; full test suite; the logged API requests are identical in both screen comparisons.
- **Touched in this final audit:** no

#### `lib/features/ai_assistant/presentation/views/chat_view.dart` — +3/−130
- **Before:** `ChatView`
- **Now:** split into View + ViewBody: `ChatView`
- **Changed:** Separated into a thin view and its body. `super.key` moved to the front of the parameter list. Import lines updated.
- **Why:** `lib.zip` gives every screen `XView` plus `widgets/x_view_body.dart`. All 57 such constructors in `lib.zip` list it first.
- **lib.zip rule:** View/ViewBody, `super.key` first
- **Runtime effect:** None intended: structural move. Split views keep the same text strings and translation keys as the original.
- **Checked by:** `flutter analyze` clean; full test suite; captures of screens outside the pharmacist area match the original commit (only the four search-button screens differ). Not every widget state is captured.
- **Touched in this final audit:** no

#### `lib/features/ai_assistant/presentation/views/widgets/chat_empty_state.dart` — +1/−1
- **Before:** `ChatEmptyState`
- **Now:** unchanged: `ChatEmptyState`
- **Changed:** Import lines updated.
- **Why:** Follows the files it depends on to their new places and constructor style.
- **lib.zip rule:** consistency of imports and call sites
- **Runtime effect:** None: declarations are unchanged apart from names or argument style.
- **Checked by:** `flutter analyze` clean; full test suite; captures of screens outside the pharmacist area match the original commit (only the four search-button screens differ). Not every widget state is captured.
- **Touched in this final audit:** no

#### `lib/features/ai_assistant/presentation/views/widgets/chat_input_bar.dart` — +2/−2
- **Before:** `ChatInputBar`, `_ChatInputBarState`
- **Now:** constructor/argument style only: `ChatInputBar`; unchanged: `_ChatInputBarState`
- **Changed:** Import lines updated.
- **Why:** Follows the files it depends on to their new places and constructor style.
- **lib.zip rule:** consistency of imports and call sites
- **Runtime effect:** None: declarations are unchanged apart from names or argument style.
- **Checked by:** `flutter analyze` clean; full test suite; captures of screens outside the pharmacist area match the original commit (only the four search-button screens differ). Not every widget state is captured.
- **Touched in this final audit:** no

#### `lib/features/ai_assistant/presentation/views/widgets/chat_menu_button.dart` — +3/−4
- **Before:** `_ChatAction`, `ChatMenuButton`
- **Now:** unchanged: `_ChatAction`; constructor/argument style only: `ChatMenuButton`
- **Changed:** `super.key` moved to the front of the parameter list. Import lines updated.
- **Why:** All 57 such constructors in `lib.zip` list it first.
- **lib.zip rule:** `super.key` first
- **Runtime effect:** None: declarations are unchanged apart from names or argument style.
- **Checked by:** `flutter analyze` clean; full test suite; captures of screens outside the pharmacist area match the original commit (only the four search-button screens differ). Not every widget state is captured.
- **Touched in this final audit:** no

#### `lib/features/ai_assistant/presentation/views/widgets/chat_message_list.dart` — +5/−41
- **Before:** `ChatMessageList`, `_AssistantHeader`
- **Now:** constructor/argument style only: `ChatMessageList`
- **Changed:** `super.key` moved to the front of the parameter list. Import lines updated.
- **Why:** All 57 such constructors in `lib.zip` list it first.
- **lib.zip rule:** `super.key` first
- **Runtime effect:** None: declarations are unchanged apart from names or argument style.
- **Checked by:** `flutter analyze` clean; full test suite; captures of screens outside the pharmacist area match the original commit (only the four search-button screens differ). Not every widget state is captured.
- **Touched in this final audit:** no

#### `lib/features/ai_assistant/presentation/views/widgets/message_bubble.dart` — +3/−3
- **Before:** `MessageBubble`
- **Now:** constructor/argument style only: `MessageBubble`
- **Changed:** `super.key` moved to the front of the parameter list. Import lines updated.
- **Why:** All 57 such constructors in `lib.zip` list it first.
- **lib.zip rule:** `super.key` first
- **Runtime effect:** None: declarations are unchanged apart from names or argument style.
- **Checked by:** `flutter analyze` clean; full test suite; captures of screens outside the pharmacist area match the original commit (only the four search-button screens differ). Not every widget state is captured.
- **Touched in this final audit:** no

### alternative_medications

#### `lib/features/alternative_medications/data/repos/alternatives_repo_impl.dart` — +14/−10
- **Before:** `AlternativesRepoImpl`
- **Now:** constructor/argument style only: `AlternativesRepoImpl`
- **Changed:** Constructor takes named arguments, and its callers match: `AlternativesRepoImpl` (fields `_remote`→`alternativesRemote`). Import lines updated.
- **Why:** `lib.zip` injects by named argument with descriptive field names.
- **lib.zip rule:** named injection
- **Runtime effect:** None: declarations are unchanged apart from names or argument style.
- **Checked by:** `flutter analyze` clean; full test suite; the logged API requests are identical in both screen comparisons.
- **Touched in this final audit:** no

#### `lib/features/alternative_medications/presentation/views/item_alternatives_view.dart` — +10/−243
- **Before:** `ItemAlternativesView`, `_SuggestionCard`, `showDecisionNotesDialog`, `_NotesDialog`, `_NotesDialogState`
- **Now:** split into View + ViewBody: `ItemAlternativesView`
- **Changed:** Separated into a thin view and its body. Import lines updated.
- **Why:** `lib.zip` gives every screen `XView` plus `widgets/x_view_body.dart`.
- **lib.zip rule:** View/ViewBody
- **Runtime effect:** None intended: structural move. Split views keep the same text strings and translation keys as the original.
- **Checked by:** `flutter analyze` clean; full test suite; captures of screens outside the pharmacist area match the original commit (only the four search-button screens differ). Not every widget state is captured.
- **Touched in this final audit:** no

#### `lib/features/alternative_medications/presentation/views/propose_alternative_view.dart` — +9/−228
- **Before:** `ProposeAlternativeView`, `_ProposeAlternativeViewState`, `_Candidates`
- **Now:** split into View + ViewBody: `ProposeAlternativeView`
- **Changed:** Separated into a thin view and its body. Import lines updated.
- **Why:** `lib.zip` gives every screen `XView` plus `widgets/x_view_body.dart`.
- **lib.zip rule:** View/ViewBody
- **Runtime effect:** None intended: structural move. Split views keep the same text strings and translation keys as the original.
- **Checked by:** `flutter analyze` clean; full test suite; captures of screens outside the pharmacist area match the original commit (only the four search-button screens differ). Not every widget state is captured.
- **Touched in this final audit:** no

### authentication

#### `lib/features/authentication/data/repos/auth_repo_impl.dart` — +5/−5
- **Before:** `AuthRepoImpl`
- **Now:** identifiers renamed only: `AuthRepoImpl`
- **Changed:** Import lines updated.
- **Why:** Follows the files it depends on to their new places and constructor style.
- **lib.zip rule:** consistency of imports and call sites
- **Runtime effect:** None: declarations are unchanged apart from names or argument style.
- **Checked by:** `flutter analyze` clean; full test suite; the logged API requests are identical in both screen comparisons.
- **Touched in this final audit:** no

#### `lib/features/authentication/domain/usecases/delete_account_use_case.dart` — +10/−7
- **Before:** `DeleteAccountUseCase`
- **Now:** constructor/argument style only: `DeleteAccountUseCase`
- **Changed:** Constructor takes named arguments, and its callers match: `DeleteAccountUseCase` (fields `_auth`→`authRepo`, `_reminders`→`remindersRepo`). Import lines updated.
- **Why:** `lib.zip` injects by named argument with descriptive field names.
- **lib.zip rule:** named injection
- **Runtime effect:** None: declarations are unchanged apart from names or argument style.
- **Checked by:** `flutter analyze` clean; full test suite; the logged API requests are identical in both screen comparisons.
- **Touched in this final audit:** no

#### `lib/features/authentication/domain/usecases/login_use_case.dart` — +3/−3
- **Before:** `LoginUseCase`
- **Now:** constructor/argument style only: `LoginUseCase`
- **Changed:** Constructor takes named arguments, and its callers match: `LoginUseCase` (fields `_repo`→`authRepo`).
- **Why:** `lib.zip` injects by named argument with descriptive field names.
- **lib.zip rule:** named injection
- **Runtime effect:** None: declarations are unchanged apart from names or argument style.
- **Checked by:** `flutter analyze` clean; full test suite; the logged API requests are identical in both screen comparisons.
- **Touched in this final audit:** no

#### `lib/features/authentication/domain/usecases/register_use_case.dart` — +4/−19
- **Before:** `RegisterUseCase`, `validateAccount`
- **Now:** constructor/argument style only: `RegisterUseCase`
- **Changed:** Constructor takes named arguments, and its callers match: `RegisterUseCase` (fields `_repo`→`authRepo`). Import lines updated.
- **Why:** `lib.zip` injects by named argument with descriptive field names.
- **lib.zip rule:** named injection
- **Runtime effect:** None: declarations are unchanged apart from names or argument style.
- **Checked by:** `flutter analyze` clean; full test suite; the logged API requests are identical in both screen comparisons.
- **Touched in this final audit:** no

#### `lib/features/authentication/domain/usecases/update_account_use_case.dart` — +6/−6
- **Before:** `UpdateAccountUseCase`
- **Now:** constructor/argument style only: `UpdateAccountUseCase`
- **Changed:** Constructor takes named arguments, and its callers match: `UpdateAccountUseCase` (fields `_repo`→`authRepo`).
- **Why:** `lib.zip` injects by named argument with descriptive field names.
- **lib.zip rule:** named injection
- **Runtime effect:** None: declarations are unchanged apart from names or argument style.
- **Checked by:** `flutter analyze` clean; full test suite; the logged API requests are identical in both screen comparisons.
- **Touched in this final audit:** no

#### `lib/features/authentication/presentation/views/check_email_view.dart` — +10/−33
- **Before:** `EmailLinkPurpose`, `CheckEmailView`
- **Now:** unchanged: `EmailLinkPurpose`; split into View + ViewBody: `CheckEmailView`
- **Changed:** The view owns `AuthLayout`; the body returns a stretched `Column`. Separated into a thin view and its body. Import lines updated.
- **Why:** Page frame in the view. `lib.zip` gives every screen `XView` plus `widgets/x_view_body.dart`.
- **lib.zip rule:** View/ViewBody
- **Runtime effect:** None intended.
- **Checked by:** `flutter analyze` clean; full test suite; captures of screens outside the pharmacist area match the original commit (only the four search-button screens differ). Not every widget state is captured.
- **Touched in this final audit:** no

#### `lib/features/authentication/presentation/views/forgot_password_view.dart` — +3/−87
- **Before:** `ForgotPasswordView`, `_ForgotPasswordViewState`
- **Now:** split into View + ViewBody: `ForgotPasswordView`
- **Changed:** The view owns `AuthLayout`; the body returns a stretched `Column`. Separated into a thin view and its body. Import lines updated.
- **Why:** Page frame in the view. `lib.zip` gives every screen `XView` plus `widgets/x_view_body.dart`.
- **lib.zip rule:** View/ViewBody
- **Runtime effect:** None intended.
- **Checked by:** `flutter analyze` clean; full test suite; captures of screens outside the pharmacist area match the original commit (only the four search-button screens differ). Not every widget state is captured.
- **Touched in this final audit:** no

#### `lib/features/authentication/presentation/views/login_view.dart` — +7/−141
- **Before:** `LoginView`, `_LoginViewState`
- **Now:** split into View + ViewBody: `LoginView`
- **Changed:** The view now owns `AuthLayout` (with `showBack: context.canPop()`); the body returns a stretched `Column` of the former layout children. Separated into a thin view and its body. `super.key` moved to the front of the parameter list. Import lines updated.
- **Why:** `lib.zip` views own the page frame. `lib.zip` gives every screen `XView` plus `widgets/x_view_body.dart`. All 57 such constructors in `lib.zip` list it first.
- **lib.zip rule:** View/ViewBody, `super.key` first
- **Runtime effect:** None intended. `canPop` is now read when the view builds rather than inside the cubit builder; the login screen's back stack does not change while it is shown.
- **Checked by:** `flutter analyze` clean; full test suite; captures of screens outside the pharmacist area match the original commit (only the four search-button screens differ). Not every widget state is captured.
- **Touched in this final audit:** no

#### `lib/features/authentication/presentation/views/sign_up_view.dart` — +6/−189
- **Before:** `SignUpView`, `_SignUpViewState`
- **Now:** split into View + ViewBody: `SignUpView`
- **Changed:** The view owns `AuthLayout`; the body returns a stretched `Column`. Separated into a thin view and its body. Import lines updated.
- **Why:** Page frame in the view. `lib.zip` gives every screen `XView` plus `widgets/x_view_body.dart`.
- **lib.zip rule:** View/ViewBody
- **Runtime effect:** None intended.
- **Checked by:** `flutter analyze` clean; full test suite; captures of screens outside the pharmacist area match the original commit (only the four search-button screens differ). Not every widget state is captured.
- **Touched in this final audit:** no

#### `lib/features/authentication/presentation/views/widgets/auth_checkbox.dart` — +2/−2
- **Before:** `AuthCheckbox`
- **Now:** constructor/argument style only: `AuthCheckbox`
- **Changed:** Import lines updated.
- **Why:** Follows the files it depends on to their new places and constructor style.
- **lib.zip rule:** consistency of imports and call sites
- **Runtime effect:** None: declarations are unchanged apart from names or argument style.
- **Checked by:** `flutter analyze` clean; full test suite; captures of screens outside the pharmacist area match the original commit (only the four search-button screens differ). Not every widget state is captured.
- **Touched in this final audit:** no

#### `lib/features/authentication/presentation/views/widgets/auth_footer_link.dart` — +3/−34
- **Before:** `AuthFooterLink`, `LinkText`
- **Now:** constructor/argument style only: `AuthFooterLink`
- **Changed:** Import lines updated.
- **Why:** Follows the files it depends on to their new places and constructor style.
- **lib.zip rule:** consistency of imports and call sites
- **Runtime effect:** None: declarations are unchanged apart from names or argument style.
- **Checked by:** `flutter analyze` clean; full test suite; captures of screens outside the pharmacist area match the original commit (only the four search-button screens differ). Not every widget state is captured.
- **Touched in this final audit:** no

#### `lib/features/authentication/presentation/views/widgets/auth_layout.dart` — +4/−3
- **Before:** `AuthLayout`
- **Now:** constructor/argument style only: `AuthLayout`
- **Changed:** `super.key` moved to the front of the parameter list. Import lines updated.
- **Why:** All 57 such constructors in `lib.zip` list it first.
- **lib.zip rule:** `super.key` first
- **Runtime effect:** None: declarations are unchanged apart from names or argument style.
- **Checked by:** `flutter analyze` clean; full test suite; captures of screens outside the pharmacist area match the original commit (only the four search-button screens differ). Not every widget state is captured.
- **Touched in this final audit:** no

#### `lib/features/authentication/presentation/views/widgets/auth_title.dart` — +2/−36
- **Before:** `AuthTitle`, `CenteredHeading`
- **Now:** constructor/argument style only: `AuthTitle`
- **Changed:** Import lines updated.
- **Why:** Follows the files it depends on to their new places and constructor style.
- **lib.zip rule:** consistency of imports and call sites
- **Runtime effect:** None: declarations are unchanged apart from names or argument style.
- **Checked by:** `flutter analyze` clean; full test suite; captures of screens outside the pharmacist area match the original commit (only the four search-button screens differ). Not every widget state is captured.
- **Touched in this final audit:** no

#### `lib/features/authentication/presentation/views/widgets/email_sent_badge.dart` — +2/−2
- **Before:** `EmailSentBadge`
- **Now:** unchanged: `EmailSentBadge`
- **Changed:** Import lines updated.
- **Why:** Follows the files it depends on to their new places and constructor style.
- **lib.zip rule:** consistency of imports and call sites
- **Runtime effect:** None: declarations are unchanged apart from names or argument style.
- **Checked by:** `flutter analyze` clean; full test suite; captures of screens outside the pharmacist area match the original commit (only the four search-button screens differ). Not every widget state is captured.
- **Touched in this final audit:** no

#### `lib/features/authentication/presentation/views/widgets/licence_fields.dart` — +2/−2
- **Before:** `LicenceFields`
- **Now:** constructor/argument style only: `LicenceFields`
- **Changed:** Import lines updated.
- **Why:** Follows the files it depends on to their new places and constructor style.
- **lib.zip rule:** consistency of imports and call sites
- **Runtime effect:** None: declarations are unchanged apart from names or argument style.
- **Checked by:** `flutter analyze` clean; full test suite; captures of screens outside the pharmacist area match the original commit (only the four search-button screens differ). Not every widget state is captured.
- **Touched in this final audit:** no

#### `lib/features/authentication/presentation/views/widgets/recovery_illustration.dart` — +2/−2
- **Before:** `RecoveryIllustration`
- **Now:** unchanged: `RecoveryIllustration`
- **Changed:** Import lines updated.
- **Why:** Follows the files it depends on to their new places and constructor style.
- **lib.zip rule:** consistency of imports and call sites
- **Runtime effect:** None: declarations are unchanged apart from names or argument style.
- **Checked by:** `flutter analyze` clean; full test suite; captures of screens outside the pharmacist area match the original commit (only the four search-button screens differ). Not every widget state is captured.
- **Touched in this final audit:** no

#### `lib/features/authentication/presentation/views/widgets/resend_link_row.dart` — +5/−5
- **Before:** `ResendLinkRow`
- **Now:** constructor/argument style only: `ResendLinkRow`
- **Changed:** `super.key` moved to the front of the parameter list. Import lines updated.
- **Why:** All 57 such constructors in `lib.zip` list it first.
- **lib.zip rule:** `super.key` first
- **Runtime effect:** None: declarations are unchanged apart from names or argument style.
- **Checked by:** `flutter analyze` clean; full test suite; captures of screens outside the pharmacist area match the original commit (only the four search-button screens differ). Not every widget state is captured.
- **Touched in this final audit:** no

#### `lib/features/authentication/presentation/views/widgets/role_selector.dart` — +2/−2
- **Before:** `RoleSelector`
- **Now:** constructor/argument style only: `RoleSelector`
- **Changed:** Import lines updated.
- **Why:** Follows the files it depends on to their new places and constructor style.
- **lib.zip rule:** consistency of imports and call sites
- **Runtime effect:** None: declarations are unchanged apart from names or argument style.
- **Checked by:** `flutter analyze` clean; full test suite; captures of screens outside the pharmacist area match the original commit (only the four search-button screens differ). Not every widget state is captured.
- **Touched in this final audit:** no

#### `lib/features/authentication/presentation/views/widgets/terms_agreement_row.dart` — +2/−2
- **Before:** `TermsAgreementRow`
- **Now:** constructor/argument style only: `TermsAgreementRow`
- **Changed:** Import lines updated.
- **Why:** Follows the files it depends on to their new places and constructor style.
- **lib.zip rule:** consistency of imports and call sites
- **Runtime effect:** None: declarations are unchanged apart from names or argument style.
- **Checked by:** `flutter analyze` clean; full test suite; captures of screens outside the pharmacist area match the original commit (only the four search-button screens differ). Not every widget state is captured.
- **Touched in this final audit:** no

### core, app and tools

#### `lib/core/errors/failure_messages.dart` — +1/−1
- **Before:** `FailureMessages`
- **Now:** unchanged: `FailureMessages`
- **Changed:** Import lines updated.
- **Why:** Follows the files it depends on to their new places and constructor style.
- **lib.zip rule:** consistency of imports and call sites
- **Runtime effect:** None: declarations are unchanged apart from names or argument style.
- **Checked by:** `flutter analyze` clean; full test suite; the logged API requests are identical in both screen comparisons.
- **Touched in this final audit:** no

#### `lib/core/errors/failures.dart` — +1/−1
- **Before:** `Failure`, `CacheFailure`, `UnexpectedFailure`, `ServerFailure`
- **Now:** unchanged: `Failure`, `CacheFailure`, `UnexpectedFailure`, `ServerFailure`
- **Changed:** Import lines updated.
- **Why:** Follows the files it depends on to their new places and constructor style.
- **lib.zip rule:** consistency of imports and call sites
- **Runtime effect:** None: declarations are unchanged apart from names or argument style.
- **Checked by:** `flutter analyze` clean; full test suite; the logged API requests are identical in both screen comparisons.
- **Touched in this final audit:** no

#### `lib/core/errors/guard.dart` — +1/−1
- **Before:** `guard`
- **Now:** unchanged: `guard`
- **Changed:** Import lines updated.
- **Why:** Follows the files it depends on to their new places and constructor style.
- **lib.zip rule:** consistency of imports and call sites
- **Runtime effect:** None: declarations are unchanged apart from names or argument style.
- **Checked by:** `flutter analyze` clean; full test suite; the logged API requests are identical in both screen comparisons.
- **Touched in this final audit:** no

#### `lib/core/utils/service_locator.dart` — +295/−134
- **Before:** `getIt`, `setupServiceLocator`, `_userId`, `_registerAccount`, `_registerPatient`, `_registerClinical`, `_registerAdmin`, `_registerSettings`
- **Now:** unchanged: `getIt`, `_userId`; code changed: `setupServiceLocator` (+2/−1 lines), `_registerPatient` (+70/−18 lines), `_registerClinical` (+61/−28 lines); constructor/argument style only: `_registerAccount`, `_registerAdmin`, `_registerSettings`; new: `_registerSearch`
- **Changed:** Registers the new use cases (`GetReminderUseCase`, `CompareDrugsUseCase`, `GetReferralUseCase`, three search use cases) and passes every dependency by name. Import lines updated.
- **Why:** Dependency injection for new classes; `lib.zip` constructor style.
- **lib.zip rule:** consistency of imports and call sites
- **Runtime effect:** None for existing dependencies.
- **Checked by:** `flutter analyze` clean; full test suite; the logged API requests are identical in both screen comparisons.
- **Touched in this final audit:** no

#### `lib/core/widgets/activity_pill.dart` — +2/−2
- **Before:** `ActivityPill`
- **Now:** constructor/argument style only: `ActivityPill`
- **Changed:** `super.key` moved to the front of the parameter list. Import lines updated.
- **Why:** All 57 such constructors in `lib.zip` list it first.
- **lib.zip rule:** `super.key` first
- **Runtime effect:** None: declarations are unchanged apart from names or argument style.
- **Checked by:** `flutter analyze` clean; full test suite; captures of screens outside the pharmacist area match the original commit (only the four search-button screens differ). Not every widget state is captured.
- **Touched in this final audit:** no

#### `lib/core/widgets/activity_tabs.dart` — +2/−2
- **Before:** `ActivityTabs`
- **Now:** constructor/argument style only: `ActivityTabs`
- **Changed:** Import lines updated.
- **Why:** Follows the files it depends on to their new places and constructor style.
- **lib.zip rule:** consistency of imports and call sites
- **Runtime effect:** None: declarations are unchanged apart from names or argument style.
- **Checked by:** `flutter analyze` clean; full test suite; captures of screens outside the pharmacist area match the original commit (only the four search-button screens differ). Not every widget state is captured.
- **Touched in this final audit:** no

#### `lib/core/widgets/app_background.dart` — +1/−1
- **Before:** `BackgroundDecoration`, `AppBackgroundPainter`
- **Now:** unchanged: `BackgroundDecoration`, `AppBackgroundPainter`
- **Changed:** Import lines updated.
- **Why:** Follows the files it depends on to their new places and constructor style.
- **lib.zip rule:** consistency of imports and call sites
- **Runtime effect:** None: declarations are unchanged apart from names or argument style.
- **Checked by:** `flutter analyze` clean; full test suite; captures of screens outside the pharmacist area match the original commit (only the four search-button screens differ). Not every widget state is captured.
- **Touched in this final audit:** no

#### `lib/core/widgets/app_card.dart` — +2/−2
- **Before:** `AppCard`
- **Now:** constructor/argument style only: `AppCard`
- **Changed:** Import lines updated.
- **Why:** Follows the files it depends on to their new places and constructor style.
- **lib.zip rule:** consistency of imports and call sites
- **Runtime effect:** None: declarations are unchanged apart from names or argument style.
- **Checked by:** `flutter analyze` clean; full test suite; captures of screens outside the pharmacist area match the original commit (only the four search-button screens differ). Not every widget state is captured.
- **Touched in this final audit:** no

#### `lib/core/widgets/app_dialog.dart` — +2/−22
- **Before:** `showAppDialog`, `AppDialog`
- **Now:** constructor/argument style only: `AppDialog`
- **Changed:** Import lines updated.
- **Why:** Follows the files it depends on to their new places and constructor style.
- **lib.zip rule:** consistency of imports and call sites
- **Runtime effect:** None: declarations are unchanged apart from names or argument style.
- **Checked by:** `flutter analyze` clean; full test suite; captures of screens outside the pharmacist area match the original commit (only the four search-button screens differ). Not every widget state is captured.
- **Touched in this final audit:** no

#### `lib/core/widgets/app_dropdown.dart` — +3/−3
- **Before:** `AppDropdown`
- **Now:** constructor/argument style only: `AppDropdown`
- **Changed:** Import lines updated.
- **Why:** Follows the files it depends on to their new places and constructor style.
- **lib.zip rule:** consistency of imports and call sites
- **Runtime effect:** None: declarations are unchanged apart from names or argument style.
- **Checked by:** `flutter analyze` clean; full test suite; captures of screens outside the pharmacist area match the original commit (only the four search-button screens differ). Not every widget state is captured.
- **Touched in this final audit:** no

#### `lib/core/widgets/app_icon.dart` — +6/−1
- **Before:** `AppIconData`, `AppIcon`
- **Now:** unchanged: `AppIconData`; constructor/argument style only: `AppIcon`
- **Changed:** Constructor takes named arguments, and its callers match: `AppIcon`.
- **Why:** `lib.zip` injects by named argument with descriptive field names.
- **lib.zip rule:** named injection
- **Runtime effect:** None: declarations are unchanged apart from names or argument style.
- **Checked by:** `flutter analyze` clean; full test suite; captures of screens outside the pharmacist area match the original commit (only the four search-button screens differ). Not every widget state is captured.
- **Touched in this final audit:** no

#### `lib/core/widgets/app_navigation_bar.dart` — +5/−65
- **Before:** `AppNavigationItem`, `AppNavigationBar`, `_NavigationItem`
- **Now:** code changed: `AppNavigationBar` (+2/−2 lines)
- **Changed:** The private item widget moved to `navigation_item.dart` and the item data class to `app_navigation_item.dart`. Import lines updated.
- **Why:** One widget per file.
- **lib.zip rule:** consistency of imports and call sites
- **Runtime effect:** None intended.
- **Checked by:** `flutter analyze` clean; full test suite; captures of screens outside the pharmacist area match the original commit (only the four search-button screens differ). Not every widget state is captured.
- **Touched in this final audit:** no

#### `lib/core/widgets/app_scaffold.dart` — +2/−2
- **Before:** `AppScaffold`
- **Now:** constructor/argument style only: `AppScaffold`
- **Changed:** Import lines updated.
- **Why:** Follows the files it depends on to their new places and constructor style.
- **lib.zip rule:** consistency of imports and call sites
- **Runtime effect:** None: declarations are unchanged apart from names or argument style.
- **Checked by:** `flutter analyze` clean; full test suite; captures of screens outside the pharmacist area match the original commit (only the four search-button screens differ). Not every widget state is captured.
- **Touched in this final audit:** no

#### `lib/core/widgets/app_switch.dart` — +2/−2
- **Before:** `AppSwitch`
- **Now:** constructor/argument style only: `AppSwitch`
- **Changed:** `super.key` moved to the front of the parameter list. Import lines updated.
- **Why:** All 57 such constructors in `lib.zip` list it first.
- **lib.zip rule:** `super.key` first
- **Runtime effect:** None: declarations are unchanged apart from names or argument style.
- **Checked by:** `flutter analyze` clean; full test suite; captures of screens outside the pharmacist area match the original commit (only the four search-button screens differ). Not every widget state is captured.
- **Touched in this final audit:** no

#### `lib/core/widgets/app_text_field.dart` — +2/−2
- **Before:** `AppTextFieldVariant`, `AppTextField`
- **Now:** unchanged: `AppTextFieldVariant`; constructor/argument style only: `AppTextField`
- **Changed:** Import lines updated.
- **Why:** Follows the files it depends on to their new places and constructor style.
- **lib.zip rule:** consistency of imports and call sites
- **Runtime effect:** None: declarations are unchanged apart from names or argument style.
- **Checked by:** `flutter analyze` clean; full test suite; captures of screens outside the pharmacist area match the original commit (only the four search-button screens differ). Not every widget state is captured.
- **Touched in this final audit:** no

#### `lib/core/widgets/choice_pill.dart` — +2/−2
- **Before:** `ChoicePill`
- **Now:** constructor/argument style only: `ChoicePill`
- **Changed:** Import lines updated.
- **Why:** Follows the files it depends on to their new places and constructor style.
- **lib.zip rule:** consistency of imports and call sites
- **Runtime effect:** None: declarations are unchanged apart from names or argument style.
- **Checked by:** `flutter analyze` clean; full test suite; captures of screens outside the pharmacist area match the original commit (only the four search-button screens differ). Not every widget state is captured.
- **Touched in this final audit:** no

#### `lib/core/widgets/circle_back_button.dart` — +2/−34
- **Before:** `CircleIconButton`, `CircleBackButton`
- **Now:** constructor/argument style only: `CircleBackButton`
- **Changed:** `super.key` moved to the front of the parameter list. Import lines updated.
- **Why:** All 57 such constructors in `lib.zip` list it first.
- **lib.zip rule:** `super.key` first
- **Runtime effect:** None: declarations are unchanged apart from names or argument style.
- **Checked by:** `flutter analyze` clean; full test suite; captures of screens outside the pharmacist area match the original commit (only the four search-button screens differ). Not every widget state is captured.
- **Touched in this final audit:** no

#### `lib/core/widgets/code_card.dart` — +3/−3
- **Before:** `CodeCard`
- **Now:** constructor/argument style only: `CodeCard`
- **Changed:** Import lines updated.
- **Why:** Follows the files it depends on to their new places and constructor style.
- **lib.zip rule:** consistency of imports and call sites
- **Runtime effect:** None: declarations are unchanged apart from names or argument style.
- **Checked by:** `flutter analyze` clean; full test suite; captures of screens outside the pharmacist area match the original commit (only the four search-button screens differ). Not every widget state is captured.
- **Touched in this final audit:** no

#### `lib/core/widgets/content_width.dart` — +1/−1
- **Before:** `ContentWidth`, `_MaxWidthBox`, `_RenderMaxWidthBox`
- **Now:** constructor/argument style only: `ContentWidth`; unchanged: `_MaxWidthBox`, `_RenderMaxWidthBox`
- **Changed:** `super.key` moved to the front of the parameter list.
- **Why:** All 57 such constructors in `lib.zip` list it first.
- **lib.zip rule:** `super.key` first
- **Runtime effect:** None: declarations are unchanged apart from names or argument style.
- **Checked by:** `flutter analyze` clean; full test suite; captures of screens outside the pharmacist area match the original commit (only the four search-button screens differ). Not every widget state is captured.
- **Touched in this final audit:** no

#### `lib/core/widgets/date_field.dart` — +4/−3
- **Before:** `DateField`
- **Now:** constructor/argument style only: `DateField`
- **Changed:** Import lines updated.
- **Why:** Follows the files it depends on to their new places and constructor style.
- **lib.zip rule:** consistency of imports and call sites
- **Runtime effect:** None: declarations are unchanged apart from names or argument style.
- **Checked by:** `flutter analyze` clean; full test suite; captures of screens outside the pharmacist area match the original commit (only the four search-button screens differ). Not every widget state is captured.
- **Touched in this final audit:** no

#### `lib/core/widgets/detail_rows.dart` — +2/−2
- **Before:** `DetailRows`
- **Now:** constructor/argument style only: `DetailRows`
- **Changed:** `super.key` moved to the front of the parameter list. Import lines updated.
- **Why:** All 57 such constructors in `lib.zip` list it first.
- **lib.zip rule:** `super.key` first
- **Runtime effect:** None: declarations are unchanged apart from names or argument style.
- **Checked by:** `flutter analyze` clean; full test suite; captures of screens outside the pharmacist area match the original commit (only the four search-button screens differ). Not every widget state is captured.
- **Touched in this final audit:** no

#### `lib/core/widgets/error_banner.dart` — +2/−2
- **Before:** `ErrorBanner`
- **Now:** constructor/argument style only: `ErrorBanner`
- **Changed:** `super.key` moved to the front of the parameter list. Import lines updated.
- **Why:** All 57 such constructors in `lib.zip` list it first.
- **lib.zip rule:** `super.key` first
- **Runtime effect:** None: declarations are unchanged apart from names or argument style.
- **Checked by:** `flutter analyze` clean; full test suite; captures of screens outside the pharmacist area match the original commit (only the four search-button screens differ). Not every widget state is captured.
- **Touched in this final audit:** no

#### `lib/core/widgets/filter_pills.dart` — +2/−2
- **Before:** `FilterPills`
- **Now:** constructor/argument style only: `FilterPills`
- **Changed:** Import lines updated.
- **Why:** Follows the files it depends on to their new places and constructor style.
- **lib.zip rule:** consistency of imports and call sites
- **Runtime effect:** None: declarations are unchanged apart from names or argument style.
- **Checked by:** `flutter analyze` clean; full test suite; captures of screens outside the pharmacist area match the original commit (only the four search-button screens differ). Not every widget state is captured.
- **Touched in this final audit:** no

#### `lib/core/widgets/footer_scroll_view.dart` — +1/−1
- **Before:** `FooterScrollView`
- **Now:** constructor/argument style only: `FooterScrollView`
- **Changed:** Only import lines or formatting changed.
- **Why:** Follows the files it depends on to their new places and constructor style.
- **lib.zip rule:** consistency of imports and call sites
- **Runtime effect:** None: declarations are unchanged apart from names or argument style.
- **Checked by:** `flutter analyze` clean; full test suite; captures of screens outside the pharmacist area match the original commit (only the four search-button screens differ). Not every widget state is captured.
- **Touched in this final audit:** no

#### `lib/core/widgets/icon_badge.dart` — +3/−3
- **Before:** `IconBadge`
- **Now:** constructor/argument style only: `IconBadge`
- **Changed:** Import lines updated.
- **Why:** Follows the files it depends on to their new places and constructor style.
- **lib.zip rule:** consistency of imports and call sites
- **Runtime effect:** None: declarations are unchanged apart from names or argument style.
- **Checked by:** `flutter analyze` clean; full test suite; captures of screens outside the pharmacist area match the original commit (only the four search-button screens differ). Not every widget state is captured.
- **Touched in this final audit:** no

#### `lib/core/widgets/info_note.dart` — +2/−2
- **Before:** `InfoNote`
- **Now:** constructor/argument style only: `InfoNote`
- **Changed:** Import lines updated.
- **Why:** Follows the files it depends on to their new places and constructor style.
- **lib.zip rule:** consistency of imports and call sites
- **Runtime effect:** None: declarations are unchanged apart from names or argument style.
- **Checked by:** `flutter analyze` clean; full test suite; captures of screens outside the pharmacist area match the original commit (only the four search-button screens differ). Not every widget state is captured.
- **Touched in this final audit:** no

#### `lib/core/widgets/info_pill.dart` — +2/−2
- **Before:** `InfoPill`
- **Now:** constructor/argument style only: `InfoPill`
- **Changed:** Import lines updated.
- **Why:** Follows the files it depends on to their new places and constructor style.
- **lib.zip rule:** consistency of imports and call sites
- **Runtime effect:** None: declarations are unchanged apart from names or argument style.
- **Checked by:** `flutter analyze` clean; full test suite; captures of screens outside the pharmacist area match the original commit (only the four search-button screens differ). Not every widget state is captured.
- **Touched in this final audit:** no

#### `lib/core/widgets/initials_avatar.dart` — +3/−13
- **Before:** `initialsOf`, `InitialsAvatar`
- **Now:** constructor/argument style only: `InitialsAvatar`
- **Changed:** `super.key` moved to the front of the parameter list. Import lines updated.
- **Why:** All 57 such constructors in `lib.zip` list it first.
- **lib.zip rule:** `super.key` first
- **Runtime effect:** None: declarations are unchanged apart from names or argument style.
- **Checked by:** `flutter analyze` clean; full test suite; captures of screens outside the pharmacist area match the original commit (only the four search-button screens differ). Not every widget state is captured.
- **Touched in this final audit:** no

#### `lib/core/widgets/large_header.dart` — +2/−2
- **Before:** `LargeHeader`
- **Now:** constructor/argument style only: `LargeHeader`
- **Changed:** Import lines updated.
- **Why:** Follows the files it depends on to their new places and constructor style.
- **lib.zip rule:** consistency of imports and call sites
- **Runtime effect:** None: declarations are unchanged apart from names or argument style.
- **Checked by:** `flutter analyze` clean; full test suite; captures of screens outside the pharmacist area match the original commit (only the four search-button screens differ). Not every widget state is captured.
- **Touched in this final audit:** no

#### `lib/core/widgets/load_state_view.dart` — +2/−2
- **Before:** `LoadStateView`
- **Now:** constructor/argument style only: `LoadStateView`
- **Changed:** `super.key` moved to the front of the parameter list. Import lines updated.
- **Why:** All 57 such constructors in `lib.zip` list it first.
- **lib.zip rule:** `super.key` first
- **Runtime effect:** None: declarations are unchanged apart from names or argument style.
- **Checked by:** `flutter analyze` clean; full test suite; captures of screens outside the pharmacist area match the original commit (only the four search-button screens differ). Not every widget state is captured.
- **Touched in this final audit:** no

#### `lib/core/widgets/navy_theme.dart` — +2/−2
- **Before:** `NavyTheme`
- **Now:** constructor/argument style only: `NavyTheme`
- **Changed:** `super.key` moved to the front of the parameter list. Import lines updated.
- **Why:** All 57 such constructors in `lib.zip` list it first.
- **lib.zip rule:** `super.key` first
- **Runtime effect:** None: declarations are unchanged apart from names or argument style.
- **Checked by:** `flutter analyze` clean; full test suite; captures of screens outside the pharmacist area match the original commit (only the four search-button screens differ). Not every widget state is captured.
- **Touched in this final audit:** no

#### `lib/core/widgets/outline_pill_button.dart` — +2/−2
- **Before:** `OutlinePillButton`
- **Now:** constructor/argument style only: `OutlinePillButton`
- **Changed:** Import lines updated.
- **Why:** Follows the files it depends on to their new places and constructor style.
- **lib.zip rule:** consistency of imports and call sites
- **Runtime effect:** None: declarations are unchanged apart from names or argument style.
- **Checked by:** `flutter analyze` clean; full test suite; captures of screens outside the pharmacist area match the original commit (only the four search-button screens differ). Not every widget state is captured.
- **Touched in this final audit:** no

#### `lib/core/widgets/page_dots.dart` — +2/−2
- **Before:** `PageDots`
- **Now:** constructor/argument style only: `PageDots`
- **Changed:** `super.key` moved to the front of the parameter list. Import lines updated.
- **Why:** All 57 such constructors in `lib.zip` list it first.
- **lib.zip rule:** `super.key` first
- **Runtime effect:** None: declarations are unchanged apart from names or argument style.
- **Checked by:** `flutter analyze` clean; full test suite; captures of screens outside the pharmacist area match the original commit (only the four search-button screens differ). Not every widget state is captured.
- **Touched in this final audit:** no

#### `lib/core/widgets/password_field.dart` — +2/−2
- **Before:** `PasswordField`, `_PasswordFieldState`
- **Now:** constructor/argument style only: `PasswordField`; unchanged: `_PasswordFieldState`
- **Changed:** Import lines updated.
- **Why:** Follows the files it depends on to their new places and constructor style.
- **lib.zip rule:** consistency of imports and call sites
- **Runtime effect:** None: declarations are unchanged apart from names or argument style.
- **Checked by:** `flutter analyze` clean; full test suite; captures of screens outside the pharmacist area match the original commit (only the four search-button screens differ). Not every widget state is captured.
- **Touched in this final audit:** no

#### `lib/core/widgets/primary_button.dart` — +2/−2
- **Before:** `PrimaryButton`
- **Now:** constructor/argument style only: `PrimaryButton`
- **Changed:** Import lines updated.
- **Why:** Follows the files it depends on to their new places and constructor style.
- **lib.zip rule:** consistency of imports and call sites
- **Runtime effect:** None: declarations are unchanged apart from names or argument style.
- **Checked by:** `flutter analyze` clean; full test suite; captures of screens outside the pharmacist area match the original commit (only the four search-button screens differ). Not every widget state is captured.
- **Touched in this final audit:** no

#### `lib/core/widgets/record_card.dart` — +2/−2
- **Before:** `RecordCard`
- **Now:** constructor/argument style only: `RecordCard`
- **Changed:** Import lines updated.
- **Why:** Follows the files it depends on to their new places and constructor style.
- **lib.zip rule:** consistency of imports and call sites
- **Runtime effect:** None: declarations are unchanged apart from names or argument style.
- **Checked by:** `flutter analyze` clean; full test suite; captures of screens outside the pharmacist area match the original commit (only the four search-button screens differ). Not every widget state is captured.
- **Touched in this final audit:** no

#### `lib/core/widgets/refresh_on_return.dart` — +1/−1
- **Before:** `RefreshOnReturn`, `_RefreshOnReturnState`
- **Now:** constructor/argument style only: `RefreshOnReturn`; unchanged: `_RefreshOnReturnState`
- **Changed:** Only import lines or formatting changed.
- **Why:** Follows the files it depends on to their new places and constructor style.
- **lib.zip rule:** consistency of imports and call sites
- **Runtime effect:** None: declarations are unchanged apart from names or argument style.
- **Checked by:** `flutter analyze` clean; full test suite; captures of screens outside the pharmacist area match the original commit (only the four search-button screens differ). Not every widget state is captured.
- **Touched in this final audit:** no

#### `lib/core/widgets/result_hero.dart` — +4/−4
- **Before:** `ResultHero`
- **Now:** constructor/argument style only: `ResultHero`
- **Changed:** Import lines updated.
- **Why:** Follows the files it depends on to their new places and constructor style.
- **lib.zip rule:** consistency of imports and call sites
- **Runtime effect:** None: declarations are unchanged apart from names or argument style.
- **Checked by:** `flutter analyze` clean; full test suite; captures of screens outside the pharmacist area match the original commit (only the four search-button screens differ). Not every widget state is captured.
- **Touched in this final audit:** no

#### `lib/core/widgets/roshi_avatar.dart` — +2/−2
- **Before:** `RoshiAvatar`
- **Now:** constructor/argument style only: `RoshiAvatar`
- **Changed:** `super.key` moved to the front of the parameter list. Import lines updated.
- **Why:** All 57 such constructors in `lib.zip` list it first.
- **lib.zip rule:** `super.key` first
- **Runtime effect:** None: declarations are unchanged apart from names or argument style.
- **Checked by:** `flutter analyze` clean; full test suite; captures of screens outside the pharmacist area match the original commit (only the four search-button screens differ). Not every widget state is captured.
- **Touched in this final audit:** no

#### `lib/core/widgets/screen_header.dart` — +3/−2
- **Before:** `ScreenHeader`
- **Now:** constructor/argument style only: `ScreenHeader`
- **Changed:** Import lines updated.
- **Why:** Follows the files it depends on to their new places and constructor style.
- **lib.zip rule:** consistency of imports and call sites
- **Runtime effect:** None: declarations are unchanged apart from names or argument style.
- **Checked by:** `flutter analyze` clean; full test suite; captures of screens outside the pharmacist area match the original commit (only the four search-button screens differ). Not every widget state is captured.
- **Touched in this final audit:** no

#### `lib/core/widgets/scrollable_content.dart` — +1/−1
- **Before:** `ScrollableContent`
- **Now:** constructor/argument style only: `ScrollableContent`
- **Changed:** Only import lines or formatting changed.
- **Why:** Follows the files it depends on to their new places and constructor style.
- **lib.zip rule:** consistency of imports and call sites
- **Runtime effect:** None: declarations are unchanged apart from names or argument style.
- **Checked by:** `flutter analyze` clean; full test suite; captures of screens outside the pharmacist area match the original commit (only the four search-button screens differ). Not every widget state is captured.
- **Touched in this final audit:** no

#### `lib/core/widgets/search_field.dart` — +1/−1
- **Before:** `SearchField`
- **Now:** constructor/argument style only: `SearchField`
- **Changed:** Only import lines or formatting changed.
- **Why:** Follows the files it depends on to their new places and constructor style.
- **lib.zip rule:** consistency of imports and call sites
- **Runtime effect:** None: declarations are unchanged apart from names or argument style.
- **Checked by:** `flutter analyze` clean; full test suite; captures of screens outside the pharmacist area match the original commit (only the four search-button screens differ). Not every widget state is captured.
- **Touched in this final audit:** no

#### `lib/core/widgets/secondary_button.dart` — +2/−2
- **Before:** `SecondaryButton`
- **Now:** constructor/argument style only: `SecondaryButton`
- **Changed:** Import lines updated.
- **Why:** Follows the files it depends on to their new places and constructor style.
- **lib.zip rule:** consistency of imports and call sites
- **Runtime effect:** None: declarations are unchanged apart from names or argument style.
- **Checked by:** `flutter analyze` clean; full test suite; captures of screens outside the pharmacist area match the original commit (only the four search-button screens differ). Not every widget state is captured.
- **Touched in this final audit:** no

#### `lib/core/widgets/segmented_control.dart` — +2/−2
- **Before:** `SegmentedControl`
- **Now:** constructor/argument style only: `SegmentedControl`
- **Changed:** Import lines updated.
- **Why:** Follows the files it depends on to their new places and constructor style.
- **lib.zip rule:** consistency of imports and call sites
- **Runtime effect:** None: declarations are unchanged apart from names or argument style.
- **Checked by:** `flutter analyze` clean; full test suite; captures of screens outside the pharmacist area match the original commit (only the four search-button screens differ). Not every widget state is captured.
- **Touched in this final audit:** no

#### `lib/core/widgets/settings_tile_group.dart` — +5/−69
- **Before:** `SettingsTileData`, `SettingsTileGroup`, `_SettingsTile`
- **Now:** code changed: `SettingsTileGroup` (+2/−2 lines)
- **Changed:** The private tile widget and the tile data class have their own files. `super.key` moved to the front of the parameter list. Import lines updated.
- **Why:** One widget per file. All 57 such constructors in `lib.zip` list it first.
- **lib.zip rule:** `super.key` first
- **Runtime effect:** None intended.
- **Checked by:** `flutter analyze` clean; full test suite; captures of screens outside the pharmacist area match the original commit (only the four search-button screens differ). Not every widget state is captured.
- **Touched in this final audit:** no

#### `lib/core/widgets/status_banner.dart` — +3/−3
- **Before:** `StatusBanner`
- **Now:** constructor/argument style only: `StatusBanner`
- **Changed:** Import lines updated.
- **Why:** Follows the files it depends on to their new places and constructor style.
- **lib.zip rule:** consistency of imports and call sites
- **Runtime effect:** None: declarations are unchanged apart from names or argument style.
- **Checked by:** `flutter analyze` clean; full test suite; captures of screens outside the pharmacist area match the original commit (only the four search-button screens differ). Not every widget state is captured.
- **Touched in this final audit:** no

#### `lib/core/widgets/status_chip.dart` — +2/−2
- **Before:** `StatusChip`
- **Now:** constructor/argument style only: `StatusChip`
- **Changed:** Import lines updated.
- **Why:** Follows the files it depends on to their new places and constructor style.
- **lib.zip rule:** consistency of imports and call sites
- **Runtime effect:** None: declarations are unchanged apart from names or argument style.
- **Checked by:** `flutter analyze` clean; full test suite; captures of screens outside the pharmacist area match the original commit (only the four search-button screens differ). Not every widget state is captured.
- **Touched in this final audit:** no

#### `lib/core/widgets/step_indicator.dart` — +2/−2
- **Before:** `StepIndicator`
- **Now:** constructor/argument style only: `StepIndicator`
- **Changed:** `super.key` moved to the front of the parameter list. Import lines updated.
- **Why:** All 57 such constructors in `lib.zip` list it first.
- **lib.zip rule:** `super.key` first
- **Runtime effect:** None: declarations are unchanged apart from names or argument style.
- **Checked by:** `flutter analyze` clean; full test suite; captures of screens outside the pharmacist area match the original commit (only the four search-button screens differ). Not every widget state is captured.
- **Touched in this final audit:** no

#### `lib/core/widgets/tag_input.dart` — +2/−2
- **Before:** `TagInput`, `_TagInputState`
- **Now:** constructor/argument style only: `TagInput`; unchanged: `_TagInputState`
- **Changed:** Import lines updated.
- **Why:** Follows the files it depends on to their new places and constructor style.
- **lib.zip rule:** consistency of imports and call sites
- **Runtime effect:** None: declarations are unchanged apart from names or argument style.
- **Checked by:** `flutter analyze` clean; full test suite; captures of screens outside the pharmacist area match the original commit (only the four search-button screens differ). Not every widget state is captured.
- **Touched in this final audit:** no

#### `lib/core/widgets/timeline_list.dart` — +3/−3
- **Before:** `TimelineStatus`, `TimelineEntry`, `TimelineList`
- **Now:** unchanged: `TimelineStatus`, `TimelineEntry`; constructor/argument style only: `TimelineList`
- **Changed:** `super.key` moved to the front of the parameter list. Import lines updated.
- **Why:** All 57 such constructors in `lib.zip` list it first.
- **lib.zip rule:** `super.key` first
- **Runtime effect:** None: declarations are unchanged apart from names or argument style.
- **Checked by:** `flutter analyze` clean; full test suite; captures of screens outside the pharmacist area match the original commit (only the four search-button screens differ). Not every widget state is captured.
- **Touched in this final audit:** no

#### `lib/core/widgets/user_avatar.dart` — +2/−2
- **Before:** `UserAvatar`
- **Now:** constructor/argument style only: `UserAvatar`
- **Changed:** `super.key` moved to the front of the parameter list. Import lines updated.
- **Why:** All 57 such constructors in `lib.zip` list it first.
- **lib.zip rule:** `super.key` first
- **Runtime effect:** None: declarations are unchanged apart from names or argument style.
- **Checked by:** `flutter analyze` clean; full test suite; captures of screens outside the pharmacist area match the original commit (only the four search-button screens differ). Not every widget state is captured.
- **Touched in this final audit:** no

#### `lib/l10n/app_ar.arb` — +55/−1
- **Before:** the translations without the new screens.
- **Changed:** added strings for the new pharmacist screens and search, in English and Arabic. No existing string was edited.
- **Why / lib.zip:** translated text for new screens; project convention (`lib.zip` has no localization).
- **Runtime effect:** new strings only. **Checked by:** analyzer, Arabic captures. **Touched in this final audit:** no

#### `lib/l10n/app_en.arb` — +61/−1
- **Before:** the translations without the new screens.
- **Changed:** added strings for the new pharmacist screens and search, in English and Arabic. No existing string was edited.
- **Why / lib.zip:** translated text for new screens; project convention (`lib.zip` has no localization).
- **Runtime effect:** new strings only. **Checked by:** analyzer, Arabic captures. **Touched in this final audit:** no

#### `lib/l10n/app_localizations.dart` — +324/−0
- **Before:** the translations without the new screens.
- **Changed:** added strings for the new pharmacist screens and search, in English and Arabic (generated by `flutter gen-l10n`). No existing string was edited.
- **Why / lib.zip:** translated text for new screens; project convention (`lib.zip` has no localization).
- **Runtime effect:** new strings only. **Checked by:** analyzer, Arabic captures. **Touched in this final audit:** no

#### `lib/l10n/app_localizations_ar.dart` — +178/−0
- **Before:** the translations without the new screens.
- **Changed:** added strings for the new pharmacist screens and search, in English and Arabic (generated by `flutter gen-l10n`). No existing string was edited.
- **Why / lib.zip:** translated text for new screens; project convention (`lib.zip` has no localization).
- **Runtime effect:** new strings only. **Checked by:** analyzer, Arabic captures. **Touched in this final audit:** no

#### `lib/l10n/app_localizations_en.dart` — +183/−0
- **Before:** the translations without the new screens.
- **Changed:** added strings for the new pharmacist screens and search, in English and Arabic (generated by `flutter gen-l10n`). No existing string was edited.
- **Why / lib.zip:** translated text for new screens; project convention (`lib.zip` has no localization).
- **Runtime effect:** new strings only. **Checked by:** analyzer, Arabic captures. **Touched in this final audit:** no

#### `lib/main.dart` — +123/−20
- **Before:** `main`
- **Now:** constructor/argument style only: `main`, `RoshitaApp`, `_RoshitaAppState`
- **Changed:** Received code from `lib/app/app.dart` (`RoshitaApp`, `_RoshitaAppState`). Import lines updated.
- **Why:** One class or concern per file, in the `lib.zip` folder layout.
- **lib.zip rule:** consistency of imports and call sites
- **Runtime effect:** None: declarations are unchanged apart from names or argument style.
- **Checked by:** `flutter analyze` clean; full test suite; captures of screens outside the pharmacist area match the original commit (only the four search-button screens differ). Not every widget state is captured.
- **Touched in this final audit:** no

#### `tool/render_app_icon.py` — +1/−1
- **Changed:** one comment now points at the moved `splash_icon.dart`.
- **Why:** keep the path correct.
- **Runtime effect:** none (developer script comment). **Touched in this final audit:** no

### doctor

#### `lib/features/doctor/data/repos/care_links_repo_impl.dart` — +11/−11
- **Before:** `CareLinksRepoImpl`
- **Now:** constructor/argument style only: `CareLinksRepoImpl`
- **Changed:** Constructor takes named arguments, and its callers match: `CareLinksRepoImpl` (fields `_remote`→`careLinksRemote`). Import lines updated.
- **Why:** `lib.zip` injects by named argument with descriptive field names.
- **lib.zip rule:** named injection
- **Runtime effect:** None: declarations are unchanged apart from names or argument style.
- **Checked by:** `flutter analyze` clean; full test suite; the logged API requests are identical in both screen comparisons.
- **Touched in this final audit:** no

#### `lib/features/doctor/presentation/views/doctor_home_view.dart` — +18/−241
- **Before:** `DoctorHomeView`, `_DoctorHomeViewState`, `_DoctorDashboard`, `_ReviewsTile`, `DoctorPatientsTab`
- **Now:** constructor/argument style only: `DoctorHomeView`; code changed: `_DoctorHomeViewState` (+5/−1 lines)
- **Changed:** The shell lives in the view (pass-through body removed). The home tab is now `DoctorDashboardView`. From the first round: the My Patients and Prescriptions tabs pass a search action. `super.key` moved to the front of the parameter list. Import lines updated.
- **Why:** Same shell pattern for all four roles; every tab is a view. All 57 such constructors in `lib.zip` list it first.
- **lib.zip rule:** `super.key` first
- **Runtime effect:** New (first round): a search button on two doctor tabs. Otherwise none.
- **Checked by:** `flutter analyze` clean; full test suite; captures of screens outside the pharmacist area match the original commit (only the four search-button screens differ). Not every widget state is captured.
- **Touched in this final audit:** no

#### `lib/features/doctor/presentation/views/doctor_patient_view.dart` — +6/−59
- **Before:** `DoctorPatientView`
- **Now:** split into View + ViewBody: `DoctorPatientView`
- **Changed:** Separated into a thin view and its body. Import lines updated.
- **Why:** `lib.zip` gives every screen `XView` plus `widgets/x_view_body.dart`.
- **lib.zip rule:** View/ViewBody
- **Runtime effect:** None intended: structural move. Split views keep the same text strings and translation keys as the original.
- **Checked by:** `flutter analyze` clean; full test suite; captures of screens outside the pharmacist area match the original commit (only the four search-button screens differ). Not every widget state is captured.
- **Touched in this final audit:** no

#### `lib/features/doctor/presentation/views/widgets/care_link_tile.dart` — +2/−2
- **Before:** `CareLinkTile`
- **Now:** constructor/argument style only: `CareLinkTile`
- **Changed:** Import lines updated.
- **Why:** Follows the files it depends on to their new places and constructor style.
- **lib.zip rule:** consistency of imports and call sites
- **Runtime effect:** None: declarations are unchanged apart from names or argument style.
- **Checked by:** `flutter analyze` clean; full test suite; captures of screens outside the pharmacist area match the original commit (only the four search-button screens differ). Not every widget state is captured.
- **Touched in this final audit:** no

### drug_safety

#### `lib/features/drug_safety/data/repos/safety_analysis_repo_impl.dart` — +4/−4
- **Before:** `SafetyAnalysisRepoImpl`
- **Now:** constructor/argument style only: `SafetyAnalysisRepoImpl`
- **Changed:** Constructor takes named arguments, and its callers match: `SafetyAnalysisRepoImpl` (fields `_remote`→`safetyAnalysisRemote`). Import lines updated.
- **Why:** `lib.zip` injects by named argument with descriptive field names.
- **lib.zip rule:** named injection
- **Runtime effect:** None: declarations are unchanged apart from names or argument style.
- **Checked by:** `flutter analyze` clean; full test suite; the logged API requests are identical in both screen comparisons.
- **Touched in this final audit:** no

#### `lib/features/drug_safety/presentation/views/safety_analysis_view.dart` — +3/−184
- **Before:** `SafetyAnalysisView`, `_Analysis`, `_CheckCard`, `_FindingTile`
- **Now:** split into View + ViewBody: `SafetyAnalysisView`
- **Changed:** Separated into a thin view and its body. `super.key` moved to the front of the parameter list. Import lines updated.
- **Why:** `lib.zip` gives every screen `XView` plus `widgets/x_view_body.dart`. All 57 such constructors in `lib.zip` list it first.
- **lib.zip rule:** View/ViewBody, `super.key` first
- **Runtime effect:** None intended: structural move. Split views keep the same text strings and translation keys as the original.
- **Checked by:** `flutter analyze` clean; full test suite; captures of screens outside the pharmacist area match the original commit (only the four search-button screens differ). Not every widget state is captured.
- **Touched in this final audit:** no

### home

#### `lib/features/home/domain/usecases/get_dashboard_use_case.dart` — +13/−13
- **Before:** `GetDashboardUseCase`
- **Now:** constructor/argument style only: `GetDashboardUseCase`
- **Changed:** Constructor takes named arguments, and its callers match: `GetDashboardUseCase` (fields `_doses`→`getDosesUseCase`, `_prescriptions`→`prescriptionsRepo`, `_notifications`→`notificationsRepo`). Import lines updated.
- **Why:** `lib.zip` injects by named argument with descriptive field names.
- **lib.zip rule:** named injection
- **Runtime effect:** None: declarations are unchanged apart from names or argument style.
- **Checked by:** `flutter analyze` clean; full test suite; the logged API requests are identical in both screen comparisons.
- **Touched in this final audit:** no

#### `lib/features/home/presentation/views/home_view.dart` — +1/−1
- **Before:** `HomeView`
- **Now:** unchanged: `HomeView`
- **Changed:** Import lines updated.
- **Why:** Follows the files it depends on to their new places and constructor style.
- **lib.zip rule:** consistency of imports and call sites
- **Runtime effect:** None: declarations are unchanged apart from names or argument style.
- **Checked by:** `flutter analyze` clean; full test suite; captures of screens outside the pharmacist area match the original commit (only the four search-button screens differ). Not every widget state is captured.
- **Touched in this final audit:** no

#### `lib/features/home/presentation/views/widgets/assistant_button.dart` — +2/−2
- **Before:** `AssistantButton`, `ScreenEdgeFabLocation`, `_ArcPainter`
- **Now:** unchanged: `AssistantButton`, `ScreenEdgeFabLocation`, `_ArcPainter`
- **Changed:** Import lines updated.
- **Why:** Follows the files it depends on to their new places and constructor style.
- **lib.zip rule:** consistency of imports and call sites
- **Runtime effect:** None: declarations are unchanged apart from names or argument style.
- **Checked by:** `flutter analyze` clean; full test suite; captures of screens outside the pharmacist area match the original commit (only the four search-button screens differ). Not every widget state is captured.
- **Touched in this final audit:** no

#### `lib/features/home/presentation/views/widgets/card_action.dart` — +2/−2
- **Before:** `CardAction`
- **Now:** constructor/argument style only: `CardAction`
- **Changed:** `super.key` moved to the front of the parameter list. Import lines updated.
- **Why:** All 57 such constructors in `lib.zip` list it first.
- **lib.zip rule:** `super.key` first
- **Runtime effect:** None: declarations are unchanged apart from names or argument style.
- **Checked by:** `flutter analyze` clean; full test suite; captures of screens outside the pharmacist area match the original commit (only the four search-button screens differ). Not every widget state is captured.
- **Touched in this final audit:** no

#### `lib/features/home/presentation/views/widgets/home_header.dart` — +5/−40
- **Before:** `HomeHeader`, `_HeaderButton`
- **Now:** constructor/argument style only: `HomeHeader`
- **Changed:** Import lines updated.
- **Why:** Follows the files it depends on to their new places and constructor style.
- **lib.zip rule:** consistency of imports and call sites
- **Runtime effect:** None: declarations are unchanged apart from names or argument style.
- **Checked by:** `flutter analyze` clean; full test suite; captures of screens outside the pharmacist area match the original commit (only the four search-button screens differ). Not every widget state is captured.
- **Touched in this final audit:** no

#### `lib/features/home/presentation/views/widgets/home_navigation_bar.dart` — +3/−2
- **Before:** `HomeNavigationBar`
- **Now:** constructor/argument style only: `HomeNavigationBar`
- **Changed:** Import lines updated.
- **Why:** Follows the files it depends on to their new places and constructor style.
- **lib.zip rule:** consistency of imports and call sites
- **Runtime effect:** None: declarations are unchanged apart from names or argument style.
- **Checked by:** `flutter analyze` clean; full test suite; captures of screens outside the pharmacist area match the original commit (only the four search-button screens differ). Not every widget state is captured.
- **Touched in this final audit:** no

#### `lib/features/home/presentation/views/widgets/home_view_body.dart` — +7/−6
- **Before:** `HomeViewBody`
- **Now:** unchanged: `HomeViewBody`
- **Changed:** Import lines updated.
- **Why:** Follows the files it depends on to their new places and constructor style.
- **lib.zip rule:** consistency of imports and call sites
- **Runtime effect:** None: declarations are unchanged apart from names or argument style.
- **Checked by:** `flutter analyze` clean; full test suite; captures of screens outside the pharmacist area match the original commit (only the four search-button screens differ). Not every widget state is captured.
- **Touched in this final audit:** no

#### `lib/features/home/presentation/views/widgets/medicine_corner.dart` — +3/−3
- **Before:** `MedicineCorner`, `_SparkPainter`
- **Now:** constructor/argument style only: `MedicineCorner`; unchanged: `_SparkPainter`
- **Changed:** `super.key` moved to the front of the parameter list. Import lines updated.
- **Why:** All 57 such constructors in `lib.zip` list it first.
- **lib.zip rule:** `super.key` first
- **Runtime effect:** None: declarations are unchanged apart from names or argument style.
- **Checked by:** `flutter analyze` clean; full test suite; captures of screens outside the pharmacist area match the original commit (only the four search-button screens differ). Not every widget state is captured.
- **Touched in this final audit:** no

#### `lib/features/home/presentation/views/widgets/patient_id_card.dart` — +2/−2
- **Before:** `PatientIdCard`
- **Now:** constructor/argument style only: `PatientIdCard`
- **Changed:** Import lines updated.
- **Why:** Follows the files it depends on to their new places and constructor style.
- **lib.zip rule:** consistency of imports and call sites
- **Runtime effect:** None: declarations are unchanged apart from names or argument style.
- **Checked by:** `flutter analyze` clean; full test suite; captures of screens outside the pharmacist area match the original commit (only the four search-button screens differ). Not every widget state is captured.
- **Touched in this final audit:** no

#### `lib/features/home/presentation/views/widgets/todays_medications_card.dart` — +6/−106
- **Before:** `TodaysMedicationsCard`, `_DoseProgress`, `_NextDose`
- **Now:** constructor/argument style only: `TodaysMedicationsCard`
- **Changed:** Import lines updated.
- **Why:** Follows the files it depends on to their new places and constructor style.
- **lib.zip rule:** consistency of imports and call sites
- **Runtime effect:** None: declarations are unchanged apart from names or argument style.
- **Checked by:** `flutter analyze` clean; full test suite; captures of screens outside the pharmacist area match the original commit (only the four search-button screens differ). Not every widget state is captured.
- **Touched in this final audit:** no

### medication_reminders

#### `lib/features/medication_reminders/presentation/views/alarm_view.dart` — +16/−76
- **Before:** `AlarmView`, `_AlarmViewState`
- **Now:** constructor/argument style only: `AlarmView`; code changed: `_AlarmViewState` (+8/−65 lines)
- **Changed:** `AlarmView` is now stateful: it keeps the loading, answer, snooze and dismiss logic and the `PopScope` + `AppScaffold`. The layout moved to `AlarmViewBody`. Import lines updated.
- **Why:** The page frame belongs to the view; the body only draws, as in `lib.zip` (`TeamDetailsView` keeps `initState`).
- **lib.zip rule:** consistency of imports and call sites
- **Runtime effect:** None intended. Same calls to `AnswerAlarmUseCase` in the same places.
- **Checked by:** `flutter analyze` clean; full test suite; captures of screens outside the pharmacist area match the original commit (only the four search-button screens differ). Not every widget state is captured.
- **Touched in this final audit:** no

#### `lib/features/medication_reminders/presentation/views/reminder_form_view.dart` — +4/−282
- **Before:** `ReminderFormView`, `_ReminderFormViewState`, `_TimeRow`
- **Now:** split into View + ViewBody: `ReminderFormView`
- **Changed:** Separated into a thin view and its body. `super.key` moved to the front of the parameter list. Import lines updated.
- **Why:** `lib.zip` gives every screen `XView` plus `widgets/x_view_body.dart`. All 57 such constructors in `lib.zip` list it first.
- **lib.zip rule:** View/ViewBody, `super.key` first
- **Runtime effect:** None intended: structural move. Split views keep the same text strings and translation keys as the original.
- **Checked by:** `flutter analyze` clean; full test suite; captures of screens outside the pharmacist area match the original commit (only the four search-button screens differ). Not every widget state is captured.
- **Touched in this final audit:** no

#### `lib/features/medication_reminders/presentation/views/reminders_view.dart` — +6/−109
- **Before:** `RemindersView`
- **Now:** split into View + ViewBody: `RemindersView`
- **Changed:** Separated into a thin view and its body. Import lines updated.
- **Why:** `lib.zip` gives every screen `XView` plus `widgets/x_view_body.dart`.
- **lib.zip rule:** View/ViewBody
- **Runtime effect:** None intended: structural move. Split views keep the same text strings and translation keys as the original.
- **Checked by:** `flutter analyze` clean; full test suite; captures of screens outside the pharmacist area match the original commit (only the four search-button screens differ). Not every widget state is captured.
- **Touched in this final audit:** no

#### `lib/features/medication_reminders/presentation/views/widgets/reminder_row.dart` — +4/−4
- **Before:** `ReminderRow`
- **Now:** constructor/argument style only: `ReminderRow`
- **Changed:** Import lines updated.
- **Why:** Follows the files it depends on to their new places and constructor style.
- **lib.zip rule:** consistency of imports and call sites
- **Runtime effect:** None: declarations are unchanged apart from names or argument style.
- **Checked by:** `flutter analyze` clean; full test suite; captures of screens outside the pharmacist area match the original commit (only the four search-button screens differ). Not every widget state is captured.
- **Touched in this final audit:** no

### medications

#### `lib/features/medications/domain/entities/drug.dart` — +18/−0
- **Before:** `DrugSummary`, `DrugDetails`
- **Now:** unchanged: `DrugSummary`; new: `DrugProduct`; code changed: `DrugDetails` (+3/−0 lines)
- **Changed:** Added `DrugProduct` and `DrugDetails.products`.
- **Why:** Drug Guide shows listed strengths and forms.
- **lib.zip rule:** consistency of imports and call sites
- **Runtime effect:** New data read from the existing drug details response.
- **Checked by:** `flutter analyze` clean; full test suite; the logged API requests are identical in both screen comparisons.
- **Touched in this final audit:** no

#### `lib/features/medications/presentation/views/medication_details_view.dart` — +3/−114
- **Before:** `MedicationDetailsView`, `_MedicationBody`
- **Now:** split into View + ViewBody: `MedicationDetailsView`
- **Changed:** `NavyTheme` and `AppScaffold` moved from the body into the view. Separated into a thin view and its body. Import lines updated.
- **Why:** Page frame in the view. `lib.zip` gives every screen `XView` plus `widgets/x_view_body.dart`.
- **lib.zip rule:** View/ViewBody
- **Runtime effect:** None intended.
- **Checked by:** `flutter analyze` clean; full test suite; captures of screens outside the pharmacist area match the original commit (only the four search-button screens differ). Not every widget state is captured.
- **Touched in this final audit:** no

#### `lib/features/medications/presentation/views/medications_view.dart` — +2/−34
- **Before:** `MedicationsView`
- **Now:** split into View + ViewBody: `MedicationsView`
- **Changed:** Separated into a thin view and its body. Import lines updated.
- **Why:** `lib.zip` gives every screen `XView` plus `widgets/x_view_body.dart`.
- **lib.zip rule:** View/ViewBody
- **Runtime effect:** None intended: structural move. Split views keep the same text strings and translation keys as the original.
- **Checked by:** `flutter analyze` clean; full test suite; captures of screens outside the pharmacist area match the original commit (only the four search-button screens differ). Not every widget state is captured.
- **Touched in this final audit:** no

#### `lib/features/medications/presentation/views/widgets/medication_card.dart` — +4/−36
- **Before:** `MedicationCard`, `_TakenBetween`
- **Now:** constructor/argument style only: `MedicationCard`
- **Changed:** Import lines updated.
- **Why:** Follows the files it depends on to their new places and constructor style.
- **lib.zip rule:** consistency of imports and call sites
- **Runtime effect:** None: declarations are unchanged apart from names or argument style.
- **Checked by:** `flutter analyze` clean; full test suite; captures of screens outside the pharmacist area match the original commit (only the four search-button screens differ). Not every widget state is captured.
- **Touched in this final audit:** no

#### `lib/features/medications/presentation/views/widgets/medication_fact_row.dart` — +2/−2
- **Before:** `MedicationFactRow`
- **Now:** constructor/argument style only: `MedicationFactRow`
- **Changed:** Import lines updated.
- **Why:** Follows the files it depends on to their new places and constructor style.
- **lib.zip rule:** consistency of imports and call sites
- **Runtime effect:** None: declarations are unchanged apart from names or argument style.
- **Checked by:** `flutter analyze` clean; full test suite; captures of screens outside the pharmacist area match the original commit (only the four search-button screens differ). Not every widget state is captured.
- **Touched in this final audit:** no

#### `lib/features/medications/presentation/views/widgets/medication_hero.dart` — +1/−1
- **Before:** `MedicationHero`
- **Now:** unchanged: `MedicationHero`
- **Changed:** Import lines updated.
- **Why:** Follows the files it depends on to their new places and constructor style.
- **lib.zip rule:** consistency of imports and call sites
- **Runtime effect:** None: declarations are unchanged apart from names or argument style.
- **Checked by:** `flutter analyze` clean; full test suite; captures of screens outside the pharmacist area match the original commit (only the four search-button screens differ). Not every widget state is captured.
- **Touched in this final audit:** no

### notifications

#### `lib/features/notifications/presentation/views/notification_settings_view.dart` — +2/−154
- **Before:** `NotificationSettingsView`, `_PreferenceRow`
- **Now:** split into View + ViewBody: `NotificationSettingsView`
- **Changed:** Separated into a thin view and its body. Import lines updated.
- **Why:** `lib.zip` gives every screen `XView` plus `widgets/x_view_body.dart`.
- **lib.zip rule:** View/ViewBody
- **Runtime effect:** None intended: structural move. Split views keep the same text strings and translation keys as the original.
- **Checked by:** `flutter analyze` clean; full test suite; captures of screens outside the pharmacist area match the original commit (only the four search-button screens differ). Not every widget state is captured.
- **Touched in this final audit:** no

#### `lib/features/notifications/presentation/views/notifications_view.dart` — +3/−76
- **Before:** `NotificationsView`, `_NotificationsViewState`
- **Now:** split into View + ViewBody: `NotificationsView`
- **Changed:** Separated into a thin view and its body. Import lines updated.
- **Why:** `lib.zip` gives every screen `XView` plus `widgets/x_view_body.dart`.
- **lib.zip rule:** View/ViewBody
- **Runtime effect:** None intended: structural move. Split views keep the same text strings and translation keys as the original.
- **Checked by:** `flutter analyze` clean; full test suite; captures of screens outside the pharmacist area match the original commit (only the four search-button screens differ). Not every widget state is captured.
- **Touched in this final audit:** no

#### `lib/features/notifications/presentation/views/widgets/notification_card.dart` — +2/−2
- **Before:** `NotificationCard`
- **Now:** constructor/argument style only: `NotificationCard`
- **Changed:** Import lines updated.
- **Why:** Follows the files it depends on to their new places and constructor style.
- **lib.zip rule:** consistency of imports and call sites
- **Runtime effect:** None: declarations are unchanged apart from names or argument style.
- **Checked by:** `flutter analyze` clean; full test suite; captures of screens outside the pharmacist area match the original commit (only the four search-button screens differ). Not every widget state is captured.
- **Touched in this final audit:** no

#### `lib/features/notifications/presentation/views/widgets/notification_filter_bar.dart` — +4/−48
- **Before:** `NotificationFilterBar`, `_Filter`
- **Now:** constructor/argument style only: `NotificationFilterBar`
- **Changed:** Import lines updated.
- **Why:** Follows the files it depends on to their new places and constructor style.
- **lib.zip rule:** consistency of imports and call sites
- **Runtime effect:** None: declarations are unchanged apart from names or argument style.
- **Checked by:** `flutter analyze` clean; full test suite; captures of screens outside the pharmacist area match the original commit (only the four search-button screens differ). Not every widget state is captured.
- **Touched in this final audit:** no

### onboarding

#### `lib/features/onboarding/data/repos/onboarding_repo_impl.dart` — +5/−5
- **Before:** `OnboardingRepoImpl`
- **Now:** constructor/argument style only: `OnboardingRepoImpl`
- **Changed:** Constructor takes named arguments, and its callers match: `OnboardingRepoImpl` (fields `_local`→`onboardingLocal`). Import lines updated.
- **Why:** `lib.zip` injects by named argument with descriptive field names.
- **lib.zip rule:** named injection
- **Runtime effect:** None: declarations are unchanged apart from names or argument style.
- **Checked by:** `flutter analyze` clean; full test suite; the logged API requests are identical in both screen comparisons.
- **Touched in this final audit:** no

#### `lib/features/onboarding/presentation/views/onboarding_view.dart` — +1/−1
- **Before:** `OnboardingView`
- **Now:** constructor/argument style only: `OnboardingView`
- **Changed:** `super.key` moved to the front of the parameter list.
- **Why:** All 57 such constructors in `lib.zip` list it first.
- **lib.zip rule:** `super.key` first
- **Runtime effect:** None: declarations are unchanged apart from names or argument style.
- **Checked by:** `flutter analyze` clean; full test suite; captures of screens outside the pharmacist area match the original commit (only the four search-button screens differ). Not every widget state is captured.
- **Touched in this final audit:** no

#### `lib/features/onboarding/presentation/views/widgets/onboarding_intro_page.dart` — +2/−2
- **Before:** `OnboardingIntroPage`
- **Now:** constructor/argument style only: `OnboardingIntroPage`
- **Changed:** Import lines updated.
- **Why:** Follows the files it depends on to their new places and constructor style.
- **lib.zip rule:** consistency of imports and call sites
- **Runtime effect:** None: declarations are unchanged apart from names or argument style.
- **Checked by:** `flutter analyze` clean; full test suite; captures of screens outside the pharmacist area match the original commit (only the four search-button screens differ). Not every widget state is captured.
- **Touched in this final audit:** no

#### `lib/features/onboarding/presentation/views/widgets/onboarding_view_body.dart` — +4/−38
- **Before:** `OnboardingViewBody`, `_OnboardingViewBodyState`, `_OnboardingTopBar`
- **Now:** constructor/argument style only: `OnboardingViewBody`; identifiers renamed only: `_OnboardingViewBodyState`
- **Changed:** `super.key` moved to the front of the parameter list. Import lines updated.
- **Why:** All 57 such constructors in `lib.zip` list it first.
- **lib.zip rule:** `super.key` first
- **Runtime effect:** None: declarations are unchanged apart from names or argument style.
- **Checked by:** `flutter analyze` clean; full test suite; captures of screens outside the pharmacist area match the original commit (only the four search-button screens differ). Not every widget state is captured.
- **Touched in this final audit:** no

#### `lib/features/onboarding/presentation/views/widgets/organized_illustration.dart` — +11/−93
- **Before:** `OrganizedIllustration`, `_ScheduleCard`, `_RecordCard`
- **Now:** constructor/argument style only: `OrganizedIllustration`
- **Changed:** Import lines updated.
- **Why:** Follows the files it depends on to their new places and constructor style.
- **lib.zip rule:** consistency of imports and call sites
- **Runtime effect:** None: declarations are unchanged apart from names or argument style.
- **Checked by:** `flutter analyze` clean; full test suite; captures of screens outside the pharmacist area match the original commit (only the four search-button screens differ). Not every widget state is captured.
- **Touched in this final audit:** no

#### `lib/features/onboarding/presentation/views/widgets/prescription_illustration.dart` — +7/−153
- **Before:** `PrescriptionIllustration`, `_Header`, `_Medicine`, `_Tag`
- **Now:** constructor/argument style only: `PrescriptionIllustration`
- **Changed:** Import lines updated.
- **Why:** Follows the files it depends on to their new places and constructor style.
- **lib.zip rule:** consistency of imports and call sites
- **Runtime effect:** None: declarations are unchanged apart from names or argument style.
- **Checked by:** `flutter analyze` clean; full test suite; captures of screens outside the pharmacist area match the original commit (only the four search-button screens differ). Not every widget state is captured.
- **Touched in this final audit:** no

### patient_profile

#### `lib/features/patient_profile/domain/usecases/save_profile_use_case.dart` — +10/−14
- **Before:** `ProfileError`, `ProfileFailure`, `SaveProfileUseCase`
- **Now:** constructor/argument style only: `SaveProfileUseCase`
- **Changed:** Constructor takes named arguments, and its callers match: `SaveProfileUseCase` (fields `_profiles`→`patientProfileRepo`, `_auth`→`authRepo`). Import lines updated.
- **Why:** `lib.zip` injects by named argument with descriptive field names.
- **lib.zip rule:** named injection
- **Runtime effect:** None: declarations are unchanged apart from names or argument style.
- **Checked by:** `flutter analyze` clean; full test suite; the logged API requests are identical in both screen comparisons.
- **Touched in this final audit:** no

#### `lib/features/patient_profile/presentation/views/medical_profile_view.dart` — +2/−32
- **Before:** `MedicalProfileView`
- **Now:** split into View + ViewBody: `MedicalProfileView`
- **Changed:** Separated into a thin view and its body. Import lines updated.
- **Why:** `lib.zip` gives every screen `XView` plus `widgets/x_view_body.dart`.
- **lib.zip rule:** View/ViewBody
- **Runtime effect:** None intended: structural move. Split views keep the same text strings and translation keys as the original.
- **Checked by:** `flutter analyze` clean; full test suite; captures of screens outside the pharmacist area match the original commit (only the four search-button screens differ). Not every widget state is captured.
- **Touched in this final audit:** no

#### `lib/features/patient_profile/presentation/views/my_doctors_view.dart` — +3/−142
- **Before:** `MyDoctorsView`, `_MyDoctorsViewState`
- **Now:** split into View + ViewBody: `MyDoctorsView`
- **Changed:** Separated into a thin view and its body. Import lines updated.
- **Why:** `lib.zip` gives every screen `XView` plus `widgets/x_view_body.dart`.
- **lib.zip rule:** View/ViewBody
- **Runtime effect:** None intended: structural move. Split views keep the same text strings and translation keys as the original.
- **Checked by:** `flutter analyze` clean; full test suite; captures of screens outside the pharmacist area match the original commit (only the four search-button screens differ). Not every widget state is captured.
- **Touched in this final audit:** no

#### `lib/features/patient_profile/presentation/views/patient_id_view.dart` — +3/−110
- **Before:** `PatientIdView`
- **Now:** split into View + ViewBody: `PatientIdView`
- **Changed:** Separated into a thin view and its body. `super.key` moved to the front of the parameter list. Import lines updated.
- **Why:** `lib.zip` gives every screen `XView` plus `widgets/x_view_body.dart`. All 57 such constructors in `lib.zip` list it first.
- **lib.zip rule:** View/ViewBody, `super.key` first
- **Runtime effect:** None intended: structural move. Split views keep the same text strings and translation keys as the original.
- **Checked by:** `flutter analyze` clean; full test suite; captures of screens outside the pharmacist area match the original commit (only the four search-button screens differ). Not every widget state is captured.
- **Touched in this final audit:** no

#### `lib/features/patient_profile/presentation/views/pharmacist_access_view.dart` — +5/−181
- **Before:** `PharmacistAccessView`, `_PharmacistAccessViewState`
- **Now:** split into View + ViewBody: `PharmacistAccessView`
- **Changed:** Separated into a thin view and its body. `super.key` moved to the front of the parameter list. Import lines updated.
- **Why:** `lib.zip` gives every screen `XView` plus `widgets/x_view_body.dart`. All 57 such constructors in `lib.zip` list it first.
- **lib.zip rule:** View/ViewBody, `super.key` first
- **Runtime effect:** None intended: structural move. Split views keep the same text strings and translation keys as the original.
- **Checked by:** `flutter analyze` clean; full test suite; captures of screens outside the pharmacist area match the original commit (only the four search-button screens differ). Not every widget state is captured.
- **Touched in this final audit:** no

#### `lib/features/patient_profile/presentation/views/profile_setup_view.dart` — +5/−143
- **Before:** `ProfileSetupView`
- **Now:** split into View + ViewBody: `ProfileSetupView`
- **Changed:** The view keeps the `BlocConsumer`, `PopScope` and `AppScaffold`; `ProfileSetupViewBody(state:)` shows loading, error or the current step. Separated into a thin view and its body. `super.key` moved to the front of the parameter list. Import lines updated.
- **Why:** Page frame in the view, state-specific content in the body. `lib.zip` gives every screen `XView` plus `widgets/x_view_body.dart`. All 57 such constructors in `lib.zip` list it first.
- **lib.zip rule:** View/ViewBody, `super.key` first
- **Runtime effect:** None intended.
- **Checked by:** `flutter analyze` clean; full test suite; captures of screens outside the pharmacist area match the original commit (only the four search-button screens differ). Not every widget state is captured.
- **Touched in this final audit:** no

#### `lib/features/patient_profile/presentation/views/profile_view.dart` — +2/−104
- **Before:** `ProfileView`
- **Now:** split into View + ViewBody: `ProfileView`
- **Changed:** Separated into a thin view and its body. Import lines updated.
- **Why:** `lib.zip` gives every screen `XView` plus `widgets/x_view_body.dart`.
- **lib.zip rule:** View/ViewBody
- **Runtime effect:** None intended: structural move. Split views keep the same text strings and translation keys as the original.
- **Checked by:** `flutter analyze` clean; full test suite; captures of screens outside the pharmacist area match the original commit (only the four search-button screens differ). Not every widget state is captured.
- **Touched in this final audit:** no

#### `lib/features/patient_profile/presentation/views/widgets/about_you_step.dart` — +3/−3
- **Before:** `AboutYouStep`
- **Now:** constructor/argument style only: `AboutYouStep`
- **Changed:** `super.key` moved to the front of the parameter list. Import lines updated.
- **Why:** All 57 such constructors in `lib.zip` list it first.
- **lib.zip rule:** `super.key` first
- **Runtime effect:** None: declarations are unchanged apart from names or argument style.
- **Checked by:** `flutter analyze` clean; full test suite; captures of screens outside the pharmacist area match the original commit (only the four search-button screens differ). Not every widget state is captured.
- **Touched in this final audit:** no

#### `lib/features/patient_profile/presentation/views/widgets/catalog_picker.dart` — +2/−2
- **Before:** `CatalogPicker`, `_CatalogPickerState`
- **Now:** constructor/argument style only: `CatalogPicker`; unchanged: `_CatalogPickerState`
- **Changed:** Import lines updated.
- **Why:** Follows the files it depends on to their new places and constructor style.
- **lib.zip rule:** consistency of imports and call sites
- **Runtime effect:** None: declarations are unchanged apart from names or argument style.
- **Checked by:** `flutter analyze` clean; full test suite; captures of screens outside the pharmacist area match the original commit (only the four search-button screens differ). Not every widget state is captured.
- **Touched in this final audit:** no

#### `lib/features/patient_profile/presentation/views/widgets/conditions_step.dart` — +3/−31
- **Before:** `ConditionsStep`, `AllergiesStep`
- **Now:** code changed: `ConditionsStep` (+2/−2 lines)
- **Changed:** Searches through the cubit instead of `getIt`. `super.key` moved to the front of the parameter list. Import lines updated.
- **Why:** No service locator inside features. All 57 such constructors in `lib.zip` list it first.
- **lib.zip rule:** `super.key` first
- **Runtime effect:** None intended.
- **Checked by:** `flutter analyze` clean; full test suite; captures of screens outside the pharmacist area match the original commit (only the four search-button screens differ). Not every widget state is captured.
- **Touched in this final audit:** no

#### `lib/features/patient_profile/presentation/views/widgets/medical_profile_cards.dart` — +6/−72
- **Before:** `MedicalProfileCards`, `_MedicalInfoCard`
- **Now:** constructor/argument style only: `MedicalProfileCards`
- **Changed:** Import lines updated.
- **Why:** Follows the files it depends on to their new places and constructor style.
- **lib.zip rule:** consistency of imports and call sites
- **Runtime effect:** None: declarations are unchanged apart from names or argument style.
- **Checked by:** `flutter analyze` clean; full test suite; captures of screens outside the pharmacist area match the original commit (only the four search-button screens differ). Not every widget state is captured.
- **Touched in this final audit:** no

#### `lib/features/patient_profile/presentation/views/widgets/profile_step_header.dart` — +2/−2
- **Before:** `ProfileStepHeader`
- **Now:** constructor/argument style only: `ProfileStepHeader`
- **Changed:** Import lines updated.
- **Why:** Follows the files it depends on to their new places and constructor style.
- **lib.zip rule:** consistency of imports and call sites
- **Runtime effect:** None: declarations are unchanged apart from names or argument style.
- **Checked by:** `flutter analyze` clean; full test suite; captures of screens outside the pharmacist area match the original commit (only the four search-button screens differ). Not every widget state is captured.
- **Touched in this final audit:** no

### pharmacist

#### `lib/features/pharmacist/data/repos/pharmacist_repo_impl.dart` — +14/−13
- **Before:** `PharmacistRepoImpl`
- **Now:** code changed: `PharmacistRepoImpl` (+12/−11 lines)
- **Changed:** `getApprovedPatients({search})` forwards to the data source. Constructor takes named arguments, and its callers match: `PharmacistRepoImpl` (fields `_remote`→`pharmacistRemote`). Import lines updated.
- **Why:** Search. `lib.zip` injects by named argument with descriptive field names.
- **lib.zip rule:** named injection
- **Runtime effect:** As above.
- **Checked by:** `flutter analyze` clean; full test suite; the logged API requests are identical in both screen comparisons.
- **Touched in this final audit:** no

#### `lib/features/pharmacist/domain/repos/pharmacist_repo.dart` — +4/−1
- **Before:** `PharmacistRepo`
- **Now:** code changed: `PharmacistRepo` (+3/−1 lines)
- **Changed:** `getApprovedPatients` gained an optional `search`.
- **Why:** Search.
- **lib.zip rule:** consistency of imports and call sites
- **Runtime effect:** As above.
- **Checked by:** `flutter analyze` clean; full test suite; the logged API requests are identical in both screen comparisons.
- **Touched in this final audit:** no

#### `lib/features/pharmacist/presentation/views/access_requests_view.dart` — +4/−49
- **Before:** `AccessRequestsView`, `_AccessRequestsViewState`
- **Now:** split into View + ViewBody: `AccessRequestsView`
- **Changed:** Separated into a thin view and its body. `super.key` moved to the front of the parameter list. Import lines updated.
- **Why:** `lib.zip` gives every screen `XView` plus `widgets/x_view_body.dart`. All 57 such constructors in `lib.zip` list it first.
- **lib.zip rule:** View/ViewBody, `super.key` first
- **Runtime effect:** None intended: structural move. Split views keep the same text strings and translation keys as the original.
- **Checked by:** `flutter analyze` clean; full test suite incl. pharmacist tests; pharmacist captures identical to this audit's starting point (not compared with the original where redesigned).
- **Touched in this final audit:** no

#### `lib/features/pharmacist/presentation/views/alternative_search_view.dart` — +8/−322
- **Before:** `AlternativeSearchView`, `_AlternativeSearchViewState`, `AlternativeCompareView`
- **Now:** split into View + ViewBody: `AlternativeSearchView`
- **Changed:** Separated into a thin view and its body. Import lines updated.
- **Why:** `lib.zip` gives every screen `XView` plus `widgets/x_view_body.dart`.
- **lib.zip rule:** View/ViewBody
- **Runtime effect:** None intended: structural move. Split views keep the same text strings and translation keys as the original.
- **Checked by:** `flutter analyze` clean; full test suite incl. pharmacist tests; pharmacist captures identical to this audit's starting point (not compared with the original where redesigned).
- **Touched in this final audit:** no

#### `lib/features/pharmacist/presentation/views/dispense_view.dart` — +4/−141
- **Before:** `DispenseView`, `_DispenseForm`, `_DispenseFormState`
- **Now:** split into View + ViewBody: `DispenseView`
- **Changed:** Separated into a thin view and its body. `super.key` moved to the front of the parameter list. Import lines updated.
- **Why:** `lib.zip` gives every screen `XView` plus `widgets/x_view_body.dart`. All 57 such constructors in `lib.zip` list it first.
- **lib.zip rule:** View/ViewBody, `super.key` first
- **Runtime effect:** None intended: structural move. Split views keep the same text strings and translation keys as the original.
- **Checked by:** `flutter analyze` clean; full test suite incl. pharmacist tests; pharmacist captures identical to this audit's starting point (not compared with the original where redesigned).
- **Touched in this final audit:** no

#### `lib/features/pharmacist/presentation/views/dispensed_view.dart` — +3/−69
- **Before:** `DispensedView`
- **Now:** split into View + ViewBody: `DispensedView`
- **Changed:** Separated into a thin view and its body. `super.key` moved to the front of the parameter list. Import lines updated.
- **Why:** `lib.zip` gives every screen `XView` plus `widgets/x_view_body.dart`. All 57 such constructors in `lib.zip` list it first.
- **lib.zip rule:** View/ViewBody, `super.key` first
- **Runtime effect:** None intended: structural move. Split views keep the same text strings and translation keys as the original.
- **Checked by:** `flutter analyze` clean; full test suite incl. pharmacist tests; pharmacist captures identical to this audit's starting point (not compared with the original where redesigned).
- **Touched in this final audit:** no

#### `lib/features/pharmacist/presentation/views/lookup_patient_view.dart` — +4/−178
- **Before:** `_LookupMethod`, `LookupPatientView`, `_LookupPatientViewState`
- **Now:** split into View + ViewBody: `LookupPatientView`
- **Changed:** Thin view. Separated into a thin view and its body. `super.key` moved to the front of the parameter list. Import lines updated.
- **Why:** View/ViewBody. `lib.zip` gives every screen `XView` plus `widgets/x_view_body.dart`. All 57 such constructors in `lib.zip` list it first.
- **lib.zip rule:** View/ViewBody, `super.key` first
- **Runtime effect:** Changed on purpose.
- **Checked by:** `flutter analyze` clean; full test suite incl. pharmacist tests; pharmacist captures identical to this audit's starting point (not compared with the original where redesigned).
- **Touched in this final audit:** no

#### `lib/features/pharmacist/presentation/views/open_prescription_view.dart` — +3/−86
- **Before:** `OpenPrescriptionView`, `_OpenPrescriptionViewState`
- **Now:** split into View + ViewBody: `OpenPrescriptionView`
- **Changed:** Separated into a thin view and its body. Import lines updated.
- **Why:** `lib.zip` gives every screen `XView` plus `widgets/x_view_body.dart`.
- **lib.zip rule:** View/ViewBody
- **Runtime effect:** None intended: structural move. Split views keep the same text strings and translation keys as the original.
- **Checked by:** `flutter analyze` clean; full test suite incl. pharmacist tests; pharmacist captures identical to this audit's starting point (not compared with the original where redesigned).
- **Touched in this final audit:** no

#### `lib/features/pharmacist/presentation/views/patient_access_view.dart` — +3/−187
- **Before:** `PatientAccessView`, `_Access`
- **Now:** split into View + ViewBody: `PatientAccessView`
- **Changed:** Separated into a thin view and its body. `super.key` moved to the front of the parameter list. Import lines updated.
- **Why:** `lib.zip` gives every screen `XView` plus `widgets/x_view_body.dart`. All 57 such constructors in `lib.zip` list it first.
- **lib.zip rule:** View/ViewBody, `super.key` first
- **Runtime effect:** None intended: structural move. Split views keep the same text strings and translation keys as the original.
- **Checked by:** `flutter analyze` clean; full test suite incl. pharmacist tests; pharmacist captures identical to this audit's starting point (not compared with the original where redesigned).
- **Touched in this final audit:** no

#### `lib/features/pharmacist/presentation/views/patient_profile_view.dart` — +4/−306
- **Before:** `_ProfileSection`, `PatientProfileView`, `_PatientProfileViewState`, `_Overview`, `_Medications`, `_History`
- **Now:** split into View + ViewBody: `PatientProfileView`
- **Changed:** Thin view. Separated into a thin view and its body. `super.key` moved to the front of the parameter list. Import lines updated.
- **Why:** View/ViewBody. `lib.zip` gives every screen `XView` plus `widgets/x_view_body.dart`. All 57 such constructors in `lib.zip` list it first.
- **lib.zip rule:** View/ViewBody, `super.key` first
- **Runtime effect:** Changed on purpose.
- **Checked by:** `flutter analyze` clean; full test suite incl. pharmacist tests; pharmacist captures identical to this audit's starting point (not compared with the original where redesigned).
- **Touched in this final audit:** no

#### `lib/features/pharmacist/presentation/views/pharmacist_home_view.dart` — +30/−66
- **Before:** `PharmacistHomeView`, `_PharmacistHomeViewState`, `RecordedPrescriptionsTab`
- **Now:** code changed: `PharmacistHomeView` (+2/−1 lines), `_PharmacistHomeViewState` (+18/−9 lines)
- **Changed:** Four tabs; receives the access-requests reader; refreshes the lists the new home shows. Shell restored to the view in this audit. `super.key` moved to the front of the parameter list. Import lines updated.
- **Why:** Pharmacist design. All 57 such constructors in `lib.zip` list it first.
- **lib.zip rule:** `super.key` first
- **Runtime effect:** Changed on purpose (first round).
- **Checked by:** `flutter analyze` clean; full test suite incl. pharmacist tests; pharmacist captures identical to this audit's starting point (not compared with the original where redesigned).
- **Touched in this final audit:** no

#### `lib/features/pharmacist/presentation/views/pharmacist_safety_view.dart` — +3/−305
- **Before:** `PharmacistSafetyView`, `_Report`, `AlertSelection`, `PharmacistAlertView`
- **Now:** split into View + ViewBody: `PharmacistSafetyView`
- **Changed:** Thin view. Separated into a thin view and its body. `super.key` moved to the front of the parameter list. Import lines updated.
- **Why:** View/ViewBody. `lib.zip` gives every screen `XView` plus `widgets/x_view_body.dart`. All 57 such constructors in `lib.zip` list it first.
- **lib.zip rule:** View/ViewBody, `super.key` first
- **Runtime effect:** Labels changed on purpose.
- **Checked by:** `flutter analyze` clean; full test suite incl. pharmacist tests; pharmacist captures identical to this audit's starting point (not compared with the original where redesigned).
- **Touched in this final audit:** no

#### `lib/features/pharmacist/presentation/views/scan_access_code_view.dart` — +5/−134
- **Before:** `ScanAccessCodeView`, `_ScanAccessCodeViewState`
- **Now:** split into View + ViewBody: `ScanAccessCodeView`
- **Changed:** Keeps the two constructors and the frame; the camera logic is in the body, and the two parse functions moved to `views/helpers/`. Separated into a thin view and its body. `super.key` moved to the front of the parameter list. Import lines updated.
- **Why:** View/ViewBody and helpers. `lib.zip` gives every screen `XView` plus `widgets/x_view_body.dart`. All 57 such constructors in `lib.zip` list it first.
- **lib.zip rule:** View/ViewBody, `super.key` first
- **Runtime effect:** None intended.
- **Checked by:** `flutter analyze` clean; full test suite incl. pharmacist tests; pharmacist captures identical to this audit's starting point (not compared with the original where redesigned).
- **Touched in this final audit:** no

#### `lib/features/pharmacist/presentation/views/widgets/flow_header.dart` — +3/−6
- **Before:** `FlowStep`, `FlowHeader`
- **Now:** unchanged: `FlowStep`; code changed: `FlowHeader` (+1/−4 lines)
- **Changed:** Title uses the accent color of the other headers. Import lines updated.
- **Why:** Pharmacist design.
- **lib.zip rule:** consistency of imports and call sites
- **Runtime effect:** Changed on purpose (pharmacist only).
- **Checked by:** `flutter analyze` clean; full test suite incl. pharmacist tests; pharmacist captures identical to this audit's starting point (not compared with the original where redesigned).
- **Touched in this final audit:** no

#### `lib/features/pharmacist/presentation/views/widgets/pharmacist_navigation_bar.dart` — +3/−7
- **Before:** `PharmacistNavigationBar`
- **Now:** code changed: `PharmacistNavigationBar` (+1/−6 lines)
- **Changed:** Removed the Reports item. Import lines updated.
- **Why:** Four-tab design.
- **lib.zip rule:** consistency of imports and call sites
- **Runtime effect:** Changed on purpose.
- **Checked by:** `flutter analyze` clean; full test suite incl. pharmacist tests; pharmacist captures identical to this audit's starting point (not compared with the original where redesigned).
- **Touched in this final audit:** no

#### `lib/features/pharmacist/presentation/views/widgets/qr_camera_message.dart` — +2/−2
- **Before:** `QrCameraMessage`
- **Now:** constructor/argument style only: `QrCameraMessage`
- **Changed:** `super.key` moved to the front of the parameter list. Import lines updated.
- **Why:** All 57 such constructors in `lib.zip` list it first.
- **lib.zip rule:** `super.key` first
- **Runtime effect:** None: declarations are unchanged apart from names or argument style.
- **Checked by:** `flutter analyze` clean; full test suite incl. pharmacist tests; pharmacist captures identical to this audit's starting point (not compared with the original where redesigned).
- **Touched in this final audit:** no

### prescription_scanner

#### `lib/features/prescription_scanner/data/repos/prescription_scanner_repo_impl.dart` — +18/−13
- **Before:** `PrescriptionScannerRepoImpl`
- **Now:** constructor/argument style only: `PrescriptionScannerRepoImpl`
- **Changed:** Constructor takes named arguments, and its callers match: `PrescriptionScannerRepoImpl` (fields `_photos`→`photoLocal`, `_reader`→`fakePrescriptionScannerLocal`). Import lines updated.
- **Why:** `lib.zip` injects by named argument with descriptive field names.
- **lib.zip rule:** named injection
- **Runtime effect:** None: declarations are unchanged apart from names or argument style.
- **Checked by:** `flutter analyze` clean; full test suite; the logged API requests are identical in both screen comparisons.
- **Touched in this final audit:** no

#### `lib/features/prescription_scanner/presentation/views/scan_prescription_view.dart` — +2/−228
- **Before:** `ScanPrescriptionView`, `_Capture`, `_Extracting`, `_Unreadable`
- **Now:** split into View + ViewBody: `ScanPrescriptionView`
- **Changed:** Separated into a thin view and its body. Import lines updated.
- **Why:** `lib.zip` gives every screen `XView` plus `widgets/x_view_body.dart`.
- **lib.zip rule:** View/ViewBody
- **Runtime effect:** None intended: structural move. Split views keep the same text strings and translation keys as the original.
- **Checked by:** `flutter analyze` clean; full test suite incl. pharmacist tests; pharmacist captures identical to this audit's starting point (not compared with the original where redesigned).
- **Touched in this final audit:** no

#### `lib/features/prescription_scanner/presentation/views/widgets/extraction_progress.dart` — +3/−3
- **Before:** `ExtractionProgress`
- **Now:** constructor/argument style only: `ExtractionProgress`
- **Changed:** `super.key` moved to the front of the parameter list. Import lines updated.
- **Why:** All 57 such constructors in `lib.zip` list it first.
- **lib.zip rule:** `super.key` first
- **Runtime effect:** None: declarations are unchanged apart from names or argument style.
- **Checked by:** `flutter analyze` clean; full test suite incl. pharmacist tests; pharmacist captures identical to this audit's starting point (not compared with the original where redesigned).
- **Touched in this final audit:** no

#### `lib/features/prescription_scanner/presentation/views/widgets/practice_pictures.dart` — +2/−2
- **Before:** `PracticePictures`
- **Now:** constructor/argument style only: `PracticePictures`
- **Changed:** `super.key` moved to the front of the parameter list. Import lines updated.
- **Why:** All 57 such constructors in `lib.zip` list it first.
- **lib.zip rule:** `super.key` first
- **Runtime effect:** None: declarations are unchanged apart from names or argument style.
- **Checked by:** `flutter analyze` clean; full test suite incl. pharmacist tests; pharmacist captures identical to this audit's starting point (not compared with the original where redesigned).
- **Touched in this final audit:** no

### prescriptions

#### `lib/features/prescriptions/data/models/prescription_model.dart` — +1/−1
- **Before:** `PrescriptionModel`
- **Now:** unchanged: `PrescriptionModel`
- **Changed:** Import lines updated.
- **Why:** Follows the files it depends on to their new places and constructor style.
- **lib.zip rule:** consistency of imports and call sites
- **Runtime effect:** None: declarations are unchanged apart from names or argument style.
- **Checked by:** `flutter analyze` clean; full test suite; the logged API requests are identical in both screen comparisons.
- **Touched in this final audit:** no

#### `lib/features/prescriptions/data/repos/prescriptions_repo_impl.dart` — +14/−14
- **Before:** `PrescriptionsRepoImpl`
- **Now:** constructor/argument style only: `PrescriptionsRepoImpl`
- **Changed:** Constructor takes named arguments, and its callers match: `PrescriptionsRepoImpl` (fields `_remote`→`prescriptionsRemote`). Import lines updated.
- **Why:** `lib.zip` injects by named argument with descriptive field names.
- **lib.zip rule:** named injection
- **Runtime effect:** None: declarations are unchanged apart from names or argument style.
- **Checked by:** `flutter analyze` clean; full test suite; the logged API requests are identical in both screen comparisons.
- **Touched in this final audit:** no

#### `lib/features/prescriptions/domain/usecases/get_prescription_details_use_case.dart` — +3/−3
- **Before:** `GetPrescriptionDetailsUseCase`
- **Now:** constructor/argument style only: `GetPrescriptionDetailsUseCase`
- **Changed:** Constructor takes named arguments, and its callers match: `GetPrescriptionDetailsUseCase` (fields `_prescriptions`→`prescriptionsRepo`).
- **Why:** `lib.zip` injects by named argument with descriptive field names.
- **lib.zip rule:** named injection
- **Runtime effect:** None: declarations are unchanged apart from names or argument style.
- **Checked by:** `flutter analyze` clean; full test suite; the logged API requests are identical in both screen comparisons.
- **Touched in this final audit:** no

#### `lib/features/prescriptions/presentation/views/clinical_prescription_view.dart` — +9/−400
- **Before:** `ClinicalPrescriptionView`, `_Body`, `_ItemCard`, `_DispensingHistory`, `_CancelDialog`, `_CancelDialogState`
- **Now:** split into View + ViewBody: `ClinicalPrescriptionView`
- **Changed:** Separated into a thin view and its body. Import lines updated.
- **Why:** `lib.zip` gives every screen `XView` plus `widgets/x_view_body.dart`.
- **lib.zip rule:** View/ViewBody
- **Runtime effect:** None intended: structural move. Split views keep the same text strings and translation keys as the original.
- **Checked by:** `flutter analyze` clean; full test suite; captures of screens outside the pharmacist area match the original commit (only the four search-button screens differ). Not every widget state is captured.
- **Touched in this final audit:** no

#### `lib/features/prescriptions/presentation/views/prescription_details_view.dart` — +3/−114
- **Before:** `PrescriptionDetailsView`, `_DetailsBody`
- **Now:** split into View + ViewBody: `PrescriptionDetailsView`
- **Changed:** `NavyTheme` and `AppScaffold` moved from the body into the view. Separated into a thin view and its body. Import lines updated.
- **Why:** Page frame in the view. `lib.zip` gives every screen `XView` plus `widgets/x_view_body.dart`.
- **lib.zip rule:** View/ViewBody
- **Runtime effect:** None intended.
- **Checked by:** `flutter analyze` clean; full test suite; captures of screens outside the pharmacist area match the original commit (only the four search-button screens differ). Not every widget state is captured.
- **Touched in this final audit:** no

#### `lib/features/prescriptions/presentation/views/prescription_form_view.dart` — +11/−226
- **Before:** `PrescribedPatient`, `PrescriptionFormView`, `_PrescriptionFormViewState`
- **Now:** unchanged: `PrescribedPatient`; split into View + ViewBody: `PrescriptionFormView`
- **Changed:** Separated into a thin view and its body. Import lines updated.
- **Why:** `lib.zip` gives every screen `XView` plus `widgets/x_view_body.dart`.
- **lib.zip rule:** View/ViewBody
- **Runtime effect:** None intended: structural move. Split views keep the same text strings and translation keys as the original.
- **Checked by:** `flutter analyze` clean; full test suite; captures of screens outside the pharmacist area match the original commit (only the four search-button screens differ). Not every widget state is captured.
- **Touched in this final audit:** no

#### `lib/features/prescriptions/presentation/views/prescription_item_form_view.dart` — +4/−354
- **Before:** `editPrescriptionItem`, `PrescriptionItemFormView`, `_PrescriptionItemFormViewState`, `_SearchResults`
- **Now:** split into View + ViewBody: `PrescriptionItemFormView`
- **Changed:** Separated into a thin view and its body. `super.key` moved to the front of the parameter list. Import lines updated.
- **Why:** `lib.zip` gives every screen `XView` plus `widgets/x_view_body.dart`. All 57 such constructors in `lib.zip` list it first.
- **lib.zip rule:** View/ViewBody, `super.key` first
- **Runtime effect:** None intended: structural move. Split views keep the same text strings and translation keys as the original.
- **Checked by:** `flutter analyze` clean; full test suite; captures of screens outside the pharmacist area match the original commit (only the four search-button screens differ). Not every widget state is captured.
- **Touched in this final audit:** no

#### `lib/features/prescriptions/presentation/views/prescriptions_view.dart` — +2/−16
- **Before:** `PrescriptionsView`
- **Now:** split into View + ViewBody: `PrescriptionsView`
- **Changed:** Separated into a thin view and its body. Import lines updated.
- **Why:** `lib.zip` gives every screen `XView` plus `widgets/x_view_body.dart`.
- **lib.zip rule:** View/ViewBody
- **Runtime effect:** None intended: structural move. Split views keep the same text strings and translation keys as the original.
- **Checked by:** `flutter analyze` clean; full test suite; captures of screens outside the pharmacist area match the original commit (only the four search-button screens differ). Not every widget state is captured.
- **Touched in this final audit:** no

#### `lib/features/prescriptions/presentation/views/widgets/photo_viewer.dart` — +2/−6
- **Before:** `showPhotoViewer`, `_PhotoViewer`
- **Now:** constructor/argument style only: `PhotoViewer`
- **Changed:** Constructor takes named arguments, and its callers match: `PhotoViewer`.
- **Why:** `lib.zip` injects by named argument with descriptive field names.
- **lib.zip rule:** named injection
- **Runtime effect:** None: declarations are unchanged apart from names or argument style.
- **Checked by:** `flutter analyze` clean; full test suite; captures of screens outside the pharmacist area match the original commit (only the four search-button screens differ). Not every widget state is captured.
- **Touched in this final audit:** no

#### `lib/features/prescriptions/presentation/views/widgets/prescription_card.dart` — +2/−2
- **Before:** `PrescriptionCard`
- **Now:** constructor/argument style only: `PrescriptionCard`
- **Changed:** Import lines updated.
- **Why:** Follows the files it depends on to their new places and constructor style.
- **lib.zip rule:** consistency of imports and call sites
- **Runtime effect:** None: declarations are unchanged apart from names or argument style.
- **Checked by:** `flutter analyze` clean; full test suite; captures of screens outside the pharmacist area match the original commit (only the four search-button screens differ). Not every widget state is captured.
- **Touched in this final audit:** no

#### `lib/features/prescriptions/presentation/views/widgets/prescription_items_editor.dart` — +4/−4
- **Before:** `PrescriptionItemsEditor`
- **Now:** constructor/argument style only: `PrescriptionItemsEditor`
- **Changed:** Import lines updated.
- **Why:** Follows the files it depends on to their new places and constructor style.
- **lib.zip rule:** consistency of imports and call sites
- **Runtime effect:** None: declarations are unchanged apart from names or argument style.
- **Checked by:** `flutter analyze` clean; full test suite; captures of screens outside the pharmacist area match the original commit (only the four search-button screens differ). Not every widget state is captured.
- **Touched in this final audit:** no

#### `lib/features/prescriptions/presentation/views/widgets/prescription_list.dart` — +2/−2
- **Before:** `PrescriptionList`
- **Now:** constructor/argument style only: `PrescriptionList`
- **Changed:** `super.key` moved to the front of the parameter list. Import lines updated.
- **Why:** All 57 such constructors in `lib.zip` list it first.
- **lib.zip rule:** `super.key` first
- **Runtime effect:** None: declarations are unchanged apart from names or argument style.
- **Checked by:** `flutter analyze` clean; full test suite; captures of screens outside the pharmacist area match the original commit (only the four search-button screens differ). Not every widget state is captured.
- **Touched in this final audit:** no

#### `lib/features/prescriptions/presentation/views/widgets/prescription_medication_tile.dart` — +3/−3
- **Before:** `PrescriptionMedicationTile`
- **Now:** constructor/argument style only: `PrescriptionMedicationTile`
- **Changed:** Import lines updated.
- **Why:** Follows the files it depends on to their new places and constructor style.
- **lib.zip rule:** consistency of imports and call sites
- **Runtime effect:** None: declarations are unchanged apart from names or argument style.
- **Checked by:** `flutter analyze` clean; full test suite; captures of screens outside the pharmacist area match the original commit (only the four search-button screens differ). Not every widget state is captured.
- **Touched in this final audit:** no

#### `lib/features/prescriptions/presentation/views/widgets/prescription_preview.dart` — +3/−3
- **Before:** `PrescriptionPreview`
- **Now:** constructor/argument style only: `PrescriptionPreview`
- **Changed:** `super.key` moved to the front of the parameter list. Import lines updated.
- **Why:** All 57 such constructors in `lib.zip` list it first.
- **lib.zip rule:** `super.key` first
- **Runtime effect:** None: declarations are unchanged apart from names or argument style.
- **Checked by:** `flutter analyze` clean; full test suite; captures of screens outside the pharmacist area match the original commit (only the four search-button screens differ). Not every widget state is captured.
- **Touched in this final audit:** no

#### `lib/features/prescriptions/presentation/views/widgets/prescription_summary_card.dart` — +2/−2
- **Before:** `PrescriptionSummaryCard`
- **Now:** constructor/argument style only: `PrescriptionSummaryCard`
- **Changed:** `super.key` moved to the front of the parameter list. Import lines updated.
- **Why:** All 57 such constructors in `lib.zip` list it first.
- **lib.zip rule:** `super.key` first
- **Runtime effect:** None: declarations are unchanged apart from names or argument style.
- **Checked by:** `flutter analyze` clean; full test suite; captures of screens outside the pharmacist area match the original commit (only the four search-button screens differ). Not every widget state is captured.
- **Touched in this final audit:** no

#### `lib/features/prescriptions/presentation/views/widgets/prescription_tile.dart` — +4/−4
- **Before:** `PrescriptionTile`
- **Now:** constructor/argument style only: `PrescriptionTile`
- **Changed:** Import lines updated.
- **Why:** Follows the files it depends on to their new places and constructor style.
- **lib.zip rule:** consistency of imports and call sites
- **Runtime effect:** None: declarations are unchanged apart from names or argument style.
- **Checked by:** `flutter analyze` clean; full test suite; captures of screens outside the pharmacist area match the original commit (only the four search-button screens differ). Not every widget state is captured.
- **Touched in this final audit:** no

### settings

#### `lib/features/settings/presentation/views/about_view.dart` — +2/−79
- **Before:** `AboutView`
- **Now:** split into View + ViewBody: `AboutView`
- **Changed:** Separated into a thin view and its body. Import lines updated.
- **Why:** `lib.zip` gives every screen `XView` plus `widgets/x_view_body.dart`.
- **lib.zip rule:** View/ViewBody
- **Runtime effect:** None intended: structural move. Split views keep the same text strings and translation keys as the original.
- **Checked by:** `flutter analyze` clean; full test suite; captures of screens outside the pharmacist area match the original commit (only the four search-button screens differ). Not every widget state is captured.
- **Touched in this final audit:** no

#### `lib/features/settings/presentation/views/account_settings_view.dart` — +3/−139
- **Before:** `AccountSettingsView`, `_AccountSettingsViewState`
- **Now:** split into View + ViewBody: `AccountSettingsView`
- **Changed:** Separated into a thin view and its body. Import lines updated.
- **Why:** `lib.zip` gives every screen `XView` plus `widgets/x_view_body.dart`.
- **lib.zip rule:** View/ViewBody
- **Runtime effect:** None intended: structural move. Split views keep the same text strings and translation keys as the original.
- **Checked by:** `flutter analyze` clean; full test suite; captures of screens outside the pharmacist area match the original commit (only the four search-button screens differ). Not every widget state is captured.
- **Touched in this final audit:** no

#### `lib/features/settings/presentation/views/appearance_view.dart` — +2/−63
- **Before:** `AppearanceView`
- **Now:** split into View + ViewBody: `AppearanceView`
- **Changed:** Separated into a thin view and its body. Import lines updated.
- **Why:** `lib.zip` gives every screen `XView` plus `widgets/x_view_body.dart`.
- **lib.zip rule:** View/ViewBody
- **Runtime effect:** None intended: structural move. Split views keep the same text strings and translation keys as the original.
- **Checked by:** `flutter analyze` clean; full test suite; captures of screens outside the pharmacist area match the original commit (only the four search-button screens differ). Not every widget state is captured.
- **Touched in this final audit:** no

#### `lib/features/settings/presentation/views/contact_us_view.dart` — +3/−121
- **Before:** `ContactUsView`, `_ContactUsViewState`
- **Now:** split into View + ViewBody: `ContactUsView`
- **Changed:** Separated into a thin view and its body. Import lines updated.
- **Why:** `lib.zip` gives every screen `XView` plus `widgets/x_view_body.dart`.
- **lib.zip rule:** View/ViewBody
- **Runtime effect:** None intended: structural move. Split views keep the same text strings and translation keys as the original.
- **Checked by:** `flutter analyze` clean; full test suite; captures of screens outside the pharmacist area match the original commit (only the four search-button screens differ). Not every widget state is captured.
- **Touched in this final audit:** no

#### `lib/features/settings/presentation/views/faqs_view.dart` — +3/−59
- **Before:** `FaqsView`, `_FaqsViewState`
- **Now:** split into View + ViewBody: `FaqsView`
- **Changed:** Separated into a thin view and its body. Import lines updated.
- **Why:** `lib.zip` gives every screen `XView` plus `widgets/x_view_body.dart`.
- **lib.zip rule:** View/ViewBody
- **Runtime effect:** None intended: structural move. Split views keep the same text strings and translation keys as the original.
- **Checked by:** `flutter analyze` clean; full test suite; captures of screens outside the pharmacist area match the original commit (only the four search-button screens differ). Not every widget state is captured.
- **Touched in this final audit:** no

#### `lib/features/settings/presentation/views/help_support_view.dart` — +2/−51
- **Before:** `HelpSupportView`
- **Now:** split into View + ViewBody: `HelpSupportView`
- **Changed:** Separated into a thin view and its body. Import lines updated.
- **Why:** `lib.zip` gives every screen `XView` plus `widgets/x_view_body.dart`.
- **lib.zip rule:** View/ViewBody
- **Runtime effect:** None intended: structural move. Split views keep the same text strings and translation keys as the original.
- **Checked by:** `flutter analyze` clean; full test suite; captures of screens outside the pharmacist area match the original commit (only the four search-button screens differ). Not every widget state is captured.
- **Touched in this final audit:** no

#### `lib/features/settings/presentation/views/report_issue_view.dart` — +3/−98
- **Before:** `ReportIssueView`, `_ReportIssueViewState`
- **Now:** split into View + ViewBody: `ReportIssueView`
- **Changed:** Separated into a thin view and its body. Import lines updated.
- **Why:** `lib.zip` gives every screen `XView` plus `widgets/x_view_body.dart`.
- **lib.zip rule:** View/ViewBody
- **Runtime effect:** None intended: structural move. Split views keep the same text strings and translation keys as the original.
- **Checked by:** `flutter analyze` clean; full test suite; captures of screens outside the pharmacist area match the original commit (only the four search-button screens differ). Not every widget state is captured.
- **Touched in this final audit:** no

#### `lib/features/settings/presentation/views/widgets/delete_account_tile.dart` — +2/−2
- **Before:** `DeleteAccountTile`
- **Now:** constructor/argument style only: `DeleteAccountTile`
- **Changed:** `super.key` moved to the front of the parameter list. Import lines updated.
- **Why:** All 57 such constructors in `lib.zip` list it first.
- **lib.zip rule:** `super.key` first
- **Runtime effect:** None: declarations are unchanged apart from names or argument style.
- **Checked by:** `flutter analyze` clean; full test suite; captures of screens outside the pharmacist area match the original commit (only the four search-button screens differ). Not every widget state is captured.
- **Touched in this final audit:** no

#### `lib/features/settings/presentation/views/widgets/editable_field.dart` — +2/−2
- **Before:** `EditableField`, `_EditableFieldState`
- **Now:** constructor/argument style only: `EditableField`; unchanged: `_EditableFieldState`
- **Changed:** Import lines updated.
- **Why:** Follows the files it depends on to their new places and constructor style.
- **lib.zip rule:** consistency of imports and call sites
- **Runtime effect:** None: declarations are unchanged apart from names or argument style.
- **Checked by:** `flutter analyze` clean; full test suite; captures of screens outside the pharmacist area match the original commit (only the four search-button screens differ). Not every widget state is captured.
- **Touched in this final audit:** no

#### `lib/features/settings/presentation/views/widgets/faq_category_card.dart` — +2/−2
- **Before:** `FaqCategoryCard`, `_FaqCategoryCardState`
- **Now:** constructor/argument style only: `FaqCategoryCard`; unchanged: `_FaqCategoryCardState`
- **Changed:** Import lines updated.
- **Why:** Follows the files it depends on to their new places and constructor style.
- **lib.zip rule:** consistency of imports and call sites
- **Runtime effect:** None: declarations are unchanged apart from names or argument style.
- **Checked by:** `flutter analyze` clean; full test suite; captures of screens outside the pharmacist area match the original commit (only the four search-button screens differ). Not every widget state is captured.
- **Touched in this final audit:** no

#### `lib/features/settings/presentation/views/widgets/faq_question_tile.dart` — +2/−2
- **Before:** `FaqQuestionTile`, `_FaqQuestionTileState`
- **Now:** constructor/argument style only: `FaqQuestionTile`; unchanged: `_FaqQuestionTileState`
- **Changed:** Import lines updated.
- **Why:** Follows the files it depends on to their new places and constructor style.
- **lib.zip rule:** consistency of imports and call sites
- **Runtime effect:** None: declarations are unchanged apart from names or argument style.
- **Checked by:** `flutter analyze` clean; full test suite; captures of screens outside the pharmacist area match the original commit (only the four search-button screens differ). Not every widget state is captured.
- **Touched in this final audit:** no

#### `lib/features/settings/presentation/views/widgets/issue_category_picker.dart` — +3/−3
- **Before:** `IssueCategoryPicker`, `_IssueCategoryPickerState`
- **Now:** constructor/argument style only: `IssueCategoryPicker`, `_IssueCategoryPickerState`
- **Changed:** Import lines updated.
- **Why:** Follows the files it depends on to their new places and constructor style.
- **lib.zip rule:** consistency of imports and call sites
- **Runtime effect:** None: declarations are unchanged apart from names or argument style.
- **Checked by:** `flutter analyze` clean; full test suite; captures of screens outside the pharmacist area match the original commit (only the four search-button screens differ). Not every widget state is captured.
- **Touched in this final audit:** no

#### `lib/features/settings/presentation/views/widgets/language_option.dart` — +2/−2
- **Before:** `LanguageOption`
- **Now:** constructor/argument style only: `LanguageOption`
- **Changed:** Import lines updated.
- **Why:** Follows the files it depends on to their new places and constructor style.
- **lib.zip rule:** consistency of imports and call sites
- **Runtime effect:** None: declarations are unchanged apart from names or argument style.
- **Checked by:** `flutter analyze` clean; full test suite; captures of screens outside the pharmacist area match the original commit (only the four search-button screens differ). Not every widget state is captured.
- **Touched in this final audit:** no

#### `lib/features/settings/presentation/views/widgets/log_out_button.dart` — +2/−2
- **Before:** `LogOutButton`
- **Now:** unchanged: `LogOutButton`
- **Changed:** Import lines updated.
- **Why:** Follows the files it depends on to their new places and constructor style.
- **lib.zip rule:** consistency of imports and call sites
- **Runtime effect:** None: declarations are unchanged apart from names or argument style.
- **Checked by:** `flutter analyze` clean; full test suite; captures of screens outside the pharmacist area match the original commit (only the four search-button screens differ). Not every widget state is captured.
- **Touched in this final audit:** no

#### `lib/features/settings/presentation/views/widgets/option_tile.dart` — +2/−2
- **Before:** `OptionTile`
- **Now:** constructor/argument style only: `OptionTile`
- **Changed:** Import lines updated.
- **Why:** Follows the files it depends on to their new places and constructor style.
- **lib.zip rule:** consistency of imports and call sites
- **Runtime effect:** None: declarations are unchanged apart from names or argument style.
- **Checked by:** `flutter analyze` clean; full test suite; captures of screens outside the pharmacist area match the original commit (only the four search-button screens differ). Not every widget state is captured.
- **Touched in this final audit:** no

#### `lib/features/settings/presentation/views/widgets/photo_editor.dart` — +2/−2
- **Before:** `PhotoEditor`
- **Now:** constructor/argument style only: `PhotoEditor`
- **Changed:** `super.key` moved to the front of the parameter list. Import lines updated.
- **Why:** All 57 such constructors in `lib.zip` list it first.
- **lib.zip rule:** `super.key` first
- **Runtime effect:** None: declarations are unchanged apart from names or argument style.
- **Checked by:** `flutter analyze` clean; full test suite; captures of screens outside the pharmacist area match the original commit (only the four search-button screens differ). Not every widget state is captured.
- **Touched in this final audit:** no

#### `lib/features/settings/presentation/views/widgets/theme_option.dart` — +3/−3
- **Before:** `ThemeOption`
- **Now:** constructor/argument style only: `ThemeOption`
- **Changed:** Import lines updated.
- **Why:** Follows the files it depends on to their new places and constructor style.
- **lib.zip rule:** consistency of imports and call sites
- **Runtime effect:** None: declarations are unchanged apart from names or argument style.
- **Checked by:** `flutter analyze` clean; full test suite; captures of screens outside the pharmacist area match the original commit (only the four search-button screens differ). Not every widget state is captured.
- **Touched in this final audit:** no

### tests

#### `test/admin_test.dart` — +7/−4
- **Before:** `_erasures`, `_erase`, `_doctor`, `_pharmacist`, `_request`, `_nobody`, `_installDoctors`, `_all`, `_doctorLookups`, `_install`, `_signIn`, `_refused`, `main`
- **Now:** unchanged: `_erasures`, `_erase`, `_doctor`, `_pharmacist`, `_request`, `_nobody`, `_installDoctors`, `_all`, `_doctorLookups`, `_install`, `_signIn`, `_refused`, `main`
- **Changed:** Import lines updated.
- **Why:** Follows the files it depends on to their new places and constructor style.
- **lib.zip rule:** consistency of imports and call sites
- **Runtime effect:** None (test code).
- **Checked by:** The file is a test; the whole suite passed (217 passed, 4 live tests skipped by default).
- **Touched in this final audit:** no

#### `test/api_and_auth_test.dart` — +125/−89
- **Before:** `main`
- **Now:** constructor/argument style only: `main`
- **Changed:** Import lines updated.
- **Why:** Follows the files it depends on to their new places and constructor style.
- **lib.zip rule:** consistency of imports and call sites
- **Runtime effect:** None (test code).
- **Checked by:** The file is a test; the whole suite passed (217 passed, 4 live tests skipped by default).
- **Touched in this final audit:** no

#### `test/app_flow_test.dart` — +67/−39
- **Before:** `_smallPhone`, `_signIn`, `_enter`, `main`
- **Now:** unchanged: `_smallPhone`, `_signIn`, `_enter`; code changed: `main` (+39/−11 lines)
- **Changed:** Updated imports and constructor calls; added the search and drug screens to the layout sweep. Import lines updated.
- **Why:** Follows the files it depends on to their new places and constructor style.
- **lib.zip rule:** consistency of imports and call sites
- **Runtime effect:** None (test code).
- **Checked by:** The file is a test; the whole suite passed (217 passed, 4 live tests skipped by default).
- **Touched in this final audit:** no

#### `test/clinical_test.dart` — +90/−27
- **Before:** `_error`, `_item`, `main`
- **Now:** unchanged: `_error`, `_item`; constructor/argument style only: `main`
- **Changed:** Import lines updated.
- **Why:** Follows the files it depends on to their new places and constructor style.
- **lib.zip rule:** consistency of imports and call sites
- **Runtime effect:** None (test code).
- **Checked by:** The file is a test; the whole suite passed (217 passed, 4 live tests skipped by default).
- **Touched in this final audit:** no

#### `test/doctor_reviews_test.dart` — +4/−4
- **Before:** `_queue`, `_approve`, `_reject`, `_suggestion`, `_page`, `_install`, `_signInDoctor`, `_answerDialog`, `main`
- **Now:** unchanged: `_queue`, `_approve`, `_reject`, `_suggestion`, `_page`, `_install`, `_signInDoctor`, `_answerDialog`, `main`
- **Changed:** Import lines updated.
- **Why:** Follows the files it depends on to their new places and constructor style.
- **lib.zip rule:** consistency of imports and call sites
- **Runtime effect:** None (test code).
- **Checked by:** The file is a test; the whole suite passed (217 passed, 4 live tests skipped by default).
- **Touched in this final audit:** no

#### `test/helpers/fake_api.dart` — +25/−13
- **Before:** `FakeRequest`, `FakeResponse`, `FakeHandler`, `FakeApi`, `fakeApiClient`
- **Now:** unchanged: `FakeRequest`, `FakeResponse`, `FakeHandler`; constructor/argument style only: `FakeApi`, `fakeApiClient`
- **Changed:** Import lines updated.
- **Why:** Follows the files it depends on to their new places and constructor style.
- **lib.zip rule:** consistency of imports and call sites
- **Runtime effect:** None (test code).
- **Checked by:** The file is a test; the whole suite passed (217 passed, 4 live tests skipped by default).
- **Touched in this final audit:** no

#### `test/helpers/fake_camera.dart` — +2/−2
- **Before:** `FakePhotos`, `FakeQrCamera`, `_FakePreview`, `_FakePreviewState`
- **Now:** identifiers renamed only: `FakePhotos`; unchanged: `FakeQrCamera`, `_FakePreview`, `_FakePreviewState`
- **Changed:** Import lines updated.
- **Why:** Follows the files it depends on to their new places and constructor style.
- **lib.zip rule:** consistency of imports and call sites
- **Runtime effect:** None (test code).
- **Checked by:** The file is a test; the whole suite passed (217 passed, 4 live tests skipped by default).
- **Touched in this final audit:** no

#### `test/helpers/fake_scheduler.dart` — +1/−1
- **Before:** `FakeReminderScheduler`
- **Now:** unchanged: `FakeReminderScheduler`
- **Changed:** Import lines updated.
- **Why:** Follows the files it depends on to their new places and constructor style.
- **lib.zip rule:** consistency of imports and call sites
- **Runtime effect:** None (test code).
- **Checked by:** The file is a test; the whole suite passed (217 passed, 4 live tests skipped by default).
- **Touched in this final audit:** no

#### `test/helpers/sample_backend.dart` — +7/−4
- **Before:** `SampleBackend`
- **Now:** constructor/argument style only: `SampleBackend`
- **Changed:** Only import lines or formatting changed.
- **Why:** Follows the files it depends on to their new places and constructor style.
- **lib.zip rule:** consistency of imports and call sites
- **Runtime effect:** None (test code).
- **Checked by:** The file is a test; the whole suite passed (217 passed, 4 live tests skipped by default).
- **Touched in this final audit:** no

#### `test/helpers/screen_actions.dart` — +1/−1
- **Before:** `phone`, `settle`, `openApp`, `routerOf`, `locationOf`, `reveal`, `tapShown`, `tapText`, `scrollThrough`
- **Now:** unchanged: `phone`, `settle`, `openApp`, `routerOf`, `locationOf`, `reveal`, `tapShown`, `tapText`, `scrollThrough`
- **Changed:** Import lines updated.
- **Why:** Follows the files it depends on to their new places and constructor style.
- **lib.zip rule:** consistency of imports and call sites
- **Runtime effect:** None (test code).
- **Checked by:** The file is a test; the whole suite passed (217 passed, 4 live tests skipped by default).
- **Touched in this final audit:** no

#### `test/helpers/test_app.dart` — +4/−4
- **Before:** `fakeApi`, `fakeScheduler`, `fakeTokens`, `fakeStore`, `setUpDependencies`, `_fontsLoaded`, `_loadRoboto`
- **Now:** unchanged: `fakeApi`, `fakeScheduler`, `fakeTokens`, `fakeStore`, `_fontsLoaded`, `_loadRoboto`; identifiers renamed only: `setUpDependencies`
- **Changed:** Import lines updated.
- **Why:** Follows the files it depends on to their new places and constructor style.
- **lib.zip rule:** consistency of imports and call sites
- **Runtime effect:** None (test code).
- **Checked by:** The file is a test; the whole suite passed (217 passed, 4 live tests skipped by default).
- **Touched in this final audit:** no

#### `test/live_api_test.dart` — +15/−18
- **Before:** `main`
- **Now:** constructor/argument style only: `main`
- **Changed:** Import lines updated.
- **Why:** Follows the files it depends on to their new places and constructor style.
- **lib.zip rule:** consistency of imports and call sites
- **Runtime effect:** None (test code).
- **Checked by:** The file is a test; the whole suite passed (217 passed, 4 live tests skipped by default).
- **Touched in this final audit:** no

#### `test/pharmacist_access_test.dart` — +5/−5
- **Before:** `_code`, `_base`, `_install`, `_signInPatient`, `_letMessageLeave`, `main`
- **Now:** unchanged: `_code`, `_base`, `_install`, `_signInPatient`, `_letMessageLeave`; code changed: `main` (+1/−1 lines)
- **Changed:** Presses the new Find Patient search button. Import lines updated.
- **Why:** Follows the files it depends on to their new places and constructor style.
- **lib.zip rule:** consistency of imports and call sites
- **Runtime effect:** None (test code).
- **Checked by:** The file is a test; the whole suite passed (217 passed, 4 live tests skipped by default).
- **Touched in this final audit:** no

#### `test/pharmacist_test.dart` — +90/−12
- **Before:** `_patient`, `_base`, `_found`, `_paged`, `_suggestion`, `_install`, `_signIn`, `_open`, `main`
- **Now:** unchanged: `_patient`, `_base`, `_found`, `_paged`, `_suggestion`, `_install`, `_signIn`, `_open`; code changed: `main` (+76/−8 lines)
- **Changed:** Updated to the new pharmacist flow: inline Find Patient result, "Create Clinical Report", two not-on-server messages on the home (was one). Added tests for not found, alternatives disclaimer, no dose advice and reports from the home; added new screens to the layout sweep. Import lines updated.
- **Why:** Follows the files it depends on to their new places and constructor style.
- **lib.zip rule:** consistency of imports and call sites
- **Runtime effect:** None (test code).
- **Checked by:** The file is a test; the whole suite passed (217 passed, 4 live tests skipped by default).
- **Touched in this final audit:** no

#### `test/reminders_test.dart` — +64/−37
- **Before:** `_amoxicillin`, `main`
- **Now:** unchanged: `_amoxicillin`; constructor/argument style only: `main`
- **Changed:** Import lines updated.
- **Why:** Follows the files it depends on to their new places and constructor style.
- **lib.zip rule:** consistency of imports and call sites
- **Runtime effect:** None (test code).
- **Checked by:** The file is a test; the whole suite passed (217 passed, 4 live tests skipped by default).
- **Touched in this final audit:** no

## B. Created files

### admin

#### `lib/features/admin/domain/usecases/erase_walk_in_use_case.dart` — +33/−0
- **Before:** did not exist
- **Now:** constructor/argument style only: `EraseWalkInUseCase`
- **Changed:** Received code from `lib/features/admin/domain/usecases/erasure_use_cases.dart` (`EraseWalkInUseCase`). Constructor takes named arguments, and its callers match: `EraseWalkInUseCase` (fields `_request`→`getErasureRequestUseCase`, `_repo`→`erasureRepo`).
- **Why:** One class or concern per file, in the `lib.zip` folder layout. `lib.zip` injects by named argument with descriptive field names.
- **lib.zip rule:** named injection
- **Runtime effect:** None: declarations are unchanged apart from names or argument style.
- **Checked by:** `flutter analyze` clean; full test suite incl. `admin_test.dart`; Admin strings and API paths equal to the original; request log identical.
- **Touched in this final audit:** no

#### `lib/features/admin/domain/usecases/get_applicant_use_case.dart` — +25/−0
- **Before:** did not exist
- **Now:** constructor/argument style only: `GetApplicantUseCase`
- **Changed:** Received code from `lib/features/admin/domain/usecases/licence_review_use_cases.dart` (`GetApplicantUseCase`). Constructor takes named arguments, and its callers match: `GetApplicantUseCase` (fields `_auth`→`authRepo`, `_repo`→`licenceReviewRepo`).
- **Why:** One class or concern per file, in the `lib.zip` folder layout. `lib.zip` injects by named argument with descriptive field names.
- **lib.zip rule:** named injection
- **Runtime effect:** None: declarations are unchanged apart from names or argument style.
- **Checked by:** `flutter analyze` clean; full test suite incl. `admin_test.dart`; Admin strings and API paths equal to the original; request log identical.
- **Touched in this final audit:** no

#### `lib/features/admin/domain/usecases/get_applicants_use_case.dart` — +35/−0
- **Before:** did not exist
- **Now:** unchanged: `refusedReview`; constructor/argument style only: `GetApplicantsUseCase`
- **Changed:** Received code from `lib/features/admin/domain/usecases/licence_review_use_cases.dart` (`refusedReview`, `GetApplicantsUseCase`). Constructor takes named arguments, and its callers match: `GetApplicantsUseCase` (fields `_auth`→`authRepo`, `_repo`→`licenceReviewRepo`).
- **Why:** One class or concern per file, in the `lib.zip` folder layout. `lib.zip` injects by named argument with descriptive field names.
- **lib.zip rule:** named injection
- **Runtime effect:** None: declarations are unchanged apart from names or argument style.
- **Checked by:** `flutter analyze` clean; full test suite incl. `admin_test.dart`; Admin strings and API paths equal to the original; request log identical.
- **Touched in this final audit:** no

#### `lib/features/admin/domain/usecases/get_erasure_request_use_case.dart` — +22/−0
- **Before:** did not exist
- **Now:** constructor/argument style only: `GetErasureRequestUseCase`
- **Changed:** Received code from `lib/features/admin/domain/usecases/erasure_use_cases.dart` (`GetErasureRequestUseCase`). Constructor takes named arguments, and its callers match: `GetErasureRequestUseCase` (fields `_requests`→`getErasureRequestsUseCase`).
- **Why:** One class or concern per file, in the `lib.zip` folder layout. `lib.zip` injects by named argument with descriptive field names.
- **lib.zip rule:** named injection
- **Runtime effect:** None: declarations are unchanged apart from names or argument style.
- **Checked by:** `flutter analyze` clean; full test suite incl. `admin_test.dart`; Admin strings and API paths equal to the original; request log identical.
- **Touched in this final audit:** no

#### `lib/features/admin/domain/usecases/get_erasure_requests_use_case.dart` — +33/−0
- **Before:** did not exist
- **Now:** unchanged: `refusedErasure`; constructor/argument style only: `GetErasureRequestsUseCase`
- **Changed:** Received code from `lib/features/admin/domain/usecases/erasure_use_cases.dart` (`refusedErasure`, `GetErasureRequestsUseCase`). Constructor takes named arguments, and its callers match: `GetErasureRequestsUseCase` (fields `_auth`→`authRepo`, `_repo`→`erasureRepo`).
- **Why:** One class or concern per file, in the `lib.zip` folder layout. `lib.zip` injects by named argument with descriptive field names.
- **lib.zip rule:** named injection
- **Runtime effect:** None: declarations are unchanged apart from names or argument style.
- **Checked by:** `flutter analyze` clean; full test suite incl. `admin_test.dart`; Admin strings and API paths equal to the original; request log identical.
- **Touched in this final audit:** no

#### `lib/features/admin/domain/usecases/review_applicant_use_case.dart` — +57/−0
- **Before:** did not exist
- **Now:** constructor/argument style only: `ReviewApplicantUseCase`
- **Changed:** Received code from `lib/features/admin/domain/usecases/licence_review_use_cases.dart` (`ReviewApplicantUseCase`). Constructor takes named arguments, and its callers match: `ReviewApplicantUseCase` (fields `_applicant`→`getApplicantUseCase`, `_repo`→`licenceReviewRepo`).
- **Why:** One class or concern per file, in the `lib.zip` folder layout. `lib.zip` injects by named argument with descriptive field names.
- **lib.zip rule:** named injection
- **Runtime effect:** None: declarations are unchanged apart from names or argument style.
- **Checked by:** `flutter analyze` clean; full test suite incl. `admin_test.dart`; Admin strings and API paths equal to the original; request log identical.
- **Touched in this final audit:** no

#### `lib/features/admin/presentation/manager/admin_tab/admin_tab_state.dart` — +4/−0
- **Before:** did not exist
- **Now:** unchanged: `AdminTab`
- **Changed:** Received code from `lib/features/admin/presentation/manager/admin_tab_cubit.dart` (`AdminTab`).
- **Why:** One class or concern per file, in the `lib.zip` folder layout.
- **lib.zip rule:** `manager/<name>/` cubit with `part` state
- **Runtime effect:** None: declarations are unchanged apart from names or argument style.
- **Checked by:** `flutter analyze` clean; full test suite incl. `admin_test.dart`; the 59 Admin captures are identical to the original commit.
- **Touched in this final audit:** no

#### `lib/features/admin/presentation/views/admin_profile_view.dart` — +12/−0
- **Before:** did not exist
- **Now:** split into View + ViewBody: `AdminProfileView`
- **Changed:** Received code from `lib/features/admin/presentation/views/admin_profile_tab.dart` (`AdminProfileView`). Separated into a thin view and its body.
- **Why:** One class or concern per file, in the `lib.zip` folder layout. `lib.zip` gives every screen `XView` plus `widgets/x_view_body.dart`.
- **lib.zip rule:** View/ViewBody
- **Runtime effect:** None intended: structural move. Split views keep the same text strings and translation keys as the original.
- **Checked by:** `flutter analyze` clean; full test suite incl. `admin_test.dart`; the 59 Admin captures are identical to the original commit.
- **Touched in this final audit:** no

#### `lib/features/admin/presentation/views/erasure_detail_view.dart` — +22/−0
- **Before:** did not exist
- **Now:** code changed: `ErasureDetailView` (+3/−2 lines)
- **Changed:** The view now builds `AdminRecordPage<ErasureRequest>` and passes the loaded request to `ErasureDetailViewBody`. Received code from `lib/features/admin/presentation/views/erasure_views.dart` (`ErasureDetailView`). `super.key` moved to the front of the parameter list.
- **Why:** Same `lib.zip` view/body pattern as the applicant page. One class or concern per file, in the `lib.zip` folder layout. All 57 such constructors in `lib.zip` list it first.
- **lib.zip rule:** `super.key` first
- **Runtime effect:** None intended.
- **Checked by:** `flutter analyze` clean; full test suite incl. `admin_test.dart`; the 59 Admin captures are identical to the original commit.
- **Touched in this final audit:** no

#### `lib/features/admin/presentation/views/erasure_view.dart` — +12/−0
- **Before:** did not exist
- **Now:** split into View + ViewBody: `ErasureView`
- **Changed:** Received code from `lib/features/admin/presentation/views/erasure_views.dart` (`ErasureView`). Separated into a thin view and its body.
- **Why:** One class or concern per file, in the `lib.zip` folder layout. `lib.zip` gives every screen `XView` plus `widgets/x_view_body.dart`.
- **lib.zip rule:** View/ViewBody
- **Runtime effect:** None intended: structural move. Split views keep the same text strings and translation keys as the original.
- **Checked by:** `flutter analyze` clean; full test suite incl. `admin_test.dart`; the 59 Admin captures are identical to the original commit.
- **Touched in this final audit:** no

#### `lib/features/admin/presentation/views/helpers/erasure_number.dart` — +2/−0
- **Before:** did not exist
- **Now:** unchanged: `erasureNumber`
- **Changed:** Received code from `lib/features/admin/presentation/views/erasure_views.dart` (`erasureNumber`).
- **Why:** One class or concern per file, in the `lib.zip` folder layout.
- **lib.zip rule:** helpers folder
- **Runtime effect:** None: declarations are unchanged apart from names or argument style.
- **Checked by:** `flutter analyze` clean; full test suite incl. `admin_test.dart`; the 59 Admin captures are identical to the original commit.
- **Touched in this final audit:** no

#### `lib/features/admin/presentation/views/verification_queue_view.dart` — +12/−0
- **Before:** did not exist
- **Now:** split into View + ViewBody: `VerificationQueueView`
- **Changed:** Received code from `lib/features/admin/presentation/views/verification_queue_tab.dart` (`VerificationQueueView`). Separated into a thin view and its body.
- **Why:** One class or concern per file, in the `lib.zip` folder layout. `lib.zip` gives every screen `XView` plus `widgets/x_view_body.dart`.
- **lib.zip rule:** View/ViewBody
- **Runtime effect:** None intended: structural move. Split views keep the same text strings and translation keys as the original.
- **Checked by:** `flutter analyze` clean; full test suite incl. `admin_test.dart`; the 59 Admin captures are identical to the original commit.
- **Touched in this final audit:** no

#### `lib/features/admin/presentation/views/widgets/admin_header.dart` — +27/−0
- **Before:** did not exist
- **Now:** constructor/argument style only: `AdminHeader`
- **Changed:** Received code from `lib/features/admin/presentation/views/widgets/admin_page.dart` (`AdminHeader`). `super.key` moved to the front of the parameter list.
- **Why:** One class or concern per file, in the `lib.zip` folder layout. All 57 such constructors in `lib.zip` list it first.
- **lib.zip rule:** `super.key` first
- **Runtime effect:** None: declarations are unchanged apart from names or argument style.
- **Checked by:** `flutter analyze` clean; full test suite incl. `admin_test.dart`; the 59 Admin captures are identical to the original commit.
- **Touched in this final audit:** no

#### `lib/features/admin/presentation/views/widgets/applicant_review_view_body.dart` — +216/−0
- **Before:** did not exist
- **Now:** code changed: `ApplicantReviewViewBody` (+7/−2 lines); identifiers renamed only: `_ApplicantReviewViewBodyState`
- **Changed:** Now holds the former `ApplicantReviewContent` (originally the private `_Review` widget): same form, same `_decide` call into `ReviewApplicantUseCase`. Constructor is named and required. Received code from `lib/features/admin/presentation/views/applicant_review_view.dart` (`ApplicantReviewViewBody`, `_ApplicantReviewViewBodyState`).
- **Why:** It is the data-receiving body of `ApplicantReviewView`. One class or concern per file, in the `lib.zip` folder layout.
- **lib.zip rule:** consistency of imports and call sites
- **Runtime effect:** None intended.
- **Checked by:** `flutter analyze` clean; full test suite incl. `admin_test.dart`; the 59 Admin captures are identical to the original commit.
- **Touched in this final audit:** no

#### `lib/features/admin/presentation/views/widgets/erasure_view_body.dart` — +76/−0
- **Before:** did not exist
- **Now:** body taken out of its view: `ErasureViewBody`
- **Changed:** Received code from `lib/features/admin/presentation/views/erasure_views.dart` (`ErasureViewBody`). Separated into a thin view and its body.
- **Why:** One class or concern per file, in the `lib.zip` folder layout. `lib.zip` gives every screen `XView` plus `widgets/x_view_body.dart`.
- **lib.zip rule:** View/ViewBody
- **Runtime effect:** None intended: structural move. Split views keep the same text strings and translation keys as the original.
- **Checked by:** `flutter analyze` clean; full test suite incl. `admin_test.dart`; the 59 Admin captures are identical to the original commit.
- **Touched in this final audit:** no

#### `lib/features/admin/presentation/views/widgets/name_and_role.dart` — +30/−0
- **Before:** did not exist
- **Now:** constructor/argument style only: `NameAndRole`
- **Changed:** Received code from `lib/features/admin/presentation/views/widgets/person_card.dart` (`NameAndRole`).
- **Why:** One class or concern per file, in the `lib.zip` folder layout.
- **lib.zip rule:** consistency of imports and call sites
- **Runtime effect:** None: declarations are unchanged apart from names or argument style.
- **Checked by:** `flutter analyze` clean; full test suite incl. `admin_test.dart`; the 59 Admin captures are identical to the original commit.
- **Touched in this final audit:** no

#### `lib/features/admin/presentation/views/widgets/person_header_card.dart` — +48/−0
- **Before:** did not exist
- **Now:** constructor/argument style only: `PersonHeaderCard`
- **Changed:** Received code from `lib/features/admin/presentation/views/widgets/person_card.dart` (`PersonHeaderCard`).
- **Why:** One class or concern per file, in the `lib.zip` folder layout.
- **lib.zip rule:** consistency of imports and call sites
- **Runtime effect:** None: declarations are unchanged apart from names or argument style.
- **Checked by:** `flutter analyze` clean; full test suite incl. `admin_test.dart`; the 59 Admin captures are identical to the original commit.
- **Touched in this final audit:** no

### ai_assistant

#### `lib/features/ai_assistant/presentation/views/widgets/assistant_header.dart` — +41/−0
- **Before:** did not exist
- **Now:** constructor/argument style only: `AssistantHeader`
- **Changed:** Received code from `lib/features/ai_assistant/presentation/views/widgets/chat_message_list.dart` (`AssistantHeader`).
- **Why:** One class or concern per file, in the `lib.zip` folder layout.
- **lib.zip rule:** consistency of imports and call sites
- **Runtime effect:** None: declarations are unchanged apart from names or argument style.
- **Checked by:** `flutter analyze` clean; full test suite; captures of screens outside the pharmacist area match the original commit (only the four search-button screens differ). Not every widget state is captured.
- **Touched in this final audit:** no

#### `lib/features/ai_assistant/presentation/views/widgets/chat_view_body.dart` — +138/−0
- **Before:** did not exist
- **Now:** body taken out of its view: `ChatViewBody`
- **Changed:** Received code from `lib/features/ai_assistant/presentation/views/chat_view.dart` (`ChatViewBody`). Separated into a thin view and its body.
- **Why:** One class or concern per file, in the `lib.zip` folder layout. `lib.zip` gives every screen `XView` plus `widgets/x_view_body.dart`.
- **lib.zip rule:** View/ViewBody
- **Runtime effect:** None intended: structural move. Split views keep the same text strings and translation keys as the original.
- **Checked by:** `flutter analyze` clean; full test suite; captures of screens outside the pharmacist area match the original commit (only the four search-button screens differ). Not every widget state is captured.
- **Touched in this final audit:** no

### alternative_medications

#### `lib/features/alternative_medications/domain/entities/alternative_failure.dart` — +16/−0
- **Before:** did not exist
- **Now:** unchanged: `AlternativeError`, `AlternativeFailure`
- **Changed:** Received code from `lib/features/alternative_medications/domain/usecases/alternative_use_cases.dart` (`AlternativeError`, `AlternativeFailure`).
- **Why:** One class or concern per file, in the `lib.zip` folder layout.
- **lib.zip rule:** consistency of imports and call sites
- **Runtime effect:** None: declarations are unchanged apart from names or argument style.
- **Checked by:** `flutter analyze` clean; full test suite; the logged API requests are identical in both screen comparisons.
- **Touched in this final audit:** yes

#### `lib/features/alternative_medications/domain/helpers/alternative_rules.dart` — +7/−0
- **Before:** did not exist
- **Now:** unchanged: `AlternativeRules`
- **Changed:** Received code from `lib/features/alternative_medications/domain/usecases/alternative_use_cases.dart` (`AlternativeRules`).
- **Why:** One class or concern per file, in the `lib.zip` folder layout.
- **lib.zip rule:** consistency of imports and call sites
- **Runtime effect:** None: declarations are unchanged apart from names or argument style.
- **Checked by:** `flutter analyze` clean; full test suite; the logged API requests are identical in both screen comparisons.
- **Touched in this final audit:** yes

#### `lib/features/alternative_medications/domain/usecases/decide_alternative_use_case.dart` — +43/−0
- **Before:** did not exist
- **Now:** constructor/argument style only: `DecideAlternativeUseCase`
- **Changed:** Received code from `lib/features/alternative_medications/domain/usecases/alternative_use_cases.dart` (`DecideAlternativeUseCase`). Constructor takes named arguments, and its callers match: `DecideAlternativeUseCase` (fields `_auth`→`authRepo`, `_repo`→`alternativesRepo`).
- **Why:** One class or concern per file, in the `lib.zip` folder layout. `lib.zip` injects by named argument with descriptive field names.
- **lib.zip rule:** named injection
- **Runtime effect:** None: declarations are unchanged apart from names or argument style.
- **Checked by:** `flutter analyze` clean; full test suite; the logged API requests are identical in both screen comparisons.
- **Touched in this final audit:** no

#### `lib/features/alternative_medications/domain/usecases/get_pending_review_use_case.dart` — +22/−0
- **Before:** did not exist
- **Now:** constructor/argument style only: `GetPendingReviewUseCase`
- **Changed:** Received code from `lib/features/alternative_medications/domain/usecases/pending_review_use_cases.dart` (`GetPendingReviewUseCase`). Constructor takes named arguments, and its callers match: `GetPendingReviewUseCase` (fields `_reviews`→`getPendingReviewsUseCase`).
- **Why:** One class or concern per file, in the `lib.zip` folder layout. `lib.zip` injects by named argument with descriptive field names.
- **lib.zip rule:** named injection
- **Runtime effect:** None: declarations are unchanged apart from names or argument style.
- **Checked by:** `flutter analyze` clean; full test suite; the logged API requests are identical in both screen comparisons.
- **Touched in this final audit:** no

#### `lib/features/alternative_medications/domain/usecases/propose_alternative_use_case.dart` — +46/−0
- **Before:** did not exist
- **Now:** unchanged: `refusedAlternative`; constructor/argument style only: `ProposeAlternativeUseCase`
- **Changed:** Received code from `lib/features/alternative_medications/domain/usecases/alternative_use_cases.dart` (`refusedAlternative`, `ProposeAlternativeUseCase`). Constructor takes named arguments, and its callers match: `ProposeAlternativeUseCase` (fields `_repo`→`alternativesRepo`).
- **Why:** One class or concern per file, in the `lib.zip` folder layout. `lib.zip` injects by named argument with descriptive field names.
- **lib.zip rule:** named injection
- **Runtime effect:** None: declarations are unchanged apart from names or argument style.
- **Checked by:** `flutter analyze` clean; full test suite; the logged API requests are identical in both screen comparisons.
- **Touched in this final audit:** no

#### `lib/features/alternative_medications/presentation/manager/decide_alternative/decide_alternative_cubit.dart` — +26/−0
- **Before:** did not exist
- **Now:** constructor/argument style only: `DecideAlternativeCubit`
- **Changed:** Received code from `lib/features/alternative_medications/presentation/manager/alternative_cubits.dart` (`DecideAlternativeCubit`). Constructor takes named arguments, and its callers match: `DecideAlternativeCubit` (fields `_decide`→`decideAlternativeUseCase`, `_repo`→`alternativesRepo`).
- **Why:** One class or concern per file, in the `lib.zip` folder layout. `lib.zip` injects by named argument with descriptive field names.
- **lib.zip rule:** named injection, `manager/<name>/` cubit with `part` state
- **Runtime effect:** None: declarations are unchanged apart from names or argument style.
- **Checked by:** `flutter analyze` clean; full test suite; captures of screens outside the pharmacist area match the original commit (only the four search-button screens differ). Not every widget state is captured.
- **Touched in this final audit:** no

#### `lib/features/alternative_medications/presentation/manager/propose_alternative/propose_alternative_cubit.dart` — +24/−0
- **Before:** did not exist
- **Now:** constructor/argument style only: `ProposeAlternativeCubit`
- **Changed:** Received code from `lib/features/alternative_medications/presentation/manager/alternative_cubits.dart` (`ProposeAlternativeCubit`). Constructor takes named arguments, and its callers match: `ProposeAlternativeCubit` (fields `_propose`→`proposeAlternativeUseCase`).
- **Why:** One class or concern per file, in the `lib.zip` folder layout. `lib.zip` injects by named argument with descriptive field names.
- **lib.zip rule:** named injection, `manager/<name>/` cubit with `part` state
- **Runtime effect:** None: declarations are unchanged apart from names or argument style.
- **Checked by:** `flutter analyze` clean; full test suite; captures of screens outside the pharmacist area match the original commit (only the four search-button screens differ). Not every widget state is captured.
- **Touched in this final audit:** no

#### `lib/features/alternative_medications/presentation/views/helpers/show_decision_notes_dialog.dart` — +11/−0
- **Before:** did not exist
- **Now:** identifiers renamed only: `showDecisionNotesDialog`
- **Changed:** Received code from `lib/features/alternative_medications/presentation/views/item_alternatives_view.dart` (`showDecisionNotesDialog`).
- **Why:** One class or concern per file, in the `lib.zip` folder layout.
- **lib.zip rule:** helpers folder
- **Runtime effect:** None: declarations are unchanged apart from names or argument style.
- **Checked by:** `flutter analyze` clean; full test suite; captures of screens outside the pharmacist area match the original commit (only the four search-button screens differ). Not every widget state is captured.
- **Touched in this final audit:** no

#### `lib/features/alternative_medications/presentation/views/widgets/alternative_candidates_list.dart` — +114/−0
- **Before:** did not exist
- **Now:** constructor/argument style only: `AlternativeCandidatesList`
- **Changed:** Received code from `lib/features/alternative_medications/presentation/views/propose_alternative_view.dart` (`AlternativeCandidatesList`).
- **Why:** One class or concern per file, in the `lib.zip` folder layout.
- **lib.zip rule:** consistency of imports and call sites
- **Runtime effect:** None: declarations are unchanged apart from names or argument style.
- **Checked by:** `flutter analyze` clean; full test suite; captures of screens outside the pharmacist area match the original commit (only the four search-button screens differ). Not every widget state is captured.
- **Touched in this final audit:** no

#### `lib/features/alternative_medications/presentation/views/widgets/item_alternatives_view_body.dart` — +120/−0
- **Before:** did not exist
- **Now:** body taken out of its view: `ItemAlternativesViewBody`
- **Changed:** Received code from `lib/features/alternative_medications/presentation/views/item_alternatives_view.dart` (`ItemAlternativesViewBody`). Separated into a thin view and its body.
- **Why:** One class or concern per file, in the `lib.zip` folder layout. `lib.zip` gives every screen `XView` plus `widgets/x_view_body.dart`.
- **lib.zip rule:** View/ViewBody
- **Runtime effect:** None intended: structural move. Split views keep the same text strings and translation keys as the original.
- **Checked by:** `flutter analyze` clean; full test suite; captures of screens outside the pharmacist area match the original commit (only the four search-button screens differ). Not every widget state is captured.
- **Touched in this final audit:** no

#### `lib/features/alternative_medications/presentation/views/widgets/notes_dialog.dart` — +50/−0
- **Before:** did not exist
- **Now:** constructor/argument style only: `NotesDialog`; identifiers renamed only: `_NotesDialogState`
- **Changed:** Received code from `lib/features/alternative_medications/presentation/views/item_alternatives_view.dart` (`NotesDialog`, `_NotesDialogState`).
- **Why:** One class or concern per file, in the `lib.zip` folder layout.
- **lib.zip rule:** consistency of imports and call sites
- **Runtime effect:** None: declarations are unchanged apart from names or argument style.
- **Checked by:** `flutter analyze` clean; full test suite; captures of screens outside the pharmacist area match the original commit (only the four search-button screens differ). Not every widget state is captured.
- **Touched in this final audit:** no

#### `lib/features/alternative_medications/presentation/views/widgets/propose_alternative_view_body.dart` — +140/−0
- **Before:** did not exist
- **Now:** body taken out of its view: `ProposeAlternativeViewBody`, `_ProposeAlternativeViewBodyState`
- **Changed:** Received code from `lib/features/alternative_medications/presentation/views/propose_alternative_view.dart` (`ProposeAlternativeViewBody`, `_ProposeAlternativeViewBodyState`). Separated into a thin view and its body.
- **Why:** One class or concern per file, in the `lib.zip` folder layout. `lib.zip` gives every screen `XView` plus `widgets/x_view_body.dart`.
- **lib.zip rule:** View/ViewBody
- **Runtime effect:** None intended: structural move. Split views keep the same text strings and translation keys as the original.
- **Checked by:** `flutter analyze` clean; full test suite; captures of screens outside the pharmacist area match the original commit (only the four search-button screens differ). Not every widget state is captured.
- **Touched in this final audit:** no

#### `lib/features/alternative_medications/presentation/views/widgets/suggestion_card.dart` — +97/−0
- **Before:** did not exist
- **Now:** constructor/argument style only: `SuggestionCard`
- **Changed:** Received code from `lib/features/alternative_medications/presentation/views/item_alternatives_view.dart` (`SuggestionCard`).
- **Why:** One class or concern per file, in the `lib.zip` folder layout.
- **lib.zip rule:** consistency of imports and call sites
- **Runtime effect:** None: declarations are unchanged apart from names or argument style.
- **Checked by:** `flutter analyze` clean; full test suite; captures of screens outside the pharmacist area match the original commit (only the four search-button screens differ). Not every widget state is captured.
- **Touched in this final audit:** no

### authentication

#### `lib/features/authentication/domain/helpers/validate_account.dart` — +17/−0
- **Before:** did not exist
- **Now:** unchanged: `validateAccount`
- **Changed:** Received code from `lib/features/authentication/domain/usecases/register_use_case.dart` (`validateAccount`).
- **Why:** One class or concern per file, in the `lib.zip` folder layout.
- **lib.zip rule:** consistency of imports and call sites
- **Runtime effect:** None: declarations are unchanged apart from names or argument style.
- **Checked by:** `flutter analyze` clean; full test suite; the logged API requests are identical in both screen comparisons.
- **Touched in this final audit:** yes

#### `lib/features/authentication/domain/usecases/resend_verification_use_case.dart` — +19/−0
- **Before:** did not exist
- **Now:** constructor/argument style only: `ResendVerificationUseCase`
- **Changed:** Received code from `lib/features/authentication/domain/usecases/email_link_use_cases.dart` (`ResendVerificationUseCase`). Constructor takes named arguments, and its callers match: `ResendVerificationUseCase` (fields `_repo`→`authRepo`).
- **Why:** One class or concern per file, in the `lib.zip` folder layout. `lib.zip` injects by named argument with descriptive field names.
- **lib.zip rule:** named injection
- **Runtime effect:** None: declarations are unchanged apart from names or argument style.
- **Checked by:** `flutter analyze` clean; full test suite; the logged API requests are identical in both screen comparisons.
- **Touched in this final audit:** no

#### `lib/features/authentication/presentation/manager/forgot_password/forgot_password_cubit.dart` — +11/−0
- **Before:** did not exist
- **Now:** constructor/argument style only: `ForgotPasswordCubit`
- **Changed:** Received code from `lib/features/authentication/presentation/manager/auth_form_cubits.dart` (`ForgotPasswordCubit`). Constructor takes named arguments, and its callers match: `ForgotPasswordCubit` (fields `_requestReset`→`requestPasswordResetUseCase`).
- **Why:** One class or concern per file, in the `lib.zip` folder layout. `lib.zip` injects by named argument with descriptive field names.
- **lib.zip rule:** named injection, `manager/<name>/` cubit with `part` state
- **Runtime effect:** None: declarations are unchanged apart from names or argument style.
- **Checked by:** `flutter analyze` clean; full test suite; captures of screens outside the pharmacist area match the original commit (only the four search-button screens differ). Not every widget state is captured.
- **Touched in this final audit:** no

#### `lib/features/authentication/presentation/manager/login/login_cubit.dart` — +17/−0
- **Before:** did not exist
- **Now:** constructor/argument style only: `LoginCubit`
- **Changed:** Received code from `lib/features/authentication/presentation/manager/auth_form_cubits.dart` (`LoginCubit`). Constructor takes named arguments, and its callers match: `LoginCubit` (fields `_login`→`loginUseCase`).
- **Why:** One class or concern per file, in the `lib.zip` folder layout. `lib.zip` injects by named argument with descriptive field names.
- **lib.zip rule:** named injection, `manager/<name>/` cubit with `part` state
- **Runtime effect:** None: declarations are unchanged apart from names or argument style.
- **Checked by:** `flutter analyze` clean; full test suite; captures of screens outside the pharmacist area match the original commit (only the four search-button screens differ). Not every widget state is captured.
- **Touched in this final audit:** no

#### `lib/features/authentication/presentation/manager/professional_sign_up/professional_sign_up_cubit.dart` — +33/−0
- **Before:** did not exist
- **Now:** constructor/argument style only: `ProfessionalSignUpCubit`
- **Changed:** Received code from `lib/features/authentication/presentation/manager/auth_form_cubits.dart` (`ProfessionalSignUpCubit`). Constructor takes named arguments, and its callers match: `ProfessionalSignUpCubit` (fields `_register`→`registerProfessionalUseCase`).
- **Why:** One class or concern per file, in the `lib.zip` folder layout. `lib.zip` injects by named argument with descriptive field names.
- **lib.zip rule:** named injection, `manager/<name>/` cubit with `part` state
- **Runtime effect:** None: declarations are unchanged apart from names or argument style.
- **Checked by:** `flutter analyze` clean; full test suite; captures of screens outside the pharmacist area match the original commit (only the four search-button screens differ). Not every widget state is captured.
- **Touched in this final audit:** no

#### `lib/features/authentication/presentation/manager/session/session_state.dart` — +10/−0
- **Before:** did not exist
- **Now:** unchanged: `SessionState`
- **Changed:** Received code from `lib/features/authentication/presentation/manager/session_cubit.dart` (`SessionState`).
- **Why:** One class or concern per file, in the `lib.zip` folder layout.
- **lib.zip rule:** `manager/<name>/` cubit with `part` state
- **Runtime effect:** None: declarations are unchanged apart from names or argument style.
- **Checked by:** `flutter analyze` clean; full test suite; captures of screens outside the pharmacist area match the original commit (only the four search-button screens differ). Not every widget state is captured.
- **Touched in this final audit:** no

#### `lib/features/authentication/presentation/manager/sign_up/sign_up_cubit.dart` — +27/−0
- **Before:** did not exist
- **Now:** constructor/argument style only: `SignUpCubit`
- **Changed:** Received code from `lib/features/authentication/presentation/manager/auth_form_cubits.dart` (`SignUpCubit`). Constructor takes named arguments, and its callers match: `SignUpCubit` (fields `_register`→`registerUseCase`).
- **Why:** One class or concern per file, in the `lib.zip` folder layout. `lib.zip` injects by named argument with descriptive field names.
- **lib.zip rule:** named injection, `manager/<name>/` cubit with `part` state
- **Runtime effect:** None: declarations are unchanged apart from names or argument style.
- **Checked by:** `flutter analyze` clean; full test suite; captures of screens outside the pharmacist area match the original commit (only the four search-button screens differ). Not every widget state is captured.
- **Touched in this final audit:** no

#### `lib/features/authentication/presentation/views/widgets/centered_heading.dart` — +37/−0
- **Before:** did not exist
- **Now:** constructor/argument style only: `CenteredHeading`
- **Changed:** Received code from `lib/features/authentication/presentation/views/widgets/auth_title.dart` (`CenteredHeading`). `super.key` moved to the front of the parameter list.
- **Why:** One class or concern per file, in the `lib.zip` folder layout. All 57 such constructors in `lib.zip` list it first.
- **lib.zip rule:** `super.key` first
- **Runtime effect:** None: declarations are unchanged apart from names or argument style.
- **Checked by:** `flutter analyze` clean; full test suite; captures of screens outside the pharmacist area match the original commit (only the four search-button screens differ). Not every widget state is captured.
- **Touched in this final audit:** no

#### `lib/features/authentication/presentation/views/widgets/check_email_view_body.dart` — +66/−0
- **Before:** did not exist
- **Now:** body taken out of its view: `CheckEmailViewBody`
- **Changed:** Received code from `lib/features/authentication/presentation/views/check_email_view.dart` (`CheckEmailViewBody`). Separated into a thin view and its body.
- **Why:** One class or concern per file, in the `lib.zip` folder layout. `lib.zip` gives every screen `XView` plus `widgets/x_view_body.dart`.
- **lib.zip rule:** View/ViewBody
- **Runtime effect:** None intended: structural move. Split views keep the same text strings and translation keys as the original.
- **Checked by:** `flutter analyze` clean; full test suite; captures of screens outside the pharmacist area match the original commit (only the four search-button screens differ). Not every widget state is captured.
- **Touched in this final audit:** no

#### `lib/features/authentication/presentation/views/widgets/forgot_password_view_body.dart` — +97/−0
- **Before:** did not exist
- **Now:** body taken out of its view: `ForgotPasswordViewBody`, `_ForgotPasswordViewBodyState`
- **Changed:** Received code from `lib/features/authentication/presentation/views/forgot_password_view.dart` (`ForgotPasswordViewBody`, `_ForgotPasswordViewBodyState`). Separated into a thin view and its body.
- **Why:** One class or concern per file, in the `lib.zip` folder layout. `lib.zip` gives every screen `XView` plus `widgets/x_view_body.dart`.
- **lib.zip rule:** View/ViewBody
- **Runtime effect:** None intended: structural move. Split views keep the same text strings and translation keys as the original.
- **Checked by:** `flutter analyze` clean; full test suite; captures of screens outside the pharmacist area match the original commit (only the four search-button screens differ). Not every widget state is captured.
- **Touched in this final audit:** no

#### `lib/features/authentication/presentation/views/widgets/link_text.dart` — +35/−0
- **Before:** did not exist
- **Now:** constructor/argument style only: `LinkText`
- **Changed:** Received code from `lib/features/authentication/presentation/views/widgets/auth_footer_link.dart` (`LinkText`).
- **Why:** One class or concern per file, in the `lib.zip` folder layout.
- **lib.zip rule:** consistency of imports and call sites
- **Runtime effect:** None: declarations are unchanged apart from names or argument style.
- **Checked by:** `flutter analyze` clean; full test suite; captures of screens outside the pharmacist area match the original commit (only the four search-button screens differ). Not every widget state is captured.
- **Touched in this final audit:** no

#### `lib/features/authentication/presentation/views/widgets/login_view_body.dart` — +154/−0
- **Before:** did not exist
- **Now:** body taken out of its view: `LoginViewBody`, `_LoginViewBodyState`
- **Changed:** Received code from `lib/features/authentication/presentation/views/login_view.dart` (`LoginViewBody`, `_LoginViewBodyState`). Separated into a thin view and its body.
- **Why:** One class or concern per file, in the `lib.zip` folder layout. `lib.zip` gives every screen `XView` plus `widgets/x_view_body.dart`.
- **lib.zip rule:** View/ViewBody
- **Runtime effect:** None intended: structural move. Split views keep the same text strings and translation keys as the original.
- **Checked by:** `flutter analyze` clean; full test suite; captures of screens outside the pharmacist area match the original commit (only the four search-button screens differ). Not every widget state is captured.
- **Touched in this final audit:** no

#### `lib/features/authentication/presentation/views/widgets/session_guard.dart` — +24/−0
- **Before:** did not exist
- **Now:** constructor/argument style only: `SessionGuard`
- **Changed:** Received code from `lib/app/app.dart` (`SessionGuard`).
- **Why:** One class or concern per file, in the `lib.zip` folder layout.
- **lib.zip rule:** consistency of imports and call sites
- **Runtime effect:** None: declarations are unchanged apart from names or argument style.
- **Checked by:** `flutter analyze` clean; full test suite; captures of screens outside the pharmacist area match the original commit (only the four search-button screens differ). Not every widget state is captured.
- **Touched in this final audit:** no

#### `lib/features/authentication/presentation/views/widgets/sign_up_view_body.dart` — +212/−0
- **Before:** did not exist
- **Now:** body taken out of its view: `SignUpViewBody`, `_SignUpViewBodyState`
- **Changed:** Received code from `lib/features/authentication/presentation/views/sign_up_view.dart` (`SignUpViewBody`, `_SignUpViewBodyState`). Separated into a thin view and its body.
- **Why:** One class or concern per file, in the `lib.zip` folder layout. `lib.zip` gives every screen `XView` plus `widgets/x_view_body.dart`.
- **lib.zip rule:** View/ViewBody
- **Runtime effect:** None intended: structural move. Split views keep the same text strings and translation keys as the original.
- **Checked by:** `flutter analyze` clean; full test suite; captures of screens outside the pharmacist area match the original commit (only the four search-button screens differ). Not every widget state is captured.
- **Touched in this final audit:** no

### core, app and tools

#### `lib/core/functions/edit_prescription_item.dart` — +19/−0
- **Before:** did not exist
- **Now:** constructor/argument style only: `editPrescriptionItem`
- **Changed:** `editPrescriptionItem` moved out of the item form view file into the composition layer. Received code from `lib/features/prescriptions/presentation/views/prescription_item_form_view.dart` (`editPrescriptionItem`).
- **Why:** The view no longer calls `getIt`. One class or concern per file, in the `lib.zip` folder layout.
- **lib.zip rule:** helpers folder
- **Runtime effect:** None intended.
- **Checked by:** `flutter analyze` clean; full test suite; the logged API requests are identical in both screen comparisons.
- **Touched in this final audit:** no

#### `lib/core/functions/initials_of.dart` — +12/−0
- **Before:** did not exist
- **Now:** unchanged: `initialsOf`
- **Changed:** Received code from `lib/core/widgets/initials_avatar.dart` (`initialsOf`).
- **Why:** One class or concern per file, in the `lib.zip` folder layout.
- **lib.zip rule:** helpers folder
- **Runtime effect:** None: declarations are unchanged apart from names or argument style.
- **Checked by:** `flutter analyze` clean; full test suite; the logged API requests are identical in both screen comparisons.
- **Touched in this final audit:** no

#### `lib/core/functions/show_app_dialog.dart` — +22/−0
- **Before:** did not exist
- **Now:** unchanged: `showAppDialog`
- **Changed:** Received code from `lib/core/widgets/app_dialog.dart` (`showAppDialog`).
- **Why:** One class or concern per file, in the `lib.zip` folder layout.
- **lib.zip rule:** helpers folder
- **Runtime effect:** None: declarations are unchanged apart from names or argument style.
- **Checked by:** `flutter analyze` clean; full test suite; the logged API requests are identical in both screen comparisons.
- **Touched in this final audit:** no

#### `lib/core/manager/load/load_cubit.dart` — +25/−0
- **Before:** did not exist
- **Now:** constructor/argument style only: `LoadCubit`
- **Changed:** Received code from `lib/core/manager/load_cubit.dart` (`LoadCubit`). Constructor takes named arguments, and its callers match: `LoadCubit` (fields `_loader`→`loader`).
- **Why:** One class or concern per file, in the `lib.zip` folder layout. `lib.zip` injects by named argument with descriptive field names.
- **lib.zip rule:** named injection, `manager/<name>/` cubit with `part` state
- **Runtime effect:** None: declarations are unchanged apart from names or argument style.
- **Checked by:** `flutter analyze` clean; full test suite; the logged API requests are identical in both screen comparisons.
- **Touched in this final audit:** no

#### `lib/core/manager/load/load_state.dart` — +31/−0
- **Before:** did not exist
- **Now:** unchanged: `LoadState`, `LoadInProgress`, `LoadSuccess`, `LoadFailure`
- **Changed:** Received code from `lib/core/manager/load_cubit.dart` (`LoadState`, `LoadInProgress`, `LoadSuccess`, `LoadFailure`).
- **Why:** One class or concern per file, in the `lib.zip` folder layout.
- **lib.zip rule:** `manager/<name>/` cubit with `part` state
- **Runtime effect:** None: declarations are unchanged apart from names or argument style.
- **Checked by:** `flutter analyze` clean; full test suite; the logged API requests are identical in both screen comparisons.
- **Touched in this final audit:** no

#### `lib/core/widgets/app_navigation_item.dart` — +13/−0
- **Before:** did not exist
- **Now:** unchanged: `AppNavigationItem`
- **Changed:** Received code from `lib/core/widgets/app_navigation_bar.dart` (`AppNavigationItem`).
- **Why:** One class or concern per file, in the `lib.zip` folder layout.
- **lib.zip rule:** consistency of imports and call sites
- **Runtime effect:** None: declarations are unchanged apart from names or argument style.
- **Checked by:** `flutter analyze` clean; full test suite; captures of screens outside the pharmacist area match the original commit (only the four search-button screens differ). Not every widget state is captured.
- **Touched in this final audit:** no

#### `lib/core/widgets/circle_icon_button.dart` — +34/−0
- **Before:** did not exist
- **Now:** constructor/argument style only: `CircleIconButton`
- **Changed:** Received code from `lib/core/widgets/circle_back_button.dart` (`CircleIconButton`).
- **Why:** One class or concern per file, in the `lib.zip` folder layout.
- **lib.zip rule:** consistency of imports and call sites
- **Runtime effect:** None: declarations are unchanged apart from names or argument style.
- **Checked by:** `flutter analyze` clean; full test suite; captures of screens outside the pharmacist area match the original commit (only the four search-button screens differ). Not every widget state is captured.
- **Touched in this final audit:** no

#### `lib/core/widgets/dashed_border_box.dart` — +46/−0
- **Before:** did not exist
- **Now:** new: `DashedBorderBox`, `_DashedBorderPainter`
- **Changed:** New `DashedBorderBox` and its painter.
- **Why:** Dashed upload area of the pharmacist design.
- **lib.zip rule:** consistency of imports and call sites
- **Runtime effect:** New widget, used by Upload Prescription.
- **Checked by:** `flutter analyze` clean; full test suite; captures of screens outside the pharmacist area match the original commit (only the four search-button screens differ). Not every widget state is captured.
- **Touched in this final audit:** no

#### `lib/core/widgets/illustrated_message.dart` — +84/−0
- **Before:** did not exist
- **Now:** new: `IllustratedMessage`
- **Changed:** New `IllustratedMessage`: icon artwork, title and text.
- **Why:** Idle, empty and not-found states of Find Patient, drug screens and search.
- **lib.zip rule:** consistency of imports and call sites
- **Runtime effect:** New widget.
- **Checked by:** `flutter analyze` clean; full test suite; captures of screens outside the pharmacist area match the original commit (only the four search-button screens differ). Not every widget state is captured.
- **Touched in this final audit:** no

#### `lib/core/widgets/navigation_item.dart` — +53/−0
- **Before:** did not exist
- **Now:** constructor/argument style only: `NavigationItem`
- **Changed:** Received code from `lib/core/widgets/app_navigation_bar.dart` (`NavigationItem`).
- **Why:** One class or concern per file, in the `lib.zip` folder layout.
- **lib.zip rule:** consistency of imports and call sites
- **Runtime effect:** None: declarations are unchanged apart from names or argument style.
- **Checked by:** `flutter analyze` clean; full test suite; captures of screens outside the pharmacist area match the original commit (only the four search-button screens differ). Not every widget state is captured.
- **Touched in this final audit:** no

#### `lib/core/widgets/search_button.dart` — +19/−0
- **Before:** did not exist
- **Now:** new: `SearchButton`
- **Changed:** New `SearchButton` for page headers.
- **Why:** Entry point to each role's search.
- **lib.zip rule:** consistency of imports and call sites
- **Runtime effect:** New widget.
- **Checked by:** `flutter analyze` clean; full test suite; captures of screens outside the pharmacist area match the original commit (only the four search-button screens differ). Not every widget state is captured.
- **Touched in this final audit:** no

#### `lib/core/widgets/settings_tile.dart` — +55/−0
- **Before:** did not exist
- **Now:** constructor/argument style only: `SettingsTile`
- **Changed:** Received code from `lib/core/widgets/settings_tile_group.dart` (`SettingsTile`).
- **Why:** One class or concern per file, in the `lib.zip` folder layout.
- **lib.zip rule:** consistency of imports and call sites
- **Runtime effect:** None: declarations are unchanged apart from names or argument style.
- **Checked by:** `flutter analyze` clean; full test suite; captures of screens outside the pharmacist area match the original commit (only the four search-button screens differ). Not every widget state is captured.
- **Touched in this final audit:** no

#### `lib/core/widgets/settings_tile_data.dart` — +16/−0
- **Before:** did not exist
- **Now:** unchanged: `SettingsTileData`
- **Changed:** Received code from `lib/core/widgets/settings_tile_group.dart` (`SettingsTileData`).
- **Why:** One class or concern per file, in the `lib.zip` folder layout.
- **lib.zip rule:** consistency of imports and call sites
- **Runtime effect:** None: declarations are unchanged apart from names or argument style.
- **Checked by:** `flutter analyze` clean; full test suite; captures of screens outside the pharmacist area match the original commit (only the four search-button screens differ). Not every widget state is captured.
- **Touched in this final audit:** no

#### `lib/core/widgets/system_bars.dart` — +27/−0
- **Before:** did not exist
- **Now:** constructor/argument style only: `SystemBars`
- **Changed:** Received code from `lib/app/app.dart` (`SystemBars`).
- **Why:** One class or concern per file, in the `lib.zip` folder layout.
- **lib.zip rule:** consistency of imports and call sites
- **Runtime effect:** None: declarations are unchanged apart from names or argument style.
- **Checked by:** `flutter analyze` clean; full test suite; captures of screens outside the pharmacist area match the original commit (only the four search-button screens differ). Not every widget state is captured.
- **Touched in this final audit:** no

### doctor

#### `lib/features/doctor/domain/entities/care_link_failure.dart` — +9/−0
- **Before:** did not exist
- **Now:** unchanged: `CareLinkError`, `CareLinkFailure`
- **Changed:** Received code from `lib/features/doctor/domain/usecases/care_link_use_cases.dart` (`CareLinkError`, `CareLinkFailure`).
- **Why:** One class or concern per file, in the `lib.zip` folder layout.
- **lib.zip rule:** consistency of imports and call sites
- **Runtime effect:** None: declarations are unchanged apart from names or argument style.
- **Checked by:** `flutter analyze` clean; full test suite; the logged API requests are identical in both screen comparisons.
- **Touched in this final audit:** yes

#### `lib/features/doctor/domain/usecases/get_care_links_use_case.dart` — +34/−0
- **Before:** did not exist
- **Now:** constructor/argument style only: `GetCareLinksUseCase`
- **Changed:** Received code from `lib/features/doctor/domain/usecases/care_link_use_cases.dart` (`GetCareLinksUseCase`). Constructor takes named arguments, and its callers match: `GetCareLinksUseCase` (fields `_repo`→`careLinksRepo`).
- **Why:** One class or concern per file, in the `lib.zip` folder layout. `lib.zip` injects by named argument with descriptive field names.
- **lib.zip rule:** named injection
- **Runtime effect:** None: declarations are unchanged apart from names or argument style.
- **Checked by:** `flutter analyze` clean; full test suite; the logged API requests are identical in both screen comparisons.
- **Touched in this final audit:** no

#### `lib/features/doctor/domain/usecases/request_doctor_use_case.dart` — +19/−0
- **Before:** did not exist
- **Now:** constructor/argument style only: `RequestDoctorUseCase`
- **Changed:** Received code from `lib/features/doctor/domain/usecases/care_link_use_cases.dart` (`RequestDoctorUseCase`). Constructor takes named arguments, and its callers match: `RequestDoctorUseCase` (fields `_repo`→`careLinksRepo`).
- **Why:** One class or concern per file, in the `lib.zip` folder layout. `lib.zip` injects by named argument with descriptive field names.
- **lib.zip rule:** named injection
- **Runtime effect:** None: declarations are unchanged apart from names or argument style.
- **Checked by:** `flutter analyze` clean; full test suite; the logged API requests are identical in both screen comparisons.
- **Touched in this final audit:** no

#### `lib/features/doctor/domain/usecases/request_patient_use_case.dart` — +25/−0
- **Before:** did not exist
- **Now:** unchanged: `parseProfileId`; constructor/argument style only: `RequestPatientUseCase`
- **Changed:** Received code from `lib/features/doctor/domain/usecases/care_link_use_cases.dart` (`parseProfileId`, `RequestPatientUseCase`). Constructor takes named arguments, and its callers match: `RequestPatientUseCase` (fields `_repo`→`careLinksRepo`).
- **Why:** One class or concern per file, in the `lib.zip` folder layout. `lib.zip` injects by named argument with descriptive field names.
- **lib.zip rule:** named injection
- **Runtime effect:** None: declarations are unchanged apart from names or argument style.
- **Checked by:** `flutter analyze` clean; full test suite; the logged API requests are identical in both screen comparisons.
- **Touched in this final audit:** no

#### `lib/features/doctor/presentation/manager/care_link_action/care_link_action_cubit.dart` — +23/−0
- **Before:** did not exist
- **Now:** constructor/argument style only: `CareLinkActionCubit`
- **Changed:** Received code from `lib/features/doctor/presentation/manager/care_link_cubits.dart` (`CareLinkActionCubit`). Constructor takes named arguments, and its callers match: `CareLinkActionCubit` (fields `_repo`→`careLinksRepo`, `_request`→`requestValue`).
- **Why:** One class or concern per file, in the `lib.zip` folder layout. `lib.zip` injects by named argument with descriptive field names.
- **lib.zip rule:** named injection, `manager/<name>/` cubit with `part` state
- **Runtime effect:** None: declarations are unchanged apart from names or argument style.
- **Checked by:** `flutter analyze` clean; full test suite; captures of screens outside the pharmacist area match the original commit (only the four search-button screens differ). Not every widget state is captured.
- **Touched in this final audit:** no

#### `lib/features/doctor/presentation/manager/doctor_tab/doctor_tab_cubit.dart` — +8/−0
- **Before:** did not exist
- **Now:** unchanged: `DoctorTabCubit`
- **Changed:** Received code from `lib/features/doctor/presentation/manager/doctor_tab_cubit.dart` (`DoctorTabCubit`).
- **Why:** One class or concern per file, in the `lib.zip` folder layout.
- **lib.zip rule:** `manager/<name>/` cubit with `part` state
- **Runtime effect:** None: declarations are unchanged apart from names or argument style.
- **Checked by:** `flutter analyze` clean; full test suite; captures of screens outside the pharmacist area match the original commit (only the four search-button screens differ). Not every widget state is captured.
- **Touched in this final audit:** no

#### `lib/features/doctor/presentation/views/doctor_dashboard_view.dart` — +12/−0
- **Before:** did not exist
- **Now:** new: `DoctorDashboardView`
- **Changed:** New thin view for the doctor home tab (formerly the widget `DoctorDashboard`).
- **Why:** Every tab page is an `XView` with an `XViewBody`.
- **lib.zip rule:** consistency of imports and call sites
- **Runtime effect:** None intended.
- **Checked by:** `flutter analyze` clean; full test suite; captures of screens outside the pharmacist area match the original commit (only the four search-button screens differ). Not every widget state is captured.
- **Touched in this final audit:** yes

#### `lib/features/doctor/presentation/views/doctor_patients_view.dart` — +14/−0
- **Before:** did not exist
- **Now:** split into View + ViewBody: `DoctorPatientsView`
- **Changed:** Received code from `lib/features/doctor/presentation/views/doctor_home_view.dart` (`DoctorPatientsView`). Separated into a thin view and its body.
- **Why:** One class or concern per file, in the `lib.zip` folder layout. `lib.zip` gives every screen `XView` plus `widgets/x_view_body.dart`.
- **lib.zip rule:** View/ViewBody
- **Runtime effect:** None intended: structural move. Split views keep the same text strings and translation keys as the original.
- **Checked by:** `flutter analyze` clean; full test suite; captures of screens outside the pharmacist area match the original commit (only the four search-button screens differ). Not every widget state is captured.
- **Touched in this final audit:** no

#### `lib/features/doctor/presentation/views/doctor_review_view.dart` — +14/−0
- **Before:** did not exist
- **Now:** split into View + ViewBody: `DoctorReviewView`
- **Changed:** Received code from `lib/features/doctor/presentation/views/doctor_reviews_views.dart` (`DoctorReviewView`). Separated into a thin view and its body.
- **Why:** One class or concern per file, in the `lib.zip` folder layout. `lib.zip` gives every screen `XView` plus `widgets/x_view_body.dart`.
- **lib.zip rule:** View/ViewBody
- **Runtime effect:** None intended: structural move. Split views keep the same text strings and translation keys as the original.
- **Checked by:** `flutter analyze` clean; full test suite; captures of screens outside the pharmacist area match the original commit (only the four search-button screens differ). Not every widget state is captured.
- **Touched in this final audit:** no

#### `lib/features/doctor/presentation/views/doctor_reviews_view.dart` — +13/−0
- **Before:** did not exist
- **Now:** split into View + ViewBody: `DoctorReviewsView`
- **Changed:** Received code from `lib/features/doctor/presentation/views/doctor_reviews_views.dart` (`DoctorReviewsView`). Separated into a thin view and its body.
- **Why:** One class or concern per file, in the `lib.zip` folder layout. `lib.zip` gives every screen `XView` plus `widgets/x_view_body.dart`.
- **lib.zip rule:** View/ViewBody
- **Runtime effect:** None intended: structural move. Split views keep the same text strings and translation keys as the original.
- **Checked by:** `flutter analyze` clean; full test suite; captures of screens outside the pharmacist area match the original commit (only the four search-button screens differ). Not every widget state is captured.
- **Touched in this final audit:** no

#### `lib/features/doctor/presentation/views/helpers/review_number.dart` — +2/−0
- **Before:** did not exist
- **Now:** unchanged: `reviewNumber`
- **Changed:** Received code from `lib/features/doctor/presentation/views/doctor_reviews_views.dart` (`reviewNumber`).
- **Why:** One class or concern per file, in the `lib.zip` folder layout.
- **lib.zip rule:** helpers folder
- **Runtime effect:** None: declarations are unchanged apart from names or argument style.
- **Checked by:** `flutter analyze` clean; full test suite; captures of screens outside the pharmacist area match the original commit (only the four search-button screens differ). Not every widget state is captured.
- **Touched in this final audit:** no

#### `lib/features/doctor/presentation/views/link_request_view.dart` — +47/−0
- **Before:** did not exist
- **Now:** unchanged: `CareLinkMessages`; split into View + ViewBody: `LinkRequestView`
- **Changed:** Received code from `lib/features/doctor/presentation/views/link_patient_view.dart` (`CareLinkMessages`, `LinkRequestView`). Separated into a thin view and its body.
- **Why:** One class or concern per file, in the `lib.zip` folder layout. `lib.zip` gives every screen `XView` plus `widgets/x_view_body.dart`.
- **lib.zip rule:** View/ViewBody
- **Runtime effect:** None intended: structural move. Split views keep the same text strings and translation keys as the original.
- **Checked by:** `flutter analyze` clean; full test suite; captures of screens outside the pharmacist area match the original commit (only the four search-button screens differ). Not every widget state is captured.
- **Touched in this final audit:** no

#### `lib/features/doctor/presentation/views/widgets/doctor_dashboard_view_body.dart` — +113/−0
- **Before:** did not exist
- **Now:** constructor/argument style only: `DoctorDashboardViewBody`
- **Changed:** The former `DoctorDashboard` widget, renamed. Received code from `lib/features/doctor/presentation/views/doctor_home_view.dart` (`DoctorDashboardViewBody`).
- **Why:** View/ViewBody naming. One class or concern per file, in the `lib.zip` folder layout.
- **lib.zip rule:** consistency of imports and call sites
- **Runtime effect:** None intended.
- **Checked by:** `flutter analyze` clean; full test suite; captures of screens outside the pharmacist area match the original commit (only the four search-button screens differ). Not every widget state is captured.
- **Touched in this final audit:** yes

#### `lib/features/doctor/presentation/views/widgets/doctor_patient_view_body.dart` — +75/−0
- **Before:** did not exist
- **Now:** body taken out of its view: `DoctorPatientViewBody`
- **Changed:** Received code from `lib/features/doctor/presentation/views/doctor_patient_view.dart` (`DoctorPatientViewBody`). Separated into a thin view and its body.
- **Why:** One class or concern per file, in the `lib.zip` folder layout. `lib.zip` gives every screen `XView` plus `widgets/x_view_body.dart`.
- **lib.zip rule:** View/ViewBody
- **Runtime effect:** None intended: structural move. Split views keep the same text strings and translation keys as the original.
- **Checked by:** `flutter analyze` clean; full test suite; captures of screens outside the pharmacist area match the original commit (only the four search-button screens differ). Not every widget state is captured.
- **Touched in this final audit:** no

#### `lib/features/doctor/presentation/views/widgets/doctor_patients_view_body.dart` — +123/−0
- **Before:** did not exist
- **Now:** body taken out of its view: `DoctorPatientsViewBody`
- **Changed:** Body split from its view, plus a search button in the header (first round). Received code from `lib/features/doctor/presentation/views/doctor_home_view.dart` (`DoctorPatientsViewBody`). Separated into a thin view and its body.
- **Why:** View/ViewBody; entry point to search. One class or concern per file, in the `lib.zip` folder layout. `lib.zip` gives every screen `XView` plus `widgets/x_view_body.dart`.
- **lib.zip rule:** View/ViewBody
- **Runtime effect:** New: one search button. These are the four screens that differ from the original.
- **Checked by:** `flutter analyze` clean; full test suite; captures of screens outside the pharmacist area match the original commit (only the four search-button screens differ). Not every widget state is captured.
- **Touched in this final audit:** no

#### `lib/features/doctor/presentation/views/widgets/doctor_review_content.dart` — +85/−0
- **Before:** did not exist
- **Now:** constructor/argument style only: `DoctorReviewContent`
- **Changed:** Received code from `lib/features/doctor/presentation/views/doctor_reviews_views.dart` (`DoctorReviewContent`). Constructor takes named arguments, and its callers match: `DoctorReviewContent`.
- **Why:** One class or concern per file, in the `lib.zip` folder layout. `lib.zip` injects by named argument with descriptive field names.
- **lib.zip rule:** named injection
- **Runtime effect:** None: declarations are unchanged apart from names or argument style.
- **Checked by:** `flutter analyze` clean; full test suite; captures of screens outside the pharmacist area match the original commit (only the four search-button screens differ). Not every widget state is captured.
- **Touched in this final audit:** no

#### `lib/features/doctor/presentation/views/widgets/doctor_review_view_body.dart` — +95/−0
- **Before:** did not exist
- **Now:** body taken out of its view: `DoctorReviewViewBody`
- **Changed:** Received code from `lib/features/doctor/presentation/views/doctor_reviews_views.dart` (`DoctorReviewViewBody`). Separated into a thin view and its body.
- **Why:** One class or concern per file, in the `lib.zip` folder layout. `lib.zip` gives every screen `XView` plus `widgets/x_view_body.dart`.
- **lib.zip rule:** View/ViewBody
- **Runtime effect:** None intended: structural move. Split views keep the same text strings and translation keys as the original.
- **Checked by:** `flutter analyze` clean; full test suite; captures of screens outside the pharmacist area match the original commit (only the four search-button screens differ). Not every widget state is captured.
- **Touched in this final audit:** no

#### `lib/features/doctor/presentation/views/widgets/doctor_reviews_tile.dart` — +36/−0
- **Before:** did not exist
- **Now:** constructor/argument style only: `DoctorReviewsTile`
- **Changed:** Received code from `lib/features/doctor/presentation/views/doctor_home_view.dart` (`DoctorReviewsTile`).
- **Why:** One class or concern per file, in the `lib.zip` folder layout.
- **lib.zip rule:** consistency of imports and call sites
- **Runtime effect:** None: declarations are unchanged apart from names or argument style.
- **Checked by:** `flutter analyze` clean; full test suite; captures of screens outside the pharmacist area match the original commit (only the four search-button screens differ). Not every widget state is captured.
- **Touched in this final audit:** no

#### `lib/features/doctor/presentation/views/widgets/doctor_reviews_view_body.dart` — +84/−0
- **Before:** did not exist
- **Now:** body taken out of its view: `DoctorReviewsViewBody`
- **Changed:** Received code from `lib/features/doctor/presentation/views/doctor_reviews_views.dart` (`DoctorReviewsViewBody`). Separated into a thin view and its body.
- **Why:** One class or concern per file, in the `lib.zip` folder layout. `lib.zip` gives every screen `XView` plus `widgets/x_view_body.dart`.
- **lib.zip rule:** View/ViewBody
- **Runtime effect:** None intended: structural move. Split views keep the same text strings and translation keys as the original.
- **Checked by:** `flutter analyze` clean; full test suite; captures of screens outside the pharmacist area match the original commit (only the four search-button screens differ). Not every widget state is captured.
- **Touched in this final audit:** no

#### `lib/features/doctor/presentation/views/widgets/link_request_view_body.dart` — +83/−0
- **Before:** did not exist
- **Now:** body taken out of its view: `LinkRequestViewBody`, `_LinkRequestViewBodyState`
- **Changed:** Received code from `lib/features/doctor/presentation/views/link_patient_view.dart` (`LinkRequestViewBody`, `_LinkRequestViewBodyState`). Separated into a thin view and its body.
- **Why:** One class or concern per file, in the `lib.zip` folder layout. `lib.zip` gives every screen `XView` plus `widgets/x_view_body.dart`.
- **lib.zip rule:** View/ViewBody
- **Runtime effect:** None intended: structural move. Split views keep the same text strings and translation keys as the original.
- **Checked by:** `flutter analyze` clean; full test suite; captures of screens outside the pharmacist area match the original commit (only the four search-button screens differ). Not every widget state is captured.
- **Touched in this final audit:** no

### drug_safety

#### `lib/features/drug_safety/presentation/views/widgets/safety_analysis_content.dart` — +48/−0
- **Before:** did not exist
- **Now:** constructor/argument style only: `SafetyAnalysisContent`
- **Changed:** Received code from `lib/features/drug_safety/presentation/views/safety_analysis_view.dart` (`SafetyAnalysisContent`).
- **Why:** One class or concern per file, in the `lib.zip` folder layout.
- **lib.zip rule:** consistency of imports and call sites
- **Runtime effect:** None: declarations are unchanged apart from names or argument style.
- **Checked by:** `flutter analyze` clean; full test suite; captures of screens outside the pharmacist area match the original commit (only the four search-button screens differ). Not every widget state is captured.
- **Touched in this final audit:** no

#### `lib/features/drug_safety/presentation/views/widgets/safety_analysis_view_body.dart` — +28/−0
- **Before:** did not exist
- **Now:** body taken out of its view: `SafetyAnalysisViewBody`
- **Changed:** Received code from `lib/features/drug_safety/presentation/views/safety_analysis_view.dart` (`SafetyAnalysisViewBody`). Separated into a thin view and its body.
- **Why:** One class or concern per file, in the `lib.zip` folder layout. `lib.zip` gives every screen `XView` plus `widgets/x_view_body.dart`.
- **lib.zip rule:** View/ViewBody
- **Runtime effect:** None intended: structural move. Split views keep the same text strings and translation keys as the original.
- **Checked by:** `flutter analyze` clean; full test suite; captures of screens outside the pharmacist area match the original commit (only the four search-button screens differ). Not every widget state is captured.
- **Touched in this final audit:** no

#### `lib/features/drug_safety/presentation/views/widgets/safety_check_card.dart` — +69/−0
- **Before:** did not exist
- **Now:** constructor/argument style only: `SafetyCheckCard`
- **Changed:** Received code from `lib/features/drug_safety/presentation/views/safety_analysis_view.dart` (`SafetyCheckCard`).
- **Why:** One class or concern per file, in the `lib.zip` folder layout.
- **lib.zip rule:** consistency of imports and call sites
- **Runtime effect:** None: declarations are unchanged apart from names or argument style.
- **Checked by:** `flutter analyze` clean; full test suite; captures of screens outside the pharmacist area match the original commit (only the four search-button screens differ). Not every widget state is captured.
- **Touched in this final audit:** no

#### `lib/features/drug_safety/presentation/views/widgets/safety_finding_tile.dart` — +68/−0
- **Before:** did not exist
- **Now:** constructor/argument style only: `SafetyFindingTile`
- **Changed:** Received code from `lib/features/drug_safety/presentation/views/safety_analysis_view.dart` (`SafetyFindingTile`).
- **Why:** One class or concern per file, in the `lib.zip` folder layout.
- **lib.zip rule:** consistency of imports and call sites
- **Runtime effect:** None: declarations are unchanged apart from names or argument style.
- **Checked by:** `flutter analyze` clean; full test suite; captures of screens outside the pharmacist area match the original commit (only the four search-button screens differ). Not every widget state is captured.
- **Touched in this final audit:** no

### home

#### `lib/features/home/presentation/manager/navigation_bar/navigation_bar_state.dart` — +3/−0
- **Before:** did not exist
- **Now:** unchanged: `HomeTab`
- **Changed:** Received code from `lib/features/home/presentation/manager/navigation_bar_cubit.dart` (`HomeTab`).
- **Why:** One class or concern per file, in the `lib.zip` folder layout.
- **lib.zip rule:** `manager/<name>/` cubit with `part` state
- **Runtime effect:** None: declarations are unchanged apart from names or argument style.
- **Checked by:** `flutter analyze` clean; full test suite; captures of screens outside the pharmacist area match the original commit (only the four search-button screens differ). Not every widget state is captured.
- **Touched in this final audit:** no

#### `lib/features/home/presentation/views/widgets/active_prescriptions_card.dart` — +30/−0
- **Before:** did not exist
- **Now:** constructor/argument style only: `ActivePrescriptionsCard`
- **Changed:** Received code from `lib/features/home/presentation/views/widgets/dashboard_cards.dart` (`ActivePrescriptionsCard`).
- **Why:** One class or concern per file, in the `lib.zip` folder layout.
- **lib.zip rule:** consistency of imports and call sites
- **Runtime effect:** None: declarations are unchanged apart from names or argument style.
- **Checked by:** `flutter analyze` clean; full test suite; captures of screens outside the pharmacist area match the original commit (only the four search-button screens differ). Not every widget state is captured.
- **Touched in this final audit:** no

#### `lib/features/home/presentation/views/widgets/dose_progress.dart` — +53/−0
- **Before:** did not exist
- **Now:** constructor/argument style only: `DoseProgress`
- **Changed:** Received code from `lib/features/home/presentation/views/widgets/todays_medications_card.dart` (`DoseProgress`).
- **Why:** One class or concern per file, in the `lib.zip` folder layout.
- **lib.zip rule:** consistency of imports and call sites
- **Runtime effect:** None: declarations are unchanged apart from names or argument style.
- **Checked by:** `flutter analyze` clean; full test suite; captures of screens outside the pharmacist area match the original commit (only the four search-button screens differ). Not every widget state is captured.
- **Touched in this final audit:** no

#### `lib/features/home/presentation/views/widgets/home_header_button.dart` — +40/−0
- **Before:** did not exist
- **Now:** constructor/argument style only: `HomeHeaderButton`
- **Changed:** Received code from `lib/features/home/presentation/views/widgets/home_header.dart` (`HomeHeaderButton`).
- **Why:** One class or concern per file, in the `lib.zip` folder layout.
- **lib.zip rule:** consistency of imports and call sites
- **Runtime effect:** None: declarations are unchanged apart from names or argument style.
- **Checked by:** `flutter analyze` clean; full test suite; captures of screens outside the pharmacist area match the original commit (only the four search-button screens differ). Not every widget state is captured.
- **Touched in this final audit:** no

#### `lib/features/home/presentation/views/widgets/last_taken_card.dart` — +24/−0
- **Before:** did not exist
- **Now:** constructor/argument style only: `LastTakenCard`
- **Changed:** Received code from `lib/features/home/presentation/views/widgets/dashboard_cards.dart` (`LastTakenCard`). `super.key` moved to the front of the parameter list.
- **Why:** One class or concern per file, in the `lib.zip` folder layout. All 57 such constructors in `lib.zip` list it first.
- **lib.zip rule:** `super.key` first
- **Runtime effect:** None: declarations are unchanged apart from names or argument style.
- **Checked by:** `flutter analyze` clean; full test suite; captures of screens outside the pharmacist area match the original commit (only the four search-button screens differ). Not every widget state is captured.
- **Touched in this final audit:** no

#### `lib/features/home/presentation/views/widgets/next_dose_row.dart` — +64/−0
- **Before:** did not exist
- **Now:** constructor/argument style only: `NextDoseRow`
- **Changed:** Received code from `lib/features/home/presentation/views/widgets/todays_medications_card.dart` (`NextDoseRow`).
- **Why:** One class or concern per file, in the `lib.zip` folder layout.
- **lib.zip rule:** consistency of imports and call sites
- **Runtime effect:** None: declarations are unchanged apart from names or argument style.
- **Checked by:** `flutter analyze` clean; full test suite; captures of screens outside the pharmacist area match the original commit (only the four search-button screens differ). Not every widget state is captured.
- **Touched in this final audit:** no

### medication_reminders

#### `lib/features/medication_reminders/domain/entities/reminder_failure.dart` — +9/−0
- **Before:** did not exist
- **Now:** unchanged: `ReminderError`, `ReminderFailure`
- **Changed:** Received code from `lib/features/medication_reminders/domain/usecases/reminder_use_cases.dart` (`ReminderError`, `ReminderFailure`).
- **Why:** One class or concern per file, in the `lib.zip` folder layout.
- **lib.zip rule:** consistency of imports and call sites
- **Runtime effect:** None: declarations are unchanged apart from names or argument style.
- **Checked by:** `flutter analyze` clean; full test suite; the logged API requests are identical in both screen comparisons.
- **Touched in this final audit:** yes

#### `lib/features/medication_reminders/domain/usecases/answer_alarm_use_case.dart` — +62/−0
- **Before:** did not exist
- **Now:** constructor/argument style only: `AnswerAlarmUseCase`
- **Changed:** Received code from `lib/features/medication_reminders/domain/usecases/reminder_use_cases.dart` (`AnswerAlarmUseCase`). Constructor takes named arguments, and its callers match: `AnswerAlarmUseCase` (fields `_repo`→`remindersRepo`, `_scheduler`→`reminderScheduler`).
- **Why:** One class or concern per file, in the `lib.zip` folder layout. `lib.zip` injects by named argument with descriptive field names.
- **lib.zip rule:** named injection
- **Runtime effect:** None: declarations are unchanged apart from names or argument style.
- **Checked by:** `flutter analyze` clean; full test suite; the logged API requests are identical in both screen comparisons.
- **Touched in this final audit:** no

#### `lib/features/medication_reminders/domain/usecases/delete_reminder_use_case.dart` — +20/−0
- **Before:** did not exist
- **Now:** constructor/argument style only: `DeleteReminderUseCase`
- **Changed:** Received code from `lib/features/medication_reminders/domain/usecases/reminder_use_cases.dart` (`DeleteReminderUseCase`). Constructor takes named arguments, and its callers match: `DeleteReminderUseCase` (fields `_repo`→`remindersRepo`, `_sync`→`syncRemindersUseCase`).
- **Why:** One class or concern per file, in the `lib.zip` folder layout. `lib.zip` injects by named argument with descriptive field names.
- **lib.zip rule:** named injection
- **Runtime effect:** None: declarations are unchanged apart from names or argument style.
- **Checked by:** `flutter analyze` clean; full test suite; the logged API requests are identical in both screen comparisons.
- **Touched in this final audit:** no

#### `lib/features/medication_reminders/domain/usecases/get_doses_use_case.dart` — +31/−0
- **Before:** did not exist
- **Now:** constructor/argument style only: `GetDosesUseCase`
- **Changed:** Received code from `lib/features/medication_reminders/domain/usecases/reminder_use_cases.dart` (`GetDosesUseCase`). Constructor takes named arguments, and its callers match: `GetDosesUseCase` (fields `_repo`→`remindersRepo`).
- **Why:** One class or concern per file, in the `lib.zip` folder layout. `lib.zip` injects by named argument with descriptive field names.
- **lib.zip rule:** named injection
- **Runtime effect:** None: declarations are unchanged apart from names or argument style.
- **Checked by:** `flutter analyze` clean; full test suite; the logged API requests are identical in both screen comparisons.
- **Touched in this final audit:** no

#### `lib/features/medication_reminders/domain/usecases/get_reminder_use_case.dart` — +21/−0
- **Before:** did not exist
- **Now:** new: `GetReminderUseCase`
- **Changed:** New use case holding the former inline route lookup of one reminder. Constructor takes named arguments, and its callers match: `GetReminderUseCase` (fields `_repo`→`remindersRepo`).
- **Why:** Business logic out of routes. `lib.zip` injects by named argument with descriptive field names.
- **lib.zip rule:** named injection
- **Runtime effect:** None intended.
- **Checked by:** `flutter analyze` clean; full test suite; the logged API requests are identical in both screen comparisons.
- **Touched in this final audit:** no

#### `lib/features/medication_reminders/domain/usecases/save_reminder_use_case.dart` — +49/−0
- **Before:** did not exist
- **Now:** constructor/argument style only: `SaveReminderUseCase`
- **Changed:** Received code from `lib/features/medication_reminders/domain/usecases/reminder_use_cases.dart` (`SaveReminderUseCase`). Constructor takes named arguments, and its callers match: `SaveReminderUseCase` (fields `_repo`→`remindersRepo`, `_scheduler`→`reminderScheduler`, `_sync`→`syncRemindersUseCase`).
- **Why:** One class or concern per file, in the `lib.zip` folder layout. `lib.zip` injects by named argument with descriptive field names.
- **lib.zip rule:** named injection
- **Runtime effect:** None: declarations are unchanged apart from names or argument style.
- **Checked by:** `flutter analyze` clean; full test suite; the logged API requests are identical in both screen comparisons.
- **Touched in this final audit:** no

#### `lib/features/medication_reminders/domain/usecases/sync_reminders_use_case.dart` — +37/−0
- **Before:** did not exist
- **Now:** constructor/argument style only: `SyncRemindersUseCase`
- **Changed:** Received code from `lib/features/medication_reminders/domain/usecases/reminder_use_cases.dart` (`SyncRemindersUseCase`). Constructor takes named arguments, and its callers match: `SyncRemindersUseCase` (fields `_repo`→`remindersRepo`, `_scheduler`→`reminderScheduler`, `_preferences`→`notificationPreferencesRepo`).
- **Why:** One class or concern per file, in the `lib.zip` folder layout. `lib.zip` injects by named argument with descriptive field names.
- **lib.zip rule:** named injection
- **Runtime effect:** None: declarations are unchanged apart from names or argument style.
- **Checked by:** `flutter analyze` clean; full test suite; the logged API requests are identical in both screen comparisons.
- **Touched in this final audit:** no

#### `lib/features/medication_reminders/presentation/manager/reminder_form/reminder_form_cubit.dart` — +36/−0
- **Before:** did not exist
- **Now:** constructor/argument style only: `ReminderFormCubit`
- **Changed:** Received code from `lib/features/medication_reminders/presentation/manager/reminder_cubits.dart` (`ReminderFormCubit`). Constructor takes named arguments, and its callers match: `ReminderFormCubit` (fields `_save`→`saveReminderUseCase`, `_delete`→`deleteReminderUseCase`).
- **Why:** One class or concern per file, in the `lib.zip` folder layout. `lib.zip` injects by named argument with descriptive field names.
- **lib.zip rule:** named injection, `manager/<name>/` cubit with `part` state
- **Runtime effect:** None: declarations are unchanged apart from names or argument style.
- **Checked by:** `flutter analyze` clean; full test suite; captures of screens outside the pharmacist area match the original commit (only the four search-button screens differ). Not every widget state is captured.
- **Touched in this final audit:** no

#### `lib/features/medication_reminders/presentation/views/widgets/alarm_view_body.dart` — +101/−0
- **Before:** did not exist
- **Now:** body taken out of its view: `AlarmViewBody`
- **Changed:** Received code from `lib/features/medication_reminders/presentation/views/alarm_view.dart` (`AlarmViewBody`). Separated into a thin view and its body.
- **Why:** One class or concern per file, in the `lib.zip` folder layout. `lib.zip` gives every screen `XView` plus `widgets/x_view_body.dart`.
- **lib.zip rule:** View/ViewBody
- **Runtime effect:** None intended: structural move. Split views keep the same text strings and translation keys as the original.
- **Checked by:** `flutter analyze` clean; full test suite; captures of screens outside the pharmacist area match the original commit (only the four search-button screens differ). Not every widget state is captured.
- **Touched in this final audit:** no

#### `lib/features/medication_reminders/presentation/views/widgets/reminder_form_view_body.dart` — +248/−0
- **Before:** did not exist
- **Now:** body taken out of its view: `ReminderFormViewBody`, `_ReminderFormViewBodyState`
- **Changed:** Received code from `lib/features/medication_reminders/presentation/views/reminder_form_view.dart` (`ReminderFormViewBody`, `_ReminderFormViewBodyState`). Separated into a thin view and its body.
- **Why:** One class or concern per file, in the `lib.zip` folder layout. `lib.zip` gives every screen `XView` plus `widgets/x_view_body.dart`.
- **lib.zip rule:** View/ViewBody
- **Runtime effect:** None intended: structural move. Split views keep the same text strings and translation keys as the original.
- **Checked by:** `flutter analyze` clean; full test suite; captures of screens outside the pharmacist area match the original commit (only the four search-button screens differ). Not every widget state is captured.
- **Touched in this final audit:** no

#### `lib/features/medication_reminders/presentation/views/widgets/reminders_view_body.dart` — +124/−0
- **Before:** did not exist
- **Now:** body taken out of its view: `RemindersViewBody`
- **Changed:** Received code from `lib/features/medication_reminders/presentation/views/reminders_view.dart` (`RemindersViewBody`). Separated into a thin view and its body.
- **Why:** One class or concern per file, in the `lib.zip` folder layout. `lib.zip` gives every screen `XView` plus `widgets/x_view_body.dart`.
- **lib.zip rule:** View/ViewBody
- **Runtime effect:** None intended: structural move. Split views keep the same text strings and translation keys as the original.
- **Checked by:** `flutter analyze` clean; full test suite; captures of screens outside the pharmacist area match the original commit (only the four search-button screens differ). Not every widget state is captured.
- **Touched in this final audit:** no

#### `lib/features/medication_reminders/presentation/views/widgets/time_row.dart` — +47/−0
- **Before:** did not exist
- **Now:** constructor/argument style only: `TimeRow`
- **Changed:** Received code from `lib/features/medication_reminders/presentation/views/reminder_form_view.dart` (`TimeRow`).
- **Why:** One class or concern per file, in the `lib.zip` folder layout.
- **lib.zip rule:** consistency of imports and call sites
- **Runtime effect:** None: declarations are unchanged apart from names or argument style.
- **Checked by:** `flutter analyze` clean; full test suite; captures of screens outside the pharmacist area match the original commit (only the four search-button screens differ). Not every widget state is captured.
- **Touched in this final audit:** no

### medications

#### `lib/features/medications/domain/usecases/compare_drugs_use_case.dart` — +20/−0
- **Before:** did not exist
- **Now:** new: `CompareDrugsUseCase`
- **Changed:** New use case holding the former route helper that reads two drugs. Constructor takes named arguments, and its callers match: `CompareDrugsUseCase` (fields `_drugs`→`drugCatalogRepo`).
- **Why:** Business logic out of routes. `lib.zip` injects by named argument with descriptive field names.
- **lib.zip rule:** named injection
- **Runtime effect:** None intended.
- **Checked by:** `flutter analyze` clean; full test suite; the logged API requests are identical in both screen comparisons.
- **Touched in this final audit:** no

#### `lib/features/medications/presentation/manager/drug_search/drug_search_state.dart` — +18/−0
- **Before:** did not exist
- **Now:** unchanged: `DrugSearchState`
- **Changed:** Received code from `lib/features/medications/presentation/manager/drug_search_cubit.dart` (`DrugSearchState`).
- **Why:** One class or concern per file, in the `lib.zip` folder layout.
- **lib.zip rule:** `manager/<name>/` cubit with `part` state
- **Runtime effect:** None: declarations are unchanged apart from names or argument style.
- **Checked by:** `flutter analyze` clean; full test suite; captures of screens outside the pharmacist area match the original commit (only the four search-button screens differ). Not every widget state is captured.
- **Touched in this final audit:** no

#### `lib/features/medications/presentation/views/drug_info_view.dart` — +15/−0
- **Before:** did not exist
- **Now:** new: `DrugInfoView`
- **Changed:** New drug information page.
- **Why:** Shared destination of drug search results.
- **lib.zip rule:** consistency of imports and call sites
- **Runtime effect:** New screen.
- **Checked by:** `flutter analyze` clean; full test suite; captures of screens outside the pharmacist area match the original commit (only the four search-button screens differ). Not every widget state is captured.
- **Touched in this final audit:** no

#### `lib/features/medications/presentation/views/widgets/drug_info_content.dart` — +74/−0
- **Before:** did not exist
- **Now:** new: `DrugInfoContent`
- **Changed:** Shows listed forms, indication, description and categories, with the note that no dose is recommended. Constructor takes named arguments, and its callers match: `DrugInfoContent`.
- **Why:** Replaces the design's dosage guide, which no endpoint supports. `lib.zip` injects by named argument with descriptive field names.
- **lib.zip rule:** named injection
- **Runtime effect:** New screen.
- **Checked by:** `flutter analyze` clean; full test suite; captures of screens outside the pharmacist area match the original commit (only the four search-button screens differ). Not every widget state is captured.
- **Touched in this final audit:** no

#### `lib/features/medications/presentation/views/widgets/drug_info_view_body.dart` — +27/−0
- **Before:** did not exist
- **Now:** new: `DrugInfoViewBody`
- **Changed:** Body of the drug information page.
- **Why:** View/ViewBody.
- **lib.zip rule:** consistency of imports and call sites
- **Runtime effect:** New screen.
- **Checked by:** `flutter analyze` clean; full test suite; captures of screens outside the pharmacist area match the original commit (only the four search-button screens differ). Not every widget state is captured.
- **Touched in this final audit:** no

#### `lib/features/medications/presentation/views/widgets/drug_search_list.dart` — +71/−0
- **Before:** did not exist
- **Now:** new: `DrugSearchList`
- **Changed:** New idle/loading/empty/error/results list over `DrugSearchCubit`.
- **Why:** Shared by Drug Guide and Drug Alternatives.
- **lib.zip rule:** consistency of imports and call sites
- **Runtime effect:** New widget.
- **Checked by:** `flutter analyze` clean; full test suite; captures of screens outside the pharmacist area match the original commit (only the four search-button screens differ). Not every widget state is captured.
- **Touched in this final audit:** no

#### `lib/features/medications/presentation/views/widgets/drug_summary_tile.dart` — +34/−0
- **Before:** did not exist
- **Now:** new: `DrugSummaryTile`
- **Changed:** New drug result row.
- **Why:** Shared by drug lists and search.
- **lib.zip rule:** consistency of imports and call sites
- **Runtime effect:** New widget.
- **Checked by:** `flutter analyze` clean; full test suite; captures of screens outside the pharmacist area match the original commit (only the four search-button screens differ). Not every widget state is captured.
- **Touched in this final audit:** no

#### `lib/features/medications/presentation/views/widgets/medication_content.dart` — +94/−0
- **Before:** did not exist
- **Now:** constructor/argument style only: `MedicationContent`
- **Changed:** Received code from `lib/features/medications/presentation/views/medication_details_view.dart` (`MedicationContent`).
- **Why:** One class or concern per file, in the `lib.zip` folder layout.
- **lib.zip rule:** consistency of imports and call sites
- **Runtime effect:** None: declarations are unchanged apart from names or argument style.
- **Checked by:** `flutter analyze` clean; full test suite; captures of screens outside the pharmacist area match the original commit (only the four search-button screens differ). Not every widget state is captured.
- **Touched in this final audit:** no

#### `lib/features/medications/presentation/views/widgets/medication_details_view_body.dart` — +32/−0
- **Before:** did not exist
- **Now:** body taken out of its view: `MedicationDetailsViewBody`
- **Changed:** Received code from `lib/features/medications/presentation/views/medication_details_view.dart` (`MedicationDetailsViewBody`). Separated into a thin view and its body.
- **Why:** One class or concern per file, in the `lib.zip` folder layout. `lib.zip` gives every screen `XView` plus `widgets/x_view_body.dart`.
- **lib.zip rule:** View/ViewBody
- **Runtime effect:** None intended: structural move. Split views keep the same text strings and translation keys as the original.
- **Checked by:** `flutter analyze` clean; full test suite; captures of screens outside the pharmacist area match the original commit (only the four search-button screens differ). Not every widget state is captured.
- **Touched in this final audit:** no

#### `lib/features/medications/presentation/views/widgets/medications_view_body.dart` — +53/−0
- **Before:** did not exist
- **Now:** body taken out of its view: `MedicationsViewBody`
- **Changed:** Body split from its view, plus a search button in the header (first round). Received code from `lib/features/medications/presentation/views/medications_view.dart` (`MedicationsViewBody`). Separated into a thin view and its body.
- **Why:** View/ViewBody; entry point to search. One class or concern per file, in the `lib.zip` folder layout. `lib.zip` gives every screen `XView` plus `widgets/x_view_body.dart`.
- **lib.zip rule:** View/ViewBody
- **Runtime effect:** New: one search button. These are the four screens that differ from the original.
- **Checked by:** `flutter analyze` clean; full test suite; captures of screens outside the pharmacist area match the original commit (only the four search-button screens differ). Not every widget state is captured.
- **Touched in this final audit:** no

#### `lib/features/medications/presentation/views/widgets/taken_between.dart` — +38/−0
- **Before:** did not exist
- **Now:** constructor/argument style only: `TakenBetween`
- **Changed:** Received code from `lib/features/medications/presentation/views/widgets/medication_card.dart` (`TakenBetween`).
- **Why:** One class or concern per file, in the `lib.zip` folder layout.
- **lib.zip rule:** consistency of imports and call sites
- **Runtime effect:** None: declarations are unchanged apart from names or argument style.
- **Checked by:** `flutter analyze` clean; full test suite; captures of screens outside the pharmacist area match the original commit (only the four search-button screens differ). Not every widget state is captured.
- **Touched in this final audit:** no

### notifications

#### `lib/features/notifications/data/datasource/local/notification_preferences_local.dart` — +29/−0
- **Before:** did not exist
- **Now:** constructor/argument style only: `NotificationPreferencesLocal`
- **Changed:** Received code from `lib/features/notifications/data/datasources/notification_preferences_local_data_source.dart` (`NotificationPreferencesLocal`). Constructor takes named arguments, and its callers match: `NotificationPreferencesLocal` (fields `_store`→`keyValueStore`).
- **Why:** One class or concern per file, in the `lib.zip` folder layout. `lib.zip` injects by named argument with descriptive field names.
- **lib.zip rule:** named injection, `datasource/local|remote`
- **Runtime effect:** None: declarations are unchanged apart from names or argument style.
- **Checked by:** `flutter analyze` clean; full test suite; the logged API requests are identical in both screen comparisons.
- **Touched in this final audit:** no

#### `lib/features/notifications/presentation/views/widgets/notification_filter_chip.dart` — +48/−0
- **Before:** did not exist
- **Now:** constructor/argument style only: `NotificationFilterChip`
- **Changed:** Received code from `lib/features/notifications/presentation/views/widgets/notification_filter_bar.dart` (`NotificationFilterChip`).
- **Why:** One class or concern per file, in the `lib.zip` folder layout.
- **lib.zip rule:** consistency of imports and call sites
- **Runtime effect:** None: declarations are unchanged apart from names or argument style.
- **Checked by:** `flutter analyze` clean; full test suite; captures of screens outside the pharmacist area match the original commit (only the four search-button screens differ). Not every widget state is captured.
- **Touched in this final audit:** no

#### `lib/features/notifications/presentation/views/widgets/notification_settings_view_body.dart` — +105/−0
- **Before:** did not exist
- **Now:** body taken out of its view: `NotificationSettingsViewBody`
- **Changed:** Received code from `lib/features/notifications/presentation/views/notification_settings_view.dart` (`NotificationSettingsViewBody`). Separated into a thin view and its body.
- **Why:** One class or concern per file, in the `lib.zip` folder layout. `lib.zip` gives every screen `XView` plus `widgets/x_view_body.dart`.
- **lib.zip rule:** View/ViewBody
- **Runtime effect:** None intended: structural move. Split views keep the same text strings and translation keys as the original.
- **Checked by:** `flutter analyze` clean; full test suite; captures of screens outside the pharmacist area match the original commit (only the four search-button screens differ). Not every widget state is captured.
- **Touched in this final audit:** no

#### `lib/features/notifications/presentation/views/widgets/notifications_view_body.dart` — +85/−0
- **Before:** did not exist
- **Now:** body taken out of its view: `NotificationsViewBody`, `_NotificationsViewBodyState`
- **Changed:** Received code from `lib/features/notifications/presentation/views/notifications_view.dart` (`NotificationsViewBody`, `_NotificationsViewBodyState`). Separated into a thin view and its body.
- **Why:** One class or concern per file, in the `lib.zip` folder layout. `lib.zip` gives every screen `XView` plus `widgets/x_view_body.dart`.
- **lib.zip rule:** View/ViewBody
- **Runtime effect:** None intended: structural move. Split views keep the same text strings and translation keys as the original.
- **Checked by:** `flutter analyze` clean; full test suite; captures of screens outside the pharmacist area match the original commit (only the four search-button screens differ). Not every widget state is captured.
- **Touched in this final audit:** no

#### `lib/features/notifications/presentation/views/widgets/preference_row.dart` — +64/−0
- **Before:** did not exist
- **Now:** constructor/argument style only: `PreferenceRow`
- **Changed:** Received code from `lib/features/notifications/presentation/views/notification_settings_view.dart` (`PreferenceRow`).
- **Why:** One class or concern per file, in the `lib.zip` folder layout.
- **lib.zip rule:** consistency of imports and call sites
- **Runtime effect:** None: declarations are unchanged apart from names or argument style.
- **Checked by:** `flutter analyze` clean; full test suite; captures of screens outside the pharmacist area match the original commit (only the four search-button screens differ). Not every widget state is captured.
- **Touched in this final audit:** no

### onboarding

#### `lib/features/onboarding/data/datasource/local/onboarding_local.dart` — +13/−0
- **Before:** did not exist
- **Now:** constructor/argument style only: `OnboardingLocal`
- **Changed:** Received code from `lib/features/onboarding/data/datasources/onboarding_local_data_source.dart` (`OnboardingLocal`). Constructor takes named arguments, and its callers match: `OnboardingLocal` (fields `_store`→`keyValueStore`).
- **Why:** One class or concern per file, in the `lib.zip` folder layout. `lib.zip` injects by named argument with descriptive field names.
- **lib.zip rule:** named injection, `datasource/local|remote`
- **Runtime effect:** None: declarations are unchanged apart from names or argument style.
- **Checked by:** `flutter analyze` clean; full test suite; the logged API requests are identical in both screen comparisons.
- **Touched in this final audit:** no

#### `lib/features/onboarding/presentation/manager/onboarding/onboarding_cubit.dart` — +16/−0
- **Before:** did not exist
- **Now:** constructor/argument style only: `OnboardingCubit`
- **Changed:** Received code from `lib/features/onboarding/presentation/manager/onboarding_cubit.dart` (`OnboardingCubit`). Constructor takes named arguments, and its callers match: `OnboardingCubit` (fields `_repo`→`onboardingRepo`).
- **Why:** One class or concern per file, in the `lib.zip` folder layout. `lib.zip` injects by named argument with descriptive field names.
- **lib.zip rule:** named injection, `manager/<name>/` cubit with `part` state
- **Runtime effect:** None: declarations are unchanged apart from names or argument style.
- **Checked by:** `flutter analyze` clean; full test suite; captures of screens outside the pharmacist area match the original commit (only the four search-button screens differ). Not every widget state is captured.
- **Touched in this final audit:** no

#### `lib/features/onboarding/presentation/manager/onboarding/onboarding_state.dart` — +14/−0
- **Before:** did not exist
- **Now:** unchanged: `OnboardingState`
- **Changed:** Received code from `lib/features/onboarding/presentation/manager/onboarding_cubit.dart` (`OnboardingState`).
- **Why:** One class or concern per file, in the `lib.zip` folder layout.
- **lib.zip rule:** `manager/<name>/` cubit with `part` state
- **Runtime effect:** None: declarations are unchanged apart from names or argument style.
- **Checked by:** `flutter analyze` clean; full test suite; captures of screens outside the pharmacist area match the original commit (only the four search-button screens differ). Not every widget state is captured.
- **Touched in this final audit:** no

#### `lib/features/onboarding/presentation/views/helpers/illustration_card_decoration.dart` — +17/−0
- **Before:** did not exist
- **Now:** unchanged: `illustrationCardDecoration`
- **Changed:** Received code from `lib/features/onboarding/presentation/views/widgets/illustration_parts.dart` (`illustrationCardDecoration`).
- **Why:** One class or concern per file, in the `lib.zip` folder layout.
- **lib.zip rule:** helpers folder
- **Runtime effect:** None: declarations are unchanged apart from names or argument style.
- **Checked by:** `flutter analyze` clean; full test suite; captures of screens outside the pharmacist area match the original commit (only the four search-button screens differ). Not every widget state is captured.
- **Touched in this final audit:** no

#### `lib/features/onboarding/presentation/views/widgets/illustration_header.dart` — +42/−0
- **Before:** did not exist
- **Now:** constructor/argument style only: `IllustrationHeader`
- **Changed:** Received code from `lib/features/onboarding/presentation/views/widgets/prescription_illustration.dart` (`IllustrationHeader`).
- **Why:** One class or concern per file, in the `lib.zip` folder layout.
- **lib.zip rule:** consistency of imports and call sites
- **Runtime effect:** None: declarations are unchanged apart from names or argument style.
- **Checked by:** `flutter analyze` clean; full test suite; captures of screens outside the pharmacist area match the original commit (only the four search-button screens differ). Not every widget state is captured.
- **Touched in this final audit:** no

#### `lib/features/onboarding/presentation/views/widgets/illustration_medicine.dart` — +90/−0
- **Before:** did not exist
- **Now:** constructor/argument style only: `IllustrationMedicine`
- **Changed:** Received code from `lib/features/onboarding/presentation/views/widgets/prescription_illustration.dart` (`IllustrationMedicine`).
- **Why:** One class or concern per file, in the `lib.zip` folder layout.
- **lib.zip rule:** consistency of imports and call sites
- **Runtime effect:** None: declarations are unchanged apart from names or argument style.
- **Checked by:** `flutter analyze` clean; full test suite; captures of screens outside the pharmacist area match the original commit (only the four search-button screens differ). Not every widget state is captured.
- **Touched in this final audit:** no

#### `lib/features/onboarding/presentation/views/widgets/illustration_record_card.dart` — +62/−0
- **Before:** did not exist
- **Now:** constructor/argument style only: `IllustrationRecordCard`
- **Changed:** Received code from `lib/features/onboarding/presentation/views/widgets/organized_illustration.dart` (`IllustrationRecordCard`).
- **Why:** One class or concern per file, in the `lib.zip` folder layout.
- **lib.zip rule:** consistency of imports and call sites
- **Runtime effect:** None: declarations are unchanged apart from names or argument style.
- **Checked by:** `flutter analyze` clean; full test suite; captures of screens outside the pharmacist area match the original commit (only the four search-button screens differ). Not every widget state is captured.
- **Touched in this final audit:** no

#### `lib/features/onboarding/presentation/views/widgets/illustration_schedule_card.dart` — +34/−0
- **Before:** did not exist
- **Now:** constructor/argument style only: `IllustrationScheduleCard`
- **Changed:** Received code from `lib/features/onboarding/presentation/views/widgets/organized_illustration.dart` (`IllustrationScheduleCard`).
- **Why:** One class or concern per file, in the `lib.zip` folder layout.
- **lib.zip rule:** consistency of imports and call sites
- **Runtime effect:** None: declarations are unchanged apart from names or argument style.
- **Checked by:** `flutter analyze` clean; full test suite; captures of screens outside the pharmacist area match the original commit (only the four search-button screens differ). Not every widget state is captured.
- **Touched in this final audit:** no

#### `lib/features/onboarding/presentation/views/widgets/illustration_tag.dart` — +38/−0
- **Before:** did not exist
- **Now:** constructor/argument style only: `IllustrationTag`
- **Changed:** Received code from `lib/features/onboarding/presentation/views/widgets/prescription_illustration.dart` (`IllustrationTag`).
- **Why:** One class or concern per file, in the `lib.zip` folder layout.
- **lib.zip rule:** consistency of imports and call sites
- **Runtime effect:** None: declarations are unchanged apart from names or argument style.
- **Checked by:** `flutter analyze` clean; full test suite; captures of screens outside the pharmacist area match the original commit (only the four search-button screens differ). Not every widget state is captured.
- **Touched in this final audit:** no

#### `lib/features/onboarding/presentation/views/widgets/onboarding_top_bar.dart` — +38/−0
- **Before:** did not exist
- **Now:** constructor/argument style only: `OnboardingTopBar`
- **Changed:** Received code from `lib/features/onboarding/presentation/views/widgets/onboarding_view_body.dart` (`OnboardingTopBar`).
- **Why:** One class or concern per file, in the `lib.zip` folder layout.
- **lib.zip rule:** consistency of imports and call sites
- **Runtime effect:** None: declarations are unchanged apart from names or argument style.
- **Checked by:** `flutter analyze` clean; full test suite; captures of screens outside the pharmacist area match the original commit (only the four search-button screens differ). Not every widget state is captured.
- **Touched in this final audit:** no

### patient_profile

#### `lib/features/patient_profile/data/datasource/local/patient_profile_local.dart` — +20/−0
- **Before:** did not exist
- **Now:** constructor/argument style only: `PatientProfileLocal`
- **Changed:** Received code from `lib/features/patient_profile/data/datasources/patient_profile_local_data_source.dart` (`PatientProfileLocal`). Constructor takes named arguments, and its callers match: `PatientProfileLocal` (fields `_store`→`keyValueStore`, `_owner`→`owner`).
- **Why:** One class or concern per file, in the `lib.zip` folder layout. `lib.zip` injects by named argument with descriptive field names.
- **lib.zip rule:** named injection, `datasource/local|remote`
- **Runtime effect:** None: declarations are unchanged apart from names or argument style.
- **Checked by:** `flutter analyze` clean; full test suite; the logged API requests are identical in both screen comparisons.
- **Touched in this final audit:** no

#### `lib/features/patient_profile/domain/entities/profile_failure.dart` — +9/−0
- **Before:** did not exist
- **Now:** unchanged: `ProfileError`, `ProfileFailure`
- **Changed:** Received code from `lib/features/patient_profile/domain/usecases/save_profile_use_case.dart` (`ProfileError`, `ProfileFailure`).
- **Why:** One class or concern per file, in the `lib.zip` folder layout.
- **lib.zip rule:** consistency of imports and call sites
- **Runtime effect:** None: declarations are unchanged apart from names or argument style.
- **Checked by:** `flutter analyze` clean; full test suite; the logged API requests are identical in both screen comparisons.
- **Touched in this final audit:** yes

#### `lib/features/patient_profile/presentation/views/widgets/allergies_step.dart` — +32/−0
- **Before:** did not exist
- **Now:** code changed: `AllergiesStep` (+2/−2 lines)
- **Changed:** Searches through the cubit instead of `getIt`. Received code from `lib/features/patient_profile/presentation/views/widgets/conditions_step.dart` (`AllergiesStep`). `super.key` moved to the front of the parameter list.
- **Why:** No service locator inside features. One class or concern per file, in the `lib.zip` folder layout. All 57 such constructors in `lib.zip` list it first.
- **lib.zip rule:** `super.key` first
- **Runtime effect:** None intended.
- **Checked by:** `flutter analyze` clean; full test suite; captures of screens outside the pharmacist area match the original commit (only the four search-button screens differ). Not every widget state is captured.
- **Touched in this final audit:** no

#### `lib/features/patient_profile/presentation/views/widgets/medical_info_card.dart` — +70/−0
- **Before:** did not exist
- **Now:** constructor/argument style only: `MedicalInfoCard`
- **Changed:** Received code from `lib/features/patient_profile/presentation/views/widgets/medical_profile_cards.dart` (`MedicalInfoCard`).
- **Why:** One class or concern per file, in the `lib.zip` folder layout.
- **lib.zip rule:** consistency of imports and call sites
- **Runtime effect:** None: declarations are unchanged apart from names or argument style.
- **Checked by:** `flutter analyze` clean; full test suite; captures of screens outside the pharmacist area match the original commit (only the four search-button screens differ). Not every widget state is captured.
- **Touched in this final audit:** no

#### `lib/features/patient_profile/presentation/views/widgets/medical_profile_view_body.dart` — +42/−0
- **Before:** did not exist
- **Now:** body taken out of its view: `MedicalProfileViewBody`
- **Changed:** Received code from `lib/features/patient_profile/presentation/views/medical_profile_view.dart` (`MedicalProfileViewBody`). Separated into a thin view and its body.
- **Why:** One class or concern per file, in the `lib.zip` folder layout. `lib.zip` gives every screen `XView` plus `widgets/x_view_body.dart`.
- **lib.zip rule:** View/ViewBody
- **Runtime effect:** None intended: structural move. Split views keep the same text strings and translation keys as the original.
- **Checked by:** `flutter analyze` clean; full test suite; captures of screens outside the pharmacist area match the original commit (only the four search-button screens differ). Not every widget state is captured.
- **Touched in this final audit:** no

#### `lib/features/patient_profile/presentation/views/widgets/my_doctors_view_body.dart` — +147/−0
- **Before:** did not exist
- **Now:** body taken out of its view: `MyDoctorsViewBody`, `_MyDoctorsViewBodyState`
- **Changed:** Received code from `lib/features/patient_profile/presentation/views/my_doctors_view.dart` (`MyDoctorsViewBody`, `_MyDoctorsViewBodyState`). Separated into a thin view and its body.
- **Why:** One class or concern per file, in the `lib.zip` folder layout. `lib.zip` gives every screen `XView` plus `widgets/x_view_body.dart`.
- **lib.zip rule:** View/ViewBody
- **Runtime effect:** None intended: structural move. Split views keep the same text strings and translation keys as the original.
- **Checked by:** `flutter analyze` clean; full test suite; captures of screens outside the pharmacist area match the original commit (only the four search-button screens differ). Not every widget state is captured.
- **Touched in this final audit:** no

#### `lib/features/patient_profile/presentation/views/widgets/patient_id_view_body.dart` — +121/−0
- **Before:** did not exist
- **Now:** body taken out of its view: `PatientIdViewBody`
- **Changed:** Received code from `lib/features/patient_profile/presentation/views/patient_id_view.dart` (`PatientIdViewBody`). Separated into a thin view and its body.
- **Why:** One class or concern per file, in the `lib.zip` folder layout. `lib.zip` gives every screen `XView` plus `widgets/x_view_body.dart`.
- **lib.zip rule:** View/ViewBody
- **Runtime effect:** None intended: structural move. Split views keep the same text strings and translation keys as the original.
- **Checked by:** `flutter analyze` clean; full test suite; captures of screens outside the pharmacist area match the original commit (only the four search-button screens differ). Not every widget state is captured.
- **Touched in this final audit:** no

#### `lib/features/patient_profile/presentation/views/widgets/pharmacist_access_view_body.dart` — +190/−0
- **Before:** did not exist
- **Now:** body taken out of its view: `PharmacistAccessViewBody`, `_PharmacistAccessViewBodyState`
- **Changed:** Received code from `lib/features/patient_profile/presentation/views/pharmacist_access_view.dart` (`PharmacistAccessViewBody`, `_PharmacistAccessViewBodyState`). Separated into a thin view and its body.
- **Why:** One class or concern per file, in the `lib.zip` folder layout. `lib.zip` gives every screen `XView` plus `widgets/x_view_body.dart`.
- **lib.zip rule:** View/ViewBody
- **Runtime effect:** None intended: structural move. Split views keep the same text strings and translation keys as the original.
- **Checked by:** `flutter analyze` clean; full test suite; captures of screens outside the pharmacist area match the original commit (only the four search-button screens differ). Not every widget state is captured.
- **Touched in this final audit:** no

#### `lib/features/patient_profile/presentation/views/widgets/profile_setup_view_body.dart` — +155/−0
- **Before:** did not exist
- **Now:** body taken out of its view: `ProfileSetupViewBody`
- **Changed:** Received code from `lib/features/patient_profile/presentation/views/profile_setup_view.dart` (`ProfileSetupViewBody`). Separated into a thin view and its body.
- **Why:** One class or concern per file, in the `lib.zip` folder layout. `lib.zip` gives every screen `XView` plus `widgets/x_view_body.dart`.
- **lib.zip rule:** View/ViewBody
- **Runtime effect:** None intended: structural move. Split views keep the same text strings and translation keys as the original.
- **Checked by:** `flutter analyze` clean; full test suite; captures of screens outside the pharmacist area match the original commit (only the four search-button screens differ). Not every widget state is captured.
- **Touched in this final audit:** no

#### `lib/features/patient_profile/presentation/views/widgets/profile_view_body.dart` — +115/−0
- **Before:** did not exist
- **Now:** body taken out of its view: `ProfileViewBody`
- **Changed:** Received code from `lib/features/patient_profile/presentation/views/profile_view.dart` (`ProfileViewBody`). Separated into a thin view and its body.
- **Why:** One class or concern per file, in the `lib.zip` folder layout. `lib.zip` gives every screen `XView` plus `widgets/x_view_body.dart`.
- **lib.zip rule:** View/ViewBody
- **Runtime effect:** None intended: structural move. Split views keep the same text strings and translation keys as the original.
- **Checked by:** `flutter analyze` clean; full test suite; captures of screens outside the pharmacist area match the original commit (only the four search-button screens differ). Not every widget state is captured.
- **Touched in this final audit:** no

### pharmacist

#### `lib/features/pharmacist/domain/entities/recent_activity.dart` — +36/−0
- **Before:** did not exist
- **Now:** new: `RecentActivity`, `ReportActivity`, `AccessRequestActivity`
- **Changed:** New sealed type: a sent report or access request.
- **Why:** Home "Recent Activities".
- **lib.zip rule:** consistency of imports and call sites
- **Runtime effect:** New.
- **Checked by:** `flutter analyze` clean; full test suite; the logged API requests are identical in both screen comparisons.
- **Touched in this final audit:** no

#### `lib/features/pharmacist/domain/helpers/patient_session_memory.dart` — +54/−0
- **Before:** did not exist
- **Now:** constructor/argument style only: `PatientSessionMemory`
- **Changed:** Received code from `lib/features/pharmacist/domain/usecases/patient_access_use_cases.dart` (`PatientSessionMemory`). Constructor takes named arguments, and its callers match: `PatientSessionMemory` (fields `_auth`→`authRepo`).
- **Why:** One class or concern per file, in the `lib.zip` folder layout. `lib.zip` injects by named argument with descriptive field names.
- **lib.zip rule:** named injection
- **Runtime effect:** None: declarations are unchanged apart from names or argument style.
- **Checked by:** `flutter analyze` clean; full test suite; the logged API requests are identical in both screen comparisons.
- **Touched in this final audit:** yes

#### `lib/features/pharmacist/domain/helpers/recent_activities.dart` — +16/−0
- **Before:** did not exist
- **Now:** new: `recentActivities`
- **Changed:** New pure function merging the newest three activities. Moved out of `usecases/` in this audit.
- **Why:** Only use cases live in `usecases/`.
- **lib.zip rule:** consistency of imports and call sites
- **Runtime effect:** New (first round).
- **Checked by:** `flutter analyze` clean; full test suite; the logged API requests are identical in both screen comparisons.
- **Touched in this final audit:** yes

#### `lib/features/pharmacist/domain/usecases/find_patient_use_case.dart` — +53/−0
- **Before:** did not exist
- **Now:** constructor/argument style only: `FindPatientUseCase`
- **Changed:** Received code from `lib/features/pharmacist/domain/usecases/patient_access_use_cases.dart` (`FindPatientUseCase`). Constructor takes named arguments, and its callers match: `FindPatientUseCase` (fields `_repo`→`pharmacistRepo`, `_memory`→`patientSessionMemory`).
- **Why:** One class or concern per file, in the `lib.zip` folder layout. `lib.zip` injects by named argument with descriptive field names.
- **lib.zip rule:** named injection
- **Runtime effect:** None: declarations are unchanged apart from names or argument style.
- **Checked by:** `flutter analyze` clean; full test suite; the logged API requests are identical in both screen comparisons.
- **Touched in this final audit:** no

#### `lib/features/pharmacist/domain/usecases/get_referral_use_case.dart` — +32/−0
- **Before:** did not exist
- **Now:** new: `GetReferralUseCase`
- **Changed:** New use case holding the former route helper that finds one report. Constructor takes named arguments, and its callers match: `GetReferralUseCase` (fields `_repo`→`pharmacistRepo`).
- **Why:** Business logic out of routes. `lib.zip` injects by named argument with descriptive field names.
- **lib.zip rule:** named injection
- **Runtime effect:** None intended.
- **Checked by:** `flutter analyze` clean; full test suite; the logged API requests are identical in both screen comparisons.
- **Touched in this final audit:** no

#### `lib/features/pharmacist/domain/usecases/request_patient_access_use_case.dart` — +35/−0
- **Before:** did not exist
- **Now:** constructor/argument style only: `RequestPatientAccessUseCase`
- **Changed:** Received code from `lib/features/pharmacist/domain/usecases/patient_access_use_cases.dart` (`RequestPatientAccessUseCase`). Constructor takes named arguments, and its callers match: `RequestPatientAccessUseCase` (fields `_repo`→`pharmacistRepo`, `_memory`→`patientSessionMemory`).
- **Why:** One class or concern per file, in the `lib.zip` folder layout. `lib.zip` injects by named argument with descriptive field names.
- **lib.zip rule:** named injection
- **Runtime effect:** None: declarations are unchanged apart from names or argument style.
- **Checked by:** `flutter analyze` clean; full test suite; the logged API requests are identical in both screen comparisons.
- **Touched in this final audit:** no

#### `lib/features/pharmacist/presentation/manager/drug_alternatives/drug_alternatives_cubit.dart` — +37/−0
- **Before:** did not exist
- **Now:** new: `DrugAlternativesCubit`
- **Changed:** New cubit that reads `/drugs/{id}/alternatives` for a chosen drug. Constructor takes named arguments, and its callers match: `DrugAlternativesCubit` (fields `_repo`→`alternativesRepo`).
- **Why:** Drug Alternatives screen. `lib.zip` injects by named argument with descriptive field names.
- **lib.zip rule:** named injection, `manager/<name>/` cubit with `part` state
- **Runtime effect:** New.
- **Checked by:** `flutter analyze` clean; full test suite incl. pharmacist tests; pharmacist captures identical to this audit's starting point (not compared with the original where redesigned).
- **Touched in this final audit:** no

#### `lib/features/pharmacist/presentation/manager/drug_alternatives/drug_alternatives_state.dart` — +42/−0
- **Before:** did not exist
- **Now:** new: `DrugAlternativesState`, `DrugAlternativesIdle`, `DrugAlternativesLoading`, `DrugAlternativesLoaded`, `DrugAlternativesFailed`
- **Changed:** Idle, loading, loaded and failed states of that cubit.
- **Why:** `lib.zip` cubit + state part.
- **lib.zip rule:** `manager/<name>/` cubit with `part` state
- **Runtime effect:** New.
- **Checked by:** `flutter analyze` clean; full test suite incl. pharmacist tests; pharmacist captures identical to this audit's starting point (not compared with the original where redesigned).
- **Touched in this final audit:** no

#### `lib/features/pharmacist/presentation/manager/find_patient/find_patient_cubit.dart` — +32/−0
- **Before:** did not exist
- **Now:** code changed: `FindPatientCubit` (+19/−6 lines)
- **Changed:** Added `markRequested()`, which shows the found patient as pending after a request. Received code from `lib/features/pharmacist/presentation/manager/pharmacist_cubits.dart` (`FindPatientCubit`). Constructor takes named arguments, and its callers match: `FindPatientCubit` (fields `_find`→`findPatientUseCase`).
- **Why:** Find Patient now stays on one screen. One class or concern per file, in the `lib.zip` folder layout. `lib.zip` injects by named argument with descriptive field names.
- **lib.zip rule:** named injection, `manager/<name>/` cubit with `part` state
- **Runtime effect:** New: inline result state.
- **Checked by:** `flutter analyze` clean; full test suite incl. pharmacist tests; pharmacist captures identical to this audit's starting point (not compared with the original where redesigned).
- **Touched in this final audit:** no

#### `lib/features/pharmacist/presentation/manager/pharmacist_tab/pharmacist_tab_cubit.dart` — +8/−0
- **Before:** did not exist
- **Now:** unchanged: `PharmacistTabCubit`
- **Changed:** Received code from `lib/features/pharmacist/presentation/manager/pharmacist_tab_cubit.dart` (`PharmacistTabCubit`).
- **Why:** One class or concern per file, in the `lib.zip` folder layout.
- **lib.zip rule:** `manager/<name>/` cubit with `part` state
- **Runtime effect:** None: declarations are unchanged apart from names or argument style.
- **Checked by:** `flutter analyze` clean; full test suite incl. pharmacist tests; pharmacist captures identical to this audit's starting point (not compared with the original where redesigned).
- **Touched in this final audit:** no

#### `lib/features/pharmacist/presentation/manager/pharmacist_tab/pharmacist_tab_state.dart` — +11/−0
- **Before:** did not exist
- **Now:** code changed: `PharmacistTab` (+1/−1 lines); unchanged: `PharmacistTabRequest`
- **Changed:** The `reports` tab was removed from the enum. Received code from `lib/features/pharmacist/presentation/manager/pharmacist_tab_cubit.dart` (`PharmacistTab`, `PharmacistTabRequest`).
- **Why:** The new design has four tabs; reports open from the home. One class or concern per file, in the `lib.zip` folder layout.
- **lib.zip rule:** `manager/<name>/` cubit with `part` state
- **Runtime effect:** Changed on purpose (first round): reports are a page.
- **Checked by:** `flutter analyze` clean; full test suite incl. pharmacist tests; pharmacist captures identical to this audit's starting point (not compared with the original where redesigned).
- **Touched in this final audit:** no

#### `lib/features/pharmacist/presentation/manager/propose_report/propose_report_cubit.dart` — +35/−0
- **Before:** did not exist
- **Now:** constructor/argument style only: `ProposeReportCubit`
- **Changed:** Received code from `lib/features/pharmacist/presentation/manager/pharmacist_cubits.dart` (`ProposeReportCubit`). Constructor takes named arguments, and its callers match: `ProposeReportCubit` (fields `_propose`→`proposeAlternativeUseCase`).
- **Why:** One class or concern per file, in the `lib.zip` folder layout. `lib.zip` injects by named argument with descriptive field names.
- **lib.zip rule:** named injection, `manager/<name>/` cubit with `part` state
- **Runtime effect:** None: declarations are unchanged apart from names or argument style.
- **Checked by:** `flutter analyze` clean; full test suite incl. pharmacist tests; pharmacist captures identical to this audit's starting point (not compared with the original where redesigned).
- **Touched in this final audit:** no

#### `lib/features/pharmacist/presentation/manager/request_access/request_access_cubit.dart` — +13/−0
- **Before:** did not exist
- **Now:** constructor/argument style only: `RequestAccessCubit`
- **Changed:** Received code from `lib/features/pharmacist/presentation/manager/pharmacist_cubits.dart` (`RequestAccessCubit`). Constructor takes named arguments, and its callers match: `RequestAccessCubit` (fields `_request`→`requestPatientAccessUseCase`).
- **Why:** One class or concern per file, in the `lib.zip` folder layout. `lib.zip` injects by named argument with descriptive field names.
- **lib.zip rule:** named injection, `manager/<name>/` cubit with `part` state
- **Runtime effect:** None: declarations are unchanged apart from names or argument style.
- **Checked by:** `flutter analyze` clean; full test suite incl. pharmacist tests; pharmacist captures identical to this audit's starting point (not compared with the original where redesigned).
- **Touched in this final audit:** no

#### `lib/features/pharmacist/presentation/views/alternative_compare_view.dart` — +18/−0
- **Before:** did not exist
- **Now:** split into View + ViewBody: `AlternativeCompareView`
- **Changed:** Received code from `lib/features/pharmacist/presentation/views/alternative_search_view.dart` (`AlternativeCompareView`). Separated into a thin view and its body. `super.key` moved to the front of the parameter list.
- **Why:** One class or concern per file, in the `lib.zip` folder layout. `lib.zip` gives every screen `XView` plus `widgets/x_view_body.dart`. All 57 such constructors in `lib.zip` list it first.
- **lib.zip rule:** View/ViewBody, `super.key` first
- **Runtime effect:** None intended: structural move. Split views keep the same text strings and translation keys as the original.
- **Checked by:** `flutter analyze` clean; full test suite incl. pharmacist tests; pharmacist captures identical to this audit's starting point (not compared with the original where redesigned).
- **Touched in this final audit:** no

#### `lib/features/pharmacist/presentation/views/doctor_report_detail_view.dart` — +13/−0
- **Before:** did not exist
- **Now:** split into View + ViewBody: `DoctorReportDetailView`
- **Changed:** Thin view. Received code from `lib/features/pharmacist/presentation/views/doctor_report_views.dart` (`DoctorReportDetailView`). Separated into a thin view and its body.
- **Why:** View/ViewBody. One class or concern per file, in the `lib.zip` folder layout. `lib.zip` gives every screen `XView` plus `widgets/x_view_body.dart`.
- **lib.zip rule:** View/ViewBody
- **Runtime effect:** Changed on purpose.
- **Checked by:** `flutter analyze` clean; full test suite incl. pharmacist tests; pharmacist captures identical to this audit's starting point (not compared with the original where redesigned).
- **Touched in this final audit:** no

#### `lib/features/pharmacist/presentation/views/doctor_report_sent_view.dart` — +16/−0
- **Before:** did not exist
- **Now:** split into View + ViewBody: `DoctorReportSentView`
- **Changed:** Received code from `lib/features/pharmacist/presentation/views/doctor_report_views.dart` (`DoctorReportSentView`). Separated into a thin view and its body. `super.key` moved to the front of the parameter list.
- **Why:** One class or concern per file, in the `lib.zip` folder layout. `lib.zip` gives every screen `XView` plus `widgets/x_view_body.dart`. All 57 such constructors in `lib.zip` list it first.
- **lib.zip rule:** View/ViewBody, `super.key` first
- **Runtime effect:** None intended: structural move. Split views keep the same text strings and translation keys as the original.
- **Checked by:** `flutter analyze` clean; full test suite incl. pharmacist tests; pharmacist captures identical to this audit's starting point (not compared with the original where redesigned).
- **Touched in this final audit:** no

#### `lib/features/pharmacist/presentation/views/drug_alternatives_view.dart` — +14/−0
- **Before:** did not exist
- **Now:** new: `DrugAlternativesView`
- **Changed:** New Drug Alternatives screen.
- **Why:** Pharmacist design.
- **lib.zip rule:** consistency of imports and call sites
- **Runtime effect:** New.
- **Checked by:** `flutter analyze` clean; full test suite incl. pharmacist tests; pharmacist captures identical to this audit's starting point (not compared with the original where redesigned).
- **Touched in this final audit:** no

#### `lib/features/pharmacist/presentation/views/drug_guide_view.dart` — +13/−0
- **Before:** did not exist
- **Now:** new: `DrugGuideView`
- **Changed:** New Drug Guide screen.
- **Why:** Replaces the unsupported dosage guide.
- **lib.zip rule:** consistency of imports and call sites
- **Runtime effect:** New; gives no dose.
- **Checked by:** `flutter analyze` clean; full test suite incl. pharmacist tests; pharmacist captures identical to this audit's starting point (not compared with the original where redesigned).
- **Touched in this final audit:** no

#### `lib/features/pharmacist/presentation/views/helpers/parse_access_code.dart` — +8/−0
- **Before:** did not exist
- **Now:** new: `parseAccessCode`
- **Changed:** `ScanAccessCodeView.parse` as a helper function.
- **Why:** `lib.zip` helpers.
- **lib.zip rule:** helpers folder
- **Runtime effect:** None intended.
- **Checked by:** `flutter analyze` clean; full test suite incl. pharmacist tests; pharmacist captures identical to this audit's starting point (not compared with the original where redesigned).
- **Touched in this final audit:** no

#### `lib/features/pharmacist/presentation/views/helpers/parse_patient_code.dart` — +5/−0
- **Before:** did not exist
- **Now:** new: `parsePatientCode`
- **Changed:** `ScanAccessCodeView.parsePatient` as a helper function.
- **Why:** `lib.zip` helpers.
- **lib.zip rule:** helpers folder
- **Runtime effect:** None intended.
- **Checked by:** `flutter analyze` clean; full test suite incl. pharmacist tests; pharmacist captures identical to this audit's starting point (not compared with the original where redesigned).
- **Touched in this final audit:** no

#### `lib/features/pharmacist/presentation/views/pharmacist_alert_view.dart` — +30/−0
- **Before:** did not exist
- **Now:** unchanged: `AlertSelection`; split into View + ViewBody: `PharmacistAlertView`
- **Changed:** Received code from `lib/features/pharmacist/presentation/views/pharmacist_safety_view.dart` (`AlertSelection`, `PharmacistAlertView`). Separated into a thin view and its body.
- **Why:** One class or concern per file, in the `lib.zip` folder layout. `lib.zip` gives every screen `XView` plus `widgets/x_view_body.dart`.
- **lib.zip rule:** View/ViewBody
- **Runtime effect:** None intended: structural move. Split views keep the same text strings and translation keys as the original.
- **Checked by:** `flutter analyze` clean; full test suite incl. pharmacist tests; pharmacist captures identical to this audit's starting point (not compared with the original where redesigned).
- **Touched in this final audit:** no

#### `lib/features/pharmacist/presentation/views/pharmacist_dashboard_view.dart` — +16/−0
- **Before:** did not exist
- **Now:** split into View + ViewBody: `PharmacistDashboardView`
- **Changed:** Was `pharmacist_dashboard_tab.dart`; thin view. Received code from `lib/features/pharmacist/presentation/views/pharmacist_dashboard_tab.dart` (`PharmacistDashboardView`). Separated into a thin view and its body.
- **Why:** Home redesign and View naming. One class or concern per file, in the `lib.zip` folder layout. `lib.zip` gives every screen `XView` plus `widgets/x_view_body.dart`.
- **lib.zip rule:** View/ViewBody
- **Runtime effect:** Changed on purpose (first round).
- **Checked by:** `flutter analyze` clean; full test suite incl. pharmacist tests; pharmacist captures identical to this audit's starting point (not compared with the original where redesigned).
- **Touched in this final audit:** no

#### `lib/features/pharmacist/presentation/views/pharmacist_patients_view.dart` — +14/−0
- **Before:** did not exist
- **Now:** split into View + ViewBody: `PharmacistPatientsView`
- **Changed:** Thin view. Received code from `lib/features/pharmacist/presentation/views/pharmacist_tabs.dart` (`PharmacistPatientsView`). Separated into a thin view and its body.
- **Why:** View naming. One class or concern per file, in the `lib.zip` folder layout. `lib.zip` gives every screen `XView` plus `widgets/x_view_body.dart`.
- **lib.zip rule:** View/ViewBody
- **Runtime effect:** Changed on purpose.
- **Checked by:** `flutter analyze` clean; full test suite incl. pharmacist tests; pharmacist captures identical to this audit's starting point (not compared with the original where redesigned).
- **Touched in this final audit:** no

#### `lib/features/pharmacist/presentation/views/pharmacist_prescriptions_view.dart` — +14/−0
- **Before:** did not exist
- **Now:** split into View + ViewBody: `PharmacistPrescriptionsView`
- **Changed:** Thin view. Received code from `lib/features/pharmacist/presentation/views/pharmacist_tabs.dart` (`PharmacistPrescriptionsView`). Separated into a thin view and its body.
- **Why:** View naming. One class or concern per file, in the `lib.zip` folder layout. `lib.zip` gives every screen `XView` plus `widgets/x_view_body.dart`.
- **lib.zip rule:** View/ViewBody
- **Runtime effect:** Changed on purpose.
- **Checked by:** `flutter analyze` clean; full test suite incl. pharmacist tests; pharmacist captures identical to this audit's starting point (not compared with the original where redesigned).
- **Touched in this final audit:** no

#### `lib/features/pharmacist/presentation/views/pharmacist_reports_view.dart` — +13/−0
- **Before:** did not exist
- **Now:** split into View + ViewBody: `PharmacistReportsView`
- **Changed:** Received code from `lib/features/pharmacist/presentation/views/pharmacist_tabs.dart` (`PharmacistReportsView`). Separated into a thin view and its body.
- **Why:** One class or concern per file, in the `lib.zip` folder layout. `lib.zip` gives every screen `XView` plus `widgets/x_view_body.dart`.
- **lib.zip rule:** View/ViewBody
- **Runtime effect:** None intended: structural move. Split views keep the same text strings and translation keys as the original.
- **Checked by:** `flutter analyze` clean; full test suite incl. pharmacist tests; pharmacist captures identical to this audit's starting point (not compared with the original where redesigned).
- **Touched in this final audit:** no

#### `lib/features/pharmacist/presentation/views/send_doctor_report_view.dart` — +29/−0
- **Before:** did not exist
- **Now:** split into View + ViewBody: `SendDoctorReportView`
- **Changed:** Received code from `lib/features/pharmacist/presentation/views/doctor_report_views.dart` (`SendDoctorReportView`). Separated into a thin view and its body.
- **Why:** One class or concern per file, in the `lib.zip` folder layout. `lib.zip` gives every screen `XView` plus `widgets/x_view_body.dart`.
- **lib.zip rule:** View/ViewBody
- **Runtime effect:** None intended: structural move. Split views keep the same text strings and translation keys as the original.
- **Checked by:** `flutter analyze` clean; full test suite incl. pharmacist tests; pharmacist captures identical to this audit's starting point (not compared with the original where redesigned).
- **Touched in this final audit:** no

#### `lib/features/pharmacist/presentation/views/widgets/access_hero.dart` — +97/−0
- **Before:** did not exist
- **Now:** constructor/argument style only: `AccessHero`
- **Changed:** Received code from `lib/features/pharmacist/presentation/views/widgets/pharmacist_widgets.dart` (`AccessHero`).
- **Why:** One class or concern per file, in the `lib.zip` folder layout.
- **lib.zip rule:** consistency of imports and call sites
- **Runtime effect:** None: declarations are unchanged apart from names or argument style.
- **Checked by:** `flutter analyze` clean; full test suite incl. pharmacist tests; pharmacist captures identical to this audit's starting point (not compared with the original where redesigned).
- **Touched in this final audit:** no

#### `lib/features/pharmacist/presentation/views/widgets/access_requests_view_body.dart` — +58/−0
- **Before:** did not exist
- **Now:** body taken out of its view: `AccessRequestsViewBody`, `_AccessRequestsViewBodyState`
- **Changed:** Received code from `lib/features/pharmacist/presentation/views/access_requests_view.dart` (`AccessRequestsViewBody`, `_AccessRequestsViewBodyState`). Separated into a thin view and its body.
- **Why:** One class or concern per file, in the `lib.zip` folder layout. `lib.zip` gives every screen `XView` plus `widgets/x_view_body.dart`.
- **lib.zip rule:** View/ViewBody
- **Runtime effect:** None intended: structural move. Split views keep the same text strings and translation keys as the original.
- **Checked by:** `flutter analyze` clean; full test suite incl. pharmacist tests; pharmacist captures identical to this audit's starting point (not compared with the original where redesigned).
- **Touched in this final audit:** no

#### `lib/features/pharmacist/presentation/views/widgets/alternative_compare_view_body.dart` — +131/−0
- **Before:** did not exist
- **Now:** body taken out of its view: `AlternativeCompareViewBody`
- **Changed:** Received code from `lib/features/pharmacist/presentation/views/alternative_search_view.dart` (`AlternativeCompareViewBody`). Separated into a thin view and its body.
- **Why:** One class or concern per file, in the `lib.zip` folder layout. `lib.zip` gives every screen `XView` plus `widgets/x_view_body.dart`.
- **lib.zip rule:** View/ViewBody
- **Runtime effect:** None intended: structural move. Split views keep the same text strings and translation keys as the original.
- **Checked by:** `flutter analyze` clean; full test suite incl. pharmacist tests; pharmacist captures identical to this audit's starting point (not compared with the original where redesigned).
- **Touched in this final audit:** no

#### `lib/features/pharmacist/presentation/views/widgets/alternative_search_view_body.dart` — +211/−0
- **Before:** did not exist
- **Now:** body taken out of its view: `AlternativeSearchViewBody`, `_AlternativeSearchViewBodyState`
- **Changed:** Received code from `lib/features/pharmacist/presentation/views/alternative_search_view.dart` (`AlternativeSearchViewBody`, `_AlternativeSearchViewBodyState`). Separated into a thin view and its body.
- **Why:** One class or concern per file, in the `lib.zip` folder layout. `lib.zip` gives every screen `XView` plus `widgets/x_view_body.dart`.
- **lib.zip rule:** View/ViewBody
- **Runtime effect:** None intended: structural move. Split views keep the same text strings and translation keys as the original.
- **Checked by:** `flutter analyze` clean; full test suite incl. pharmacist tests; pharmacist captures identical to this audit's starting point (not compared with the original where redesigned).
- **Touched in this final audit:** no

#### `lib/features/pharmacist/presentation/views/widgets/dispense_form.dart` — +132/−0
- **Before:** did not exist
- **Now:** constructor/argument style only: `DispenseForm`; identifiers renamed only: `_DispenseFormState`
- **Changed:** Received code from `lib/features/pharmacist/presentation/views/dispense_view.dart` (`DispenseForm`, `_DispenseFormState`).
- **Why:** One class or concern per file, in the `lib.zip` folder layout.
- **lib.zip rule:** consistency of imports and call sites
- **Runtime effect:** None: declarations are unchanged apart from names or argument style.
- **Checked by:** `flutter analyze` clean; full test suite incl. pharmacist tests; pharmacist captures identical to this audit's starting point (not compared with the original where redesigned).
- **Touched in this final audit:** no

#### `lib/features/pharmacist/presentation/views/widgets/dispense_view_body.dart` — +33/−0
- **Before:** did not exist
- **Now:** body taken out of its view: `DispenseViewBody`
- **Changed:** Received code from `lib/features/pharmacist/presentation/views/dispense_view.dart` (`DispenseViewBody`). Separated into a thin view and its body.
- **Why:** One class or concern per file, in the `lib.zip` folder layout. `lib.zip` gives every screen `XView` plus `widgets/x_view_body.dart`.
- **lib.zip rule:** View/ViewBody
- **Runtime effect:** None intended: structural move. Split views keep the same text strings and translation keys as the original.
- **Checked by:** `flutter analyze` clean; full test suite incl. pharmacist tests; pharmacist captures identical to this audit's starting point (not compared with the original where redesigned).
- **Touched in this final audit:** no

#### `lib/features/pharmacist/presentation/views/widgets/dispensed_view_body.dart` — +78/−0
- **Before:** did not exist
- **Now:** body taken out of its view: `DispensedViewBody`
- **Changed:** Received code from `lib/features/pharmacist/presentation/views/dispensed_view.dart` (`DispensedViewBody`). Separated into a thin view and its body.
- **Why:** One class or concern per file, in the `lib.zip` folder layout. `lib.zip` gives every screen `XView` plus `widgets/x_view_body.dart`.
- **lib.zip rule:** View/ViewBody
- **Runtime effect:** None intended: structural move. Split views keep the same text strings and translation keys as the original.
- **Checked by:** `flutter analyze` clean; full test suite incl. pharmacist tests; pharmacist captures identical to this audit's starting point (not compared with the original where redesigned).
- **Touched in this final audit:** no

#### `lib/features/pharmacist/presentation/views/widgets/doctor_report_detail_view_body.dart` — +53/−0
- **Before:** did not exist
- **Now:** body taken out of its view: `DoctorReportDetailViewBody`
- **Changed:** Title "Final Decision" and a Back to Dashboard button. Received code from `lib/features/pharmacist/presentation/views/doctor_report_views.dart` (`DoctorReportDetailViewBody`). Separated into a thin view and its body.
- **Why:** Pharmacist design. One class or concern per file, in the `lib.zip` folder layout. `lib.zip` gives every screen `XView` plus `widgets/x_view_body.dart`.
- **lib.zip rule:** View/ViewBody
- **Runtime effect:** Changed on purpose.
- **Checked by:** `flutter analyze` clean; full test suite incl. pharmacist tests; pharmacist captures identical to this audit's starting point (not compared with the original where redesigned).
- **Touched in this final audit:** no

#### `lib/features/pharmacist/presentation/views/widgets/doctor_report_form.dart` — +179/−0
- **Before:** did not exist
- **Now:** constructor/argument style only: `DoctorReportForm`; identifiers renamed only: `_ReportFormState`
- **Changed:** Received code from `lib/features/pharmacist/presentation/views/doctor_report_views.dart` (`DoctorReportForm`, `_ReportFormState`). Constructor takes named arguments, and its callers match: `DoctorReportForm`.
- **Why:** One class or concern per file, in the `lib.zip` folder layout. `lib.zip` injects by named argument with descriptive field names.
- **lib.zip rule:** named injection
- **Runtime effect:** None: declarations are unchanged apart from names or argument style.
- **Checked by:** `flutter analyze` clean; full test suite incl. pharmacist tests; pharmacist captures identical to this audit's starting point (not compared with the original where redesigned).
- **Touched in this final audit:** no

#### `lib/features/pharmacist/presentation/views/widgets/doctor_report_sent_view_body.dart` — +72/−0
- **Before:** did not exist
- **Now:** body taken out of its view: `DoctorReportSentViewBody`
- **Changed:** Received code from `lib/features/pharmacist/presentation/views/doctor_report_views.dart` (`DoctorReportSentViewBody`). Separated into a thin view and its body.
- **Why:** One class or concern per file, in the `lib.zip` folder layout. `lib.zip` gives every screen `XView` plus `widgets/x_view_body.dart`.
- **lib.zip rule:** View/ViewBody
- **Runtime effect:** None intended: structural move. Split views keep the same text strings and translation keys as the original.
- **Checked by:** `flutter analyze` clean; full test suite incl. pharmacist tests; pharmacist captures identical to this audit's starting point (not compared with the original where redesigned).
- **Touched in this final audit:** no

#### `lib/features/pharmacist/presentation/views/widgets/drug_alternatives_result.dart` — +79/−0
- **Before:** did not exist
- **Now:** new: `DrugAlternativesResult`
- **Changed:** States, candidates list, disclaimer and "Alternative Not Found".
- **Why:** Pharmacist design.
- **lib.zip rule:** consistency of imports and call sites
- **Runtime effect:** New.
- **Checked by:** `flutter analyze` clean; full test suite incl. pharmacist tests; pharmacist captures identical to this audit's starting point (not compared with the original where redesigned).
- **Touched in this final audit:** no

#### `lib/features/pharmacist/presentation/views/widgets/drug_alternatives_view_body.dart` — +40/−0
- **Before:** did not exist
- **Now:** new: `DrugAlternativesViewBody`
- **Changed:** Search field and results.
- **Why:** View/ViewBody.
- **lib.zip rule:** consistency of imports and call sites
- **Runtime effect:** New.
- **Checked by:** `flutter analyze` clean; full test suite incl. pharmacist tests; pharmacist captures identical to this audit's starting point (not compared with the original where redesigned).
- **Touched in this final audit:** no

#### `lib/features/pharmacist/presentation/views/widgets/drug_guide_view_body.dart` — +42/−0
- **Before:** did not exist
- **Now:** new: `DrugGuideViewBody`
- **Changed:** Drug search leading to drug information.
- **Why:** View/ViewBody.
- **lib.zip rule:** consistency of imports and call sites
- **Runtime effect:** New.
- **Checked by:** `flutter analyze` clean; full test suite incl. pharmacist tests; pharmacist captures identical to this audit's starting point (not compared with the original where redesigned).
- **Touched in this final audit:** no

#### `lib/features/pharmacist/presentation/views/widgets/find_patient_result.dart` — +71/−0
- **Before:** did not exist
- **Now:** new: `FindPatientResult`
- **Changed:** New widget. Prompt, loading, found, not-found and error states of Find Patient.
- **Why:** Pharmacist design.
- **lib.zip rule:** consistency of imports and call sites
- **Runtime effect:** New UI (first round).
- **Checked by:** `flutter analyze` clean; full test suite incl. pharmacist tests; pharmacist captures identical to this audit's starting point (not compared with the original where redesigned).
- **Touched in this final audit:** no

#### `lib/features/pharmacist/presentation/views/widgets/found_patient_card.dart` — +112/−0
- **Before:** did not exist
- **Now:** new: `FoundPatientCard`
- **Changed:** New widget. Found patient with Send Request, Sent Request or View Profile by access status.
- **Why:** Pharmacist design.
- **lib.zip rule:** consistency of imports and call sites
- **Runtime effect:** New UI (first round).
- **Checked by:** `flutter analyze` clean; full test suite incl. pharmacist tests; pharmacist captures identical to this audit's starting point (not compared with the original where redesigned).
- **Touched in this final audit:** no

#### `lib/features/pharmacist/presentation/views/widgets/lookup_patient_view_body.dart` — +138/−0
- **Before:** did not exist
- **Now:** body taken out of its view: `LookupPatientViewBody`, `_LookupPatientViewBodyState`
- **Changed:** Find Patient redesign: one search field, QR button, inline result, request-sent dialog. The code/QR switch (`_LookupMethod`) was removed. Received code from `lib/features/pharmacist/presentation/views/lookup_patient_view.dart` (`LookupPatientViewBody`, `_LookupPatientViewBodyState`). Separated into a thin view and its body.
- **Why:** Pharmacist design. One class or concern per file, in the `lib.zip` folder layout. `lib.zip` gives every screen `XView` plus `widgets/x_view_body.dart`.
- **lib.zip rule:** View/ViewBody
- **Runtime effect:** Changed on purpose; ID and QR lookup both kept.
- **Checked by:** `flutter analyze` clean; full test suite incl. pharmacist tests; pharmacist captures identical to this audit's starting point (not compared with the original where redesigned).
- **Touched in this final audit:** no

#### `lib/features/pharmacist/presentation/views/widgets/open_prescription_view_body.dart` — +94/−0
- **Before:** did not exist
- **Now:** body taken out of its view: `OpenPrescriptionViewBody`, `_OpenPrescriptionViewBodyState`
- **Changed:** Received code from `lib/features/pharmacist/presentation/views/open_prescription_view.dart` (`OpenPrescriptionViewBody`, `_OpenPrescriptionViewBodyState`). Separated into a thin view and its body.
- **Why:** One class or concern per file, in the `lib.zip` folder layout. `lib.zip` gives every screen `XView` plus `widgets/x_view_body.dart`.
- **lib.zip rule:** View/ViewBody
- **Runtime effect:** None intended: structural move. Split views keep the same text strings and translation keys as the original.
- **Checked by:** `flutter analyze` clean; full test suite incl. pharmacist tests; pharmacist captures identical to this audit's starting point (not compared with the original where redesigned).
- **Touched in this final audit:** no

#### `lib/features/pharmacist/presentation/views/widgets/patient_access_content.dart` — +167/−0
- **Before:** did not exist
- **Now:** constructor/argument style only: `PatientAccessContent`
- **Changed:** Received code from `lib/features/pharmacist/presentation/views/patient_access_view.dart` (`PatientAccessContent`). Constructor takes named arguments, and its callers match: `PatientAccessContent`.
- **Why:** One class or concern per file, in the `lib.zip` folder layout. `lib.zip` injects by named argument with descriptive field names.
- **lib.zip rule:** named injection
- **Runtime effect:** None: declarations are unchanged apart from names or argument style.
- **Checked by:** `flutter analyze` clean; full test suite incl. pharmacist tests; pharmacist captures identical to this audit's starting point (not compared with the original where redesigned).
- **Touched in this final audit:** no

#### `lib/features/pharmacist/presentation/views/widgets/patient_access_view_body.dart` — +52/−0
- **Before:** did not exist
- **Now:** body taken out of its view: `PatientAccessViewBody`
- **Changed:** Received code from `lib/features/pharmacist/presentation/views/patient_access_view.dart` (`PatientAccessViewBody`). Separated into a thin view and its body.
- **Why:** One class or concern per file, in the `lib.zip` folder layout. `lib.zip` gives every screen `XView` plus `widgets/x_view_body.dart`.
- **lib.zip rule:** View/ViewBody
- **Runtime effect:** None intended: structural move. Split views keep the same text strings and translation keys as the original.
- **Checked by:** `flutter analyze` clean; full test suite incl. pharmacist tests; pharmacist captures identical to this audit's starting point (not compared with the original where redesigned).
- **Touched in this final audit:** no

#### `lib/features/pharmacist/presentation/views/widgets/patient_history_section.dart` — +58/−0
- **Before:** did not exist
- **Now:** code changed: `PatientHistorySection` (+15/−7 lines)
- **Changed:** Prescription cards with status chips. Received code from `lib/features/pharmacist/presentation/views/patient_profile_view.dart` (`PatientHistorySection`). Constructor takes named arguments, and its callers match: `PatientHistorySection`.
- **Why:** Pharmacist design. One class or concern per file, in the `lib.zip` folder layout. `lib.zip` injects by named argument with descriptive field names.
- **lib.zip rule:** named injection
- **Runtime effect:** Changed on purpose.
- **Checked by:** `flutter analyze` clean; full test suite incl. pharmacist tests; pharmacist captures identical to this audit's starting point (not compared with the original where redesigned).
- **Touched in this final audit:** no

#### `lib/features/pharmacist/presentation/views/widgets/patient_identity.dart` — +47/−0
- **Before:** did not exist
- **Now:** constructor/argument style only: `PatientIdentity`
- **Changed:** Received code from `lib/features/pharmacist/presentation/views/widgets/pharmacist_widgets.dart` (`PatientIdentity`).
- **Why:** One class or concern per file, in the `lib.zip` folder layout.
- **lib.zip rule:** consistency of imports and call sites
- **Runtime effect:** None: declarations are unchanged apart from names or argument style.
- **Checked by:** `flutter analyze` clean; full test suite incl. pharmacist tests; pharmacist captures identical to this audit's starting point (not compared with the original where redesigned).
- **Touched in this final audit:** no

#### `lib/features/pharmacist/presentation/views/widgets/patient_medications_section.dart` — +38/−0
- **Before:** did not exist
- **Now:** code changed: `PatientMedicationsSection` (+6/−4 lines)
- **Changed:** Current medications with start date and Active chip. Received code from `lib/features/pharmacist/presentation/views/patient_profile_view.dart` (`PatientMedicationsSection`). Constructor takes named arguments, and its callers match: `PatientMedicationsSection`.
- **Why:** Pharmacist design. One class or concern per file, in the `lib.zip` folder layout. `lib.zip` injects by named argument with descriptive field names.
- **lib.zip rule:** named injection
- **Runtime effect:** Changed on purpose.
- **Checked by:** `flutter analyze` clean; full test suite incl. pharmacist tests; pharmacist captures identical to this audit's starting point (not compared with the original where redesigned).
- **Touched in this final audit:** no

#### `lib/features/pharmacist/presentation/views/widgets/patient_overview_section.dart` — +63/−0
- **Before:** did not exist
- **Now:** code changed: `PatientOverviewSection` (+12/−56 lines)
- **Changed:** Conditions and allergies as chips; date of birth, sex and pregnancy rows kept. Received code from `lib/features/pharmacist/presentation/views/patient_profile_view.dart` (`PatientOverviewSection`). Constructor takes named arguments, and its callers match: `PatientOverviewSection`.
- **Why:** Pharmacist design. One class or concern per file, in the `lib.zip` folder layout. `lib.zip` injects by named argument with descriptive field names.
- **lib.zip rule:** named injection
- **Runtime effect:** Changed on purpose.
- **Checked by:** `flutter analyze` clean; full test suite incl. pharmacist tests; pharmacist captures identical to this audit's starting point (not compared with the original where redesigned).
- **Touched in this final audit:** no

#### `lib/features/pharmacist/presentation/views/widgets/patient_profile_header.dart` — +49/−0
- **Before:** did not exist
- **Now:** new: `PatientProfileHeader`
- **Changed:** New widget. Avatar, name, age and sex, ID and approval date. Constructor takes named arguments, and its callers match: `PatientProfileHeader`.
- **Why:** Pharmacist design. `lib.zip` injects by named argument with descriptive field names.
- **lib.zip rule:** named injection
- **Runtime effect:** New UI (first round).
- **Checked by:** `flutter analyze` clean; full test suite incl. pharmacist tests; pharmacist captures identical to this audit's starting point (not compared with the original where redesigned).
- **Touched in this final audit:** no

#### `lib/features/pharmacist/presentation/views/widgets/patient_profile_view_body.dart` — +117/−0
- **Before:** did not exist
- **Now:** body taken out of its view: `PatientProfileViewBody`, `_PatientProfileViewBodyState`; code changed: `_ProfileSection` (+1/−1 lines)
- **Changed:** New header and underline tabs (Overview, Prescriptions, Medications); button reads "Add Prescription". Received code from `lib/features/pharmacist/presentation/views/patient_profile_view.dart` (`PatientProfileViewBody`, `_PatientProfileViewBodyState`, `_ProfileSection`). Separated into a thin view and its body.
- **Why:** Pharmacist design. One class or concern per file, in the `lib.zip` folder layout. `lib.zip` gives every screen `XView` plus `widgets/x_view_body.dart`.
- **lib.zip rule:** View/ViewBody
- **Runtime effect:** Changed on purpose.
- **Checked by:** `flutter analyze` clean; full test suite incl. pharmacist tests; pharmacist captures identical to this audit's starting point (not compared with the original where redesigned).
- **Touched in this final audit:** no

#### `lib/features/pharmacist/presentation/views/widgets/patient_row.dart` — +35/−0
- **Before:** did not exist
- **Now:** new: `PatientRow`
- **Changed:** New widget. Approved patient list row.
- **Why:** Pharmacist design.
- **lib.zip rule:** consistency of imports and call sites
- **Runtime effect:** New UI (first round).
- **Checked by:** `flutter analyze` clean; full test suite incl. pharmacist tests; pharmacist captures identical to this audit's starting point (not compared with the original where redesigned).
- **Touched in this final audit:** no

#### `lib/features/pharmacist/presentation/views/widgets/pharmacist_alert_view_body.dart` — +97/−0
- **Before:** did not exist
- **Now:** body taken out of its view: `PharmacistAlertViewBody`
- **Changed:** Received code from `lib/features/pharmacist/presentation/views/pharmacist_safety_view.dart` (`PharmacistAlertViewBody`). Separated into a thin view and its body.
- **Why:** One class or concern per file, in the `lib.zip` folder layout. `lib.zip` gives every screen `XView` plus `widgets/x_view_body.dart`.
- **lib.zip rule:** View/ViewBody
- **Runtime effect:** None intended: structural move. Split views keep the same text strings and translation keys as the original.
- **Checked by:** `flutter analyze` clean; full test suite incl. pharmacist tests; pharmacist captures identical to this audit's starting point (not compared with the original where redesigned).
- **Touched in this final audit:** no

#### `lib/features/pharmacist/presentation/views/widgets/pharmacist_dashboard_view_body.dart` — +98/−0
- **Before:** did not exist
- **Now:** body taken out of its view: `PharmacistDashboardViewBody`
- **Changed:** New home layout: header band, quick actions, recent patients, recent activities, today's figures. Received code from `lib/features/pharmacist/presentation/views/pharmacist_dashboard_tab.dart` (`PharmacistDashboardViewBody`). Separated into a thin view and its body.
- **Why:** Pharmacist design. One class or concern per file, in the `lib.zip` folder layout. `lib.zip` gives every screen `XView` plus `widgets/x_view_body.dart`.
- **lib.zip rule:** View/ViewBody
- **Runtime effect:** Changed on purpose (first round).
- **Checked by:** `flutter analyze` clean; full test suite incl. pharmacist tests; pharmacist captures identical to this audit's starting point (not compared with the original where redesigned).
- **Touched in this final audit:** no

#### `lib/features/pharmacist/presentation/views/widgets/pharmacist_home_header.dart` — +71/−0
- **Before:** did not exist
- **Now:** new: `PharmacistHomeHeader`
- **Changed:** New widget. Colored greeting band with notifications and profile.
- **Why:** Pharmacist design.
- **lib.zip rule:** consistency of imports and call sites
- **Runtime effect:** New UI (first round).
- **Checked by:** `flutter analyze` clean; full test suite incl. pharmacist tests; pharmacist captures identical to this audit's starting point (not compared with the original where redesigned).
- **Touched in this final audit:** no

#### `lib/features/pharmacist/presentation/views/widgets/pharmacist_list_card.dart` — +40/−0
- **Before:** did not exist
- **Now:** constructor/argument style only: `PharmacistListCard`
- **Changed:** Received code from `lib/features/pharmacist/presentation/views/widgets/pharmacist_widgets.dart` (`PharmacistListCard`).
- **Why:** One class or concern per file, in the `lib.zip` folder layout.
- **lib.zip rule:** consistency of imports and call sites
- **Runtime effect:** None: declarations are unchanged apart from names or argument style.
- **Checked by:** `flutter analyze` clean; full test suite incl. pharmacist tests; pharmacist captures identical to this audit's starting point (not compared with the original where redesigned).
- **Touched in this final audit:** no

#### `lib/features/pharmacist/presentation/views/widgets/pharmacist_list_page.dart` — +53/−0
- **Before:** did not exist
- **Now:** code changed: `PharmacistListPage` (+14/−1 lines)
- **Changed:** Was the private list tab; now has a centered header with optional back and trailing actions. Received code from `lib/features/pharmacist/presentation/views/pharmacist_tabs.dart` (`PharmacistListPage`).
- **Why:** Design headers; one widget per file. One class or concern per file, in the `lib.zip` folder layout.
- **lib.zip rule:** consistency of imports and call sites
- **Runtime effect:** Changed on purpose.
- **Checked by:** `flutter analyze` clean; full test suite incl. pharmacist tests; pharmacist captures identical to this audit's starting point (not compared with the original where redesigned).
- **Touched in this final audit:** no

#### `lib/features/pharmacist/presentation/views/widgets/pharmacist_load_view.dart` — +50/−0
- **Before:** did not exist
- **Now:** constructor/argument style only: `PharmacistLoadView`
- **Changed:** Received code from `lib/features/pharmacist/presentation/views/widgets/pharmacist_widgets.dart` (`PharmacistLoadView`). `super.key` moved to the front of the parameter list.
- **Why:** One class or concern per file, in the `lib.zip` folder layout. All 57 such constructors in `lib.zip` list it first.
- **lib.zip rule:** `super.key` first
- **Runtime effect:** None: declarations are unchanged apart from names or argument style.
- **Checked by:** `flutter analyze` clean; full test suite incl. pharmacist tests; pharmacist captures identical to this audit's starting point (not compared with the original where redesigned).
- **Touched in this final audit:** no

#### `lib/features/pharmacist/presentation/views/widgets/pharmacist_patients_view_body.dart` — +54/−0
- **Before:** did not exist
- **Now:** body taken out of its view: `PharmacistPatientsViewBody`
- **Changed:** Rows with avatar; the inline name filter moved to the search screen (server search). Received code from `lib/features/pharmacist/presentation/views/pharmacist_tabs.dart` (`PharmacistPatientsViewBody`). Separated into a thin view and its body.
- **Why:** Pharmacist design. One class or concern per file, in the `lib.zip` folder layout. `lib.zip` gives every screen `XView` plus `widgets/x_view_body.dart`.
- **lib.zip rule:** View/ViewBody
- **Runtime effect:** Changed on purpose.
- **Checked by:** `flutter analyze` clean; full test suite incl. pharmacist tests; pharmacist captures identical to this audit's starting point (not compared with the original where redesigned).
- **Touched in this final audit:** no

#### `lib/features/pharmacist/presentation/views/widgets/pharmacist_prescription_card.dart` — +63/−0
- **Before:** did not exist
- **Now:** new: `PharmacistPrescriptionCard`
- **Changed:** New widget. Prescription card with status and View details.
- **Why:** Pharmacist design.
- **lib.zip rule:** consistency of imports and call sites
- **Runtime effect:** New UI (first round).
- **Checked by:** `flutter analyze` clean; full test suite incl. pharmacist tests; pharmacist captures identical to this audit's starting point (not compared with the original where redesigned).
- **Touched in this final audit:** no

#### `lib/features/pharmacist/presentation/views/widgets/pharmacist_prescriptions_view_body.dart` — +108/−0
- **Before:** did not exist
- **Now:** body taken out of its view: `PharmacistPrescriptionsViewBody`, `_PharmacistPrescriptionsViewBodyState`; unchanged: `_PrescriptionFilter`
- **Changed:** New prescription cards, back and search actions; filters and Open Prescription kept. Received code from `lib/features/pharmacist/presentation/views/pharmacist_tabs.dart` (`PharmacistPrescriptionsViewBody`, `_PharmacistPrescriptionsViewBodyState`, `_PrescriptionFilter`). Separated into a thin view and its body.
- **Why:** Pharmacist design. One class or concern per file, in the `lib.zip` folder layout. `lib.zip` gives every screen `XView` plus `widgets/x_view_body.dart`.
- **lib.zip rule:** View/ViewBody
- **Runtime effect:** Changed on purpose.
- **Checked by:** `flutter analyze` clean; full test suite incl. pharmacist tests; pharmacist captures identical to this audit's starting point (not compared with the original where redesigned).
- **Touched in this final audit:** no

#### `lib/features/pharmacist/presentation/views/widgets/pharmacist_reports_view_body.dart` — +80/−0
- **Before:** did not exist
- **Now:** body taken out of its view: `PharmacistReportsViewBody`, `_PharmacistReportsViewBodyState`
- **Changed:** Received code from `lib/features/pharmacist/presentation/views/pharmacist_tabs.dart` (`PharmacistReportsViewBody`, `_PharmacistReportsViewBodyState`). Separated into a thin view and its body.
- **Why:** One class or concern per file, in the `lib.zip` folder layout. `lib.zip` gives every screen `XView` plus `widgets/x_view_body.dart`.
- **lib.zip rule:** View/ViewBody
- **Runtime effect:** None intended: structural move. Split views keep the same text strings and translation keys as the original.
- **Checked by:** `flutter analyze` clean; full test suite incl. pharmacist tests; pharmacist captures identical to this audit's starting point (not compared with the original where redesigned).
- **Touched in this final audit:** no

#### `lib/features/pharmacist/presentation/views/widgets/pharmacist_safety_report.dart` — +173/−0
- **Before:** did not exist
- **Now:** constructor/argument style only: `PharmacistSafetyReport`
- **Changed:** Received code from `lib/features/pharmacist/presentation/views/pharmacist_safety_view.dart` (`PharmacistSafetyReport`). Constructor takes named arguments, and its callers match: `PharmacistSafetyReport`.
- **Why:** One class or concern per file, in the `lib.zip` folder layout. `lib.zip` injects by named argument with descriptive field names.
- **lib.zip rule:** named injection
- **Runtime effect:** None: declarations are unchanged apart from names or argument style.
- **Checked by:** `flutter analyze` clean; full test suite incl. pharmacist tests; pharmacist captures identical to this audit's starting point (not compared with the original where redesigned).
- **Touched in this final audit:** no

#### `lib/features/pharmacist/presentation/views/widgets/pharmacist_safety_view_body.dart` — +68/−0
- **Before:** did not exist
- **Now:** body taken out of its view: `PharmacistSafetyViewBody`
- **Changed:** Title "Clinical Review", button "Create Clinical Report"; same actions. Received code from `lib/features/pharmacist/presentation/views/pharmacist_safety_view.dart` (`PharmacistSafetyViewBody`). Separated into a thin view and its body.
- **Why:** Pharmacist design. One class or concern per file, in the `lib.zip` folder layout. `lib.zip` gives every screen `XView` plus `widgets/x_view_body.dart`.
- **lib.zip rule:** View/ViewBody
- **Runtime effect:** Labels only.
- **Checked by:** `flutter analyze` clean; full test suite incl. pharmacist tests; pharmacist captures identical to this audit's starting point (not compared with the original where redesigned).
- **Touched in this final audit:** no

#### `lib/features/pharmacist/presentation/views/widgets/profile_chip_group.dart` — +67/−0
- **Before:** did not exist
- **Now:** new: `ProfileChipGroup`
- **Changed:** New widget. Titled chips for conditions and allergies.
- **Why:** Pharmacist design.
- **lib.zip rule:** consistency of imports and call sites
- **Runtime effect:** New UI (first round).
- **Checked by:** `flutter analyze` clean; full test suite incl. pharmacist tests; pharmacist captures identical to this audit's starting point (not compared with the original where redesigned).
- **Touched in this final audit:** no

#### `lib/features/pharmacist/presentation/views/widgets/quick_action_card.dart` — +54/−0
- **Before:** did not exist
- **Now:** new: `QuickActionCard`
- **Changed:** New widget. Quick action tile.
- **Why:** Pharmacist design.
- **lib.zip rule:** consistency of imports and call sites
- **Runtime effect:** New UI (first round).
- **Checked by:** `flutter analyze` clean; full test suite incl. pharmacist tests; pharmacist captures identical to this audit's starting point (not compared with the original where redesigned).
- **Touched in this final audit:** no

#### `lib/features/pharmacist/presentation/views/widgets/quick_actions_row.dart` — +74/−0
- **Before:** did not exist
- **Now:** new: `QuickActionsRow`
- **Changed:** New widget. The home's shortcuts, including Open Prescription and Access Requests.
- **Why:** Pharmacist design.
- **lib.zip rule:** consistency of imports and call sites
- **Runtime effect:** New UI (first round).
- **Checked by:** `flutter analyze` clean; full test suite incl. pharmacist tests; pharmacist captures identical to this audit's starting point (not compared with the original where redesigned).
- **Touched in this final audit:** no

#### `lib/features/pharmacist/presentation/views/widgets/recent_activity_section.dart` — +64/−0
- **Before:** did not exist
- **Now:** new: `RecentActivitySection`
- **Changed:** New widget. Newest reports and access requests.
- **Why:** Pharmacist design.
- **lib.zip rule:** consistency of imports and call sites
- **Runtime effect:** New UI (first round).
- **Checked by:** `flutter analyze` clean; full test suite incl. pharmacist tests; pharmacist captures identical to this audit's starting point (not compared with the original where redesigned).
- **Touched in this final audit:** no

#### `lib/features/pharmacist/presentation/views/widgets/recent_lookup_chips.dart` — +50/−0
- **Before:** did not exist
- **Now:** new: `RecentLookupChips`
- **Changed:** New widget. Patients looked up in this app session.
- **Why:** Pharmacist design.
- **lib.zip rule:** consistency of imports and call sites
- **Runtime effect:** New UI (first round).
- **Checked by:** `flutter analyze` clean; full test suite incl. pharmacist tests; pharmacist captures identical to this audit's starting point (not compared with the original where redesigned).
- **Touched in this final audit:** no

#### `lib/features/pharmacist/presentation/views/widgets/recent_patients_section.dart` — +34/−0
- **Before:** did not exist
- **Now:** new: `RecentPatientsSection`
- **Changed:** New widget. Latest approved patients.
- **Why:** Pharmacist design.
- **lib.zip rule:** consistency of imports and call sites
- **Runtime effect:** New UI (first round).
- **Checked by:** `flutter analyze` clean; full test suite incl. pharmacist tests; pharmacist captures identical to this audit's starting point (not compared with the original where redesigned).
- **Touched in this final audit:** no

#### `lib/features/pharmacist/presentation/views/widgets/report_detail_row.dart` — +84/−0
- **Before:** did not exist
- **Now:** code changed: `ReportDetailRow` (+15/−4 lines)
- **Changed:** Adds Report ID and a "Doctor's Response" section. Received code from `lib/features/pharmacist/presentation/views/doctor_report_views.dart` (`ReportDetailRow`). Constructor takes named arguments, and its callers match: `ReportDetailRow`.
- **Why:** Pharmacist design. One class or concern per file, in the `lib.zip` folder layout. `lib.zip` injects by named argument with descriptive field names.
- **lib.zip rule:** named injection
- **Runtime effect:** Changed on purpose.
- **Checked by:** `flutter analyze` clean; full test suite incl. pharmacist tests; pharmacist captures identical to this audit's starting point (not compared with the original where redesigned).
- **Touched in this final audit:** no

#### `lib/features/pharmacist/presentation/views/widgets/scan_access_code_view_body.dart` — +135/−0
- **Before:** did not exist
- **Now:** body taken out of its view: `ScanAccessCodeViewBody`, `_ScanAccessCodeViewBodyState`
- **Changed:** Camera preview and one-shot code handling, unchanged. Received code from `lib/features/pharmacist/presentation/views/scan_access_code_view.dart` (`ScanAccessCodeViewBody`, `_ScanAccessCodeViewBodyState`). Separated into a thin view and its body.
- **Why:** View/ViewBody. One class or concern per file, in the `lib.zip` folder layout. `lib.zip` gives every screen `XView` plus `widgets/x_view_body.dart`.
- **lib.zip rule:** View/ViewBody
- **Runtime effect:** None intended.
- **Checked by:** `flutter analyze` clean; full test suite incl. pharmacist tests; pharmacist captures identical to this audit's starting point (not compared with the original where redesigned).
- **Touched in this final audit:** no

#### `lib/features/pharmacist/presentation/views/widgets/section_header.dart` — +43/−0
- **Before:** did not exist
- **Now:** new: `SectionHeader`
- **Changed:** New widget. Section title with See All.
- **Why:** Pharmacist design.
- **lib.zip rule:** consistency of imports and call sites
- **Runtime effect:** New UI (first round).
- **Checked by:** `flutter analyze` clean; full test suite incl. pharmacist tests; pharmacist captures identical to this audit's starting point (not compared with the original where redesigned).
- **Touched in this final audit:** no

#### `lib/features/pharmacist/presentation/views/widgets/send_doctor_report_view_body.dart` — +52/−0
- **Before:** did not exist
- **Now:** body taken out of its view: `SendDoctorReportViewBody`
- **Changed:** Received code from `lib/features/pharmacist/presentation/views/doctor_report_views.dart` (`SendDoctorReportViewBody`). Separated into a thin view and its body.
- **Why:** One class or concern per file, in the `lib.zip` folder layout. `lib.zip` gives every screen `XView` plus `widgets/x_view_body.dart`.
- **lib.zip rule:** View/ViewBody
- **Runtime effect:** None intended: structural move. Split views keep the same text strings and translation keys as the original.
- **Checked by:** `flutter analyze` clean; full test suite incl. pharmacist tests; pharmacist captures identical to this audit's starting point (not compared with the original where redesigned).
- **Touched in this final audit:** no

#### `lib/features/pharmacist/presentation/views/widgets/today_activity.dart` — +57/−0
- **Before:** did not exist
- **Now:** constructor/argument style only: `TodayActivity`
- **Changed:** Received code from `lib/features/pharmacist/presentation/views/pharmacist_dashboard_tab.dart` (`TodayActivity`). Constructor takes named arguments, and its callers match: `TodayActivity`.
- **Why:** One class or concern per file, in the `lib.zip` folder layout. `lib.zip` injects by named argument with descriptive field names.
- **lib.zip rule:** named injection
- **Runtime effect:** None: declarations are unchanged apart from names or argument style.
- **Checked by:** `flutter analyze` clean; full test suite incl. pharmacist tests; pharmacist captures identical to this audit's starting point (not compared with the original where redesigned).
- **Touched in this final audit:** no

#### `lib/features/pharmacist/presentation/views/widgets/today_activity_card.dart` — +60/−0
- **Before:** did not exist
- **Now:** new: `TodayActivityCard`
- **Changed:** New widget. Today's figures from the dashboard endpoint and what is waiting.
- **Why:** Pharmacist design.
- **lib.zip rule:** consistency of imports and call sites
- **Runtime effect:** New UI (first round).
- **Checked by:** `flutter analyze` clean; full test suite incl. pharmacist tests; pharmacist captures identical to this audit's starting point (not compared with the original where redesigned).
- **Touched in this final audit:** no

#### `lib/features/pharmacist/presentation/views/widgets/underline_tabs.dart` — +64/−0
- **Before:** did not exist
- **Now:** new: `UnderlineTabs`
- **Changed:** New widget. Underlined section tabs.
- **Why:** Pharmacist design.
- **lib.zip rule:** consistency of imports and call sites
- **Runtime effect:** New UI (first round).
- **Checked by:** `flutter analyze` clean; full test suite incl. pharmacist tests; pharmacist captures identical to this audit's starting point (not compared with the original where redesigned).
- **Touched in this final audit:** no

### prescription_scanner

#### `lib/features/prescription_scanner/presentation/manager/scan/scan_state.dart` — +25/−0
- **Before:** did not exist
- **Now:** unchanged: `ScanPhase`, `ScanState`
- **Changed:** Received code from `lib/features/prescription_scanner/presentation/manager/scan_cubit.dart` (`ScanPhase`, `ScanState`).
- **Why:** One class or concern per file, in the `lib.zip` folder layout.
- **lib.zip rule:** `manager/<name>/` cubit with `part` state
- **Runtime effect:** None: declarations are unchanged apart from names or argument style.
- **Checked by:** `flutter analyze` clean; full test suite incl. pharmacist tests; pharmacist captures identical to this audit's starting point (not compared with the original where redesigned).
- **Touched in this final audit:** no

#### `lib/features/prescription_scanner/presentation/views/widgets/scan_capture_step.dart` — +149/−0
- **Before:** did not exist
- **Now:** code changed: `ScanCaptureStep` (+22/−17 lines)
- **Changed:** Dashed upload area with Take Photo and Choose from Gallery; title "Upload Prescription". Replaces `ImageSourceTile`. Practice pictures and typed entry kept. Received code from `lib/features/prescription_scanner/presentation/views/scan_prescription_view.dart` (`ScanCaptureStep`). Constructor takes named arguments, and its callers match: `ScanCaptureStep`.
- **Why:** Pharmacist design (this screen is used only by pharmacists). One class or concern per file, in the `lib.zip` folder layout. `lib.zip` injects by named argument with descriptive field names.
- **lib.zip rule:** named injection
- **Runtime effect:** Changed on purpose.
- **Checked by:** `flutter analyze` clean; full test suite incl. pharmacist tests; pharmacist captures identical to this audit's starting point (not compared with the original where redesigned).
- **Touched in this final audit:** no

#### `lib/features/prescription_scanner/presentation/views/widgets/scan_extracting_step.dart` — +40/−0
- **Before:** did not exist
- **Now:** constructor/argument style only: `ScanExtractingStep`
- **Changed:** Received code from `lib/features/prescription_scanner/presentation/views/scan_prescription_view.dart` (`ScanExtractingStep`). Constructor takes named arguments, and its callers match: `ScanExtractingStep`.
- **Why:** One class or concern per file, in the `lib.zip` folder layout. `lib.zip` injects by named argument with descriptive field names.
- **lib.zip rule:** named injection
- **Runtime effect:** None: declarations are unchanged apart from names or argument style.
- **Checked by:** `flutter analyze` clean; full test suite incl. pharmacist tests; pharmacist captures identical to this audit's starting point (not compared with the original where redesigned).
- **Touched in this final audit:** no

#### `lib/features/prescription_scanner/presentation/views/widgets/scan_prescription_view_body.dart` — +31/−0
- **Before:** did not exist
- **Now:** body taken out of its view: `ScanPrescriptionViewBody`
- **Changed:** Received code from `lib/features/prescription_scanner/presentation/views/scan_prescription_view.dart` (`ScanPrescriptionViewBody`). Separated into a thin view and its body.
- **Why:** One class or concern per file, in the `lib.zip` folder layout. `lib.zip` gives every screen `XView` plus `widgets/x_view_body.dart`.
- **lib.zip rule:** View/ViewBody
- **Runtime effect:** None intended: structural move. Split views keep the same text strings and translation keys as the original.
- **Checked by:** `flutter analyze` clean; full test suite incl. pharmacist tests; pharmacist captures identical to this audit's starting point (not compared with the original where redesigned).
- **Touched in this final audit:** no

#### `lib/features/prescription_scanner/presentation/views/widgets/scan_unreadable_step.dart` — +50/−0
- **Before:** did not exist
- **Now:** constructor/argument style only: `ScanUnreadableStep`
- **Changed:** Received code from `lib/features/prescription_scanner/presentation/views/scan_prescription_view.dart` (`ScanUnreadableStep`).
- **Why:** One class or concern per file, in the `lib.zip` folder layout.
- **lib.zip rule:** consistency of imports and call sites
- **Runtime effect:** None: declarations are unchanged apart from names or argument style.
- **Checked by:** `flutter analyze` clean; full test suite incl. pharmacist tests; pharmacist captures identical to this audit's starting point (not compared with the original where redesigned).
- **Touched in this final audit:** no

### prescriptions

#### `lib/features/prescriptions/domain/entities/prescription_failure.dart` — +29/−0
- **Before:** did not exist
- **Now:** unchanged: `PrescriptionError`, `PrescriptionFailure`
- **Changed:** Received code from `lib/features/prescriptions/domain/usecases/prescription_use_cases.dart` (`PrescriptionError`, `PrescriptionFailure`).
- **Why:** One class or concern per file, in the `lib.zip` folder layout.
- **lib.zip rule:** consistency of imports and call sites
- **Runtime effect:** None: declarations are unchanged apart from names or argument style.
- **Checked by:** `flutter analyze` clean; full test suite; the logged API requests are identical in both screen comparisons.
- **Touched in this final audit:** yes

#### `lib/features/prescriptions/domain/helpers/prescription_rules.dart` — +58/−0
- **Before:** did not exist
- **Now:** unchanged: `PrescriptionRules`
- **Changed:** Received code from `lib/features/prescriptions/domain/usecases/prescription_use_cases.dart` (`PrescriptionRules`).
- **Why:** One class or concern per file, in the `lib.zip` folder layout.
- **lib.zip rule:** consistency of imports and call sites
- **Runtime effect:** None: declarations are unchanged apart from names or argument style.
- **Checked by:** `flutter analyze` clean; full test suite; the logged API requests are identical in both screen comparisons.
- **Touched in this final audit:** yes

#### `lib/features/prescriptions/domain/usecases/cancel_prescription_use_case.dart` — +22/−0
- **Before:** did not exist
- **Now:** constructor/argument style only: `CancelPrescriptionUseCase`
- **Changed:** Received code from `lib/features/prescriptions/domain/usecases/prescription_use_cases.dart` (`CancelPrescriptionUseCase`). Constructor takes named arguments, and its callers match: `CancelPrescriptionUseCase` (fields `_repo`→`prescriptionsRepo`).
- **Why:** One class or concern per file, in the `lib.zip` folder layout. `lib.zip` injects by named argument with descriptive field names.
- **lib.zip rule:** named injection
- **Runtime effect:** None: declarations are unchanged apart from names or argument style.
- **Checked by:** `flutter analyze` clean; full test suite; the logged API requests are identical in both screen comparisons.
- **Touched in this final audit:** no

#### `lib/features/prescriptions/domain/usecases/claim_prescription_use_case.dart` — +21/−0
- **Before:** did not exist
- **Now:** constructor/argument style only: `ClaimPrescriptionUseCase`
- **Changed:** Received code from `lib/features/prescriptions/domain/usecases/prescription_use_cases.dart` (`ClaimPrescriptionUseCase`). Constructor takes named arguments, and its callers match: `ClaimPrescriptionUseCase` (fields `_repo`→`prescriptionsRepo`).
- **Why:** One class or concern per file, in the `lib.zip` folder layout. `lib.zip` injects by named argument with descriptive field names.
- **lib.zip rule:** named injection
- **Runtime effect:** None: declarations are unchanged apart from names or argument style.
- **Checked by:** `flutter analyze` clean; full test suite; the logged API requests are identical in both screen comparisons.
- **Touched in this final audit:** no

#### `lib/features/prescriptions/domain/usecases/dispense_use_case.dart` — +37/−0
- **Before:** did not exist
- **Now:** constructor/argument style only: `DispenseUseCase`
- **Changed:** Received code from `lib/features/prescriptions/domain/usecases/prescription_use_cases.dart` (`DispenseUseCase`). Constructor takes named arguments, and its callers match: `DispenseUseCase` (fields `_repo`→`prescriptionsRepo`).
- **Why:** One class or concern per file, in the `lib.zip` folder layout. `lib.zip` injects by named argument with descriptive field names.
- **lib.zip rule:** named injection
- **Runtime effect:** None: declarations are unchanged apart from names or argument style.
- **Checked by:** `flutter analyze` clean; full test suite; the logged API requests are identical in both screen comparisons.
- **Touched in this final audit:** no

#### `lib/features/prescriptions/domain/usecases/open_prescription_use_case.dart` — +21/−0
- **Before:** did not exist
- **Now:** constructor/argument style only: `OpenPrescriptionUseCase`
- **Changed:** Received code from `lib/features/prescriptions/domain/usecases/prescription_use_cases.dart` (`OpenPrescriptionUseCase`). Constructor takes named arguments, and its callers match: `OpenPrescriptionUseCase` (fields `_repo`→`prescriptionsRepo`).
- **Why:** One class or concern per file, in the `lib.zip` folder layout. `lib.zip` injects by named argument with descriptive field names.
- **lib.zip rule:** named injection
- **Runtime effect:** None: declarations are unchanged apart from names or argument style.
- **Checked by:** `flutter analyze` clean; full test suite; the logged API requests are identical in both screen comparisons.
- **Touched in this final audit:** no

#### `lib/features/prescriptions/domain/usecases/prescribe_use_case.dart` — +30/−0
- **Before:** did not exist
- **Now:** unchanged: `refusedPrescription`; constructor/argument style only: `PrescribeUseCase`
- **Changed:** Received code from `lib/features/prescriptions/domain/usecases/prescription_use_cases.dart` (`refusedPrescription`, `PrescribeUseCase`). Constructor takes named arguments, and its callers match: `PrescribeUseCase` (fields `_repo`→`prescriptionsRepo`).
- **Why:** One class or concern per file, in the `lib.zip` folder layout. `lib.zip` injects by named argument with descriptive field names.
- **lib.zip rule:** named injection
- **Runtime effect:** None: declarations are unchanged apart from names or argument style.
- **Checked by:** `flutter analyze` clean; full test suite; the logged API requests are identical in both screen comparisons.
- **Touched in this final audit:** no

#### `lib/features/prescriptions/domain/usecases/record_prescription_use_case.dart` — +35/−0
- **Before:** did not exist
- **Now:** constructor/argument style only: `RecordPrescriptionUseCase`
- **Changed:** Received code from `lib/features/prescriptions/domain/usecases/prescription_use_cases.dart` (`RecordPrescriptionUseCase`). Constructor takes named arguments, and its callers match: `RecordPrescriptionUseCase` (fields `_repo`→`prescriptionsRepo`).
- **Why:** One class or concern per file, in the `lib.zip` folder layout. `lib.zip` injects by named argument with descriptive field names.
- **lib.zip rule:** named injection
- **Runtime effect:** None: declarations are unchanged apart from names or argument style.
- **Checked by:** `flutter analyze` clean; full test suite; the logged API requests are identical in both screen comparisons.
- **Touched in this final audit:** no

#### `lib/features/prescriptions/presentation/manager/claim_prescription/claim_prescription_cubit.dart` — +11/−0
- **Before:** did not exist
- **Now:** constructor/argument style only: `ClaimPrescriptionCubit`
- **Changed:** Received code from `lib/features/prescriptions/presentation/manager/prescription_cubits.dart` (`ClaimPrescriptionCubit`). Constructor takes named arguments, and its callers match: `ClaimPrescriptionCubit` (fields `_claim`→`claimPrescriptionUseCase`).
- **Why:** One class or concern per file, in the `lib.zip` folder layout. `lib.zip` injects by named argument with descriptive field names.
- **lib.zip rule:** named injection, `manager/<name>/` cubit with `part` state
- **Runtime effect:** None: declarations are unchanged apart from names or argument style.
- **Checked by:** `flutter analyze` clean; full test suite; captures of screens outside the pharmacist area match the original commit (only the four search-button screens differ). Not every widget state is captured.
- **Touched in this final audit:** no

#### `lib/features/prescriptions/presentation/manager/open_prescription/open_prescription_cubit.dart` — +17/−0
- **Before:** did not exist
- **Now:** constructor/argument style only: `OpenPrescriptionCubit`
- **Changed:** Received code from `lib/features/prescriptions/presentation/manager/prescription_cubits.dart` (`OpenPrescriptionCubit`). Constructor takes named arguments, and its callers match: `OpenPrescriptionCubit` (fields `_open`→`openPrescriptionUseCase`).
- **Why:** One class or concern per file, in the `lib.zip` folder layout. `lib.zip` injects by named argument with descriptive field names.
- **lib.zip rule:** named injection, `manager/<name>/` cubit with `part` state
- **Runtime effect:** None: declarations are unchanged apart from names or argument style.
- **Checked by:** `flutter analyze` clean; full test suite; captures of screens outside the pharmacist area match the original commit (only the four search-button screens differ). Not every widget state is captured.
- **Touched in this final audit:** no

#### `lib/features/prescriptions/presentation/manager/prescription_action/prescription_action_cubit.dart` — +24/−0
- **Before:** did not exist
- **Now:** constructor/argument style only: `PrescriptionActionCubit`
- **Changed:** Received code from `lib/features/prescriptions/presentation/manager/prescription_cubits.dart` (`PrescriptionActionCubit`). Constructor takes named arguments, and its callers match: `PrescriptionActionCubit` (fields `_dispense`→`dispenseUseCase`, `_cancel`→`cancelPrescriptionUseCase`).
- **Why:** One class or concern per file, in the `lib.zip` folder layout. `lib.zip` injects by named argument with descriptive field names.
- **lib.zip rule:** named injection, `manager/<name>/` cubit with `part` state
- **Runtime effect:** None: declarations are unchanged apart from names or argument style.
- **Checked by:** `flutter analyze` clean; full test suite; captures of screens outside the pharmacist area match the original commit (only the four search-button screens differ). Not every widget state is captured.
- **Touched in this final audit:** no

#### `lib/features/prescriptions/presentation/manager/prescription_form/prescription_form_cubit.dart` — +26/−0
- **Before:** did not exist
- **Now:** constructor/argument style only: `PrescriptionFormCubit`
- **Changed:** Received code from `lib/features/prescriptions/presentation/manager/prescription_cubits.dart` (`PrescriptionFormCubit`). Constructor takes named arguments, and its callers match: `PrescriptionFormCubit` (fields `_prescribe`→`prescribeUseCase`, `_record`→`recordPrescriptionUseCase`).
- **Why:** One class or concern per file, in the `lib.zip` folder layout. `lib.zip` injects by named argument with descriptive field names.
- **lib.zip rule:** named injection, `manager/<name>/` cubit with `part` state
- **Runtime effect:** None: declarations are unchanged apart from names or argument style.
- **Checked by:** `flutter analyze` clean; full test suite; captures of screens outside the pharmacist area match the original commit (only the four search-button screens differ). Not every widget state is captured.
- **Touched in this final audit:** no

#### `lib/features/prescriptions/presentation/views/helpers/show_photo_viewer.dart` — +9/−0
- **Before:** did not exist
- **Now:** constructor/argument style only: `showPhotoViewer`
- **Changed:** Received code from `lib/features/prescriptions/presentation/views/widgets/photo_viewer.dart` (`showPhotoViewer`).
- **Why:** One class or concern per file, in the `lib.zip` folder layout.
- **lib.zip rule:** helpers folder
- **Runtime effect:** None: declarations are unchanged apart from names or argument style.
- **Checked by:** `flutter analyze` clean; full test suite; captures of screens outside the pharmacist area match the original commit (only the four search-button screens differ). Not every widget state is captured.
- **Touched in this final audit:** no

#### `lib/features/prescriptions/presentation/views/recorded_prescriptions_view.dart` — +27/−0
- **Before:** did not exist
- **Now:** split into View + ViewBody: `RecordedPrescriptionsView`
- **Changed:** Received code from `lib/features/pharmacist/presentation/views/pharmacist_home_view.dart` (`RecordedPrescriptionsView`). Separated into a thin view and its body.
- **Why:** One class or concern per file, in the `lib.zip` folder layout. `lib.zip` gives every screen `XView` plus `widgets/x_view_body.dart`.
- **lib.zip rule:** View/ViewBody
- **Runtime effect:** None intended: structural move. Split views keep the same text strings and translation keys as the original.
- **Checked by:** `flutter analyze` clean; full test suite; captures of screens outside the pharmacist area match the original commit (only the four search-button screens differ). Not every widget state is captured.
- **Touched in this final audit:** no

#### `lib/features/prescriptions/presentation/views/widgets/cancel_prescription_dialog.dart` — +46/−0
- **Before:** did not exist
- **Now:** constructor/argument style only: `CancelPrescriptionDialog`; identifiers renamed only: `_CancelDialogState`
- **Changed:** Received code from `lib/features/prescriptions/presentation/views/clinical_prescription_view.dart` (`CancelPrescriptionDialog`, `_CancelDialogState`).
- **Why:** One class or concern per file, in the `lib.zip` folder layout.
- **lib.zip rule:** consistency of imports and call sites
- **Runtime effect:** None: declarations are unchanged apart from names or argument style.
- **Checked by:** `flutter analyze` clean; full test suite; captures of screens outside the pharmacist area match the original commit (only the four search-button screens differ). Not every widget state is captured.
- **Touched in this final audit:** no

#### `lib/features/prescriptions/presentation/views/widgets/clinical_item_card.dart` — +93/−0
- **Before:** did not exist
- **Now:** constructor/argument style only: `ClinicalItemCard`
- **Changed:** Received code from `lib/features/prescriptions/presentation/views/clinical_prescription_view.dart` (`ClinicalItemCard`).
- **Why:** One class or concern per file, in the `lib.zip` folder layout.
- **lib.zip rule:** consistency of imports and call sites
- **Runtime effect:** None: declarations are unchanged apart from names or argument style.
- **Checked by:** `flutter analyze` clean; full test suite; captures of screens outside the pharmacist area match the original commit (only the four search-button screens differ). Not every widget state is captured.
- **Touched in this final audit:** no

#### `lib/features/prescriptions/presentation/views/widgets/clinical_prescription_content.dart` — +160/−0
- **Before:** did not exist
- **Now:** constructor/argument style only: `ClinicalPrescriptionContent`
- **Changed:** Received code from `lib/features/prescriptions/presentation/views/clinical_prescription_view.dart` (`ClinicalPrescriptionContent`).
- **Why:** One class or concern per file, in the `lib.zip` folder layout.
- **lib.zip rule:** consistency of imports and call sites
- **Runtime effect:** None: declarations are unchanged apart from names or argument style.
- **Checked by:** `flutter analyze` clean; full test suite; captures of screens outside the pharmacist area match the original commit (only the four search-button screens differ). Not every widget state is captured.
- **Touched in this final audit:** no

#### `lib/features/prescriptions/presentation/views/widgets/clinical_prescription_view_body.dart` — +84/−0
- **Before:** did not exist
- **Now:** body taken out of its view: `ClinicalPrescriptionViewBody`
- **Changed:** Received code from `lib/features/prescriptions/presentation/views/clinical_prescription_view.dart` (`ClinicalPrescriptionViewBody`). Separated into a thin view and its body.
- **Why:** One class or concern per file, in the `lib.zip` folder layout. `lib.zip` gives every screen `XView` plus `widgets/x_view_body.dart`.
- **lib.zip rule:** View/ViewBody
- **Runtime effect:** None intended: structural move. Split views keep the same text strings and translation keys as the original.
- **Checked by:** `flutter analyze` clean; full test suite; captures of screens outside the pharmacist area match the original commit (only the four search-button screens differ). Not every widget state is captured.
- **Touched in this final audit:** no

#### `lib/features/prescriptions/presentation/views/widgets/dispensing_history.dart` — +66/−0
- **Before:** did not exist
- **Now:** constructor/argument style only: `DispensingHistory`
- **Changed:** Received code from `lib/features/prescriptions/presentation/views/clinical_prescription_view.dart` (`DispensingHistory`).
- **Why:** One class or concern per file, in the `lib.zip` folder layout.
- **lib.zip rule:** consistency of imports and call sites
- **Runtime effect:** None: declarations are unchanged apart from names or argument style.
- **Checked by:** `flutter analyze` clean; full test suite; captures of screens outside the pharmacist area match the original commit (only the four search-button screens differ). Not every widget state is captured.
- **Touched in this final audit:** no

#### `lib/features/prescriptions/presentation/views/widgets/drug_search_results.dart` — +82/−0
- **Before:** did not exist
- **Now:** constructor/argument style only: `DrugSearchResults`
- **Changed:** Received code from `lib/features/prescriptions/presentation/views/prescription_item_form_view.dart` (`DrugSearchResults`).
- **Why:** One class or concern per file, in the `lib.zip` folder layout.
- **lib.zip rule:** consistency of imports and call sites
- **Runtime effect:** None: declarations are unchanged apart from names or argument style.
- **Checked by:** `flutter analyze` clean; full test suite; captures of screens outside the pharmacist area match the original commit (only the four search-button screens differ). Not every widget state is captured.
- **Touched in this final audit:** no

#### `lib/features/prescriptions/presentation/views/widgets/prescription_details_content.dart` — +95/−0
- **Before:** did not exist
- **Now:** constructor/argument style only: `PrescriptionDetailsContent`
- **Changed:** Received code from `lib/features/prescriptions/presentation/views/prescription_details_view.dart` (`PrescriptionDetailsContent`).
- **Why:** One class or concern per file, in the `lib.zip` folder layout.
- **lib.zip rule:** consistency of imports and call sites
- **Runtime effect:** None: declarations are unchanged apart from names or argument style.
- **Checked by:** `flutter analyze` clean; full test suite; captures of screens outside the pharmacist area match the original commit (only the four search-button screens differ). Not every widget state is captured.
- **Touched in this final audit:** no

#### `lib/features/prescriptions/presentation/views/widgets/prescription_details_view_body.dart` — +32/−0
- **Before:** did not exist
- **Now:** body taken out of its view: `PrescriptionDetailsViewBody`
- **Changed:** Received code from `lib/features/prescriptions/presentation/views/prescription_details_view.dart` (`PrescriptionDetailsViewBody`). Separated into a thin view and its body.
- **Why:** One class or concern per file, in the `lib.zip` folder layout. `lib.zip` gives every screen `XView` plus `widgets/x_view_body.dart`.
- **lib.zip rule:** View/ViewBody
- **Runtime effect:** None intended: structural move. Split views keep the same text strings and translation keys as the original.
- **Checked by:** `flutter analyze` clean; full test suite; captures of screens outside the pharmacist area match the original commit (only the four search-button screens differ). Not every widget state is captured.
- **Touched in this final audit:** no

#### `lib/features/prescriptions/presentation/views/widgets/prescription_form_view_body.dart` — +257/−0
- **Before:** did not exist
- **Now:** body taken out of its view: `PrescriptionFormViewBody`, `_PrescriptionFormViewBodyState`
- **Changed:** Received code from `lib/features/prescriptions/presentation/views/prescription_form_view.dart` (`PrescriptionFormViewBody`, `_PrescriptionFormViewBodyState`). Separated into a thin view and its body.
- **Why:** One class or concern per file, in the `lib.zip` folder layout. `lib.zip` gives every screen `XView` plus `widgets/x_view_body.dart`.
- **lib.zip rule:** View/ViewBody
- **Runtime effect:** None intended: structural move. Split views keep the same text strings and translation keys as the original.
- **Checked by:** `flutter analyze` clean; full test suite; captures of screens outside the pharmacist area match the original commit (only the four search-button screens differ). Not every widget state is captured.
- **Touched in this final audit:** no

#### `lib/features/prescriptions/presentation/views/widgets/prescription_item_form_view_body.dart` — +275/−0
- **Before:** did not exist
- **Now:** body taken out of its view: `PrescriptionItemFormViewBody`, `_PrescriptionItemFormViewBodyState`
- **Changed:** Received code from `lib/features/prescriptions/presentation/views/prescription_item_form_view.dart` (`PrescriptionItemFormViewBody`, `_PrescriptionItemFormViewBodyState`). Separated into a thin view and its body.
- **Why:** One class or concern per file, in the `lib.zip` folder layout. `lib.zip` gives every screen `XView` plus `widgets/x_view_body.dart`.
- **lib.zip rule:** View/ViewBody
- **Runtime effect:** None intended: structural move. Split views keep the same text strings and translation keys as the original.
- **Checked by:** `flutter analyze` clean; full test suite; captures of screens outside the pharmacist area match the original commit (only the four search-button screens differ). Not every widget state is captured.
- **Touched in this final audit:** no

#### `lib/features/prescriptions/presentation/views/widgets/prescriptions_view_body.dart` — +38/−0
- **Before:** did not exist
- **Now:** body taken out of its view: `PrescriptionsViewBody`
- **Changed:** Body split from its view, plus a search button in the header (first round). Received code from `lib/features/prescriptions/presentation/views/prescriptions_view.dart` (`PrescriptionsViewBody`). Separated into a thin view and its body.
- **Why:** View/ViewBody; entry point to search. One class or concern per file, in the `lib.zip` folder layout. `lib.zip` gives every screen `XView` plus `widgets/x_view_body.dart`.
- **lib.zip rule:** View/ViewBody
- **Runtime effect:** New: one search button. These are the four screens that differ from the original.
- **Checked by:** `flutter analyze` clean; full test suite; captures of screens outside the pharmacist area match the original commit (only the four search-button screens differ). Not every widget state is captured.
- **Touched in this final audit:** no

#### `lib/features/prescriptions/presentation/views/widgets/recorded_prescriptions_view_body.dart` — +63/−0
- **Before:** did not exist
- **Now:** body taken out of its view: `RecordedPrescriptionsViewBody`
- **Changed:** Body split from its view, plus a search button in the header (first round). Received code from `lib/features/pharmacist/presentation/views/pharmacist_home_view.dart` (`RecordedPrescriptionsViewBody`). Separated into a thin view and its body.
- **Why:** View/ViewBody; entry point to search. One class or concern per file, in the `lib.zip` folder layout. `lib.zip` gives every screen `XView` plus `widgets/x_view_body.dart`.
- **lib.zip rule:** View/ViewBody
- **Runtime effect:** New: one search button. These are the four screens that differ from the original.
- **Checked by:** `flutter analyze` clean; full test suite; captures of screens outside the pharmacist area match the original commit (only the four search-button screens differ). Not every widget state is captured.
- **Touched in this final audit:** no

### search

#### `lib/features/search/domain/entities/search_result.dart` — +68/−0
- **Before:** did not exist
- **Now:** new: `SearchResult`, `ApprovedPatientResult`, `LinkedPatientResult`, `PrescriptionResult`, `MedicationResult`, `ReportResult`, `DrugResult`
- **Changed:** New. Sealed result types of the three searches.
- **Why:** Search view per role (first round).
- **lib.zip rule:** consistency of imports and call sites
- **Runtime effect:** New feature.
- **Checked by:** `flutter analyze` clean; full test suite; the logged API requests are identical in both screen comparisons.
- **Touched in this final audit:** no

#### `lib/features/search/domain/entities/search_scope.dart` — +2/−0
- **Before:** did not exist
- **Now:** new: `SearchScope`
- **Changed:** New. What a search can look through.
- **Why:** Search view per role (first round).
- **lib.zip rule:** consistency of imports and call sites
- **Runtime effect:** New feature.
- **Checked by:** `flutter analyze` clean; full test suite; the logged API requests are identical in both screen comparisons.
- **Touched in this final audit:** no

#### `lib/features/search/domain/helpers/prescription_search_texts.dart` — +12/−0
- **Before:** did not exist
- **Now:** new: `prescriptionSearchTexts`
- **Changed:** New. The fields a prescription can be found by.
- **Why:** Search view per role (first round).
- **lib.zip rule:** consistency of imports and call sites
- **Runtime effect:** New feature.
- **Checked by:** `flutter analyze` clean; full test suite; the logged API requests are identical in both screen comparisons.
- **Touched in this final audit:** yes

#### `lib/features/search/domain/usecases/doctor_search_use_case.dart` — +54/−0
- **Before:** did not exist
- **Now:** new: `DoctorSearchUseCase`
- **Changed:** New. Doctor scopes: linked patients, own prescriptions, drugs. Constructor takes named arguments, and its callers match: `DoctorSearchUseCase` (fields `_links`→`careLinksRepo`, `_prescriptions`→`prescriptionsRepo`, `drugs`→`drugCatalogRepo`).
- **Why:** Search view per role (first round). `lib.zip` injects by named argument with descriptive field names.
- **lib.zip rule:** named injection
- **Runtime effect:** New feature.
- **Checked by:** `flutter analyze` clean; full test suite; the logged API requests are identical in both screen comparisons.
- **Touched in this final audit:** no

#### `lib/features/search/domain/usecases/patient_search_use_case.dart` — +56/−0
- **Before:** did not exist
- **Now:** new: `PatientSearchUseCase`
- **Changed:** New. Patient scopes: prescriptions, medications, drugs. Constructor takes named arguments, and its callers match: `PatientSearchUseCase` (fields `_prescriptions`→`prescriptionsRepo`, `_medications`→`medicationsRepo`, `drugs`→`drugCatalogRepo`).
- **Why:** Search view per role (first round). `lib.zip` injects by named argument with descriptive field names.
- **lib.zip rule:** named injection
- **Runtime effect:** New feature.
- **Checked by:** `flutter analyze` clean; full test suite; the logged API requests are identical in both screen comparisons.
- **Touched in this final audit:** no

#### `lib/features/search/domain/usecases/pharmacist_search_use_case.dart` — +77/−0
- **Before:** did not exist
- **Now:** new: `PharmacistSearchUseCase`
- **Changed:** New. Pharmacist scopes: approved patients (server search), own prescriptions, reports, drugs. Constructor takes named arguments, and its callers match: `PharmacistSearchUseCase` (fields `_pharmacist`→`pharmacistRepo`, `_prescriptions`→`prescriptionsRepo`, `drugs`→`drugCatalogRepo`).
- **Why:** Search view per role (first round). `lib.zip` injects by named argument with descriptive field names.
- **lib.zip rule:** named injection
- **Runtime effect:** New feature.
- **Checked by:** `flutter analyze` clean; full test suite; the logged API requests are identical in both screen comparisons.
- **Touched in this final audit:** no

#### `lib/features/search/domain/usecases/role_search_use_case.dart` — +65/−0
- **Before:** did not exist
- **Now:** new: `RoleSearchUseCase`
- **Changed:** New. Base search: per-screen list cache, local case-insensitive filter, drug search. Constructor takes named arguments, and its callers match: `RoleSearchUseCase` (fields `_drugs`→`drugCatalogRepo`).
- **Why:** Search view per role (first round). `lib.zip` injects by named argument with descriptive field names.
- **lib.zip rule:** named injection
- **Runtime effect:** New feature.
- **Checked by:** `flutter analyze` clean; full test suite; the logged API requests are identical in both screen comparisons.
- **Touched in this final audit:** yes

#### `lib/features/search/presentation/manager/search/search_cubit.dart` — +94/−0
- **Before:** did not exist
- **Now:** new: `SearchCubit`
- **Changed:** New. Debounced search; only the newest answer is shown. Constructor takes named arguments, and its callers match: `SearchCubit` (fields `_search`→`roleSearchUseCase`).
- **Why:** Search view per role (first round). `lib.zip` injects by named argument with descriptive field names.
- **lib.zip rule:** named injection, `manager/<name>/` cubit with `part` state
- **Runtime effect:** New feature.
- **Checked by:** `flutter analyze` clean; full test suite incl. `search_test.dart`; search captures identical to this audit's starting point.
- **Touched in this final audit:** no

#### `lib/features/search/presentation/manager/search/search_state.dart` — +28/−0
- **Before:** did not exist
- **Now:** new: `SearchStatus`, `SearchState`
- **Changed:** New. Waiting, loading, loaded and failed.
- **Why:** Search view per role (first round).
- **lib.zip rule:** `manager/<name>/` cubit with `part` state
- **Runtime effect:** New feature.
- **Checked by:** `flutter analyze` clean; full test suite incl. `search_test.dart`; search captures identical to this audit's starting point.
- **Touched in this final audit:** no

#### `lib/features/search/presentation/views/doctor_search_view.dart` — +14/−0
- **Before:** did not exist
- **Now:** new: `DoctorSearchView`
- **Changed:** New. Doctor search page.
- **Why:** Search view per role (first round).
- **lib.zip rule:** consistency of imports and call sites
- **Runtime effect:** New feature.
- **Checked by:** `flutter analyze` clean; full test suite incl. `search_test.dart`; search captures identical to this audit's starting point.
- **Touched in this final audit:** no

#### `lib/features/search/presentation/views/helpers/search_labels.dart` — +12/−0
- **Before:** did not exist
- **Now:** new: `SearchLabels`
- **Changed:** New. Filter labels.
- **Why:** Search view per role (first round).
- **lib.zip rule:** helpers folder
- **Runtime effect:** New feature.
- **Checked by:** `flutter analyze` clean; full test suite incl. `search_test.dart`; search captures identical to this audit's starting point.
- **Touched in this final audit:** no

#### `lib/features/search/presentation/views/patient_search_view.dart` — +14/−0
- **Before:** did not exist
- **Now:** new: `PatientSearchView`
- **Changed:** New. Patient search page.
- **Why:** Search view per role (first round).
- **lib.zip rule:** consistency of imports and call sites
- **Runtime effect:** New feature.
- **Checked by:** `flutter analyze` clean; full test suite incl. `search_test.dart`; search captures identical to this audit's starting point.
- **Touched in this final audit:** no

#### `lib/features/search/presentation/views/pharmacist_search_view.dart` — +14/−0
- **Before:** did not exist
- **Now:** new: `PharmacistSearchView`
- **Changed:** New. Pharmacist search page.
- **Why:** Search view per role (first round).
- **lib.zip rule:** consistency of imports and call sites
- **Runtime effect:** New feature.
- **Checked by:** `flutter analyze` clean; full test suite incl. `search_test.dart`; search captures identical to this audit's starting point.
- **Touched in this final audit:** no

#### `lib/features/search/presentation/views/widgets/doctor_search_view_body.dart` — +51/−0
- **Before:** did not exist
- **Now:** new: `DoctorSearchViewBody`
- **Changed:** New. Doctor result navigation and note.
- **Why:** Search view per role (first round).
- **lib.zip rule:** consistency of imports and call sites
- **Runtime effect:** New feature.
- **Checked by:** `flutter analyze` clean; full test suite incl. `search_test.dart`; search captures identical to this audit's starting point.
- **Touched in this final audit:** no

#### `lib/features/search/presentation/views/widgets/patient_search_view_body.dart` — +35/−0
- **Before:** did not exist
- **Now:** new: `PatientSearchViewBody`
- **Changed:** New. Patient result navigation.
- **Why:** Search view per role (first round).
- **lib.zip rule:** consistency of imports and call sites
- **Runtime effect:** New feature.
- **Checked by:** `flutter analyze` clean; full test suite incl. `search_test.dart`; search captures identical to this audit's starting point.
- **Touched in this final audit:** no

#### `lib/features/search/presentation/views/widgets/pharmacist_search_view_body.dart` — +60/−0
- **Before:** did not exist
- **Now:** new: `PharmacistSearchViewBody`
- **Changed:** New. Pharmacist result navigation and lookup shortcut.
- **Why:** Search view per role (first round).
- **lib.zip rule:** consistency of imports and call sites
- **Runtime effect:** New feature.
- **Checked by:** `flutter analyze` clean; full test suite incl. `search_test.dart`; search captures identical to this audit's starting point.
- **Touched in this final audit:** no

#### `lib/features/search/presentation/views/widgets/search_page_layout.dart` — +79/−0
- **Before:** did not exist
- **Now:** new: `SearchPageLayout`
- **Changed:** New. Shared field, filters and results layout.
- **Why:** Search view per role (first round).
- **lib.zip rule:** consistency of imports and call sites
- **Runtime effect:** New feature.
- **Checked by:** `flutter analyze` clean; full test suite incl. `search_test.dart`; search captures identical to this audit's starting point.
- **Touched in this final audit:** no

#### `lib/features/search/presentation/views/widgets/search_result_tile.dart` — +90/−0
- **Before:** did not exist
- **Now:** new: `SearchResultTile`
- **Changed:** New. One row per result type.
- **Why:** Search view per role (first round).
- **lib.zip rule:** consistency of imports and call sites
- **Runtime effect:** New feature.
- **Checked by:** `flutter analyze` clean; full test suite incl. `search_test.dart`; search captures identical to this audit's starting point.
- **Touched in this final audit:** no

#### `lib/features/search/presentation/views/widgets/search_results_list.dart` — +66/−0
- **Before:** did not exist
- **Now:** new: `SearchResultsList`
- **Changed:** New. Waiting, loading, error, empty and results states.
- **Why:** Search view per role (first round).
- **lib.zip rule:** consistency of imports and call sites
- **Runtime effect:** New feature.
- **Checked by:** `flutter analyze` clean; full test suite incl. `search_test.dart`; search captures identical to this audit's starting point.
- **Touched in this final audit:** no

### settings

#### `lib/features/settings/data/datasource/local/settings_local.dart` — +28/−0
- **Before:** did not exist
- **Now:** constructor/argument style only: `SettingsLocal`
- **Changed:** Received code from `lib/features/settings/data/datasources/settings_local_data_source.dart` (`SettingsLocal`). Constructor takes named arguments, and its callers match: `SettingsLocal` (fields `_store`→`keyValueStore`).
- **Why:** One class or concern per file, in the `lib.zip` folder layout. `lib.zip` injects by named argument with descriptive field names.
- **lib.zip rule:** named injection, `datasource/local|remote`
- **Runtime effect:** None: declarations are unchanged apart from names or argument style.
- **Checked by:** `flutter analyze` clean; full test suite; the logged API requests are identical in both screen comparisons.
- **Touched in this final audit:** no

#### `lib/features/settings/domain/usecases/report_issue_use_case.dart` — +22/−0
- **Before:** did not exist
- **Now:** constructor/argument style only: `ReportIssueUseCase`
- **Changed:** Received code from `lib/features/settings/domain/usecases/support_use_cases.dart` (`ReportIssueUseCase`). Constructor takes named arguments, and its callers match: `ReportIssueUseCase` (fields `_repo`→`supportRepo`).
- **Why:** One class or concern per file, in the `lib.zip` folder layout. `lib.zip` injects by named argument with descriptive field names.
- **lib.zip rule:** named injection
- **Runtime effect:** None: declarations are unchanged apart from names or argument style.
- **Checked by:** `flutter analyze` clean; full test suite; the logged API requests are identical in both screen comparisons.
- **Touched in this final audit:** no

#### `lib/features/settings/presentation/manager/contact/contact_cubit.dart` — +12/−0
- **Before:** did not exist
- **Now:** constructor/argument style only: `ContactCubit`
- **Changed:** Received code from `lib/features/settings/presentation/manager/support_cubits.dart` (`ContactCubit`). Constructor takes named arguments, and its callers match: `ContactCubit` (fields `_send`→`sendContactMessageUseCase`).
- **Why:** One class or concern per file, in the `lib.zip` folder layout. `lib.zip` injects by named argument with descriptive field names.
- **lib.zip rule:** named injection, `manager/<name>/` cubit with `part` state
- **Runtime effect:** None: declarations are unchanged apart from names or argument style.
- **Checked by:** `flutter analyze` clean; full test suite; captures of screens outside the pharmacist area match the original commit (only the four search-button screens differ). Not every widget state is captured.
- **Touched in this final audit:** no

#### `lib/features/settings/presentation/manager/report_issue/report_issue_cubit.dart` — +16/−0
- **Before:** did not exist
- **Now:** constructor/argument style only: `ReportIssueCubit`
- **Changed:** Received code from `lib/features/settings/presentation/manager/support_cubits.dart` (`ReportIssueCubit`). Constructor takes named arguments, and its callers match: `ReportIssueCubit` (fields `_report`→`reportIssueUseCase`).
- **Why:** One class or concern per file, in the `lib.zip` folder layout. `lib.zip` injects by named argument with descriptive field names.
- **lib.zip rule:** named injection, `manager/<name>/` cubit with `part` state
- **Runtime effect:** None: declarations are unchanged apart from names or argument style.
- **Checked by:** `flutter analyze` clean; full test suite; captures of screens outside the pharmacist area match the original commit (only the four search-button screens differ). Not every widget state is captured.
- **Touched in this final audit:** no

#### `lib/features/settings/presentation/views/helpers/show_delete_account_dialog.dart` — +26/−0
- **Before:** did not exist
- **Now:** unchanged: `showDeleteAccountDialog`
- **Changed:** Received code from `lib/features/settings/presentation/views/widgets/account_dialogs.dart` (`showDeleteAccountDialog`).
- **Why:** One class or concern per file, in the `lib.zip` folder layout.
- **lib.zip rule:** helpers folder
- **Runtime effect:** None: declarations are unchanged apart from names or argument style.
- **Checked by:** `flutter analyze` clean; full test suite; captures of screens outside the pharmacist area match the original commit (only the four search-button screens differ). Not every widget state is captured.
- **Touched in this final audit:** no

#### `lib/features/settings/presentation/views/helpers/show_logout_dialog.dart` — +23/−0
- **Before:** did not exist
- **Now:** unchanged: `showLogoutDialog`
- **Changed:** Received code from `lib/features/settings/presentation/views/widgets/account_dialogs.dart` (`showLogoutDialog`).
- **Why:** One class or concern per file, in the `lib.zip` folder layout.
- **lib.zip rule:** helpers folder
- **Runtime effect:** None: declarations are unchanged apart from names or argument style.
- **Checked by:** `flutter analyze` clean; full test suite; captures of screens outside the pharmacist area match the original commit (only the four search-button screens differ). Not every widget state is captured.
- **Touched in this final audit:** no

#### `lib/features/settings/presentation/views/professional_profile_view.dart` — +15/−0
- **Before:** did not exist
- **Now:** split into View + ViewBody: `ProfessionalProfileView`
- **Changed:** Received code from `lib/features/pharmacist/presentation/views/professional_profile_tab.dart` (`ProfessionalProfileView`). Separated into a thin view and its body.
- **Why:** One class or concern per file, in the `lib.zip` folder layout. `lib.zip` gives every screen `XView` plus `widgets/x_view_body.dart`.
- **lib.zip rule:** View/ViewBody
- **Runtime effect:** None intended: structural move. Split views keep the same text strings and translation keys as the original.
- **Checked by:** `flutter analyze` clean; full test suite; captures of screens outside the pharmacist area match the original commit (only the four search-button screens differ). Not every widget state is captured.
- **Touched in this final audit:** no

#### `lib/features/settings/presentation/views/widgets/about_view_body.dart` — +89/−0
- **Before:** did not exist
- **Now:** body taken out of its view: `AboutViewBody`
- **Changed:** Received code from `lib/features/settings/presentation/views/about_view.dart` (`AboutViewBody`). Separated into a thin view and its body.
- **Why:** One class or concern per file, in the `lib.zip` folder layout. `lib.zip` gives every screen `XView` plus `widgets/x_view_body.dart`.
- **lib.zip rule:** View/ViewBody
- **Runtime effect:** None intended: structural move. Split views keep the same text strings and translation keys as the original.
- **Checked by:** `flutter analyze` clean; full test suite; captures of screens outside the pharmacist area match the original commit (only the four search-button screens differ). Not every widget state is captured.
- **Touched in this final audit:** no

#### `lib/features/settings/presentation/views/widgets/account_settings_view_body.dart` — +149/−0
- **Before:** did not exist
- **Now:** body taken out of its view: `AccountSettingsViewBody`, `_AccountSettingsViewBodyState`
- **Changed:** Received code from `lib/features/settings/presentation/views/account_settings_view.dart` (`AccountSettingsViewBody`, `_AccountSettingsViewBodyState`). Separated into a thin view and its body.
- **Why:** One class or concern per file, in the `lib.zip` folder layout. `lib.zip` gives every screen `XView` plus `widgets/x_view_body.dart`.
- **lib.zip rule:** View/ViewBody
- **Runtime effect:** None intended: structural move. Split views keep the same text strings and translation keys as the original.
- **Checked by:** `flutter analyze` clean; full test suite; captures of screens outside the pharmacist area match the original commit (only the four search-button screens differ). Not every widget state is captured.
- **Touched in this final audit:** no

#### `lib/features/settings/presentation/views/widgets/appearance_view_body.dart` — +73/−0
- **Before:** did not exist
- **Now:** body taken out of its view: `AppearanceViewBody`
- **Changed:** Received code from `lib/features/settings/presentation/views/appearance_view.dart` (`AppearanceViewBody`). Separated into a thin view and its body.
- **Why:** One class or concern per file, in the `lib.zip` folder layout. `lib.zip` gives every screen `XView` plus `widgets/x_view_body.dart`.
- **lib.zip rule:** View/ViewBody
- **Runtime effect:** None intended: structural move. Split views keep the same text strings and translation keys as the original.
- **Checked by:** `flutter analyze` clean; full test suite; captures of screens outside the pharmacist area match the original commit (only the four search-button screens differ). Not every widget state is captured.
- **Touched in this final audit:** no

#### `lib/features/settings/presentation/views/widgets/contact_us_view_body.dart` — +130/−0
- **Before:** did not exist
- **Now:** body taken out of its view: `ContactUsViewBody`, `_ContactUsViewBodyState`
- **Changed:** Received code from `lib/features/settings/presentation/views/contact_us_view.dart` (`ContactUsViewBody`, `_ContactUsViewBodyState`). Separated into a thin view and its body.
- **Why:** One class or concern per file, in the `lib.zip` folder layout. `lib.zip` gives every screen `XView` plus `widgets/x_view_body.dart`.
- **lib.zip rule:** View/ViewBody
- **Runtime effect:** None intended: structural move. Split views keep the same text strings and translation keys as the original.
- **Checked by:** `flutter analyze` clean; full test suite; captures of screens outside the pharmacist area match the original commit (only the four search-button screens differ). Not every widget state is captured.
- **Touched in this final audit:** no

#### `lib/features/settings/presentation/views/widgets/faqs_view_body.dart` — +68/−0
- **Before:** did not exist
- **Now:** body taken out of its view: `FaqsViewBody`, `_FaqsViewBodyState`
- **Changed:** Received code from `lib/features/settings/presentation/views/faqs_view.dart` (`FaqsViewBody`, `_FaqsViewBodyState`). Separated into a thin view and its body.
- **Why:** One class or concern per file, in the `lib.zip` folder layout. `lib.zip` gives every screen `XView` plus `widgets/x_view_body.dart`.
- **lib.zip rule:** View/ViewBody
- **Runtime effect:** None intended: structural move. Split views keep the same text strings and translation keys as the original.
- **Checked by:** `flutter analyze` clean; full test suite; captures of screens outside the pharmacist area match the original commit (only the four search-button screens differ). Not every widget state is captured.
- **Touched in this final audit:** no

#### `lib/features/settings/presentation/views/widgets/help_support_view_body.dart` — +62/−0
- **Before:** did not exist
- **Now:** body taken out of its view: `HelpSupportViewBody`
- **Changed:** Received code from `lib/features/settings/presentation/views/help_support_view.dart` (`HelpSupportViewBody`). Separated into a thin view and its body.
- **Why:** One class or concern per file, in the `lib.zip` folder layout. `lib.zip` gives every screen `XView` plus `widgets/x_view_body.dart`.
- **lib.zip rule:** View/ViewBody
- **Runtime effect:** None intended: structural move. Split views keep the same text strings and translation keys as the original.
- **Checked by:** `flutter analyze` clean; full test suite; captures of screens outside the pharmacist area match the original commit (only the four search-button screens differ). Not every widget state is captured.
- **Touched in this final audit:** no

#### `lib/features/settings/presentation/views/widgets/report_issue_view_body.dart` — +107/−0
- **Before:** did not exist
- **Now:** body taken out of its view: `ReportIssueViewBody`, `_ReportIssueViewBodyState`
- **Changed:** Received code from `lib/features/settings/presentation/views/report_issue_view.dart` (`ReportIssueViewBody`, `_ReportIssueViewBodyState`). Separated into a thin view and its body.
- **Why:** One class or concern per file, in the `lib.zip` folder layout. `lib.zip` gives every screen `XView` plus `widgets/x_view_body.dart`.
- **lib.zip rule:** View/ViewBody
- **Runtime effect:** None intended: structural move. Split views keep the same text strings and translation keys as the original.
- **Checked by:** `flutter analyze` clean; full test suite; captures of screens outside the pharmacist area match the original commit (only the four search-button screens differ). Not every widget state is captured.
- **Touched in this final audit:** no

### splash

#### `lib/features/splash/presentation/views/widgets/dark_background.dart` — +37/−0
- **Before:** did not exist
- **Now:** constructor/argument style only: `DarkBackground`
- **Changed:** Received code from `lib/features/splash/presentation/splash_background.dart` (`DarkBackground`).
- **Why:** One class or concern per file, in the `lib.zip` folder layout.
- **lib.zip rule:** consistency of imports and call sites
- **Runtime effect:** None: declarations are unchanged apart from names or argument style.
- **Checked by:** `flutter analyze` clean; full test suite; captures of screens outside the pharmacist area match the original commit (only the four search-button screens differ). Not every widget state is captured.
- **Touched in this final audit:** no

#### `lib/features/splash/presentation/views/widgets/light_background.dart` — +63/−0
- **Before:** did not exist
- **Now:** constructor/argument style only: `LightBackground`
- **Changed:** Received code from `lib/features/splash/presentation/splash_background.dart` (`LightBackground`).
- **Why:** One class or concern per file, in the `lib.zip` folder layout.
- **lib.zip rule:** consistency of imports and call sites
- **Runtime effect:** None: declarations are unchanged apart from names or argument style.
- **Checked by:** `flutter analyze` clean; full test suite; captures of screens outside the pharmacist area match the original commit (only the four search-button screens differ). Not every widget state is captured.
- **Touched in this final audit:** no

#### `lib/features/splash/presentation/views/widgets/splash_background.dart` — +18/−0
- **Before:** did not exist
- **Now:** code changed: `SplashBackground` (+3/−3 lines)
- **Changed:** Light and dark backgrounds are separate files. Received code from `lib/features/splash/presentation/splash_background.dart` (`SplashBackground`). `super.key` moved to the front of the parameter list.
- **Why:** One widget per file. No restyling. One class or concern per file, in the `lib.zip` folder layout. All 57 such constructors in `lib.zip` list it first.
- **lib.zip rule:** `super.key` first
- **Runtime effect:** None intended. Ten splash frames are identical to the original.
- **Checked by:** `flutter analyze` clean; full test suite; captures of screens outside the pharmacist area match the original commit (only the four search-button screens differ). Not every widget state is captured.
- **Touched in this final audit:** no

#### `lib/features/splash/presentation/views/widgets/splash_view_body.dart` — +22/−0
- **Before:** did not exist
- **Now:** body taken out of its view: `SplashViewBody`
- **Changed:** Received code from `lib/features/splash/presentation/splash_view.dart` (`SplashViewBody`). Separated into a thin view and its body.
- **Why:** One class or concern per file, in the `lib.zip` folder layout. `lib.zip` gives every screen `XView` plus `widgets/x_view_body.dart`.
- **lib.zip rule:** View/ViewBody
- **Runtime effect:** None intended: structural move. Split views keep the same text strings and translation keys as the original.
- **Checked by:** `flutter analyze` clean; full test suite; captures of screens outside the pharmacist area match the original commit (only the four search-button screens differ). Not every widget state is captured.
- **Touched in this final audit:** no

### tests

#### `test/sample_features_test.dart` — +79/−0
- **Before:** did not exist
- **Now:** code changed: `main` (+50/−20 lines)
- **Changed:** New in this audit. Notifications, support forms, account deletion and photo reading send no request. Received code from `lib/main.dart` (`main`).
- **Why:** One class or concern per file, in the `lib.zip` folder layout.
- **lib.zip rule:** consistency of imports and call sites
- **Runtime effect:** None (test code).
- **Checked by:** The file is a test; the whole suite passed (217 passed, 4 live tests skipped by default).
- **Touched in this final audit:** yes

#### `test/search_test.dart` — +404/−0
- **Before:** did not exist
- **Now:** new: `_myPrescriptions`, `_approved`, `_type`; unchanged: `_paged`; code changed: `_install` (+20/−35 lines), `main` (+312/−24 lines)
- **Changed:** New. Search rules and screens; this audit added loading, empty and error tests for all three roles, paging limits and a stale-answer test. Received code from `lib/main.dart` (`main`); `test/admin_test.dart` (`_install`); `test/pharmacist_test.dart` (`_paged`).
- **Why:** One class or concern per file, in the `lib.zip` folder layout.
- **lib.zip rule:** consistency of imports and call sites
- **Runtime effect:** None (test code).
- **Checked by:** The file is a test; the whole suite passed (217 passed, 4 live tests skipped by default).
- **Touched in this final audit:** no

## C. Renamed or moved files

### admin

#### `lib/features/admin/data/datasources/admin_remote_data_source.dart` → `lib/features/admin/data/datasource/remote/admin_remote.dart` (similarity 090%)
- **Before:** `AdminRemoteDataSource`
- **Now:** constructor/argument style only: `AdminRemote`
- **Changed:** Constructor takes named arguments, and its callers match: `AdminRemote` (fields `_api`→`apiClient`). Moved or renamed from `lib/features/admin/data/datasources/admin_remote_data_source.dart`. Import lines updated.
- **Why:** `lib.zip` injects by named argument with descriptive field names.
- **lib.zip rule:** named injection, file layout and naming, `datasource/local|remote`
- **Runtime effect:** None: declarations are unchanged apart from names or argument style.
- **Checked by:** `flutter analyze` clean; full test suite incl. `admin_test.dart`; Admin strings and API paths equal to the original; request log identical.
- **Touched in this final audit:** no

#### `lib/features/admin/data/repos/erasure_repo_impl.dart` → `lib/features/admin/data/repos/erasure_repo/erasure_repo_impl.dart` (similarity 065%)
- **Before:** `ErasureRepoImpl`
- **Now:** constructor/argument style only: `ErasureRepoImpl`
- **Changed:** Constructor takes named arguments, and its callers match: `ErasureRepoImpl` (fields `_remote`→`adminRemote`). Moved or renamed from `lib/features/admin/data/repos/erasure_repo_impl.dart`. Import lines updated.
- **Why:** `lib.zip` injects by named argument with descriptive field names.
- **lib.zip rule:** named injection, file layout and naming
- **Runtime effect:** None: declarations are unchanged apart from names or argument style.
- **Checked by:** `flutter analyze` clean; full test suite incl. `admin_test.dart`; Admin strings and API paths equal to the original; request log identical.
- **Touched in this final audit:** no

#### `lib/features/admin/data/repos/licence_review_repo_impl.dart` → `lib/features/admin/data/repos/licence_review_repo/licence_review_repo_impl.dart` (similarity 072%)
- **Before:** `LicenceReviewRepoImpl`
- **Now:** constructor/argument style only: `LicenceReviewRepoImpl`
- **Changed:** Constructor takes named arguments, and its callers match: `LicenceReviewRepoImpl` (fields `_remote`→`adminRemote`). Moved or renamed from `lib/features/admin/data/repos/licence_review_repo_impl.dart`. Import lines updated.
- **Why:** `lib.zip` injects by named argument with descriptive field names.
- **lib.zip rule:** named injection, file layout and naming
- **Runtime effect:** None: declarations are unchanged apart from names or argument style.
- **Checked by:** `flutter analyze` clean; full test suite incl. `admin_test.dart`; Admin strings and API paths equal to the original; request log identical.
- **Touched in this final audit:** no

#### `lib/features/admin/domain/repos/erasure_repo.dart` → `lib/features/admin/domain/repos/erasure_repo/erasure_repo.dart` (similarity 100%)
- **Before:** `ErasureRepo`
- **Now:** unchanged: `ErasureRepo`
- **Changed:** Moved or renamed from `lib/features/admin/domain/repos/erasure_repo.dart`.
- **Why:** Follows the files it depends on to their new places and constructor style.
- **lib.zip rule:** file layout and naming
- **Runtime effect:** None: declarations are unchanged apart from names or argument style.
- **Checked by:** `flutter analyze` clean; full test suite incl. `admin_test.dart`; Admin strings and API paths equal to the original; request log identical.
- **Touched in this final audit:** no

#### `lib/features/admin/domain/repos/licence_review_repo.dart` → `lib/features/admin/domain/repos/licence_review_repo/licence_review_repo.dart` (similarity 100%)
- **Before:** `LicenceReviewRepo`
- **Now:** unchanged: `LicenceReviewRepo`
- **Changed:** Moved or renamed from `lib/features/admin/domain/repos/licence_review_repo.dart`.
- **Why:** Follows the files it depends on to their new places and constructor style.
- **lib.zip rule:** file layout and naming
- **Runtime effect:** None: declarations are unchanged apart from names or argument style.
- **Checked by:** `flutter analyze` clean; full test suite incl. `admin_test.dart`; Admin strings and API paths equal to the original; request log identical.
- **Touched in this final audit:** no

#### `lib/features/admin/presentation/manager/admin_tab_cubit.dart` → `lib/features/admin/presentation/manager/admin_tab/admin_tab_cubit.dart` (similarity 070%)
- **Before:** `AdminTab`, `AdminTabCubit`
- **Now:** unchanged: `AdminTabCubit`
- **Changed:** Moved or renamed from `lib/features/admin/presentation/manager/admin_tab_cubit.dart`.
- **Why:** Follows the files it depends on to their new places and constructor style.
- **lib.zip rule:** file layout and naming, `manager/<name>/` cubit with `part` state
- **Runtime effect:** None: declarations are unchanged apart from names or argument style.
- **Checked by:** `flutter analyze` clean; full test suite incl. `admin_test.dart`; the 59 Admin captures are identical to the original commit.
- **Touched in this final audit:** no

#### `lib/features/admin/presentation/admin_labels.dart` → `lib/features/admin/presentation/views/helpers/admin_labels.dart` (similarity 094%)
- **Before:** `Flag`, `AdminLabels`
- **Now:** unchanged: `Flag`, `AdminLabels`
- **Changed:** Moved or renamed from `lib/features/admin/presentation/admin_labels.dart`. Import lines updated.
- **Why:** Follows the files it depends on to their new places and constructor style.
- **lib.zip rule:** file layout and naming, helpers folder
- **Runtime effect:** None: declarations are unchanged apart from names or argument style.
- **Checked by:** `flutter analyze` clean; full test suite incl. `admin_test.dart`; the 59 Admin captures are identical to the original commit.
- **Touched in this final audit:** no

#### `lib/features/admin/presentation/views/admin_profile_tab.dart` → `lib/features/admin/presentation/views/widgets/admin_profile_view_body.dart` (similarity 087%)
- **Before:** `AdminProfileTab`
- **Now:** body taken out of its view: `AdminProfileViewBody`
- **Changed:** Separated into a thin view and its body. Moved or renamed from `lib/features/admin/presentation/views/admin_profile_tab.dart`. Import lines updated.
- **Why:** `lib.zip` gives every screen `XView` plus `widgets/x_view_body.dart`.
- **lib.zip rule:** View/ViewBody, file layout and naming
- **Runtime effect:** None intended: structural move. Split views keep the same text strings and translation keys as the original.
- **Checked by:** `flutter analyze` clean; full test suite incl. `admin_test.dart`; the 59 Admin captures are identical to the original commit.
- **Touched in this final audit:** no

#### `lib/features/admin/presentation/views/widgets/admin_page.dart` → `lib/features/admin/presentation/views/widgets/admin_record_page.dart` (similarity 062%)
- **Before:** `AdminHeader`, `AdminRecordPage`
- **Now:** constructor/argument style only: `AdminRecordPage`
- **Changed:** Moved or renamed from `lib/features/admin/presentation/views/widgets/admin_page.dart`. Import lines updated.
- **Why:** Follows the files it depends on to their new places and constructor style.
- **lib.zip rule:** file layout and naming
- **Runtime effect:** None: declarations are unchanged apart from names or argument style.
- **Checked by:** `flutter analyze` clean; full test suite incl. `admin_test.dart`; the 59 Admin captures are identical to the original commit.
- **Touched in this final audit:** no

#### `lib/features/admin/presentation/views/erasure_views.dart` → `lib/features/admin/presentation/views/widgets/erasure_detail_view_body.dart` (similarity 055%)
- **Before:** `_number`, `_inWords`, `ErasureTab`, `ErasureDetailView`, `_Request`, `_RequestState`
- **Now:** unchanged: `_inWords`; code changed: `ErasureDetailViewBody` (+6/−2 lines); constructor/argument style only: `_ErasureDetailViewBodyState`
- **Changed:** Now holds the former `ErasureRequestContent` (originally `_Request`): same reason picker, confirmation and `EraseWalkInUseCase` call. Constructor is named and required. Moved or renamed from `lib/features/admin/presentation/views/erasure_views.dart`. Import lines updated.
- **Why:** It is the data-receiving body of `ErasureDetailView`.
- **lib.zip rule:** file layout and naming
- **Runtime effect:** None intended.
- **Checked by:** `flutter analyze` clean; full test suite incl. `admin_test.dart`; the 59 Admin captures are identical to the original commit.
- **Touched in this final audit:** no

#### `lib/features/admin/presentation/views/verification_queue_tab.dart` → `lib/features/admin/presentation/views/widgets/verification_queue_view_body.dart` (similarity 089%)
- **Before:** `_StatusFilter`, `_RoleFilter`, `VerificationQueueTab`, `_VerificationQueueTabState`
- **Now:** body taken out of its view: `VerificationQueueViewBody`, `_VerificationQueueViewBodyState`; unchanged: `_StatusFilter`, `_RoleFilter`
- **Changed:** Separated into a thin view and its body. Moved or renamed from `lib/features/admin/presentation/views/verification_queue_tab.dart`. Import lines updated.
- **Why:** `lib.zip` gives every screen `XView` plus `widgets/x_view_body.dart`.
- **lib.zip rule:** View/ViewBody, file layout and naming
- **Runtime effect:** None intended: structural move. Split views keep the same text strings and translation keys as the original.
- **Checked by:** `flutter analyze` clean; full test suite incl. `admin_test.dart`; the 59 Admin captures are identical to the original commit.
- **Touched in this final audit:** no

### ai_assistant

#### `lib/features/ai_assistant/data/datasources/assistant_remote_data_source.dart` → `lib/features/ai_assistant/data/datasource/remote/assistant_remote.dart` (similarity 072%)
- **Before:** `AssistantRemoteDataSource`
- **Now:** constructor/argument style only: `AssistantRemote`
- **Changed:** Constructor takes named arguments, and its callers match: `AssistantRemote` (fields `_api`→`apiClient`). Moved or renamed from `lib/features/ai_assistant/data/datasources/assistant_remote_data_source.dart`. Import lines updated.
- **Why:** `lib.zip` injects by named argument with descriptive field names.
- **lib.zip rule:** named injection, file layout and naming, `datasource/local|remote`
- **Runtime effect:** None: declarations are unchanged apart from names or argument style.
- **Checked by:** `flutter analyze` clean; full test suite; the logged API requests are identical in both screen comparisons.
- **Touched in this final audit:** no

#### `lib/features/ai_assistant/presentation/manager/chat_cubit.dart` → `lib/features/ai_assistant/presentation/manager/chat/chat_cubit.dart` (similarity 088%)
- **Before:** `ChatCubit`
- **Now:** constructor/argument style only: `ChatCubit`
- **Changed:** Constructor takes named arguments, and its callers match: `ChatCubit` (fields `_repo`→`assistantRepo`). Moved or renamed from `lib/features/ai_assistant/presentation/manager/chat_cubit.dart`. Import lines updated.
- **Why:** `lib.zip` injects by named argument with descriptive field names.
- **lib.zip rule:** named injection, file layout and naming, `manager/<name>/` cubit with `part` state
- **Runtime effect:** None: declarations are unchanged apart from names or argument style.
- **Checked by:** `flutter analyze` clean; full test suite; captures of screens outside the pharmacist area match the original commit (only the four search-button screens differ). Not every widget state is captured.
- **Touched in this final audit:** no

#### `lib/features/ai_assistant/presentation/manager/chat_state.dart` → `lib/features/ai_assistant/presentation/manager/chat/chat_state.dart` (similarity 091%)
- **Before:** `ChatError`, `ChatState`
- **Now:** unchanged: `ChatError`, `ChatState`
- **Changed:** Moved or renamed from `lib/features/ai_assistant/presentation/manager/chat_state.dart`. Import lines updated.
- **Why:** Follows the files it depends on to their new places and constructor style.
- **lib.zip rule:** file layout and naming, `manager/<name>/` cubit with `part` state
- **Runtime effect:** None: declarations are unchanged apart from names or argument style.
- **Checked by:** `flutter analyze` clean; full test suite; captures of screens outside the pharmacist area match the original commit (only the four search-button screens differ). Not every widget state is captured.
- **Touched in this final audit:** no

### alternative_medications

#### `lib/features/alternative_medications/data/datasources/alternatives_remote_data_source.dart` → `lib/features/alternative_medications/data/datasource/remote/alternatives_remote.dart` (similarity 091%)
- **Before:** `AlternativesRemoteDataSource`
- **Now:** constructor/argument style only: `AlternativesRemote`
- **Changed:** Constructor takes named arguments, and its callers match: `AlternativesRemote` (fields `_api`→`apiClient`). Moved or renamed from `lib/features/alternative_medications/data/datasources/alternatives_remote_data_source.dart`. Import lines updated.
- **Why:** `lib.zip` injects by named argument with descriptive field names.
- **lib.zip rule:** named injection, file layout and naming, `datasource/local|remote`
- **Runtime effect:** None: declarations are unchanged apart from names or argument style.
- **Checked by:** `flutter analyze` clean; full test suite; the logged API requests are identical in both screen comparisons.
- **Touched in this final audit:** no

#### `lib/features/alternative_medications/domain/usecases/pending_review_use_cases.dart` → `lib/features/alternative_medications/domain/usecases/get_pending_reviews_use_case.dart` (similarity 055%)
- **Before:** `GetPendingReviewsUseCase`, `GetPendingReviewUseCase`
- **Now:** constructor/argument style only: `GetPendingReviewsUseCase`
- **Changed:** Constructor takes named arguments, and its callers match: `GetPendingReviewsUseCase` (fields `_auth`→`authRepo`, `_repo`→`alternativesRepo`). Moved or renamed from `lib/features/alternative_medications/domain/usecases/pending_review_use_cases.dart`. Import lines updated.
- **Why:** `lib.zip` injects by named argument with descriptive field names.
- **lib.zip rule:** named injection, file layout and naming
- **Runtime effect:** None: declarations are unchanged apart from names or argument style.
- **Checked by:** `flutter analyze` clean; full test suite; the logged API requests are identical in both screen comparisons.
- **Touched in this final audit:** no

#### `lib/features/alternative_medications/presentation/alternative_labels.dart` → `lib/features/alternative_medications/presentation/views/helpers/alternative_labels.dart` (similarity 094%)
- **Before:** `suggestionTone`, `AlternativeLabels`
- **Now:** unchanged: `suggestionTone`, `AlternativeLabels`
- **Changed:** Moved or renamed from `lib/features/alternative_medications/presentation/alternative_labels.dart`. Import lines updated.
- **Why:** Follows the files it depends on to their new places and constructor style.
- **lib.zip rule:** file layout and naming, helpers folder
- **Runtime effect:** None: declarations are unchanged apart from names or argument style.
- **Checked by:** `flutter analyze` clean; full test suite; captures of screens outside the pharmacist area match the original commit (only the four search-button screens differ). Not every widget state is captured.
- **Touched in this final audit:** no

### authentication

#### `lib/features/authentication/data/datasources/auth_local_data_source.dart` → `lib/features/authentication/data/datasource/local/auth_local.dart` (similarity 059%)
- **Before:** `AuthLocalDataSource`
- **Now:** constructor/argument style only: `AuthLocal`
- **Changed:** Constructor takes named arguments, and its callers match: `AuthLocal` (fields `_store`→`keyValueStore`). Moved or renamed from `lib/features/authentication/data/datasources/auth_local_data_source.dart`. Import lines updated.
- **Why:** `lib.zip` injects by named argument with descriptive field names.
- **lib.zip rule:** named injection, file layout and naming, `datasource/local|remote`
- **Runtime effect:** None: declarations are unchanged apart from names or argument style.
- **Checked by:** `flutter analyze` clean; full test suite; the logged API requests are identical in both screen comparisons.
- **Touched in this final audit:** no

#### `lib/features/authentication/data/datasources/api_auth_remote_data_source.dart` → `lib/features/authentication/data/datasource/remote/api_auth_remote.dart` (similarity 087%)
- **Before:** `ApiAuthRemoteDataSource`
- **Now:** constructor/argument style only: `ApiAuthRemote`
- **Changed:** Constructor takes named arguments, and its callers match: `ApiAuthRemote` (fields `_api`→`apiClient`). Moved or renamed from `lib/features/authentication/data/datasources/api_auth_remote_data_source.dart`. Import lines updated.
- **Why:** `lib.zip` injects by named argument with descriptive field names.
- **lib.zip rule:** named injection, file layout and naming, `datasource/local|remote`
- **Runtime effect:** None: declarations are unchanged apart from names or argument style.
- **Checked by:** `flutter analyze` clean; full test suite; the logged API requests are identical in both screen comparisons.
- **Touched in this final audit:** no

#### `lib/features/authentication/data/datasources/auth_remote_data_source.dart` → `lib/features/authentication/data/datasource/remote/auth_remote.dart` (similarity 095%)
- **Before:** `AuthException`, `LoginResult`, `AuthRemoteDataSource`
- **Now:** unchanged: `AuthException`, `LoginResult`; identifiers renamed only: `AuthRemote`
- **Changed:** Moved or renamed from `lib/features/authentication/data/datasources/auth_remote_data_source.dart`. Import lines updated.
- **Why:** Follows the files it depends on to their new places and constructor style.
- **lib.zip rule:** file layout and naming, `datasource/local|remote`
- **Runtime effect:** None: declarations are unchanged apart from names or argument style.
- **Checked by:** `flutter analyze` clean; full test suite; the logged API requests are identical in both screen comparisons.
- **Touched in this final audit:** no

#### `lib/features/authentication/domain/usecases/professional_registration_use_cases.dart` → `lib/features/authentication/domain/usecases/register_professional_use_case.dart` (similarity 089%)
- **Before:** `RegisterProfessionalUseCase`
- **Now:** constructor/argument style only: `RegisterProfessionalUseCase`
- **Changed:** Constructor takes named arguments, and its callers match: `RegisterProfessionalUseCase` (fields `_repo`→`authRepo`). Moved or renamed from `lib/features/authentication/domain/usecases/professional_registration_use_cases.dart`. Import lines updated.
- **Why:** `lib.zip` injects by named argument with descriptive field names.
- **lib.zip rule:** named injection, file layout and naming
- **Runtime effect:** None: declarations are unchanged apart from names or argument style.
- **Checked by:** `flutter analyze` clean; full test suite; the logged API requests are identical in both screen comparisons.
- **Touched in this final audit:** yes

#### `lib/features/authentication/domain/usecases/email_link_use_cases.dart` → `lib/features/authentication/domain/usecases/request_password_reset_use_case.dart` (similarity 054%)
- **Before:** `ResendVerificationUseCase`, `RequestPasswordResetUseCase`
- **Now:** constructor/argument style only: `RequestPasswordResetUseCase`
- **Changed:** Constructor takes named arguments, and its callers match: `RequestPasswordResetUseCase` (fields `_repo`→`authRepo`). Moved or renamed from `lib/features/authentication/domain/usecases/email_link_use_cases.dart`.
- **Why:** `lib.zip` injects by named argument with descriptive field names.
- **lib.zip rule:** named injection, file layout and naming
- **Runtime effect:** None: declarations are unchanged apart from names or argument style.
- **Checked by:** `flutter analyze` clean; full test suite; the logged API requests are identical in both screen comparisons.
- **Touched in this final audit:** no

#### `lib/features/authentication/presentation/manager/resend_timer_cubit.dart` → `lib/features/authentication/presentation/manager/resend_timer/resend_timer_cubit.dart` (similarity 088%)
- **Before:** `ResendTimerCubit`
- **Now:** constructor/argument style only: `ResendTimerCubit`
- **Changed:** Constructor takes named arguments, and its callers match: `ResendTimerCubit` (fields `_send`→`send`). Moved or renamed from `lib/features/authentication/presentation/manager/resend_timer_cubit.dart`.
- **Why:** `lib.zip` injects by named argument with descriptive field names.
- **lib.zip rule:** named injection, file layout and naming, `manager/<name>/` cubit with `part` state
- **Runtime effect:** None: declarations are unchanged apart from names or argument style.
- **Checked by:** `flutter analyze` clean; full test suite; captures of screens outside the pharmacist area match the original commit (only the four search-button screens differ). Not every widget state is captured.
- **Touched in this final audit:** no

#### `lib/features/authentication/presentation/manager/session_cubit.dart` → `lib/features/authentication/presentation/manager/session/session_cubit.dart` (similarity 065%)
- **Before:** `SessionState`, `SessionCubit`
- **Now:** constructor/argument style only: `SessionCubit`
- **Changed:** Constructor takes named arguments, and its callers match: `SessionCubit` (fields `_repo`→`authRepo`, `_deleteAccount`→`deleteAccountUseCase`, `_syncReminders`→`syncRemindersUseCase`). Moved or renamed from `lib/features/authentication/presentation/manager/session_cubit.dart`. Import lines updated.
- **Why:** `lib.zip` injects by named argument with descriptive field names.
- **lib.zip rule:** named injection, file layout and naming, `manager/<name>/` cubit with `part` state
- **Runtime effect:** None: declarations are unchanged apart from names or argument style.
- **Checked by:** `flutter analyze` clean; full test suite; captures of screens outside the pharmacist area match the original commit (only the four search-button screens differ). Not every widget state is captured.
- **Touched in this final audit:** no

#### `lib/features/authentication/presentation/auth_error_messages.dart` → `lib/features/authentication/presentation/views/helpers/auth_error_messages.dart` (similarity 096%)
- **Before:** `AuthErrorMessage`, `SubmissionStateX`
- **Now:** unchanged: `AuthErrorMessage`, `SubmissionStateX`
- **Changed:** Moved or renamed from `lib/features/authentication/presentation/auth_error_messages.dart`. Import lines updated.
- **Why:** Follows the files it depends on to their new places and constructor style.
- **lib.zip rule:** file layout and naming, helpers folder
- **Runtime effect:** None: declarations are unchanged apart from names or argument style.
- **Checked by:** `flutter analyze` clean; full test suite; captures of screens outside the pharmacist area match the original commit (only the four search-button screens differ). Not every widget state is captured.
- **Touched in this final audit:** no

#### `lib/features/authentication/presentation/specialty_labels.dart` → `lib/features/authentication/presentation/views/helpers/specialty_labels.dart` (similarity 100%)
- **Before:** `SpecialtyLabels`
- **Now:** unchanged: `SpecialtyLabels`
- **Changed:** Moved or renamed from `lib/features/authentication/presentation/specialty_labels.dart`.
- **Why:** Follows the files it depends on to their new places and constructor style.
- **lib.zip rule:** file layout and naming, helpers folder
- **Runtime effect:** None: declarations are unchanged apart from names or argument style.
- **Checked by:** `flutter analyze` clean; full test suite; captures of screens outside the pharmacist area match the original commit (only the four search-button screens differ). Not every widget state is captured.
- **Touched in this final audit:** no

### core, app and tools

#### `lib/core/utils/text_direction.dart` → `lib/core/functions/text_direction_of.dart` (similarity 100%)
- **Before:** `textDirectionOf`
- **Now:** unchanged: `textDirectionOf`
- **Changed:** Moved or renamed from `lib/core/utils/text_direction.dart`.
- **Why:** Follows the files it depends on to their new places and constructor style.
- **lib.zip rule:** file layout and naming, helpers folder
- **Runtime effect:** None: declarations are unchanged apart from names or argument style.
- **Checked by:** `flutter analyze` clean; full test suite; the logged API requests are identical in both screen comparisons.
- **Touched in this final audit:** no

#### `lib/core/manager/action_cubit.dart` → `lib/core/manager/action/action_cubit.dart` (similarity 081%)
- **Before:** `ActionCubit`
- **Now:** unchanged: `ActionCubit`
- **Changed:** Moved or renamed from `lib/core/manager/action_cubit.dart`. Import lines updated.
- **Why:** Follows the files it depends on to their new places and constructor style.
- **lib.zip rule:** file layout and naming, `manager/<name>/` cubit with `part` state
- **Runtime effect:** None: declarations are unchanged apart from names or argument style.
- **Checked by:** `flutter analyze` clean; full test suite; the logged API requests are identical in both screen comparisons.
- **Touched in this final audit:** no

#### `lib/core/manager/submission_cubit.dart` → `lib/core/manager/submission/submission_cubit.dart` (similarity 093%)
- **Before:** `SubmissionCubit`
- **Now:** unchanged: `SubmissionCubit`
- **Changed:** Moved or renamed from `lib/core/manager/submission_cubit.dart`. Import lines updated.
- **Why:** Follows the files it depends on to their new places and constructor style.
- **lib.zip rule:** file layout and naming, `manager/<name>/` cubit with `part` state
- **Runtime effect:** None: declarations are unchanged apart from names or argument style.
- **Checked by:** `flutter analyze` clean; full test suite; the logged API requests are identical in both screen comparisons.
- **Touched in this final audit:** no

#### `lib/core/manager/submission_state.dart` → `lib/core/manager/submission/submission_state.dart` (similarity 087%)
- **Before:** `SubmissionState`, `SubmissionInitial`, `SubmissionLoading`, `SubmissionSuccess`, `SubmissionFailure`
- **Now:** unchanged: `SubmissionState`, `SubmissionInitial`, `SubmissionLoading`, `SubmissionSuccess`, `SubmissionFailure`
- **Changed:** Moved or renamed from `lib/core/manager/submission_state.dart`. Import lines updated.
- **Why:** Follows the files it depends on to their new places and constructor style.
- **lib.zip rule:** file layout and naming, `manager/<name>/` cubit with `part` state
- **Runtime effect:** None: declarations are unchanged apart from names or argument style.
- **Checked by:** `flutter analyze` clean; full test suite; the logged API requests are identical in both screen comparisons.
- **Touched in this final audit:** no

#### `lib/core/network/api_client.dart` → `lib/core/utils/network/api_client.dart` (similarity 081%)
- **Before:** `ApiClient`
- **Now:** constructor/argument style only: `ApiClient`
- **Changed:** Constructor takes named arguments, and its callers match: `ApiClient` (fields `_tokens`→`tokenStore`). Moved or renamed from `lib/core/network/api_client.dart`. Import lines updated.
- **Why:** `lib.zip` injects by named argument with descriptive field names.
- **lib.zip rule:** named injection, file layout and naming
- **Runtime effect:** None: declarations are unchanged apart from names or argument style.
- **Checked by:** `flutter analyze` clean; full test suite; the logged API requests are identical in both screen comparisons.
- **Touched in this final audit:** no

#### `lib/core/network/api_config.dart` → `lib/core/utils/network/api_config.dart` (similarity 100%)
- **Before:** `ApiConfig`
- **Now:** unchanged: `ApiConfig`
- **Changed:** Moved or renamed from `lib/core/network/api_config.dart`.
- **Why:** Follows the files it depends on to their new places and constructor style.
- **lib.zip rule:** file layout and naming
- **Runtime effect:** None: declarations are unchanged apart from names or argument style.
- **Checked by:** `flutter analyze` clean; full test suite; the logged API requests are identical in both screen comparisons.
- **Touched in this final audit:** no

#### `lib/core/network/api_exception.dart` → `lib/core/utils/network/api_exception.dart` (similarity 100%)
- **Before:** `ApiErrorKind`, `ApiException`
- **Now:** unchanged: `ApiErrorKind`, `ApiException`
- **Changed:** Moved or renamed from `lib/core/network/api_exception.dart`.
- **Why:** Follows the files it depends on to their new places and constructor style.
- **lib.zip rule:** file layout and naming
- **Runtime effect:** None: declarations are unchanged apart from names or argument style.
- **Checked by:** `flutter analyze` clean; full test suite; the logged API requests are identical in both screen comparisons.
- **Touched in this final audit:** no

#### `lib/core/network/json_utils.dart` → `lib/core/utils/network/json_utils.dart` (similarity 100%)
- **Before:** `Json`
- **Now:** unchanged: `Json`
- **Changed:** Moved or renamed from `lib/core/network/json_utils.dart`.
- **Why:** Follows the files it depends on to their new places and constructor style.
- **lib.zip rule:** file layout and naming
- **Runtime effect:** None: declarations are unchanged apart from names or argument style.
- **Checked by:** `flutter analyze` clean; full test suite; the logged API requests are identical in both screen comparisons.
- **Touched in this final audit:** no

#### `lib/core/network/token_store.dart` → `lib/core/utils/network/token_store.dart` (similarity 098%)
- **Before:** `AuthToken`, `TokenStore`, `SecureTokenStore`, `InMemoryTokenStore`
- **Now:** unchanged: `AuthToken`, `TokenStore`, `InMemoryTokenStore`; code changed: `SecureTokenStore` (+1/−1 lines)
- **Changed:** `SecureTokenStore`'s optional storage argument is now an optional named argument. Constructor takes named arguments, and its callers match: `SecureTokenStore`. Moved or renamed from `lib/core/network/token_store.dart`.
- **Why:** Named-argument style. `lib.zip` injects by named argument with descriptive field names.
- **lib.zip rule:** named injection, file layout and naming
- **Runtime effect:** None intended.
- **Checked by:** `flutter analyze` clean; full test suite; the logged API requests are identical in both screen comparisons.
- **Touched in this final audit:** no

#### `lib/app/admin_routes.dart` → `lib/core/utils/role_routes/admin_routes.dart` (similarity 076%)
- **Before:** `AdminRoutes`
- **Now:** constructor/argument style only: `AdminRoutes`
- **Changed:** Moved or renamed from `lib/app/admin_routes.dart`. Import lines updated.
- **Why:** Follows the files it depends on to their new places and constructor style.
- **lib.zip rule:** file layout and naming
- **Runtime effect:** None: declarations are unchanged apart from names or argument style.
- **Checked by:** `flutter analyze` clean; full test suite incl. `admin_test.dart`; Admin strings and API paths equal to the original; request log identical.
- **Touched in this final audit:** no

#### `lib/app/clinical_routes.dart` → `lib/core/utils/role_routes/clinical_routes.dart` (similarity 084%)
- **Before:** `ClinicalRoutes`
- **Now:** constructor/argument style only: `ClinicalRoutes`
- **Changed:** Moved or renamed from `lib/app/clinical_routes.dart`. Import lines updated.
- **Why:** Follows the files it depends on to their new places and constructor style.
- **lib.zip rule:** file layout and naming
- **Runtime effect:** None: declarations are unchanged apart from names or argument style.
- **Checked by:** `flutter analyze` clean; full test suite; the logged API requests are identical in both screen comparisons.
- **Touched in this final audit:** no

#### `lib/app/doctor_routes.dart` → `lib/core/utils/role_routes/doctor_routes.dart` (similarity 067%)
- **Before:** `DoctorRoutes`
- **Now:** code changed: `DoctorRoutes` (+36/−14 lines)
- **Changed:** Was `lib/app/doctor_routes.dart`. Added the doctor search route; named constructor arguments. Moved or renamed from `lib/app/doctor_routes.dart`. Import lines updated.
- **Why:** Doctor search view.
- **lib.zip rule:** file layout and naming
- **Runtime effect:** New: `/doctor/search`.
- **Checked by:** `flutter analyze` clean; full test suite; the logged API requests are identical in both screen comparisons.
- **Touched in this final audit:** no

#### `lib/app/pharmacist_routes.dart` → `lib/core/utils/role_routes/pharmacist_routes.dart` (similarity 071%)
- **Before:** `PharmacistRoutes`
- **Now:** code changed: `PharmacistRoutes` (+79/−37 lines)
- **Changed:** Was `lib/app/pharmacist_routes.dart`. Added reports, drug alternatives, drug guide and search routes; Find Patient also provides `RequestAccessCubit`; the home shell receives the access-requests reader. The `_referral` and `_pair` helpers became `GetReferralUseCase` and `CompareDrugsUseCase`. Moved or renamed from `lib/app/pharmacist_routes.dart`. Import lines updated.
- **Why:** Pharmacist redesign and removal of business logic from routes.
- **lib.zip rule:** file layout and naming
- **Runtime effect:** New pharmacist routes (first round).
- **Checked by:** `flutter analyze` clean; full test suite; the logged API requests are identical in both screen comparisons.
- **Touched in this final audit:** no

#### `lib/app/router.dart` → `lib/core/utils/routes.dart` (similarity 074%)
- **Before:** `CheckEmailArgs`, `AppRouter`
- **Now:** unchanged: `CheckEmailArgs`; code changed: `AppRouter` (+92/−45 lines)
- **Changed:** Was `lib/app/router.dart`. Added `/search` and `/drugs/:id` routes, their imports, and `/drugs/` to the paths any signed-in role may open. The single-reminder lookup moved into `GetReminderUseCase`. Constructor calls use named arguments. Moved or renamed from `lib/app/router.dart`. Import lines updated.
- **Why:** `lib.zip` keeps routes in `core/utils`. New screens needed routes; route files should hold no business logic.
- **lib.zip rule:** file layout and naming
- **Runtime effect:** New: two routes. Existing routes behave as before (route log identical).
- **Checked by:** `flutter analyze` clean; full test suite; the logged API requests are identical in both screen comparisons.
- **Touched in this final audit:** no

#### `lib/core/storage/key_value_store.dart` → `lib/core/utils/storage/key_value_store.dart` (similarity 074%)
- **Before:** `KeyValueStore`, `HiveKeyValueStore`, `InMemoryKeyValueStore`
- **Now:** unchanged: `KeyValueStore`, `InMemoryKeyValueStore`; constructor/argument style only: `HiveKeyValueStore`
- **Changed:** Constructor takes named arguments, and its callers match: `HiveKeyValueStore` (fields `_box`→`box`). Moved or renamed from `lib/core/storage/key_value_store.dart`.
- **Why:** `lib.zip` injects by named argument with descriptive field names.
- **lib.zip rule:** named injection, file layout and naming
- **Runtime effect:** None: declarations are unchanged apart from names or argument style.
- **Checked by:** `flutter analyze` clean; full test suite; the logged API requests are identical in both screen comparisons.
- **Touched in this final audit:** no

#### `lib/core/theme/app_colors.dart` → `lib/core/utils/theme/app_colors.dart` (similarity 100%)
- **Before:** `AppColors`
- **Now:** unchanged: `AppColors`
- **Changed:** Moved or renamed from `lib/core/theme/app_colors.dart`.
- **Why:** Follows the files it depends on to their new places and constructor style.
- **lib.zip rule:** file layout and naming
- **Runtime effect:** None: declarations are unchanged apart from names or argument style.
- **Checked by:** `flutter analyze` clean; full test suite; the logged API requests are identical in both screen comparisons.
- **Touched in this final audit:** no

#### `lib/core/theme/app_palette.dart` → `lib/core/utils/theme/app_palette.dart` (similarity 099%)
- **Before:** `AppPalette`, `AppPaletteContext`
- **Now:** unchanged: `AppPalette`, `AppPaletteContext`
- **Changed:** Moved or renamed from `lib/core/theme/app_palette.dart`. Import lines updated.
- **Why:** Follows the files it depends on to their new places and constructor style.
- **lib.zip rule:** file layout and naming
- **Runtime effect:** None: declarations are unchanged apart from names or argument style.
- **Checked by:** `flutter analyze` clean; full test suite; the logged API requests are identical in both screen comparisons.
- **Touched in this final audit:** no

#### `lib/app/theme.dart` → `lib/core/utils/theme/app_theme.dart` (similarity 096%)
- **Before:** `AppTheme`
- **Now:** unchanged: `AppTheme`
- **Changed:** Moved or renamed from `lib/app/theme.dart`. Import lines updated.
- **Why:** Follows the files it depends on to their new places and constructor style.
- **lib.zip rule:** file layout and naming
- **Runtime effect:** None: declarations are unchanged apart from names or argument style.
- **Checked by:** `flutter analyze` clean; full test suite; the logged API requests are identical in both screen comparisons.
- **Touched in this final audit:** no

#### `lib/core/theme/status_colors.dart` → `lib/core/utils/theme/status_colors.dart` (similarity 100%)
- **Before:** `StatusTone`, `StatusColors`, `StatusColorsContext`
- **Now:** unchanged: `StatusTone`, `StatusColors`, `StatusColorsContext`
- **Changed:** Moved or renamed from `lib/core/theme/status_colors.dart`.
- **Why:** Follows the files it depends on to their new places and constructor style.
- **lib.zip rule:** file layout and naming
- **Runtime effect:** None: declarations are unchanged apart from names or argument style.
- **Checked by:** `flutter analyze` clean; full test suite; the logged API requests are identical in both screen comparisons.
- **Touched in this final audit:** no

#### `lib/features/pharmacist/presentation/views/widgets/dashboard_tile.dart` → `lib/core/widgets/dashboard_tile.dart` (similarity 093%)
- **Before:** `DashboardTile`
- **Now:** constructor/argument style only: `DashboardTile`
- **Changed:** Moved or renamed from `lib/features/pharmacist/presentation/views/widgets/dashboard_tile.dart`. Import lines updated.
- **Why:** Follows the files it depends on to their new places and constructor style.
- **lib.zip rule:** file layout and naming
- **Runtime effect:** None: declarations are unchanged apart from names or argument style.
- **Checked by:** `flutter analyze` clean; full test suite; captures of screens outside the pharmacist area match the original commit (only the four search-button screens differ). Not every widget state is captured.
- **Touched in this final audit:** no

### doctor

#### `lib/features/doctor/data/datasources/care_links_remote_data_source.dart` → `lib/features/doctor/data/datasource/remote/care_links_remote.dart` (similarity 076%)
- **Before:** `CareLinksRemoteDataSource`
- **Now:** constructor/argument style only: `CareLinksRemote`
- **Changed:** Constructor takes named arguments, and its callers match: `CareLinksRemote` (fields `_api`→`apiClient`). Moved or renamed from `lib/features/doctor/data/datasources/care_links_remote_data_source.dart`. Import lines updated.
- **Why:** `lib.zip` injects by named argument with descriptive field names.
- **lib.zip rule:** named injection, file layout and naming, `datasource/local|remote`
- **Runtime effect:** None: declarations are unchanged apart from names or argument style.
- **Checked by:** `flutter analyze` clean; full test suite; the logged API requests are identical in both screen comparisons.
- **Touched in this final audit:** no

#### `lib/features/doctor/presentation/manager/doctor_tab_cubit.dart` → `lib/features/doctor/presentation/manager/doctor_tab/doctor_tab_state.dart` (similarity 051%)
- **Before:** `DoctorTab`, `DoctorTabCubit`, `DoctorTabRequest`
- **Now:** unchanged: `DoctorTab`, `DoctorTabRequest`
- **Changed:** Moved or renamed from `lib/features/doctor/presentation/manager/doctor_tab_cubit.dart`. Import lines updated.
- **Why:** Follows the files it depends on to their new places and constructor style.
- **lib.zip rule:** file layout and naming, `manager/<name>/` cubit with `part` state
- **Runtime effect:** None: declarations are unchanged apart from names or argument style.
- **Checked by:** `flutter analyze` clean; full test suite; captures of screens outside the pharmacist area match the original commit (only the four search-button screens differ). Not every widget state is captured.
- **Touched in this final audit:** no

### drug_safety

#### `lib/features/drug_safety/data/datasources/safety_analysis_remote_data_source.dart` → `lib/features/drug_safety/data/datasource/remote/safety_analysis_remote.dart` (similarity 089%)
- **Before:** `SafetyAnalysisRemoteDataSource`
- **Now:** constructor/argument style only: `SafetyAnalysisRemote`
- **Changed:** Constructor takes named arguments, and its callers match: `SafetyAnalysisRemote` (fields `_api`→`apiClient`). Moved or renamed from `lib/features/drug_safety/data/datasources/safety_analysis_remote_data_source.dart`. Import lines updated.
- **Why:** `lib.zip` injects by named argument with descriptive field names.
- **lib.zip rule:** named injection, file layout and naming, `datasource/local|remote`
- **Runtime effect:** None: declarations are unchanged apart from names or argument style.
- **Checked by:** `flutter analyze` clean; full test suite; the logged API requests are identical in both screen comparisons.
- **Touched in this final audit:** no

#### `lib/features/drug_safety/presentation/safety_labels.dart` → `lib/features/drug_safety/presentation/views/helpers/safety_labels.dart` (similarity 096%)
- **Before:** `safetyTone`, `SafetyLabels`
- **Now:** unchanged: `safetyTone`, `SafetyLabels`
- **Changed:** Moved or renamed from `lib/features/drug_safety/presentation/safety_labels.dart`. Import lines updated.
- **Why:** Follows the files it depends on to their new places and constructor style.
- **lib.zip rule:** file layout and naming, helpers folder
- **Runtime effect:** None: declarations are unchanged apart from names or argument style.
- **Checked by:** `flutter analyze` clean; full test suite; captures of screens outside the pharmacist area match the original commit (only the four search-button screens differ). Not every widget state is captured.
- **Touched in this final audit:** no

### home

#### `lib/features/home/presentation/manager/navigation_bar_cubit.dart` → `lib/features/home/presentation/manager/navigation_bar/navigation_bar_cubit.dart` (similarity 077%)
- **Before:** `HomeTab`, `NavigationBarCubit`
- **Now:** unchanged: `NavigationBarCubit`
- **Changed:** Moved or renamed from `lib/features/home/presentation/manager/navigation_bar_cubit.dart`.
- **Why:** Follows the files it depends on to their new places and constructor style.
- **lib.zip rule:** file layout and naming, `manager/<name>/` cubit with `part` state
- **Runtime effect:** None: declarations are unchanged apart from names or argument style.
- **Checked by:** `flutter analyze` clean; full test suite; captures of screens outside the pharmacist area match the original commit (only the four search-button screens differ). Not every widget state is captured.
- **Touched in this final audit:** no

#### `lib/features/home/presentation/views/widgets/dashboard_cards.dart` → `lib/features/home/presentation/views/widgets/summary_card.dart` (similarity 053%)
- **Before:** `LastTakenCard`, `ActivePrescriptionsCard`, `_SummaryCard`
- **Now:** constructor/argument style only: `SummaryCard`
- **Changed:** Moved or renamed from `lib/features/home/presentation/views/widgets/dashboard_cards.dart`. Import lines updated.
- **Why:** Follows the files it depends on to their new places and constructor style.
- **lib.zip rule:** file layout and naming
- **Runtime effect:** None: declarations are unchanged apart from names or argument style.
- **Checked by:** `flutter analyze` clean; full test suite; captures of screens outside the pharmacist area match the original commit (only the four search-button screens differ). Not every widget state is captured.
- **Touched in this final audit:** no

### medication_reminders

#### `lib/features/medication_reminders/data/datasources/local_notifications_scheduler.dart` → `lib/features/medication_reminders/data/datasource/local/local_notifications_scheduler.dart` (similarity 097%)
- **Before:** `ReminderTexts`, `LocalNotificationsReminderScheduler`
- **Now:** unchanged: `ReminderTexts`; constructor/argument style only: `LocalNotificationsReminderScheduler`
- **Changed:** Constructor takes named arguments, and its callers match: `LocalNotificationsReminderScheduler` (fields `_texts`→`textsValue`). Moved or renamed from `lib/features/medication_reminders/data/datasources/local_notifications_scheduler.dart`. Import lines updated.
- **Why:** `lib.zip` injects by named argument with descriptive field names.
- **lib.zip rule:** named injection, file layout and naming, `datasource/local|remote`
- **Runtime effect:** None: declarations are unchanged apart from names or argument style.
- **Checked by:** `flutter analyze` clean; full test suite; the logged API requests are identical in both screen comparisons.
- **Touched in this final audit:** no

#### `lib/features/medication_reminders/data/datasources/reminders_local_data_source.dart` → `lib/features/medication_reminders/data/datasource/local/reminders_local.dart` (similarity 084%)
- **Before:** `RemindersLocalDataSource`
- **Now:** constructor/argument style only: `RemindersLocal`
- **Changed:** Constructor takes named arguments, and its callers match: `RemindersLocal` (fields `_store`→`keyValueStore`, `_owner`→`ownerValue`). Moved or renamed from `lib/features/medication_reminders/data/datasources/reminders_local_data_source.dart`. Import lines updated.
- **Why:** `lib.zip` injects by named argument with descriptive field names.
- **lib.zip rule:** named injection, file layout and naming, `datasource/local|remote`
- **Runtime effect:** None: declarations are unchanged apart from names or argument style.
- **Checked by:** `flutter analyze` clean; full test suite; the logged API requests are identical in both screen comparisons.
- **Touched in this final audit:** no

#### `lib/features/medication_reminders/data/repos/reminders_repo_impl.dart` → `lib/features/medication_reminders/data/repos/reminders_repo/reminders_repo_impl.dart` (similarity 071%)
- **Before:** `RemindersRepoImpl`
- **Now:** constructor/argument style only: `RemindersRepoImpl`
- **Changed:** Constructor takes named arguments, and its callers match: `RemindersRepoImpl` (fields `_local`→`remindersLocal`). Moved or renamed from `lib/features/medication_reminders/data/repos/reminders_repo_impl.dart`. Import lines updated.
- **Why:** `lib.zip` injects by named argument with descriptive field names.
- **lib.zip rule:** named injection, file layout and naming
- **Runtime effect:** None: declarations are unchanged apart from names or argument style.
- **Checked by:** `flutter analyze` clean; full test suite; the logged API requests are identical in both screen comparisons.
- **Touched in this final audit:** no

#### `lib/features/medication_reminders/domain/repos/reminder_scheduler.dart` → `lib/features/medication_reminders/domain/repos/reminder_scheduler/reminder_scheduler.dart` (similarity 100%)
- **Before:** `ReminderPermission`, `ReminderScheduler`
- **Now:** unchanged: `ReminderPermission`, `ReminderScheduler`
- **Changed:** Moved or renamed from `lib/features/medication_reminders/domain/repos/reminder_scheduler.dart`.
- **Why:** Follows the files it depends on to their new places and constructor style.
- **lib.zip rule:** file layout and naming
- **Runtime effect:** None: declarations are unchanged apart from names or argument style.
- **Checked by:** `flutter analyze` clean; full test suite; the logged API requests are identical in both screen comparisons.
- **Touched in this final audit:** no

#### `lib/features/medication_reminders/domain/repos/reminders_repo.dart` → `lib/features/medication_reminders/domain/repos/reminders_repo/reminders_repo.dart` (similarity 100%)
- **Before:** `RemindersRepo`
- **Now:** unchanged: `RemindersRepo`
- **Changed:** Moved or renamed from `lib/features/medication_reminders/domain/repos/reminders_repo.dart`.
- **Why:** Follows the files it depends on to their new places and constructor style.
- **lib.zip rule:** file layout and naming
- **Runtime effect:** None: declarations are unchanged apart from names or argument style.
- **Checked by:** `flutter analyze` clean; full test suite; the logged API requests are identical in both screen comparisons.
- **Touched in this final audit:** no

#### `lib/features/medication_reminders/presentation/reminder_labels.dart` → `lib/features/medication_reminders/presentation/views/helpers/reminder_labels.dart` (similarity 091%)
- **Before:** `ReminderLabels`
- **Now:** unchanged: `ReminderLabels`
- **Changed:** Moved or renamed from `lib/features/medication_reminders/presentation/reminder_labels.dart`. Import lines updated.
- **Why:** Follows the files it depends on to their new places and constructor style.
- **lib.zip rule:** file layout and naming, helpers folder
- **Runtime effect:** None: declarations are unchanged apart from names or argument style.
- **Checked by:** `flutter analyze` clean; full test suite; captures of screens outside the pharmacist area match the original commit (only the four search-button screens differ). Not every widget state is captured.
- **Touched in this final audit:** no

### medications

#### `lib/features/medications/data/datasources/drugs_remote_data_source.dart` → `lib/features/medications/data/datasource/remote/drugs_remote.dart` (similarity 066%)
- **Before:** `DrugsRemoteDataSource`
- **Now:** code changed: `DrugsRemote` (+13/−4 lines)
- **Changed:** Renamed from `drugs_remote_data_source.dart`; also reads `products` from the drug details response (a missing list is treated as empty). Constructor takes named arguments, and its callers match: `DrugsRemote` (fields `_api`→`apiClient`). Moved or renamed from `lib/features/medications/data/datasources/drugs_remote_data_source.dart`. Import lines updated.
- **Why:** Drug Guide; naming convention. `lib.zip` injects by named argument with descriptive field names.
- **lib.zip rule:** named injection, file layout and naming, `datasource/local|remote`
- **Runtime effect:** Parses one more field; same request.
- **Checked by:** `flutter analyze` clean; full test suite; the logged API requests are identical in both screen comparisons.
- **Touched in this final audit:** no

#### `lib/features/medications/data/repos/drug_catalog_repo_impl.dart` → `lib/features/medications/data/repos/drug_catalog_repo/drug_catalog_repo_impl.dart` (similarity 066%)
- **Before:** `DrugCatalogRepoImpl`
- **Now:** constructor/argument style only: `DrugCatalogRepoImpl`
- **Changed:** Constructor takes named arguments, and its callers match: `DrugCatalogRepoImpl` (fields `_remote`→`drugsRemote`). Moved or renamed from `lib/features/medications/data/repos/drug_catalog_repo_impl.dart`. Import lines updated.
- **Why:** `lib.zip` injects by named argument with descriptive field names.
- **lib.zip rule:** named injection, file layout and naming
- **Runtime effect:** None: declarations are unchanged apart from names or argument style.
- **Checked by:** `flutter analyze` clean; full test suite; the logged API requests are identical in both screen comparisons.
- **Touched in this final audit:** no

#### `lib/features/medications/data/repos/medications_repo_impl.dart` → `lib/features/medications/data/repos/medications_repo/medications_repo_impl.dart` (similarity 083%)
- **Before:** `MedicationsRepoImpl`
- **Now:** constructor/argument style only: `MedicationsRepoImpl`
- **Changed:** Constructor takes named arguments, and its callers match: `MedicationsRepoImpl` (fields `_prescriptions`→`prescriptionsRepo`). Moved or renamed from `lib/features/medications/data/repos/medications_repo_impl.dart`. Import lines updated.
- **Why:** `lib.zip` injects by named argument with descriptive field names.
- **lib.zip rule:** named injection, file layout and naming
- **Runtime effect:** None: declarations are unchanged apart from names or argument style.
- **Checked by:** `flutter analyze` clean; full test suite; the logged API requests are identical in both screen comparisons.
- **Touched in this final audit:** no

#### `lib/features/medications/domain/repos/drug_catalog_repo.dart` → `lib/features/medications/domain/repos/drug_catalog_repo/drug_catalog_repo.dart` (similarity 100%)
- **Before:** `DrugCatalogRepo`
- **Now:** unchanged: `DrugCatalogRepo`
- **Changed:** Moved or renamed from `lib/features/medications/domain/repos/drug_catalog_repo.dart`.
- **Why:** Follows the files it depends on to their new places and constructor style.
- **lib.zip rule:** file layout and naming
- **Runtime effect:** None: declarations are unchanged apart from names or argument style.
- **Checked by:** `flutter analyze` clean; full test suite; the logged API requests are identical in both screen comparisons.
- **Touched in this final audit:** no

#### `lib/features/medications/domain/repos/medications_repo.dart` → `lib/features/medications/domain/repos/medications_repo/medications_repo.dart` (similarity 100%)
- **Before:** `MedicationsRepo`
- **Now:** unchanged: `MedicationsRepo`
- **Changed:** Moved or renamed from `lib/features/medications/domain/repos/medications_repo.dart`.
- **Why:** Follows the files it depends on to their new places and constructor style.
- **lib.zip rule:** file layout and naming
- **Runtime effect:** None: declarations are unchanged apart from names or argument style.
- **Checked by:** `flutter analyze` clean; full test suite; the logged API requests are identical in both screen comparisons.
- **Touched in this final audit:** no

#### `lib/features/medications/presentation/manager/drug_search_cubit.dart` → `lib/features/medications/presentation/manager/drug_search/drug_search_cubit.dart` (similarity 072%)
- **Before:** `DrugSearchState`, `DrugSearchCubit`
- **Now:** constructor/argument style only: `DrugSearchCubit`
- **Changed:** Constructor takes named arguments, and its callers match: `DrugSearchCubit` (fields `_repo`→`drugCatalogRepo`). Moved or renamed from `lib/features/medications/presentation/manager/drug_search_cubit.dart`. Import lines updated.
- **Why:** `lib.zip` injects by named argument with descriptive field names.
- **lib.zip rule:** named injection, file layout and naming, `manager/<name>/` cubit with `part` state
- **Runtime effect:** None: declarations are unchanged apart from names or argument style.
- **Checked by:** `flutter analyze` clean; full test suite; captures of screens outside the pharmacist area match the original commit (only the four search-button screens differ). Not every widget state is captured.
- **Touched in this final audit:** no

#### `lib/features/medications/presentation/dose_labels.dart` → `lib/features/medications/presentation/views/helpers/dose_labels.dart` (similarity 100%)
- **Before:** `DoseLabels`
- **Now:** unchanged: `DoseLabels`
- **Changed:** Moved or renamed from `lib/features/medications/presentation/dose_labels.dart`.
- **Why:** Follows the files it depends on to their new places and constructor style.
- **lib.zip rule:** file layout and naming, helpers folder
- **Runtime effect:** None: declarations are unchanged apart from names or argument style.
- **Checked by:** `flutter analyze` clean; full test suite; captures of screens outside the pharmacist area match the original commit (only the four search-button screens differ). Not every widget state is captured.
- **Touched in this final audit:** no

### notifications

#### `lib/features/notifications/data/datasources/fake_notifications_data_source.dart` → `lib/features/notifications/data/datasource/local/fake_notifications_local.dart` (similarity 091%)
- **Before:** `FakeNotificationsDataSource`
- **Now:** identifiers renamed only: `FakeNotificationsLocal`
- **Changed:** Moved or renamed from `lib/features/notifications/data/datasources/fake_notifications_data_source.dart`.
- **Why:** Follows the files it depends on to their new places and constructor style.
- **lib.zip rule:** file layout and naming, `datasource/local|remote`
- **Runtime effect:** None: declarations are unchanged apart from names or argument style.
- **Checked by:** `flutter analyze` clean; full test suite; the logged API requests are identical in both screen comparisons.
- **Touched in this final audit:** no

#### `lib/features/notifications/data/repos/notification_preferences_repo_impl.dart` → `lib/features/notifications/data/repos/notification_preferences_repo/notification_preferences_repo_impl.dart` (similarity 053%)
- **Before:** `NotificationPreferencesRepoImpl`
- **Now:** constructor/argument style only: `NotificationPreferencesRepoImpl`
- **Changed:** Constructor takes named arguments, and its callers match: `NotificationPreferencesRepoImpl` (fields `_local`→`notificationPreferencesLocal`). Moved or renamed from `lib/features/notifications/data/repos/notification_preferences_repo_impl.dart`. Import lines updated.
- **Why:** `lib.zip` injects by named argument with descriptive field names.
- **lib.zip rule:** named injection, file layout and naming
- **Runtime effect:** None: declarations are unchanged apart from names or argument style.
- **Checked by:** `flutter analyze` clean; full test suite; the logged API requests are identical in both screen comparisons.
- **Touched in this final audit:** no

#### `lib/features/notifications/data/repos/notifications_repo_impl.dart` → `lib/features/notifications/data/repos/notifications_repo/notifications_repo_impl.dart` (similarity 058%)
- **Before:** `NotificationsRepoImpl`
- **Now:** constructor/argument style only: `NotificationsRepoImpl`
- **Changed:** Constructor takes named arguments, and its callers match: `NotificationsRepoImpl` (fields `_dataSource`→`fakeNotificationsLocal`). Moved or renamed from `lib/features/notifications/data/repos/notifications_repo_impl.dart`. Import lines updated.
- **Why:** `lib.zip` injects by named argument with descriptive field names.
- **lib.zip rule:** named injection, file layout and naming
- **Runtime effect:** None: declarations are unchanged apart from names or argument style.
- **Checked by:** `flutter analyze` clean; full test suite; the logged API requests are identical in both screen comparisons.
- **Touched in this final audit:** no

#### `lib/features/notifications/domain/repos/notification_preferences_repo.dart` → `lib/features/notifications/domain/repos/notification_preferences_repo/notification_preferences_repo.dart` (similarity 100%)
- **Before:** `NotificationPreferencesRepo`
- **Now:** unchanged: `NotificationPreferencesRepo`
- **Changed:** Moved or renamed from `lib/features/notifications/domain/repos/notification_preferences_repo.dart`.
- **Why:** Follows the files it depends on to their new places and constructor style.
- **lib.zip rule:** file layout and naming
- **Runtime effect:** None: declarations are unchanged apart from names or argument style.
- **Checked by:** `flutter analyze` clean; full test suite; the logged API requests are identical in both screen comparisons.
- **Touched in this final audit:** no

#### `lib/features/notifications/domain/repos/notifications_repo.dart` → `lib/features/notifications/domain/repos/notifications_repo/notifications_repo.dart` (similarity 100%)
- **Before:** `NotificationsRepo`
- **Now:** unchanged: `NotificationsRepo`
- **Changed:** Moved or renamed from `lib/features/notifications/domain/repos/notifications_repo.dart`.
- **Why:** Follows the files it depends on to their new places and constructor style.
- **lib.zip rule:** file layout and naming
- **Runtime effect:** None: declarations are unchanged apart from names or argument style.
- **Checked by:** `flutter analyze` clean; full test suite; the logged API requests are identical in both screen comparisons.
- **Touched in this final audit:** no

#### `lib/features/notifications/presentation/manager/notification_preferences_cubit.dart` → `lib/features/notifications/presentation/manager/notification_preferences/notification_preferences_cubit.dart` (similarity 059%)
- **Before:** `NotificationPreferencesCubit`
- **Now:** constructor/argument style only: `NotificationPreferencesCubit`
- **Changed:** Constructor takes named arguments, and its callers match: `NotificationPreferencesCubit` (fields `_repo`→`notificationPreferencesRepo`, `_syncReminders`→`syncRemindersUseCase`). Moved or renamed from `lib/features/notifications/presentation/manager/notification_preferences_cubit.dart`. Import lines updated.
- **Why:** `lib.zip` injects by named argument with descriptive field names.
- **lib.zip rule:** named injection, file layout and naming, `manager/<name>/` cubit with `part` state
- **Runtime effect:** None: declarations are unchanged apart from names or argument style.
- **Checked by:** `flutter analyze` clean; full test suite; captures of screens outside the pharmacist area match the original commit (only the four search-button screens differ). Not every widget state is captured.
- **Touched in this final audit:** no

### onboarding

#### `lib/features/onboarding/presentation/views/widgets/illustration_parts.dart` → `lib/features/onboarding/presentation/views/widgets/skeleton_line.dart` (similarity 061%)
- **Before:** `SkeletonLine`, `illustrationCardDecoration`
- **Now:** constructor/argument style only: `SkeletonLine`
- **Changed:** Moved or renamed from `lib/features/onboarding/presentation/views/widgets/illustration_parts.dart`. Import lines updated.
- **Why:** Follows the files it depends on to their new places and constructor style.
- **lib.zip rule:** file layout and naming
- **Runtime effect:** None: declarations are unchanged apart from names or argument style.
- **Checked by:** `flutter analyze` clean; full test suite; captures of screens outside the pharmacist area match the original commit (only the four search-button screens differ). Not every widget state is captured.
- **Touched in this final audit:** yes

### patient_profile

#### `lib/features/patient_profile/data/datasources/patient_profile_remote_data_source.dart` → `lib/features/patient_profile/data/datasource/remote/patient_profile_remote.dart` (similarity 081%)
- **Before:** `SavedProfile`, `PatientProfileRemoteDataSource`
- **Now:** unchanged: `SavedProfile`; constructor/argument style only: `PatientProfileRemote`
- **Changed:** Constructor takes named arguments, and its callers match: `PatientProfileRemote` (fields `_api`→`apiClient`). Moved or renamed from `lib/features/patient_profile/data/datasources/patient_profile_remote_data_source.dart`. Import lines updated.
- **Why:** `lib.zip` injects by named argument with descriptive field names.
- **lib.zip rule:** named injection, file layout and naming, `datasource/local|remote`
- **Runtime effect:** None: declarations are unchanged apart from names or argument style.
- **Checked by:** `flutter analyze` clean; full test suite; the logged API requests are identical in both screen comparisons.
- **Touched in this final audit:** no

#### `lib/features/patient_profile/data/datasources/pharmacist_access_remote_data_source.dart` → `lib/features/patient_profile/data/datasource/remote/pharmacist_access_remote.dart` (similarity 064%)
- **Before:** `PharmacistAccessRemoteDataSource`
- **Now:** constructor/argument style only: `PharmacistAccessRemote`
- **Changed:** Constructor takes named arguments, and its callers match: `PharmacistAccessRemote` (fields `_api`→`apiClient`). Moved or renamed from `lib/features/patient_profile/data/datasources/pharmacist_access_remote_data_source.dart`. Import lines updated.
- **Why:** `lib.zip` injects by named argument with descriptive field names.
- **lib.zip rule:** named injection, file layout and naming, `datasource/local|remote`
- **Runtime effect:** None: declarations are unchanged apart from names or argument style.
- **Checked by:** `flutter analyze` clean; full test suite; the logged API requests are identical in both screen comparisons.
- **Touched in this final audit:** no

#### `lib/features/patient_profile/data/repos/patient_profile_repo_impl.dart` → `lib/features/patient_profile/data/repos/patient_profile_repo/patient_profile_repo_impl.dart` (similarity 060%)
- **Before:** `PatientProfileRepoImpl`
- **Now:** constructor/argument style only: `PatientProfileRepoImpl`
- **Changed:** Constructor takes named arguments, and its callers match: `PatientProfileRepoImpl` (fields `_remote`→`patientProfileRemote`, `_local`→`patientProfileLocal`). Moved or renamed from `lib/features/patient_profile/data/repos/patient_profile_repo_impl.dart`. Import lines updated.
- **Why:** `lib.zip` injects by named argument with descriptive field names.
- **lib.zip rule:** named injection, file layout and naming
- **Runtime effect:** None: declarations are unchanged apart from names or argument style.
- **Checked by:** `flutter analyze` clean; full test suite; the logged API requests are identical in both screen comparisons.
- **Touched in this final audit:** no

#### `lib/features/patient_profile/data/repos/pharmacist_access_repo_impl.dart` → `lib/features/patient_profile/data/repos/pharmacist_access_repo/pharmacist_access_repo_impl.dart` (similarity 065%)
- **Before:** `PharmacistAccessRepoImpl`
- **Now:** constructor/argument style only: `PharmacistAccessRepoImpl`
- **Changed:** Constructor takes named arguments, and its callers match: `PharmacistAccessRepoImpl` (fields `_remote`→`pharmacistAccessRemote`). Moved or renamed from `lib/features/patient_profile/data/repos/pharmacist_access_repo_impl.dart`. Import lines updated.
- **Why:** `lib.zip` injects by named argument with descriptive field names.
- **lib.zip rule:** named injection, file layout and naming
- **Runtime effect:** None: declarations are unchanged apart from names or argument style.
- **Checked by:** `flutter analyze` clean; full test suite; the logged API requests are identical in both screen comparisons.
- **Touched in this final audit:** no

#### `lib/features/patient_profile/domain/repos/patient_profile_repo.dart` → `lib/features/patient_profile/domain/repos/patient_profile_repo/patient_profile_repo.dart` (similarity 100%)
- **Before:** `PatientProfileRepo`
- **Now:** unchanged: `PatientProfileRepo`
- **Changed:** Moved or renamed from `lib/features/patient_profile/domain/repos/patient_profile_repo.dart`.
- **Why:** Follows the files it depends on to their new places and constructor style.
- **lib.zip rule:** file layout and naming
- **Runtime effect:** None: declarations are unchanged apart from names or argument style.
- **Checked by:** `flutter analyze` clean; full test suite; the logged API requests are identical in both screen comparisons.
- **Touched in this final audit:** no

#### `lib/features/patient_profile/domain/repos/pharmacist_access_repo.dart` → `lib/features/patient_profile/domain/repos/pharmacist_access_repo/pharmacist_access_repo.dart` (similarity 100%)
- **Before:** `PharmacistAccessRepo`
- **Now:** unchanged: `PharmacistAccessRepo`
- **Changed:** Moved or renamed from `lib/features/patient_profile/domain/repos/pharmacist_access_repo.dart`.
- **Why:** Follows the files it depends on to their new places and constructor style.
- **lib.zip rule:** file layout and naming
- **Runtime effect:** None: declarations are unchanged apart from names or argument style.
- **Checked by:** `flutter analyze` clean; full test suite; the logged API requests are identical in both screen comparisons.
- **Touched in this final audit:** no

#### `lib/features/patient_profile/presentation/manager/profile_setup_cubit.dart` → `lib/features/patient_profile/presentation/manager/profile_setup/profile_setup_cubit.dart` (similarity 079%)
- **Before:** `ProfileSetupCubit`
- **Now:** code changed: `ProfileSetupCubit` (+13/−6 lines)
- **Changed:** Added `searchConditions` and `searchAllergens`, which forward to the repository. Constructor takes named arguments, and its callers match: `ProfileSetupCubit` (fields `_repo`→`patientProfileRepo`, `_save`→`saveProfileUseCase`). Moved or renamed from `lib/features/patient_profile/presentation/manager/profile_setup_cubit.dart`. Import lines updated.
- **Why:** The two catalogue steps used to call the service locator directly. `lib.zip` injects by named argument with descriptive field names.
- **lib.zip rule:** named injection, file layout and naming, `manager/<name>/` cubit with `part` state
- **Runtime effect:** None intended.
- **Checked by:** `flutter analyze` clean; full test suite; captures of screens outside the pharmacist area match the original commit (only the four search-button screens differ). Not every widget state is captured.
- **Touched in this final audit:** no

#### `lib/features/patient_profile/presentation/manager/profile_setup_state.dart` → `lib/features/patient_profile/presentation/manager/profile_setup/profile_setup_state.dart` (similarity 087%)
- **Before:** `ProfileStep`, `ProfileSetupStatus`, `ProfileSetupState`
- **Now:** unchanged: `ProfileStep`, `ProfileSetupStatus`, `ProfileSetupState`
- **Changed:** Moved or renamed from `lib/features/patient_profile/presentation/manager/profile_setup_state.dart`. Import lines updated.
- **Why:** Follows the files it depends on to their new places and constructor style.
- **lib.zip rule:** file layout and naming, `manager/<name>/` cubit with `part` state
- **Runtime effect:** None: declarations are unchanged apart from names or argument style.
- **Checked by:** `flutter analyze` clean; full test suite; captures of screens outside the pharmacist area match the original commit (only the four search-button screens differ). Not every widget state is captured.
- **Touched in this final audit:** no

### pharmacist

#### `lib/features/pharmacist/data/datasources/pharmacist_remote_data_source.dart` → `lib/features/pharmacist/data/datasource/remote/pharmacist_remote.dart` (similarity 078%)
- **Before:** `PharmacistRemoteDataSource`
- **Now:** code changed: `PharmacistRemote` (+26/−12 lines)
- **Changed:** Renamed from `pharmacist_remote_data_source.dart`. `fetchApprovedPatients` accepts `search` and sends the existing `search` query parameter; the pager forwards extra query values. Constructor takes named arguments, and its callers match: `PharmacistRemote` (fields `_api`→`apiClient`). Moved or renamed from `lib/features/pharmacist/data/datasources/pharmacist_remote_data_source.dart`. Import lines updated.
- **Why:** Pharmacist patient search uses the server's own filter. `lib.zip` injects by named argument with descriptive field names.
- **lib.zip rule:** named injection, file layout and naming, `datasource/local|remote`
- **Runtime effect:** New optional query parameter; unchanged when empty.
- **Checked by:** `flutter analyze` clean; full test suite; the logged API requests are identical in both screen comparisons.
- **Touched in this final audit:** no

#### `lib/features/pharmacist/presentation/pharmacist_labels.dart` → `lib/features/pharmacist/presentation/views/helpers/pharmacist_labels.dart` (similarity 097%)
- **Before:** `PharmacistChip`, `leftToRight`, `PharmacistLabels`
- **Now:** unchanged: `PharmacistChip`, `leftToRight`, `PharmacistLabels`
- **Changed:** Moved or renamed from `lib/features/pharmacist/presentation/pharmacist_labels.dart`. Import lines updated.
- **Why:** Follows the files it depends on to their new places and constructor style.
- **lib.zip rule:** file layout and naming, helpers folder
- **Runtime effect:** None: declarations are unchanged apart from names or argument style.
- **Checked by:** `flutter analyze` clean; full test suite incl. pharmacist tests; pharmacist captures identical to this audit's starting point (not compared with the original where redesigned).
- **Touched in this final audit:** no

### prescription_scanner

#### `lib/features/prescription_scanner/data/datasources/device_photo_data_source.dart` → `lib/features/prescription_scanner/data/datasource/local/device_photo_local.dart` (similarity 092%)
- **Before:** `DevicePhotoDataSource`
- **Now:** identifiers renamed only: `DevicePhotoLocal`
- **Changed:** Moved or renamed from `lib/features/prescription_scanner/data/datasources/device_photo_data_source.dart`. Import lines updated.
- **Why:** Follows the files it depends on to their new places and constructor style.
- **lib.zip rule:** file layout and naming, `datasource/local|remote`
- **Runtime effect:** None: declarations are unchanged apart from names or argument style.
- **Checked by:** `flutter analyze` clean; full test suite; the logged API requests are identical in both screen comparisons.
- **Touched in this final audit:** no

#### `lib/features/prescription_scanner/data/datasources/fake_prescription_scanner_data_source.dart` → `lib/features/prescription_scanner/data/datasource/local/fake_prescription_scanner_local.dart` (similarity 096%)
- **Before:** `UnreadableImageException`, `RecognitionUnavailableException`, `FakePrescriptionScannerDataSource`
- **Now:** unchanged: `UnreadableImageException`, `RecognitionUnavailableException`; identifiers renamed only: `FakePrescriptionScannerLocal`
- **Changed:** Moved or renamed from `lib/features/prescription_scanner/data/datasources/fake_prescription_scanner_data_source.dart`.
- **Why:** Follows the files it depends on to their new places and constructor style.
- **lib.zip rule:** file layout and naming, `datasource/local|remote`
- **Runtime effect:** None: declarations are unchanged apart from names or argument style.
- **Checked by:** `flutter analyze` clean; full test suite; the logged API requests are identical in both screen comparisons.
- **Touched in this final audit:** no

#### `lib/features/prescription_scanner/data/datasources/photo_data_source.dart` → `lib/features/prescription_scanner/data/datasource/local/photo_local.dart` (similarity 094%)
- **Before:** `PhotoException`, `PhotoDataSource`
- **Now:** unchanged: `PhotoException`; identifiers renamed only: `PhotoLocal`
- **Changed:** Moved or renamed from `lib/features/prescription_scanner/data/datasources/photo_data_source.dart`.
- **Why:** Follows the files it depends on to their new places and constructor style.
- **lib.zip rule:** file layout and naming, `datasource/local|remote`
- **Runtime effect:** None: declarations are unchanged apart from names or argument style.
- **Checked by:** `flutter analyze` clean; full test suite; the logged API requests are identical in both screen comparisons.
- **Touched in this final audit:** no

#### `lib/features/prescription_scanner/presentation/manager/scan_cubit.dart` → `lib/features/prescription_scanner/presentation/manager/scan/scan_cubit.dart` (similarity 076%)
- **Before:** `ScanPhase`, `ScanState`, `ScanCubit`
- **Now:** constructor/argument style only: `ScanCubit`
- **Changed:** Constructor takes named arguments, and its callers match: `ScanCubit` (fields `_scanner`→`prescriptionScannerRepo`). Moved or renamed from `lib/features/prescription_scanner/presentation/manager/scan_cubit.dart`.
- **Why:** `lib.zip` injects by named argument with descriptive field names.
- **lib.zip rule:** named injection, file layout and naming, `manager/<name>/` cubit with `part` state
- **Runtime effect:** None: declarations are unchanged apart from names or argument style.
- **Checked by:** `flutter analyze` clean; full test suite incl. pharmacist tests; pharmacist captures identical to this audit's starting point (not compared with the original where redesigned).
- **Touched in this final audit:** no

#### `lib/features/prescription_scanner/presentation/medication_labels.dart` → `lib/features/prescription_scanner/presentation/views/helpers/medication_labels.dart` (similarity 100%)
- **Before:** `MedicationLabels`
- **Now:** unchanged: `MedicationLabels`
- **Changed:** Moved or renamed from `lib/features/prescription_scanner/presentation/medication_labels.dart`.
- **Why:** Follows the files it depends on to their new places and constructor style.
- **lib.zip rule:** file layout and naming, helpers folder
- **Runtime effect:** None: declarations are unchanged apart from names or argument style.
- **Checked by:** `flutter analyze` clean; full test suite incl. pharmacist tests; pharmacist captures identical to this audit's starting point (not compared with the original where redesigned).
- **Touched in this final audit:** no

#### `lib/features/prescription_scanner/presentation/scanner_labels.dart` → `lib/features/prescription_scanner/presentation/views/helpers/scanner_labels.dart` (similarity 098%)
- **Before:** `ScannerLabels`
- **Now:** unchanged: `ScannerLabels`
- **Changed:** Moved or renamed from `lib/features/prescription_scanner/presentation/scanner_labels.dart`. Import lines updated.
- **Why:** Follows the files it depends on to their new places and constructor style.
- **lib.zip rule:** file layout and naming, helpers folder
- **Runtime effect:** None: declarations are unchanged apart from names or argument style.
- **Checked by:** `flutter analyze` clean; full test suite incl. pharmacist tests; pharmacist captures identical to this audit's starting point (not compared with the original where redesigned).
- **Touched in this final audit:** no

### prescriptions

#### `lib/features/prescriptions/data/datasources/prescriptions_remote_data_source.dart` → `lib/features/prescriptions/data/datasource/remote/prescriptions_remote.dart` (similarity 082%)
- **Before:** `PrescriptionsRemoteDataSource`
- **Now:** constructor/argument style only: `PrescriptionsRemote`
- **Changed:** Constructor takes named arguments, and its callers match: `PrescriptionsRemote` (fields `_api`→`apiClient`). Moved or renamed from `lib/features/prescriptions/data/datasources/prescriptions_remote_data_source.dart`. Import lines updated.
- **Why:** `lib.zip` injects by named argument with descriptive field names.
- **lib.zip rule:** named injection, file layout and naming, `datasource/local|remote`
- **Runtime effect:** None: declarations are unchanged apart from names or argument style.
- **Checked by:** `flutter analyze` clean; full test suite; the logged API requests are identical in both screen comparisons.
- **Touched in this final audit:** no

#### `lib/features/prescriptions/presentation/prescription_labels.dart` → `lib/features/prescriptions/presentation/views/helpers/prescription_labels.dart` (similarity 096%)
- **Before:** `PrescriptionLabels`
- **Now:** unchanged: `PrescriptionLabels`
- **Changed:** Moved or renamed from `lib/features/prescriptions/presentation/prescription_labels.dart`. Import lines updated.
- **Why:** Follows the files it depends on to their new places and constructor style.
- **lib.zip rule:** file layout and naming, helpers folder
- **Runtime effect:** None: declarations are unchanged apart from names or argument style.
- **Checked by:** `flutter analyze` clean; full test suite; captures of screens outside the pharmacist area match the original commit (only the four search-button screens differ). Not every widget state is captured.
- **Touched in this final audit:** no

### settings

#### `lib/features/settings/data/datasources/faq_content_ar.dart` → `lib/features/settings/data/datasource/local/faq_content_ar.dart` (similarity 100%)
- **Before:** `arabicFaqs`
- **Now:** unchanged: `arabicFaqs`
- **Changed:** Moved or renamed from `lib/features/settings/data/datasources/faq_content_ar.dart`.
- **Why:** Follows the files it depends on to their new places and constructor style.
- **lib.zip rule:** file layout and naming, `datasource/local|remote`
- **Runtime effect:** None: declarations are unchanged apart from names or argument style.
- **Checked by:** `flutter analyze` clean; full test suite; the logged API requests are identical in both screen comparisons.
- **Touched in this final audit:** no

#### `lib/features/settings/data/datasources/faq_content_en.dart` → `lib/features/settings/data/datasource/local/faq_content_en.dart` (similarity 100%)
- **Before:** `englishFaqs`
- **Now:** unchanged: `englishFaqs`
- **Changed:** Moved or renamed from `lib/features/settings/data/datasources/faq_content_en.dart`.
- **Why:** Follows the files it depends on to their new places and constructor style.
- **lib.zip rule:** file layout and naming, `datasource/local|remote`
- **Runtime effect:** None: declarations are unchanged apart from names or argument style.
- **Checked by:** `flutter analyze` clean; full test suite; the logged API requests are identical in both screen comparisons.
- **Touched in this final audit:** no

#### `lib/features/settings/data/datasources/faq_data_source.dart` → `lib/features/settings/data/datasource/local/faq_local.dart` (similarity 062%)
- **Before:** `FaqDataSource`
- **Now:** identifiers renamed only: `FaqLocal`
- **Changed:** Moved or renamed from `lib/features/settings/data/datasources/faq_data_source.dart`. Import lines updated.
- **Why:** Follows the files it depends on to their new places and constructor style.
- **lib.zip rule:** file layout and naming, `datasource/local|remote`
- **Runtime effect:** None: declarations are unchanged apart from names or argument style.
- **Checked by:** `flutter analyze` clean; full test suite; the logged API requests are identical in both screen comparisons.
- **Touched in this final audit:** no

#### `lib/features/settings/data/repos/settings_repo_impl.dart` → `lib/features/settings/data/repos/settings_repo/settings_repo_impl.dart` (similarity 061%)
- **Before:** `SettingsRepoImpl`
- **Now:** constructor/argument style only: `SettingsRepoImpl`
- **Changed:** Constructor takes named arguments, and its callers match: `SettingsRepoImpl` (fields `_local`→`settingsLocal`). Moved or renamed from `lib/features/settings/data/repos/settings_repo_impl.dart`. Import lines updated.
- **Why:** `lib.zip` injects by named argument with descriptive field names.
- **lib.zip rule:** named injection, file layout and naming
- **Runtime effect:** None: declarations are unchanged apart from names or argument style.
- **Checked by:** `flutter analyze` clean; full test suite; the logged API requests are identical in both screen comparisons.
- **Touched in this final audit:** no

#### `lib/features/settings/data/repos/support_repo_impl.dart` → `lib/features/settings/data/repos/support_repo/support_repo_impl.dart` (similarity 079%)
- **Before:** `SupportRepoImpl`
- **Now:** constructor/argument style only: `SupportRepoImpl`
- **Changed:** Constructor takes named arguments, and its callers match: `SupportRepoImpl` (fields `_faqs`→`faqLocal`). Moved or renamed from `lib/features/settings/data/repos/support_repo_impl.dart`. Import lines updated.
- **Why:** `lib.zip` injects by named argument with descriptive field names.
- **lib.zip rule:** named injection, file layout and naming
- **Runtime effect:** None: declarations are unchanged apart from names or argument style.
- **Checked by:** `flutter analyze` clean; full test suite; the logged API requests are identical in both screen comparisons.
- **Touched in this final audit:** no

#### `lib/features/settings/domain/repos/settings_repo.dart` → `lib/features/settings/domain/repos/settings_repo/settings_repo.dart` (similarity 100%)
- **Before:** `SettingsRepo`
- **Now:** unchanged: `SettingsRepo`
- **Changed:** Moved or renamed from `lib/features/settings/domain/repos/settings_repo.dart`.
- **Why:** Follows the files it depends on to their new places and constructor style.
- **lib.zip rule:** file layout and naming
- **Runtime effect:** None: declarations are unchanged apart from names or argument style.
- **Checked by:** `flutter analyze` clean; full test suite; the logged API requests are identical in both screen comparisons.
- **Touched in this final audit:** no

#### `lib/features/settings/domain/repos/support_repo.dart` → `lib/features/settings/domain/repos/support_repo/support_repo.dart` (similarity 100%)
- **Before:** `SupportRepo`
- **Now:** unchanged: `SupportRepo`
- **Changed:** Moved or renamed from `lib/features/settings/domain/repos/support_repo.dart`.
- **Why:** Follows the files it depends on to their new places and constructor style.
- **lib.zip rule:** file layout and naming
- **Runtime effect:** None: declarations are unchanged apart from names or argument style.
- **Checked by:** `flutter analyze` clean; full test suite; the logged API requests are identical in both screen comparisons.
- **Touched in this final audit:** no

#### `lib/features/settings/domain/usecases/support_use_cases.dart` → `lib/features/settings/domain/usecases/send_contact_message_use_case.dart` (similarity 055%)
- **Before:** `SendContactMessageUseCase`, `ReportIssueUseCase`
- **Now:** constructor/argument style only: `SendContactMessageUseCase`
- **Changed:** Constructor takes named arguments, and its callers match: `SendContactMessageUseCase` (fields `_repo`→`supportRepo`). Moved or renamed from `lib/features/settings/domain/usecases/support_use_cases.dart`. Import lines updated.
- **Why:** `lib.zip` injects by named argument with descriptive field names.
- **lib.zip rule:** named injection, file layout and naming
- **Runtime effect:** None: declarations are unchanged apart from names or argument style.
- **Checked by:** `flutter analyze` clean; full test suite; the logged API requests are identical in both screen comparisons.
- **Touched in this final audit:** no

#### `lib/features/settings/presentation/manager/account_settings_cubit.dart` → `lib/features/settings/presentation/manager/account_settings/account_settings_cubit.dart` (similarity 074%)
- **Before:** `AccountSettingsCubit`
- **Now:** constructor/argument style only: `AccountSettingsCubit`
- **Changed:** Constructor takes named arguments, and its callers match: `AccountSettingsCubit` (fields `_updateAccount`→`updateAccountUseCase`). Moved or renamed from `lib/features/settings/presentation/manager/account_settings_cubit.dart`. Import lines updated.
- **Why:** `lib.zip` injects by named argument with descriptive field names.
- **lib.zip rule:** named injection, file layout and naming, `manager/<name>/` cubit with `part` state
- **Runtime effect:** None: declarations are unchanged apart from names or argument style.
- **Checked by:** `flutter analyze` clean; full test suite; captures of screens outside the pharmacist area match the original commit (only the four search-button screens differ). Not every widget state is captured.
- **Touched in this final audit:** no

#### `lib/features/settings/presentation/manager/appearance_cubit.dart` → `lib/features/settings/presentation/manager/appearance/appearance_cubit.dart` (similarity 072%)
- **Before:** `AppearanceCubit`
- **Now:** constructor/argument style only: `AppearanceCubit`
- **Changed:** Constructor takes named arguments, and its callers match: `AppearanceCubit` (fields `_repo`→`settingsRepo`). Moved or renamed from `lib/features/settings/presentation/manager/appearance_cubit.dart`. Import lines updated.
- **Why:** `lib.zip` injects by named argument with descriptive field names.
- **lib.zip rule:** named injection, file layout and naming, `manager/<name>/` cubit with `part` state
- **Runtime effect:** None: declarations are unchanged apart from names or argument style.
- **Checked by:** `flutter analyze` clean; full test suite; captures of screens outside the pharmacist area match the original commit (only the four search-button screens differ). Not every widget state is captured.
- **Touched in this final audit:** no

#### `lib/features/settings/presentation/views/widgets/account_dialogs.dart` → `lib/features/settings/presentation/views/helpers/show_confirm_dialog.dart` (similarity 055%)
- **Before:** `showLogoutDialog`, `showDeleteAccountDialog`, `showConfirmDialog`
- **Now:** unchanged: `showConfirmDialog`
- **Changed:** Moved or renamed from `lib/features/settings/presentation/views/widgets/account_dialogs.dart`. Import lines updated.
- **Why:** Follows the files it depends on to their new places and constructor style.
- **lib.zip rule:** file layout and naming, helpers folder
- **Runtime effect:** None: declarations are unchanged apart from names or argument style.
- **Checked by:** `flutter analyze` clean; full test suite; captures of screens outside the pharmacist area match the original commit (only the four search-button screens differ). Not every widget state is captured.
- **Touched in this final audit:** no

#### `lib/features/settings/presentation/views/widgets/success_dialog.dart` → `lib/features/settings/presentation/views/helpers/show_success_dialog.dart` (similarity 089%)
- **Before:** `showSuccessDialog`
- **Now:** unchanged: `showSuccessDialog`
- **Changed:** Moved or renamed from `lib/features/settings/presentation/views/widgets/success_dialog.dart`. Import lines updated.
- **Why:** Follows the files it depends on to their new places and constructor style.
- **lib.zip rule:** file layout and naming, helpers folder
- **Runtime effect:** None: declarations are unchanged apart from names or argument style.
- **Checked by:** `flutter analyze` clean; full test suite; captures of screens outside the pharmacist area match the original commit (only the four search-button screens differ). Not every widget state is captured.
- **Touched in this final audit:** no

#### `lib/features/settings/presentation/support_error_messages.dart` → `lib/features/settings/presentation/views/helpers/support_error_messages.dart` (similarity 100%)
- **Before:** `SupportErrorMessage`
- **Now:** unchanged: `SupportErrorMessage`
- **Changed:** Moved or renamed from `lib/features/settings/presentation/support_error_messages.dart`.
- **Why:** Follows the files it depends on to their new places and constructor style.
- **lib.zip rule:** file layout and naming, helpers folder
- **Runtime effect:** None: declarations are unchanged apart from names or argument style.
- **Checked by:** `flutter analyze` clean; full test suite; captures of screens outside the pharmacist area match the original commit (only the four search-button screens differ). Not every widget state is captured.
- **Touched in this final audit:** no

#### `lib/features/pharmacist/presentation/views/professional_profile_tab.dart` → `lib/features/settings/presentation/views/widgets/professional_profile_view_body.dart` (similarity 086%)
- **Before:** `ProfessionalProfileTab`
- **Now:** body taken out of its view: `ProfessionalProfileViewBody`
- **Changed:** Separated into a thin view and its body. Moved or renamed from `lib/features/pharmacist/presentation/views/professional_profile_tab.dart`. Import lines updated.
- **Why:** `lib.zip` gives every screen `XView` plus `widgets/x_view_body.dart`.
- **lib.zip rule:** View/ViewBody, file layout and naming
- **Runtime effect:** None intended: structural move. Split views keep the same text strings and translation keys as the original.
- **Checked by:** `flutter analyze` clean; full test suite; captures of screens outside the pharmacist area match the original commit (only the four search-button screens differ). Not every widget state is captured.
- **Touched in this final audit:** no

### splash

#### `lib/features/splash/presentation/splash_view.dart` → `lib/features/splash/presentation/views/splash_view.dart` (similarity 067%)
- **Before:** `SplashView`
- **Now:** split into View + ViewBody: `SplashView`
- **Changed:** Separated into a thin view and its body. `super.key` moved to the front of the parameter list. Moved or renamed from `lib/features/splash/presentation/splash_view.dart`. Import lines updated.
- **Why:** `lib.zip` gives every screen `XView` plus `widgets/x_view_body.dart`. All 57 such constructors in `lib.zip` list it first.
- **lib.zip rule:** View/ViewBody, `super.key` first, file layout and naming
- **Runtime effect:** None intended: structural move. Split views keep the same text strings and translation keys as the original.
- **Checked by:** `flutter analyze` clean; full test suite; captures of screens outside the pharmacist area match the original commit (only the four search-button screens differ). Not every widget state is captured.
- **Touched in this final audit:** no

#### `lib/features/splash/presentation/splash_artwork.dart` → `lib/features/splash/presentation/views/widgets/splash_artwork.dart` (similarity 097%)
- **Before:** `SplashArtwork`, `_SplashArtworkState`
- **Now:** constructor/argument style only: `SplashArtwork`; unchanged: `_SplashArtworkState`
- **Changed:** Moved or renamed from `lib/features/splash/presentation/splash_artwork.dart`. Import lines updated.
- **Why:** Follows the files it depends on to their new places and constructor style.
- **lib.zip rule:** file layout and naming
- **Runtime effect:** None: declarations are unchanged apart from names or argument style.
- **Checked by:** `flutter analyze` clean; full test suite; captures of screens outside the pharmacist area match the original commit (only the four search-button screens differ). Not every widget state is captured.
- **Touched in this final audit:** no

#### `lib/features/splash/presentation/splash_icon.dart` → `lib/features/splash/presentation/views/widgets/splash_icon.dart` (similarity 100%)
- **Before:** `SplashIcon`
- **Now:** constructor/argument style only: `SplashIcon`
- **Changed:** Moved or renamed from `lib/features/splash/presentation/splash_icon.dart`.
- **Why:** Follows the files it depends on to their new places and constructor style.
- **lib.zip rule:** file layout and naming
- **Runtime effect:** None: declarations are unchanged apart from names or argument style.
- **Checked by:** `flutter analyze` clean; full test suite; captures of screens outside the pharmacist area match the original commit (only the four search-button screens differ). Not every widget state is captured.
- **Touched in this final audit:** no

## C. Deleted files

### admin

#### `lib/features/admin/domain/usecases/erasure_use_cases.dart` — +0/−69
- **Held:** `_refused`, `GetErasureRequestsUseCase`, `GetErasureRequestUseCase`, `EraseWalkInUseCase`
- **Moved to:** `lib/features/admin/domain/usecases/erase_walk_in_use_case.dart` ← `EraseWalkInUseCase`; `lib/features/admin/domain/usecases/get_erasure_request_use_case.dart` ← `GetErasureRequestUseCase`; `lib/features/admin/domain/usecases/get_erasure_requests_use_case.dart` ← `refusedErasure`, `GetErasureRequestsUseCase`
- **Why:** split or renamed to the `lib.zip` layout.

#### `lib/features/admin/domain/usecases/licence_review_use_cases.dart` — +0/−89
- **Held:** `_refused`, `GetApplicantsUseCase`, `GetApplicantUseCase`, `ReviewApplicantUseCase`
- **Moved to:** `lib/features/admin/domain/usecases/get_applicant_use_case.dart` ← `GetApplicantUseCase`; `lib/features/admin/domain/usecases/get_applicants_use_case.dart` ← `refusedReview`, `GetApplicantsUseCase`; `lib/features/admin/domain/usecases/review_applicant_use_case.dart` ← `ReviewApplicantUseCase`
- **Why:** split or renamed to the `lib.zip` layout.

### alternative_medications

#### `lib/features/alternative_medications/domain/usecases/alternative_use_cases.dart` — +0/−94
- **Held:** `AlternativeError`, `AlternativeFailure`, `_refused`, `AlternativeRules`, `ProposeAlternativeUseCase`, `DecideAlternativeUseCase`
- **Moved to:** `lib/features/alternative_medications/domain/entities/alternative_failure.dart` ← `AlternativeError`, `AlternativeFailure`; `lib/features/alternative_medications/domain/helpers/alternative_rules.dart` ← `AlternativeRules`; `lib/features/alternative_medications/domain/usecases/decide_alternative_use_case.dart` ← `DecideAlternativeUseCase`; `lib/features/alternative_medications/domain/usecases/propose_alternative_use_case.dart` ← `refusedAlternative`, `ProposeAlternativeUseCase`
- **Why:** split or renamed to the `lib.zip` layout.

#### `lib/features/alternative_medications/presentation/manager/alternative_cubits.dart` — +0/−43
- **Held:** `ProposeAlternativeCubit`, `DecideAlternativeCubit`
- **Moved to:** `lib/features/alternative_medications/presentation/manager/decide_alternative/decide_alternative_cubit.dart` ← `DecideAlternativeCubit`; `lib/features/alternative_medications/presentation/manager/propose_alternative/propose_alternative_cubit.dart` ← `ProposeAlternativeCubit`
- **Why:** split or renamed to the `lib.zip` layout.

### authentication

#### `lib/features/authentication/presentation/manager/auth_form_cubits.dart` — +0/−82
- **Held:** `LoginCubit`, `SignUpCubit`, `ProfessionalSignUpCubit`, `ForgotPasswordCubit`
- **Moved to:** `lib/features/authentication/presentation/manager/forgot_password/forgot_password_cubit.dart` ← `ForgotPasswordCubit`; `lib/features/authentication/presentation/manager/login/login_cubit.dart` ← `LoginCubit`; `lib/features/authentication/presentation/manager/professional_sign_up/professional_sign_up_cubit.dart` ← `ProfessionalSignUpCubit`; `lib/features/authentication/presentation/manager/sign_up/sign_up_cubit.dart` ← `SignUpCubit`
- **Why:** split or renamed to the `lib.zip` layout.

### core, app and tools

#### `lib/app/app.dart` — +0/−146
- **Held:** `RoshitaApp`, `_RoshitaAppState`, `_SessionGuard`, `_SystemBars`
- **Moved to:** `lib/core/widgets/system_bars.dart` ← `SystemBars`; `lib/features/authentication/presentation/views/widgets/session_guard.dart` ← `SessionGuard`; `lib/main.dart` ← `RoshitaApp`, `_RoshitaAppState`
- `RoshitaApp` is in `lib/main.dart`; its two private helpers are `SessionGuard` and `SystemBars`.
- **Why:** split or renamed to the `lib.zip` layout.

#### `lib/core/manager/load_cubit.dart` — +0/−54
- **Held:** `LoadState`, `LoadInProgress`, `LoadSuccess`, `LoadFailure`, `LoadCubit`
- **Moved to:** `lib/core/manager/load/load_cubit.dart` ← `LoadCubit`; `lib/core/manager/load/load_state.dart` ← `LoadState`, `LoadInProgress`, `LoadSuccess`, `LoadFailure`
- **Why:** split or renamed to the `lib.zip` layout.

### doctor

#### `lib/features/doctor/domain/usecases/care_link_use_cases.dart` — +0/−75
- **Held:** `CareLinkError`, `CareLinkFailure`, `parseProfileId`, `RequestPatientUseCase`, `RequestDoctorUseCase`, `GetCareLinksUseCase`
- **Moved to:** `lib/features/doctor/domain/entities/care_link_failure.dart` ← `CareLinkError`, `CareLinkFailure`; `lib/features/doctor/domain/usecases/get_care_links_use_case.dart` ← `GetCareLinksUseCase`; `lib/features/doctor/domain/usecases/request_doctor_use_case.dart` ← `RequestDoctorUseCase`; `lib/features/doctor/domain/usecases/request_patient_use_case.dart` ← `parseProfileId`, `RequestPatientUseCase`
- **Why:** split or renamed to the `lib.zip` layout.

#### `lib/features/doctor/presentation/manager/care_link_cubits.dart` — +0/−23
- **Held:** `CareLinkActionCubit`
- **Moved to:** `lib/features/doctor/presentation/manager/care_link_action/care_link_action_cubit.dart` ← `CareLinkActionCubit`
- **Why:** split or renamed to the `lib.zip` layout.

#### `lib/features/doctor/presentation/views/doctor_reviews_views.dart` — +0/−250
- **Held:** `_number`, `DoctorReviewsView`, `DoctorReviewView`, `_Report`
- **Moved to:** `lib/features/doctor/presentation/views/doctor_review_view.dart` ← `DoctorReviewView`; `lib/features/doctor/presentation/views/doctor_reviews_view.dart` ← `DoctorReviewsView`; `lib/features/doctor/presentation/views/helpers/review_number.dart` ← `reviewNumber`; `lib/features/doctor/presentation/views/widgets/doctor_review_content.dart` ← `DoctorReviewContent`; `lib/features/doctor/presentation/views/widgets/doctor_review_view_body.dart` ← `DoctorReviewViewBody`; `lib/features/doctor/presentation/views/widgets/doctor_reviews_view_body.dart` ← `DoctorReviewsViewBody`
- **Why:** split or renamed to the `lib.zip` layout.

#### `lib/features/doctor/presentation/views/link_patient_view.dart` — +0/−98
- **Held:** `CareLinkMessages`, `LinkRequestView`, `_LinkRequestViewState`
- **Moved to:** `lib/features/doctor/presentation/views/link_request_view.dart` ← `CareLinkMessages`, `LinkRequestView`; `lib/features/doctor/presentation/views/widgets/link_request_view_body.dart` ← `LinkRequestViewBody`, `_LinkRequestViewBodyState`
- **Why:** split or renamed to the `lib.zip` layout.

### medication_reminders

#### `lib/features/medication_reminders/domain/usecases/reminder_use_cases.dart` — +0/−176
- **Held:** `ReminderError`, `ReminderFailure`, `SyncRemindersUseCase`, `SaveReminderUseCase`, `DeleteReminderUseCase`, `GetDosesUseCase`, `AnswerAlarmUseCase`
- **Moved to:** `lib/features/medication_reminders/domain/entities/reminder_failure.dart` ← `ReminderError`, `ReminderFailure`; `lib/features/medication_reminders/domain/usecases/answer_alarm_use_case.dart` ← `AnswerAlarmUseCase`; `lib/features/medication_reminders/domain/usecases/delete_reminder_use_case.dart` ← `DeleteReminderUseCase`; `lib/features/medication_reminders/domain/usecases/get_doses_use_case.dart` ← `GetDosesUseCase`; `lib/features/medication_reminders/domain/usecases/save_reminder_use_case.dart` ← `SaveReminderUseCase`; `lib/features/medication_reminders/domain/usecases/sync_reminders_use_case.dart` ← `SyncRemindersUseCase`
- **Why:** split or renamed to the `lib.zip` layout.

#### `lib/features/medication_reminders/presentation/manager/reminder_cubits.dart` — +0/−29
- **Held:** `ReminderFormCubit`
- **Moved to:** `lib/features/medication_reminders/presentation/manager/reminder_form/reminder_form_cubit.dart` ← `ReminderFormCubit`
- **Why:** split or renamed to the `lib.zip` layout.

### notifications

#### `lib/features/notifications/data/datasources/notification_preferences_local_data_source.dart` — +0/−28
- **Held:** `NotificationPreferencesLocalDataSource`
- **Moved to:** `lib/features/notifications/data/datasource/local/notification_preferences_local.dart` ← `NotificationPreferencesLocal`
- **Why:** split or renamed to the `lib.zip` layout.

### onboarding

#### `lib/features/onboarding/data/datasources/onboarding_local_data_source.dart` — +0/−13
- **Held:** `OnboardingLocalDataSource`
- **Moved to:** `lib/features/onboarding/data/datasource/local/onboarding_local.dart` ← `OnboardingLocal`
- **Why:** split or renamed to the `lib.zip` layout.

#### `lib/features/onboarding/presentation/manager/onboarding_cubit.dart` — +0/−27
- **Held:** `OnboardingState`, `OnboardingCubit`
- **Moved to:** `lib/features/onboarding/presentation/manager/onboarding/onboarding_cubit.dart` ← `OnboardingCubit`; `lib/features/onboarding/presentation/manager/onboarding/onboarding_state.dart` ← `OnboardingState`
- **Why:** split or renamed to the `lib.zip` layout.

### patient_profile

#### `lib/features/patient_profile/data/datasources/patient_profile_local_data_source.dart` — +0/−20
- **Held:** `PatientProfileLocalDataSource`
- **Moved to:** `lib/features/patient_profile/data/datasource/local/patient_profile_local.dart` ← `PatientProfileLocal`
- **Why:** split or renamed to the `lib.zip` layout.

### pharmacist

#### `lib/features/pharmacist/domain/usecases/patient_access_use_cases.dart` — +0/−129
- **Held:** `PatientSessionMemory`, `FindPatientUseCase`, `RequestPatientAccessUseCase`
- **Moved to:** `lib/features/pharmacist/domain/helpers/patient_session_memory.dart` ← `PatientSessionMemory`; `lib/features/pharmacist/domain/usecases/find_patient_use_case.dart` ← `FindPatientUseCase`; `lib/features/pharmacist/domain/usecases/request_patient_access_use_case.dart` ← `RequestPatientAccessUseCase`
- **Why:** split or renamed to the `lib.zip` layout.

#### `lib/features/pharmacist/presentation/manager/pharmacist_cubits.dart` — +0/−60
- **Held:** `FindPatientCubit`, `ProposeReportCubit`, `RequestAccessCubit`
- **Moved to:** `lib/features/pharmacist/presentation/manager/find_patient/find_patient_cubit.dart` ← `FindPatientCubit`; `lib/features/pharmacist/presentation/manager/propose_report/propose_report_cubit.dart` ← `ProposeReportCubit`; `lib/features/pharmacist/presentation/manager/request_access/request_access_cubit.dart` ← `RequestAccessCubit`
- **Why:** split or renamed to the `lib.zip` layout.

#### `lib/features/pharmacist/presentation/manager/pharmacist_tab_cubit.dart` — +0/−17
- **Held:** `PharmacistTab`, `PharmacistTabCubit`, `PharmacistTabRequest`
- **Moved to:** `lib/features/pharmacist/presentation/manager/pharmacist_tab/pharmacist_tab_cubit.dart` ← `PharmacistTabCubit`; `lib/features/pharmacist/presentation/manager/pharmacist_tab/pharmacist_tab_state.dart` ← `PharmacistTab`, `PharmacistTabRequest`
- **Why:** split or renamed to the `lib.zip` layout.

#### `lib/features/pharmacist/presentation/views/doctor_report_views.dart` — +0/−384
- **Held:** `SendDoctorReportView`, `_ReportForm`, `_ReportFormState`, `DoctorReportSentView`, `DoctorReportDetailView`, `_Detail`
- **Moved to:** `lib/features/pharmacist/presentation/views/doctor_report_detail_view.dart` ← `DoctorReportDetailView`; `lib/features/pharmacist/presentation/views/doctor_report_sent_view.dart` ← `DoctorReportSentView`; `lib/features/pharmacist/presentation/views/send_doctor_report_view.dart` ← `SendDoctorReportView`; `lib/features/pharmacist/presentation/views/widgets/doctor_report_detail_view_body.dart` ← `DoctorReportDetailViewBody`; `lib/features/pharmacist/presentation/views/widgets/doctor_report_form.dart` ← `DoctorReportForm`, `_ReportFormState`; `lib/features/pharmacist/presentation/views/widgets/doctor_report_sent_view_body.dart` ← `DoctorReportSentViewBody`; `lib/features/pharmacist/presentation/views/widgets/report_detail_row.dart` ← `ReportDetailRow`; `lib/features/pharmacist/presentation/views/widgets/send_doctor_report_view_body.dart` ← `SendDoctorReportViewBody`
- **Why:** split or renamed to the `lib.zip` layout.

#### `lib/features/pharmacist/presentation/views/pharmacist_dashboard_tab.dart` — +0/−224
- **Held:** `PharmacistDashboardTab`, `_Activity`
- **Moved to:** `lib/features/pharmacist/presentation/views/pharmacist_dashboard_view.dart` ← `PharmacistDashboardView`; `lib/features/pharmacist/presentation/views/widgets/pharmacist_dashboard_view_body.dart` ← `PharmacistDashboardViewBody`; `lib/features/pharmacist/presentation/views/widgets/today_activity.dart` ← `TodayActivity`
- **Why:** split or renamed to the `lib.zip` layout.

#### `lib/features/pharmacist/presentation/views/pharmacist_tabs.dart` — +0/−274
- **Held:** `_ListTab`, `PharmacistPatientsTab`, `_PharmacistPatientsTabState`, `_PrescriptionFilter`, `PharmacistPrescriptionsTab`, `_PharmacistPrescriptionsTabState`, `PharmacistReportsTab`, `_PharmacistReportsTabState`
- **Moved to:** `lib/features/pharmacist/presentation/views/pharmacist_patients_view.dart` ← `PharmacistPatientsView`; `lib/features/pharmacist/presentation/views/pharmacist_prescriptions_view.dart` ← `PharmacistPrescriptionsView`; `lib/features/pharmacist/presentation/views/pharmacist_reports_view.dart` ← `PharmacistReportsView`; `lib/features/pharmacist/presentation/views/widgets/pharmacist_list_page.dart` ← `PharmacistListPage`; `lib/features/pharmacist/presentation/views/widgets/pharmacist_patients_view_body.dart` ← `PharmacistPatientsViewBody`; `lib/features/pharmacist/presentation/views/widgets/pharmacist_prescriptions_view_body.dart` ← `PharmacistPrescriptionsViewBody`, `_PharmacistPrescriptionsViewBodyState`, `_PrescriptionFilter`; `lib/features/pharmacist/presentation/views/widgets/pharmacist_reports_view_body.dart` ← `PharmacistReportsViewBody`, `_PharmacistReportsViewBodyState`
- **No longer exists:** `_PharmacistPatientsTabState` (see section H).
- **Why:** split or renamed to the `lib.zip` layout.

#### `lib/features/pharmacist/presentation/views/widgets/pharmacist_widgets.dart` — +0/−225
- **Held:** `PharmacistLoadView`, `PatientIdentity`, `PharmacistListCard`, `AccessHero`
- **Moved to:** `lib/features/pharmacist/presentation/views/widgets/access_hero.dart` ← `AccessHero`; `lib/features/pharmacist/presentation/views/widgets/patient_identity.dart` ← `PatientIdentity`; `lib/features/pharmacist/presentation/views/widgets/pharmacist_list_card.dart` ← `PharmacistListCard`; `lib/features/pharmacist/presentation/views/widgets/pharmacist_load_view.dart` ← `PharmacistLoadView`
- **Why:** split or renamed to the `lib.zip` layout.

### prescription_scanner

#### `lib/features/prescription_scanner/presentation/views/widgets/image_source_tile.dart` — +0/−48
- **Held:** `ImageSourceTile`
- **No longer exists:** `ImageSourceTile` (see section H).
- **Why:** replaced during the first round.

### prescriptions

#### `lib/features/prescriptions/domain/usecases/prescription_use_cases.dart` — +0/−208
- **Held:** `PrescriptionError`, `PrescriptionFailure`, `_refused`, `PrescriptionRules`, `PrescribeUseCase`, `RecordPrescriptionUseCase`, `OpenPrescriptionUseCase`, `CancelPrescriptionUseCase`, `DispenseUseCase`, `ClaimPrescriptionUseCase`
- **Moved to:** `lib/features/prescriptions/domain/entities/prescription_failure.dart` ← `PrescriptionError`, `PrescriptionFailure`; `lib/features/prescriptions/domain/helpers/prescription_rules.dart` ← `PrescriptionRules`; `lib/features/prescriptions/domain/usecases/cancel_prescription_use_case.dart` ← `CancelPrescriptionUseCase`; `lib/features/prescriptions/domain/usecases/claim_prescription_use_case.dart` ← `ClaimPrescriptionUseCase`; `lib/features/prescriptions/domain/usecases/dispense_use_case.dart` ← `DispenseUseCase`; `lib/features/prescriptions/domain/usecases/open_prescription_use_case.dart` ← `OpenPrescriptionUseCase`; `lib/features/prescriptions/domain/usecases/prescribe_use_case.dart` ← `refusedPrescription`, `PrescribeUseCase`; `lib/features/prescriptions/domain/usecases/record_prescription_use_case.dart` ← `RecordPrescriptionUseCase`
- **Why:** split or renamed to the `lib.zip` layout.

#### `lib/features/prescriptions/presentation/manager/prescription_cubits.dart` — +0/−58
- **Held:** `PrescriptionFormCubit`, `OpenPrescriptionCubit`, `PrescriptionActionCubit`, `ClaimPrescriptionCubit`
- **Moved to:** `lib/features/prescriptions/presentation/manager/claim_prescription/claim_prescription_cubit.dart` ← `ClaimPrescriptionCubit`; `lib/features/prescriptions/presentation/manager/open_prescription/open_prescription_cubit.dart` ← `OpenPrescriptionCubit`; `lib/features/prescriptions/presentation/manager/prescription_action/prescription_action_cubit.dart` ← `PrescriptionActionCubit`; `lib/features/prescriptions/presentation/manager/prescription_form/prescription_form_cubit.dart` ← `PrescriptionFormCubit`
- **Why:** split or renamed to the `lib.zip` layout.

### settings

#### `lib/features/settings/data/datasources/settings_local_data_source.dart` — +0/−28
- **Held:** `SettingsLocalDataSource`
- **Moved to:** `lib/features/settings/data/datasource/local/settings_local.dart` ← `SettingsLocal`
- **Why:** split or renamed to the `lib.zip` layout.

#### `lib/features/settings/presentation/manager/support_cubits.dart` — +0/−22
- **Held:** `ContactCubit`, `ReportIssueCubit`
- **Moved to:** `lib/features/settings/presentation/manager/contact/contact_cubit.dart` ← `ContactCubit`; `lib/features/settings/presentation/manager/report_issue/report_issue_cubit.dart` ← `ReportIssueCubit`
- **Why:** split or renamed to the `lib.zip` layout.

### splash

#### `lib/features/splash/presentation/splash_background.dart` — +0/−113
- **Held:** `SplashBackground`, `_LightBackground`, `_DarkBackground`
- **Moved to:** `lib/features/splash/presentation/views/widgets/dark_background.dart` ← `DarkBackground`; `lib/features/splash/presentation/views/widgets/light_background.dart` ← `LightBackground`; `lib/features/splash/presentation/views/widgets/splash_background.dart` ← `SplashBackground`
- **Why:** split or renamed to the `lib.zip` layout.


## Files this final audit itself changed

Compared with the state at the start of this audit. Most edits are constructor call sites, `super.key` order and import paths.

<details><summary>Created in this audit (4)</summary>

- `lib/features/authentication/domain/helpers/validate_account.dart`
- `lib/features/doctor/presentation/views/doctor_dashboard_view.dart`
- `lib/features/patient_profile/domain/entities/profile_failure.dart`
- `test/sample_features_test.dart`

</details>

<details><summary>Deleted in this audit (9)</summary>

- `features/admin/presentation/views/widgets/admin_home_view_body.dart`
- `features/admin/presentation/views/widgets/applicant_review_content.dart`
- `features/admin/presentation/views/widgets/erasure_request_content.dart`
- `features/alternative_medications/domain/usecases/alternative_error.dart`
- `features/doctor/domain/usecases/care_link_error.dart`
- `features/doctor/presentation/views/widgets/doctor_home_view_body.dart`
- `features/medication_reminders/domain/usecases/reminder_error.dart`
- `features/pharmacist/presentation/views/widgets/pharmacist_home_view_body.dart`
- `features/prescriptions/domain/usecases/prescription_failure.dart`

</details>

<details><summary>Renamed or moved in this audit (13)</summary>

- `lib/features/alternative_medications/domain/entities/alternative_failure.dart`
- `lib/features/alternative_medications/domain/helpers/alternative_rules.dart`
- `lib/features/authentication/domain/usecases/register_professional_use_case.dart`
- `lib/features/doctor/domain/entities/care_link_failure.dart`
- `lib/features/doctor/presentation/views/widgets/doctor_dashboard_view_body.dart`
- `lib/features/medication_reminders/domain/entities/reminder_failure.dart`
- `lib/features/onboarding/presentation/views/widgets/skeleton_line.dart`
- `lib/features/pharmacist/domain/helpers/patient_session_memory.dart`
- `lib/features/pharmacist/domain/helpers/recent_activities.dart`
- `lib/features/prescriptions/domain/entities/prescription_failure.dart`
- `lib/features/prescriptions/domain/helpers/prescription_rules.dart`
- `lib/features/search/domain/helpers/prescription_search_texts.dart`
- `lib/features/search/domain/usecases/role_search_use_case.dart`

</details>

<details><summary>Edited in this audit (394)</summary>

- `a/test/api_and_auth_test.dart`
- `a/test/clinical_test.dart`
- `a/test/helpers/fake_api.dart`
- `a/test/live_api_test.dart`
- `a/test/pharmacist_test.dart`
- `a/test/reminders_test.dart`
- `a/test/search_test.dart`
- `core/functions/edit_prescription_item.dart`
- `core/manager/load/load_cubit.dart`
- `core/utils/network/api_client.dart`
- `core/utils/network/token_store.dart`
- `core/utils/role_routes/admin_routes.dart`
- `core/utils/role_routes/clinical_routes.dart`
- `core/utils/role_routes/doctor_routes.dart`
- `core/utils/role_routes/pharmacist_routes.dart`
- `core/utils/routes.dart`
- `core/utils/service_locator.dart`
- `core/utils/storage/key_value_store.dart`
- `core/widgets/activity_pill.dart`
- `core/widgets/activity_tabs.dart`
- `core/widgets/app_card.dart`
- `core/widgets/app_dialog.dart`
- `core/widgets/app_dropdown.dart`
- `core/widgets/app_icon.dart`
- `core/widgets/app_navigation_bar.dart`
- `core/widgets/app_scaffold.dart`
- `core/widgets/app_switch.dart`
- `core/widgets/app_text_field.dart`
- `core/widgets/choice_pill.dart`
- `core/widgets/circle_back_button.dart`
- `core/widgets/circle_icon_button.dart`
- `core/widgets/code_card.dart`
- `core/widgets/content_width.dart`
- `core/widgets/dashboard_tile.dart`
- `core/widgets/dashed_border_box.dart`
- `core/widgets/date_field.dart`
- `core/widgets/detail_rows.dart`
- `core/widgets/error_banner.dart`
- `core/widgets/filter_pills.dart`
- `core/widgets/footer_scroll_view.dart`
- `core/widgets/icon_badge.dart`
- `core/widgets/illustrated_message.dart`
- `core/widgets/info_note.dart`
- `core/widgets/info_pill.dart`
- `core/widgets/initials_avatar.dart`
- `core/widgets/large_header.dart`
- `core/widgets/load_state_view.dart`
- `core/widgets/navigation_item.dart`
- `core/widgets/navy_theme.dart`
- `core/widgets/outline_pill_button.dart`
- `core/widgets/page_dots.dart`
- `core/widgets/password_field.dart`
- `core/widgets/primary_button.dart`
- `core/widgets/record_card.dart`
- `core/widgets/refresh_on_return.dart`
- `core/widgets/result_hero.dart`
- `core/widgets/roshi_avatar.dart`
- `core/widgets/screen_header.dart`
- `core/widgets/scrollable_content.dart`
- `core/widgets/search_button.dart`
- `core/widgets/search_field.dart`
- `core/widgets/secondary_button.dart`
- `core/widgets/segmented_control.dart`
- `core/widgets/settings_tile_group.dart`
- `core/widgets/status_banner.dart`
- `core/widgets/status_chip.dart`
- `core/widgets/step_indicator.dart`
- `core/widgets/system_bars.dart`
- `core/widgets/tag_input.dart`
- `core/widgets/timeline_list.dart`
- `core/widgets/user_avatar.dart`
- `features/admin/data/datasource/remote/admin_remote.dart`
- `features/admin/data/repos/erasure_repo/erasure_repo_impl.dart`
- `features/admin/data/repos/licence_review_repo/licence_review_repo_impl.dart`
- `features/admin/domain/usecases/erase_walk_in_use_case.dart`
- `features/admin/domain/usecases/get_applicant_use_case.dart`
- `features/admin/domain/usecases/get_applicants_use_case.dart`
- `features/admin/domain/usecases/get_erasure_request_use_case.dart`
- `features/admin/domain/usecases/get_erasure_requests_use_case.dart`
- `features/admin/domain/usecases/review_applicant_use_case.dart`
- `features/admin/presentation/views/admin_home_view.dart`
- `features/admin/presentation/views/applicant_review_view.dart`
- `features/admin/presentation/views/erasure_detail_view.dart`
- `features/admin/presentation/views/widgets/admin_header.dart`
- `features/admin/presentation/views/widgets/admin_record_page.dart`
- `features/admin/presentation/views/widgets/admin_theme.dart`
- `features/admin/presentation/views/widgets/applicant_review_view_body.dart`
- `features/admin/presentation/views/widgets/empty_list_note.dart`
- `features/admin/presentation/views/widgets/erasure_detail_view_body.dart`
- `features/admin/presentation/views/widgets/erasure_view_body.dart`
- `features/admin/presentation/views/widgets/licence_card_preview.dart`
- `features/admin/presentation/views/widgets/licence_check_rows.dart`
- `features/admin/presentation/views/widgets/person_card.dart`
- `features/admin/presentation/views/widgets/person_header_card.dart`
- `features/admin/presentation/views/widgets/review_stats.dart`
- `features/admin/presentation/views/widgets/verification_queue_view_body.dart`
- `features/ai_assistant/data/datasource/remote/assistant_remote.dart`
- `features/ai_assistant/data/repos/assistant_repo_impl.dart`
- `features/ai_assistant/presentation/manager/chat/chat_cubit.dart`
- `features/ai_assistant/presentation/views/chat_view.dart`
- `features/ai_assistant/presentation/views/widgets/chat_input_bar.dart`
- `features/ai_assistant/presentation/views/widgets/chat_menu_button.dart`
- `features/ai_assistant/presentation/views/widgets/chat_message_list.dart`
- `features/ai_assistant/presentation/views/widgets/chat_view_body.dart`
- `features/ai_assistant/presentation/views/widgets/message_bubble.dart`
- `features/alternative_medications/data/datasource/remote/alternatives_remote.dart`
- `features/alternative_medications/data/repos/alternatives_repo_impl.dart`
- `features/alternative_medications/domain/usecases/decide_alternative_use_case.dart`
- `features/alternative_medications/domain/usecases/get_pending_review_use_case.dart`
- `features/alternative_medications/domain/usecases/get_pending_reviews_use_case.dart`
- `features/alternative_medications/domain/usecases/propose_alternative_use_case.dart`
- `features/alternative_medications/presentation/manager/decide_alternative/decide_alternative_cubit.dart`
- `features/alternative_medications/presentation/manager/propose_alternative/propose_alternative_cubit.dart`
- `features/alternative_medications/presentation/views/helpers/alternative_labels.dart`
- `features/alternative_medications/presentation/views/item_alternatives_view.dart`
- `features/alternative_medications/presentation/views/propose_alternative_view.dart`
- `features/alternative_medications/presentation/views/widgets/item_alternatives_view_body.dart`
- `features/alternative_medications/presentation/views/widgets/propose_alternative_view_body.dart`
- `features/authentication/data/datasource/local/auth_local.dart`
- `features/authentication/data/datasource/remote/api_auth_remote.dart`
- `features/authentication/domain/usecases/delete_account_use_case.dart`
- `features/authentication/domain/usecases/login_use_case.dart`
- `features/authentication/domain/usecases/register_use_case.dart`
- `features/authentication/domain/usecases/request_password_reset_use_case.dart`
- `features/authentication/domain/usecases/resend_verification_use_case.dart`
- `features/authentication/domain/usecases/update_account_use_case.dart`
- `features/authentication/presentation/manager/forgot_password/forgot_password_cubit.dart`
- `features/authentication/presentation/manager/login/login_cubit.dart`
- `features/authentication/presentation/manager/professional_sign_up/professional_sign_up_cubit.dart`
- `features/authentication/presentation/manager/resend_timer/resend_timer_cubit.dart`
- `features/authentication/presentation/manager/session/session_cubit.dart`
- `features/authentication/presentation/manager/sign_up/sign_up_cubit.dart`
- `features/authentication/presentation/views/check_email_view.dart`
- `features/authentication/presentation/views/forgot_password_view.dart`
- `features/authentication/presentation/views/login_view.dart`
- `features/authentication/presentation/views/sign_up_view.dart`
- `features/authentication/presentation/views/widgets/auth_checkbox.dart`
- `features/authentication/presentation/views/widgets/auth_footer_link.dart`
- `features/authentication/presentation/views/widgets/auth_layout.dart`
- `features/authentication/presentation/views/widgets/auth_title.dart`
- `features/authentication/presentation/views/widgets/centered_heading.dart`
- `features/authentication/presentation/views/widgets/check_email_view_body.dart`
- `features/authentication/presentation/views/widgets/forgot_password_view_body.dart`
- `features/authentication/presentation/views/widgets/licence_fields.dart`
- `features/authentication/presentation/views/widgets/link_text.dart`
- `features/authentication/presentation/views/widgets/login_view_body.dart`
- `features/authentication/presentation/views/widgets/resend_link_row.dart`
- `features/authentication/presentation/views/widgets/role_selector.dart`
- `features/authentication/presentation/views/widgets/session_guard.dart`
- `features/authentication/presentation/views/widgets/sign_up_view_body.dart`
- `features/authentication/presentation/views/widgets/terms_agreement_row.dart`
- `features/doctor/data/datasource/remote/care_links_remote.dart`
- `features/doctor/data/repos/care_links_repo_impl.dart`
- `features/doctor/domain/usecases/get_care_links_use_case.dart`
- `features/doctor/domain/usecases/request_doctor_use_case.dart`
- `features/doctor/domain/usecases/request_patient_use_case.dart`
- `features/doctor/presentation/manager/care_link_action/care_link_action_cubit.dart`
- `features/doctor/presentation/views/doctor_home_view.dart`
- `features/doctor/presentation/views/doctor_patient_view.dart`
- `features/doctor/presentation/views/doctor_patients_view.dart`
- `features/doctor/presentation/views/link_request_view.dart`
- `features/doctor/presentation/views/widgets/care_link_tile.dart`
- `features/doctor/presentation/views/widgets/doctor_patient_view_body.dart`
- `features/doctor/presentation/views/widgets/doctor_patients_view_body.dart`
- `features/doctor/presentation/views/widgets/doctor_review_content.dart`
- `features/doctor/presentation/views/widgets/doctor_review_view_body.dart`
- `features/doctor/presentation/views/widgets/link_request_view_body.dart`
- `features/drug_safety/data/datasource/remote/safety_analysis_remote.dart`
- `features/drug_safety/data/repos/safety_analysis_repo_impl.dart`
- `features/drug_safety/presentation/views/safety_analysis_view.dart`
- `features/drug_safety/presentation/views/widgets/safety_analysis_view_body.dart`
- `features/home/domain/usecases/get_dashboard_use_case.dart`
- `features/home/presentation/views/widgets/active_prescriptions_card.dart`
- `features/home/presentation/views/widgets/card_action.dart`
- `features/home/presentation/views/widgets/home_header.dart`
- `features/home/presentation/views/widgets/home_header_button.dart`
- `features/home/presentation/views/widgets/home_navigation_bar.dart`
- `features/home/presentation/views/widgets/last_taken_card.dart`
- `features/home/presentation/views/widgets/medicine_corner.dart`
- `features/home/presentation/views/widgets/patient_id_card.dart`
- `features/home/presentation/views/widgets/todays_medications_card.dart`
- `features/medication_reminders/data/datasource/local/local_notifications_scheduler.dart`
- `features/medication_reminders/data/datasource/local/reminders_local.dart`
- `features/medication_reminders/data/repos/reminders_repo/reminders_repo_impl.dart`
- `features/medication_reminders/domain/usecases/answer_alarm_use_case.dart`
- `features/medication_reminders/domain/usecases/delete_reminder_use_case.dart`
- `features/medication_reminders/domain/usecases/get_doses_use_case.dart`
- `features/medication_reminders/domain/usecases/get_reminder_use_case.dart`
- `features/medication_reminders/domain/usecases/save_reminder_use_case.dart`
- `features/medication_reminders/domain/usecases/sync_reminders_use_case.dart`
- `features/medication_reminders/presentation/manager/reminder_form/reminder_form_cubit.dart`
- `features/medication_reminders/presentation/views/alarm_view.dart`
- `features/medication_reminders/presentation/views/helpers/reminder_labels.dart`
- `features/medication_reminders/presentation/views/reminder_form_view.dart`
- `features/medication_reminders/presentation/views/reminders_view.dart`
- `features/medication_reminders/presentation/views/widgets/alarm_view_body.dart`
- `features/medication_reminders/presentation/views/widgets/reminder_form_view_body.dart`
- `features/medication_reminders/presentation/views/widgets/reminder_row.dart`
- `features/medication_reminders/presentation/views/widgets/reminders_view_body.dart`
- `features/medications/data/datasource/remote/drugs_remote.dart`
- `features/medications/data/repos/drug_catalog_repo/drug_catalog_repo_impl.dart`
- `features/medications/data/repos/medications_repo/medications_repo_impl.dart`
- `features/medications/domain/usecases/compare_drugs_use_case.dart`
- `features/medications/presentation/manager/drug_search/drug_search_cubit.dart`
- `features/medications/presentation/views/drug_info_view.dart`
- `features/medications/presentation/views/medication_details_view.dart`
- `features/medications/presentation/views/widgets/drug_info_content.dart`
- `features/medications/presentation/views/widgets/drug_info_view_body.dart`
- `features/medications/presentation/views/widgets/drug_search_list.dart`
- `features/medications/presentation/views/widgets/drug_summary_tile.dart`
- `features/medications/presentation/views/widgets/medication_card.dart`
- `features/medications/presentation/views/widgets/medication_details_view_body.dart`
- `features/medications/presentation/views/widgets/medication_fact_row.dart`
- `features/notifications/data/datasource/local/notification_preferences_local.dart`
- `features/notifications/data/repos/notification_preferences_repo/notification_preferences_repo_impl.dart`
- `features/notifications/data/repos/notifications_repo/notifications_repo_impl.dart`
- `features/notifications/presentation/manager/notification_preferences/notification_preferences_cubit.dart`
- `features/notifications/presentation/views/widgets/notification_card.dart`
- `features/notifications/presentation/views/widgets/notification_filter_bar.dart`
- `features/onboarding/data/datasource/local/onboarding_local.dart`
- `features/onboarding/data/repos/onboarding_repo_impl.dart`
- `features/onboarding/presentation/manager/onboarding/onboarding_cubit.dart`
- `features/onboarding/presentation/views/onboarding_view.dart`
- `features/onboarding/presentation/views/widgets/illustration_header.dart`
- `features/onboarding/presentation/views/widgets/illustration_record_card.dart`
- `features/onboarding/presentation/views/widgets/onboarding_intro_page.dart`
- `features/onboarding/presentation/views/widgets/onboarding_view_body.dart`
- `features/onboarding/presentation/views/widgets/organized_illustration.dart`
- `features/patient_profile/data/datasource/local/patient_profile_local.dart`
- `features/patient_profile/data/datasource/remote/patient_profile_remote.dart`
- `features/patient_profile/data/datasource/remote/pharmacist_access_remote.dart`
- `features/patient_profile/data/repos/patient_profile_repo/patient_profile_repo_impl.dart`
- `features/patient_profile/data/repos/pharmacist_access_repo/pharmacist_access_repo_impl.dart`
- `features/patient_profile/domain/usecases/save_profile_use_case.dart`
- `features/patient_profile/presentation/manager/profile_setup/profile_setup_cubit.dart`
- `features/patient_profile/presentation/views/patient_id_view.dart`
- `features/patient_profile/presentation/views/pharmacist_access_view.dart`
- `features/patient_profile/presentation/views/profile_setup_view.dart`
- `features/patient_profile/presentation/views/widgets/about_you_step.dart`
- `features/patient_profile/presentation/views/widgets/allergies_step.dart`
- `features/patient_profile/presentation/views/widgets/catalog_picker.dart`
- `features/patient_profile/presentation/views/widgets/conditions_step.dart`
- `features/patient_profile/presentation/views/widgets/medical_profile_cards.dart`
- `features/patient_profile/presentation/views/widgets/patient_id_view_body.dart`
- `features/patient_profile/presentation/views/widgets/pharmacist_access_view_body.dart`
- `features/patient_profile/presentation/views/widgets/profile_setup_view_body.dart`
- `features/patient_profile/presentation/views/widgets/profile_step_header.dart`
- `features/pharmacist/data/datasource/remote/pharmacist_remote.dart`
- `features/pharmacist/data/repos/pharmacist_repo_impl.dart`
- `features/pharmacist/domain/usecases/find_patient_use_case.dart`
- `features/pharmacist/domain/usecases/get_referral_use_case.dart`
- `features/pharmacist/domain/usecases/request_patient_access_use_case.dart`
- `features/pharmacist/presentation/manager/drug_alternatives/drug_alternatives_cubit.dart`
- `features/pharmacist/presentation/manager/find_patient/find_patient_cubit.dart`
- `features/pharmacist/presentation/manager/propose_report/propose_report_cubit.dart`
- `features/pharmacist/presentation/manager/request_access/request_access_cubit.dart`
- `features/pharmacist/presentation/views/access_requests_view.dart`
- `features/pharmacist/presentation/views/alternative_compare_view.dart`
- `features/pharmacist/presentation/views/alternative_search_view.dart`
- `features/pharmacist/presentation/views/dispense_view.dart`
- `features/pharmacist/presentation/views/dispensed_view.dart`
- `features/pharmacist/presentation/views/doctor_report_sent_view.dart`
- `features/pharmacist/presentation/views/helpers/parse_access_code.dart`
- `features/pharmacist/presentation/views/lookup_patient_view.dart`
- `features/pharmacist/presentation/views/patient_access_view.dart`
- `features/pharmacist/presentation/views/patient_profile_view.dart`
- `features/pharmacist/presentation/views/pharmacist_alert_view.dart`
- `features/pharmacist/presentation/views/pharmacist_dashboard_view.dart`
- `features/pharmacist/presentation/views/pharmacist_home_view.dart`
- `features/pharmacist/presentation/views/pharmacist_patients_view.dart`
- `features/pharmacist/presentation/views/pharmacist_prescriptions_view.dart`
- `features/pharmacist/presentation/views/pharmacist_safety_view.dart`
- `features/pharmacist/presentation/views/scan_access_code_view.dart`
- `features/pharmacist/presentation/views/send_doctor_report_view.dart`
- `features/pharmacist/presentation/views/widgets/access_hero.dart`
- `features/pharmacist/presentation/views/widgets/access_requests_view_body.dart`
- `features/pharmacist/presentation/views/widgets/alternative_compare_view_body.dart`
- `features/pharmacist/presentation/views/widgets/alternative_search_view_body.dart`
- `features/pharmacist/presentation/views/widgets/dispense_view_body.dart`
- `features/pharmacist/presentation/views/widgets/dispensed_view_body.dart`
- `features/pharmacist/presentation/views/widgets/doctor_report_detail_view_body.dart`
- `features/pharmacist/presentation/views/widgets/doctor_report_form.dart`
- `features/pharmacist/presentation/views/widgets/doctor_report_sent_view_body.dart`
- `features/pharmacist/presentation/views/widgets/find_patient_result.dart`
- `features/pharmacist/presentation/views/widgets/flow_header.dart`
- `features/pharmacist/presentation/views/widgets/found_patient_card.dart`
- `features/pharmacist/presentation/views/widgets/lookup_patient_view_body.dart`
- `features/pharmacist/presentation/views/widgets/patient_access_content.dart`
- `features/pharmacist/presentation/views/widgets/patient_access_view_body.dart`
- `features/pharmacist/presentation/views/widgets/patient_history_section.dart`
- `features/pharmacist/presentation/views/widgets/patient_identity.dart`
- `features/pharmacist/presentation/views/widgets/patient_medications_section.dart`
- `features/pharmacist/presentation/views/widgets/patient_overview_section.dart`
- `features/pharmacist/presentation/views/widgets/patient_profile_header.dart`
- `features/pharmacist/presentation/views/widgets/patient_profile_view_body.dart`
- `features/pharmacist/presentation/views/widgets/patient_row.dart`
- `features/pharmacist/presentation/views/widgets/pharmacist_alert_view_body.dart`
- `features/pharmacist/presentation/views/widgets/pharmacist_dashboard_view_body.dart`
- `features/pharmacist/presentation/views/widgets/pharmacist_home_header.dart`
- `features/pharmacist/presentation/views/widgets/pharmacist_list_card.dart`
- `features/pharmacist/presentation/views/widgets/pharmacist_list_page.dart`
- `features/pharmacist/presentation/views/widgets/pharmacist_load_view.dart`
- `features/pharmacist/presentation/views/widgets/pharmacist_navigation_bar.dart`
- `features/pharmacist/presentation/views/widgets/pharmacist_patients_view_body.dart`
- `features/pharmacist/presentation/views/widgets/pharmacist_prescription_card.dart`
- `features/pharmacist/presentation/views/widgets/pharmacist_prescriptions_view_body.dart`
- `features/pharmacist/presentation/views/widgets/pharmacist_safety_report.dart`
- `features/pharmacist/presentation/views/widgets/pharmacist_safety_view_body.dart`
- `features/pharmacist/presentation/views/widgets/profile_chip_group.dart`
- `features/pharmacist/presentation/views/widgets/qr_camera_message.dart`
- `features/pharmacist/presentation/views/widgets/quick_action_card.dart`
- `features/pharmacist/presentation/views/widgets/quick_actions_row.dart`
- `features/pharmacist/presentation/views/widgets/recent_activity_section.dart`
- `features/pharmacist/presentation/views/widgets/recent_lookup_chips.dart`
- `features/pharmacist/presentation/views/widgets/report_detail_row.dart`
- `features/pharmacist/presentation/views/widgets/scan_access_code_view_body.dart`
- `features/pharmacist/presentation/views/widgets/section_header.dart`
- `features/pharmacist/presentation/views/widgets/send_doctor_report_view_body.dart`
- `features/pharmacist/presentation/views/widgets/today_activity.dart`
- `features/pharmacist/presentation/views/widgets/today_activity_card.dart`
- `features/pharmacist/presentation/views/widgets/underline_tabs.dart`
- `features/prescription_scanner/data/repos/prescription_scanner_repo_impl.dart`
- `features/prescription_scanner/presentation/manager/scan/scan_cubit.dart`
- `features/prescription_scanner/presentation/views/widgets/extraction_progress.dart`
- `features/prescription_scanner/presentation/views/widgets/practice_pictures.dart`
- `features/prescription_scanner/presentation/views/widgets/scan_capture_step.dart`
- `features/prescription_scanner/presentation/views/widgets/scan_extracting_step.dart`
- `features/prescription_scanner/presentation/views/widgets/scan_prescription_view_body.dart`
- `features/prescriptions/data/datasource/remote/prescriptions_remote.dart`
- `features/prescriptions/data/repos/prescriptions_repo_impl.dart`
- `features/prescriptions/domain/usecases/cancel_prescription_use_case.dart`
- `features/prescriptions/domain/usecases/claim_prescription_use_case.dart`
- `features/prescriptions/domain/usecases/dispense_use_case.dart`
- `features/prescriptions/domain/usecases/get_prescription_details_use_case.dart`
- `features/prescriptions/domain/usecases/open_prescription_use_case.dart`
- `features/prescriptions/domain/usecases/prescribe_use_case.dart`
- `features/prescriptions/domain/usecases/record_prescription_use_case.dart`
- `features/prescriptions/presentation/manager/claim_prescription/claim_prescription_cubit.dart`
- `features/prescriptions/presentation/manager/open_prescription/open_prescription_cubit.dart`
- `features/prescriptions/presentation/manager/prescription_action/prescription_action_cubit.dart`
- `features/prescriptions/presentation/manager/prescription_form/prescription_form_cubit.dart`
- `features/prescriptions/presentation/views/clinical_prescription_view.dart`
- `features/prescriptions/presentation/views/helpers/prescription_labels.dart`
- `features/prescriptions/presentation/views/helpers/show_photo_viewer.dart`
- `features/prescriptions/presentation/views/prescription_details_view.dart`
- `features/prescriptions/presentation/views/prescription_form_view.dart`
- `features/prescriptions/presentation/views/prescription_item_form_view.dart`
- `features/prescriptions/presentation/views/recorded_prescriptions_view.dart`
- `features/prescriptions/presentation/views/widgets/clinical_prescription_view_body.dart`
- `features/prescriptions/presentation/views/widgets/photo_viewer.dart`
- `features/prescriptions/presentation/views/widgets/prescription_card.dart`
- `features/prescriptions/presentation/views/widgets/prescription_details_view_body.dart`
- `features/prescriptions/presentation/views/widgets/prescription_form_view_body.dart`
- `features/prescriptions/presentation/views/widgets/prescription_item_form_view_body.dart`
- `features/prescriptions/presentation/views/widgets/prescription_items_editor.dart`
- `features/prescriptions/presentation/views/widgets/prescription_list.dart`
- `features/prescriptions/presentation/views/widgets/prescription_medication_tile.dart`
- `features/prescriptions/presentation/views/widgets/prescription_preview.dart`
- `features/prescriptions/presentation/views/widgets/prescription_summary_card.dart`
- `features/prescriptions/presentation/views/widgets/prescription_tile.dart`
- `features/prescriptions/presentation/views/widgets/recorded_prescriptions_view_body.dart`
- `features/search/domain/usecases/doctor_search_use_case.dart`
- `features/search/domain/usecases/patient_search_use_case.dart`
- `features/search/domain/usecases/pharmacist_search_use_case.dart`
- `features/search/presentation/manager/search/search_cubit.dart`
- `features/search/presentation/views/widgets/search_page_layout.dart`
- `features/search/presentation/views/widgets/search_result_tile.dart`
- `features/search/presentation/views/widgets/search_results_list.dart`
- `features/settings/data/datasource/local/settings_local.dart`
- `features/settings/data/repos/settings_repo/settings_repo_impl.dart`
- `features/settings/data/repos/support_repo/support_repo_impl.dart`
- `features/settings/domain/usecases/report_issue_use_case.dart`
- `features/settings/domain/usecases/send_contact_message_use_case.dart`
- `features/settings/presentation/manager/account_settings/account_settings_cubit.dart`
- `features/settings/presentation/manager/appearance/appearance_cubit.dart`
- `features/settings/presentation/manager/contact/contact_cubit.dart`
- `features/settings/presentation/manager/report_issue/report_issue_cubit.dart`
- `features/settings/presentation/views/professional_profile_view.dart`
- `features/settings/presentation/views/widgets/delete_account_tile.dart`
- `features/settings/presentation/views/widgets/editable_field.dart`
- `features/settings/presentation/views/widgets/faq_category_card.dart`
- `features/settings/presentation/views/widgets/faq_question_tile.dart`
- `features/settings/presentation/views/widgets/issue_category_picker.dart`
- `features/settings/presentation/views/widgets/language_option.dart`
- `features/settings/presentation/views/widgets/option_tile.dart`
- `features/settings/presentation/views/widgets/photo_editor.dart`
- `features/settings/presentation/views/widgets/professional_profile_view_body.dart`
- `features/settings/presentation/views/widgets/theme_option.dart`
- `features/splash/presentation/views/splash_view.dart`
- `features/splash/presentation/views/widgets/splash_artwork.dart`
- `features/splash/presentation/views/widgets/splash_background.dart`
- `features/splash/presentation/views/widgets/splash_icon.dart`
- `features/splash/presentation/views/widgets/splash_view_body.dart`
- `main.dart`

</details>

