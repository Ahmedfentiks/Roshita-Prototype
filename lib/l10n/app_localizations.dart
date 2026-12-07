import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_ar.dart';
import 'app_localizations_en.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('ar'),
    Locale('en'),
  ];

  /// No description provided for @appName.
  ///
  /// In en, this message translates to:
  /// **'Roshita'**
  String get appName;

  /// No description provided for @splashTagline.
  ///
  /// In en, this message translates to:
  /// **'Your Smart Health Companion'**
  String get splashTagline;

  /// No description provided for @comingSoon.
  ///
  /// In en, this message translates to:
  /// **'This feature is coming soon.'**
  String get comingSoon;

  /// No description provided for @somethingWentWrong.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong. Please try again.'**
  String get somethingWentWrong;

  /// No description provided for @retry.
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get retry;

  /// No description provided for @skip.
  ///
  /// In en, this message translates to:
  /// **'Skip'**
  String get skip;

  /// No description provided for @next.
  ///
  /// In en, this message translates to:
  /// **'Next'**
  String get next;

  /// No description provided for @back.
  ///
  /// In en, this message translates to:
  /// **'Back'**
  String get back;

  /// No description provided for @onboardingOrganizedTitle.
  ///
  /// In en, this message translates to:
  /// **'Your Healthcare, Organized'**
  String get onboardingOrganizedTitle;

  /// No description provided for @onboardingOrganizedBody.
  ///
  /// In en, this message translates to:
  /// **'Easily manage and track all your prescriptions, clinical records, and medical schedules in one place'**
  String get onboardingOrganizedBody;

  /// No description provided for @onboardingPrescriptionsTitle.
  ///
  /// In en, this message translates to:
  /// **'Understand Your Prescriptions'**
  String get onboardingPrescriptionsTitle;

  /// No description provided for @onboardingPrescriptionsBody.
  ///
  /// In en, this message translates to:
  /// **'No more confusing handwriting. Get clear dosage schedules, refill reminders, and verified pharmacy guidance.'**
  String get onboardingPrescriptionsBody;

  /// No description provided for @illustrationVerified.
  ///
  /// In en, this message translates to:
  /// **'Verified'**
  String get illustrationVerified;

  /// No description provided for @illustrationDrugName.
  ///
  /// In en, this message translates to:
  /// **'Amoxicillin'**
  String get illustrationDrugName;

  /// No description provided for @illustrationDrugStrength.
  ///
  /// In en, this message translates to:
  /// **'500 mg'**
  String get illustrationDrugStrength;

  /// No description provided for @illustrationDosage.
  ///
  /// In en, this message translates to:
  /// **'1 capsule  •  Twice daily (12h)'**
  String get illustrationDosage;

  /// No description provided for @illustrationTakeWithFood.
  ///
  /// In en, this message translates to:
  /// **'Take with food'**
  String get illustrationTakeWithFood;

  /// No description provided for @illustrationFullGlass.
  ///
  /// In en, this message translates to:
  /// **'Full glass water'**
  String get illustrationFullGlass;

  /// No description provided for @selectYourRole.
  ///
  /// In en, this message translates to:
  /// **'Select Your Role'**
  String get selectYourRole;

  /// No description provided for @rolePatient.
  ///
  /// In en, this message translates to:
  /// **'Patient'**
  String get rolePatient;

  /// No description provided for @rolePharmacist.
  ///
  /// In en, this message translates to:
  /// **'Pharmacist'**
  String get rolePharmacist;

  /// No description provided for @signUp.
  ///
  /// In en, this message translates to:
  /// **'Sign Up'**
  String get signUp;

  /// No description provided for @logIn.
  ///
  /// In en, this message translates to:
  /// **'Log In'**
  String get logIn;

  /// No description provided for @welcomeBack.
  ///
  /// In en, this message translates to:
  /// **'Welcome Back'**
  String get welcomeBack;

  /// No description provided for @emailAddress.
  ///
  /// In en, this message translates to:
  /// **'Email Address'**
  String get emailAddress;

  /// No description provided for @emailHint.
  ///
  /// In en, this message translates to:
  /// **'name@example.com'**
  String get emailHint;

  /// No description provided for @password.
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get password;

  /// No description provided for @passwordHint.
  ///
  /// In en, this message translates to:
  /// **'Enter your password'**
  String get passwordHint;

  /// No description provided for @rememberMe.
  ///
  /// In en, this message translates to:
  /// **'Remember me'**
  String get rememberMe;

  /// No description provided for @forgotPasswordLink.
  ///
  /// In en, this message translates to:
  /// **'forgot password?'**
  String get forgotPasswordLink;

  /// No description provided for @noAccountQuestion.
  ///
  /// In en, this message translates to:
  /// **'Don\'t have an account?'**
  String get noAccountQuestion;

  /// No description provided for @haveAccountQuestion.
  ///
  /// In en, this message translates to:
  /// **'Already have an account?'**
  String get haveAccountQuestion;

  /// No description provided for @logInLink.
  ///
  /// In en, this message translates to:
  /// **'Log In'**
  String get logInLink;

  /// No description provided for @joinRoshita.
  ///
  /// In en, this message translates to:
  /// **'Join Roshita'**
  String get joinRoshita;

  /// No description provided for @fullName.
  ///
  /// In en, this message translates to:
  /// **'Full Name'**
  String get fullName;

  /// No description provided for @fullNameHint.
  ///
  /// In en, this message translates to:
  /// **'Enter your full name'**
  String get fullNameHint;

  /// No description provided for @createPassword.
  ///
  /// In en, this message translates to:
  /// **'Create Password'**
  String get createPassword;

  /// No description provided for @agreePrefix.
  ///
  /// In en, this message translates to:
  /// **'I agree to Roshita\'s '**
  String get agreePrefix;

  /// No description provided for @termsOfServices.
  ///
  /// In en, this message translates to:
  /// **'Terms of Services'**
  String get termsOfServices;

  /// No description provided for @agreeAnd.
  ///
  /// In en, this message translates to:
  /// **' and '**
  String get agreeAnd;

  /// No description provided for @privacyPolicy.
  ///
  /// In en, this message translates to:
  /// **'Privacy Policy'**
  String get privacyPolicy;

  /// No description provided for @createAccount.
  ///
  /// In en, this message translates to:
  /// **'Create Account'**
  String get createAccount;

  /// No description provided for @showPassword.
  ///
  /// In en, this message translates to:
  /// **'Show password'**
  String get showPassword;

  /// No description provided for @hidePassword.
  ///
  /// In en, this message translates to:
  /// **'Hide password'**
  String get hidePassword;

  /// No description provided for @errorIncorrectPassword.
  ///
  /// In en, this message translates to:
  /// **'Incorrect password. Please try again.'**
  String get errorIncorrectPassword;

  /// No description provided for @errorAccountNotFound.
  ///
  /// In en, this message translates to:
  /// **'No account found with this email. Sign up to create a new account.'**
  String get errorAccountNotFound;

  /// No description provided for @errorEmailRegistered.
  ///
  /// In en, this message translates to:
  /// **'This email is already registered. Please log in instead.'**
  String get errorEmailRegistered;

  /// No description provided for @errorInvalidEmail.
  ///
  /// In en, this message translates to:
  /// **'Please enter a valid email address.'**
  String get errorInvalidEmail;

  /// No description provided for @errorWeakPassword.
  ///
  /// In en, this message translates to:
  /// **'Password must be at least 8 characters with an uppercase letter, a lowercase letter, a number and a symbol.'**
  String get errorWeakPassword;

  /// No description provided for @errorEmptyName.
  ///
  /// In en, this message translates to:
  /// **'Please enter your full name.'**
  String get errorEmptyName;

  /// No description provided for @errorEmptyPassword.
  ///
  /// In en, this message translates to:
  /// **'Please enter your password.'**
  String get errorEmptyPassword;

  /// No description provided for @errorTermsNotAccepted.
  ///
  /// In en, this message translates to:
  /// **'Please accept the Terms of Services and Privacy Policy.'**
  String get errorTermsNotAccepted;

  /// No description provided for @errorPasswordMismatch.
  ///
  /// In en, this message translates to:
  /// **'Passwords do not match.'**
  String get errorPasswordMismatch;

  /// No description provided for @errorInvalidCode.
  ///
  /// In en, this message translates to:
  /// **'The code is not valid. Please check it and try again.'**
  String get errorInvalidCode;

  /// No description provided for @accountRecovery.
  ///
  /// In en, this message translates to:
  /// **'Account Recovery'**
  String get accountRecovery;

  /// No description provided for @forgotPasswordTitle.
  ///
  /// In en, this message translates to:
  /// **'Forgot Password?'**
  String get forgotPasswordTitle;

  /// No description provided for @forgotPasswordBody.
  ///
  /// In en, this message translates to:
  /// **'Enter your verified email and we will send you a link to choose a new password.'**
  String get forgotPasswordBody;

  /// No description provided for @registeredEmailAddress.
  ///
  /// In en, this message translates to:
  /// **'Registered Email Address'**
  String get registeredEmailAddress;

  /// No description provided for @sendVerificationCode.
  ///
  /// In en, this message translates to:
  /// **'Send Verification Code'**
  String get sendVerificationCode;

  /// No description provided for @checkYourEmail.
  ///
  /// In en, this message translates to:
  /// **'Check Your Email'**
  String get checkYourEmail;

  /// No description provided for @enterCodeSent.
  ///
  /// In en, this message translates to:
  /// **'Enter the code sent to your Email'**
  String get enterCodeSent;

  /// No description provided for @didntReceiveCode.
  ///
  /// In en, this message translates to:
  /// **'Didn\'t receive code?'**
  String get didntReceiveCode;

  /// No description provided for @resendCode.
  ///
  /// In en, this message translates to:
  /// **'Resend code'**
  String get resendCode;

  /// No description provided for @resendIn.
  ///
  /// In en, this message translates to:
  /// **'Resend in {time}'**
  String resendIn(String time);

  /// No description provided for @codeResent.
  ///
  /// In en, this message translates to:
  /// **'A new code was sent.'**
  String get codeResent;

  /// No description provided for @verificationCode.
  ///
  /// In en, this message translates to:
  /// **'Verification code'**
  String get verificationCode;

  /// No description provided for @createNewPassword.
  ///
  /// In en, this message translates to:
  /// **'Create New Password'**
  String get createNewPassword;

  /// No description provided for @enterNewPassword.
  ///
  /// In en, this message translates to:
  /// **'Enter your new password'**
  String get enterNewPassword;

  /// No description provided for @newPassword.
  ///
  /// In en, this message translates to:
  /// **'New Password'**
  String get newPassword;

  /// No description provided for @confirmNewPassword.
  ///
  /// In en, this message translates to:
  /// **'Confirm New Password'**
  String get confirmNewPassword;

  /// No description provided for @resetPassword.
  ///
  /// In en, this message translates to:
  /// **'Reset Password'**
  String get resetPassword;

  /// No description provided for @passwordResetDone.
  ///
  /// In en, this message translates to:
  /// **'Your password was reset. Log in with the new password.'**
  String get passwordResetDone;

  /// No description provided for @stepOf.
  ///
  /// In en, this message translates to:
  /// **'Step {step} of {total}'**
  String stepOf(int step, int total);

  /// No description provided for @aboutYouTitle.
  ///
  /// In en, this message translates to:
  /// **'Tell us about you'**
  String get aboutYouTitle;

  /// No description provided for @aboutYouBody.
  ///
  /// In en, this message translates to:
  /// **'Help us personalise your Experience'**
  String get aboutYouBody;

  /// No description provided for @age.
  ///
  /// In en, this message translates to:
  /// **'Age'**
  String get age;

  /// No description provided for @increaseAge.
  ///
  /// In en, this message translates to:
  /// **'Increase age'**
  String get increaseAge;

  /// No description provided for @decreaseAge.
  ///
  /// In en, this message translates to:
  /// **'Decrease age'**
  String get decreaseAge;

  /// No description provided for @gender.
  ///
  /// In en, this message translates to:
  /// **'Gender'**
  String get gender;

  /// No description provided for @male.
  ///
  /// In en, this message translates to:
  /// **'Male'**
  String get male;

  /// No description provided for @female.
  ///
  /// In en, this message translates to:
  /// **'Female'**
  String get female;

  /// No description provided for @arePregnant.
  ///
  /// In en, this message translates to:
  /// **'Are You Pregnant?'**
  String get arePregnant;

  /// No description provided for @yes.
  ///
  /// In en, this message translates to:
  /// **'Yes'**
  String get yes;

  /// No description provided for @no.
  ///
  /// In en, this message translates to:
  /// **'No'**
  String get no;

  /// No description provided for @medicalConditionsTitle.
  ///
  /// In en, this message translates to:
  /// **'Your Medical Conditions'**
  String get medicalConditionsTitle;

  /// No description provided for @medicalConditionsBody.
  ///
  /// In en, this message translates to:
  /// **'Select any conditions you have'**
  String get medicalConditionsBody;

  /// No description provided for @conditionDiabetes.
  ///
  /// In en, this message translates to:
  /// **'Diabetes'**
  String get conditionDiabetes;

  /// No description provided for @conditionHypertension.
  ///
  /// In en, this message translates to:
  /// **'Hypertension'**
  String get conditionHypertension;

  /// No description provided for @conditionAsthma.
  ///
  /// In en, this message translates to:
  /// **'Asthma'**
  String get conditionAsthma;

  /// No description provided for @conditionKidneyDisease.
  ///
  /// In en, this message translates to:
  /// **'Kidney Disease'**
  String get conditionKidneyDisease;

  /// No description provided for @conditionHeartDisease.
  ///
  /// In en, this message translates to:
  /// **'Heart Disease'**
  String get conditionHeartDisease;

  /// No description provided for @conditionThyroid.
  ///
  /// In en, this message translates to:
  /// **'Thyroid'**
  String get conditionThyroid;

  /// No description provided for @addOtherCondition.
  ///
  /// In en, this message translates to:
  /// **'Add other condition'**
  String get addOtherCondition;

  /// No description provided for @conditionName.
  ///
  /// In en, this message translates to:
  /// **'Condition name'**
  String get conditionName;

  /// No description provided for @add.
  ///
  /// In en, this message translates to:
  /// **'Add'**
  String get add;

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// No description provided for @allergiesTitle.
  ///
  /// In en, this message translates to:
  /// **'Any Allergies?'**
  String get allergiesTitle;

  /// No description provided for @allergiesBody.
  ///
  /// In en, this message translates to:
  /// **'Let us know about any medication allergies'**
  String get allergiesBody;

  /// No description provided for @searchOrAddAllergy.
  ///
  /// In en, this message translates to:
  /// **'Search or add allergy...'**
  String get searchOrAddAllergy;

  /// No description provided for @currentMedicationsTitle.
  ///
  /// In en, this message translates to:
  /// **'Your Current Medications'**
  String get currentMedicationsTitle;

  /// No description provided for @currentMedicationsBody.
  ///
  /// In en, this message translates to:
  /// **'List the medications you currently take'**
  String get currentMedicationsBody;

  /// No description provided for @searchOrAddMedication.
  ///
  /// In en, this message translates to:
  /// **'Search or add medication...'**
  String get searchOrAddMedication;

  /// No description provided for @finish.
  ///
  /// In en, this message translates to:
  /// **'Finish'**
  String get finish;

  /// No description provided for @save.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get save;

  /// No description provided for @removeItem.
  ///
  /// In en, this message translates to:
  /// **'Remove {item}'**
  String removeItem(String item);

  /// No description provided for @goodMorning.
  ///
  /// In en, this message translates to:
  /// **'Good Morning,'**
  String get goodMorning;

  /// No description provided for @goodAfternoon.
  ///
  /// In en, this message translates to:
  /// **'Good Afternoon,'**
  String get goodAfternoon;

  /// No description provided for @goodEvening.
  ///
  /// In en, this message translates to:
  /// **'Good Evening,'**
  String get goodEvening;

  /// No description provided for @greetingName.
  ///
  /// In en, this message translates to:
  /// **'{name}!'**
  String greetingName(String name);

  /// No description provided for @takeCare.
  ///
  /// In en, this message translates to:
  /// **'Take care, one step at a time'**
  String get takeCare;

  /// No description provided for @patientId.
  ///
  /// In en, this message translates to:
  /// **'Patient ID'**
  String get patientId;

  /// No description provided for @viewProfile.
  ///
  /// In en, this message translates to:
  /// **'View Profile'**
  String get viewProfile;

  /// No description provided for @todaysMedications.
  ///
  /// In en, this message translates to:
  /// **'Today\'s Medications'**
  String get todaysMedications;

  /// No description provided for @seeAll.
  ///
  /// In en, this message translates to:
  /// **'See All'**
  String get seeAll;

  /// No description provided for @taken.
  ///
  /// In en, this message translates to:
  /// **'Taken'**
  String get taken;

  /// No description provided for @nextMedication.
  ///
  /// In en, this message translates to:
  /// **'Next Medication'**
  String get nextMedication;

  /// No description provided for @noUpcomingDose.
  ///
  /// In en, this message translates to:
  /// **'No more doses today'**
  String get noUpcomingDose;

  /// No description provided for @lastTaken.
  ///
  /// In en, this message translates to:
  /// **'Last Taken'**
  String get lastTaken;

  /// No description provided for @morningDose.
  ///
  /// In en, this message translates to:
  /// **'Morning dose'**
  String get morningDose;

  /// No description provided for @todayAt.
  ///
  /// In en, this message translates to:
  /// **'Today at {time}'**
  String todayAt(String time);

  /// No description provided for @noDoseTakenYet.
  ///
  /// In en, this message translates to:
  /// **'No dose taken yet'**
  String get noDoseTakenYet;

  /// No description provided for @activePrescriptions.
  ///
  /// In en, this message translates to:
  /// **'Active Prescriptions'**
  String get activePrescriptions;

  /// No description provided for @activePrescriptionsSummary.
  ///
  /// In en, this message translates to:
  /// **'{prescriptions} active prescriptions • {medications} medications'**
  String activePrescriptionsSummary(int prescriptions, int medications);

  /// No description provided for @view.
  ///
  /// In en, this message translates to:
  /// **'View'**
  String get view;

  /// No description provided for @navHome.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get navHome;

  /// No description provided for @navPrescriptions.
  ///
  /// In en, this message translates to:
  /// **'Prescriptions'**
  String get navPrescriptions;

  /// No description provided for @navMedications.
  ///
  /// In en, this message translates to:
  /// **'Medications'**
  String get navMedications;

  /// No description provided for @navProfile.
  ///
  /// In en, this message translates to:
  /// **'Profile'**
  String get navProfile;

  /// No description provided for @openAssistant.
  ///
  /// In en, this message translates to:
  /// **'Open Roshi assistant'**
  String get openAssistant;

  /// No description provided for @medicationsTitle.
  ///
  /// In en, this message translates to:
  /// **'Medications'**
  String get medicationsTitle;

  /// No description provided for @assistantPrompt.
  ///
  /// In en, this message translates to:
  /// **'Have any questions? Ask '**
  String get assistantPrompt;

  /// No description provided for @assistantShortName.
  ///
  /// In en, this message translates to:
  /// **'Roshi'**
  String get assistantShortName;

  /// No description provided for @assistantName.
  ///
  /// In en, this message translates to:
  /// **'Roshi Assistant'**
  String get assistantName;

  /// No description provided for @assistantSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Always here to help'**
  String get assistantSubtitle;

  /// No description provided for @assistantGreeting.
  ///
  /// In en, this message translates to:
  /// **'Hello {name}!\nHow can I help you today?\n\nYou can ask me about your medications, prescriptions, or any health-related questions?'**
  String assistantGreeting(String name);

  /// No description provided for @askRoshi.
  ///
  /// In en, this message translates to:
  /// **'Ask Roshi...'**
  String get askRoshi;

  /// No description provided for @replyToRoshi.
  ///
  /// In en, this message translates to:
  /// **'Reply to Roshi...'**
  String get replyToRoshi;

  /// No description provided for @send.
  ///
  /// In en, this message translates to:
  /// **'Send'**
  String get send;

  /// No description provided for @attach.
  ///
  /// In en, this message translates to:
  /// **'Attach'**
  String get attach;

  /// No description provided for @more.
  ///
  /// In en, this message translates to:
  /// **'More options'**
  String get more;

  /// No description provided for @share.
  ///
  /// In en, this message translates to:
  /// **'Share'**
  String get share;

  /// No description provided for @pin.
  ///
  /// In en, this message translates to:
  /// **'Pin'**
  String get pin;

  /// No description provided for @unpin.
  ///
  /// In en, this message translates to:
  /// **'Unpin'**
  String get unpin;

  /// No description provided for @findInChat.
  ///
  /// In en, this message translates to:
  /// **'Find in chat'**
  String get findInChat;

  /// No description provided for @delete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get delete;

  /// No description provided for @chatCopied.
  ///
  /// In en, this message translates to:
  /// **'Conversation copied to the clipboard.'**
  String get chatCopied;

  /// No description provided for @chatPinned.
  ///
  /// In en, this message translates to:
  /// **'Conversation pinned.'**
  String get chatPinned;

  /// No description provided for @chatUnpinned.
  ///
  /// In en, this message translates to:
  /// **'Conversation unpinned.'**
  String get chatUnpinned;

  /// No description provided for @assistantTyping.
  ///
  /// In en, this message translates to:
  /// **'Roshi is typing...'**
  String get assistantTyping;

  /// No description provided for @chatHistory.
  ///
  /// In en, this message translates to:
  /// **'Chat history'**
  String get chatHistory;

  /// No description provided for @newConversation.
  ///
  /// In en, this message translates to:
  /// **'New conversation'**
  String get newConversation;

  /// No description provided for @noConversationsTitle.
  ///
  /// In en, this message translates to:
  /// **'No conversations yet'**
  String get noConversationsTitle;

  /// No description provided for @noConversationsBody.
  ///
  /// In en, this message translates to:
  /// **'Your chats with Roshi will appear here.'**
  String get noConversationsBody;

  /// No description provided for @untitledConversation.
  ///
  /// In en, this message translates to:
  /// **'Untitled conversation'**
  String get untitledConversation;

  /// No description provided for @conversationMessageCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 message} other{{count} messages}}'**
  String conversationMessageCount(num count);

  /// No description provided for @deleteConversationTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete this conversation?'**
  String get deleteConversationTitle;

  /// No description provided for @deleteConversationBody.
  ///
  /// In en, this message translates to:
  /// **'The conversation and all of its messages will be deleted. This can\'t be undone.'**
  String get deleteConversationBody;

  /// No description provided for @prescriptionsTitle.
  ///
  /// In en, this message translates to:
  /// **'Prescriptions'**
  String get prescriptionsTitle;

  /// No description provided for @filterAll.
  ///
  /// In en, this message translates to:
  /// **'All({count})'**
  String filterAll(int count);

  /// No description provided for @filterActive.
  ///
  /// In en, this message translates to:
  /// **'Active({count})'**
  String filterActive(int count);

  /// No description provided for @filterPrevious.
  ///
  /// In en, this message translates to:
  /// **'Previous({count})'**
  String filterPrevious(int count);

  /// No description provided for @statusActive.
  ///
  /// In en, this message translates to:
  /// **'Active'**
  String get statusActive;

  /// No description provided for @statusPrevious.
  ///
  /// In en, this message translates to:
  /// **'Previous'**
  String get statusPrevious;

  /// No description provided for @noPrescriptions.
  ///
  /// In en, this message translates to:
  /// **'No prescriptions here yet.'**
  String get noPrescriptions;

  /// No description provided for @profileTitle.
  ///
  /// In en, this message translates to:
  /// **'Profile'**
  String get profileTitle;

  /// No description provided for @sectionAccount.
  ///
  /// In en, this message translates to:
  /// **'Account'**
  String get sectionAccount;

  /// No description provided for @sectionPreferences.
  ///
  /// In en, this message translates to:
  /// **'Preferences'**
  String get sectionPreferences;

  /// No description provided for @sectionSupport.
  ///
  /// In en, this message translates to:
  /// **'Support'**
  String get sectionSupport;

  /// No description provided for @accountSettings.
  ///
  /// In en, this message translates to:
  /// **'Account Settings'**
  String get accountSettings;

  /// No description provided for @medicalProfile.
  ///
  /// In en, this message translates to:
  /// **'Medical Profile'**
  String get medicalProfile;

  /// No description provided for @notifications.
  ///
  /// In en, this message translates to:
  /// **'Notifications'**
  String get notifications;

  /// No description provided for @appearance.
  ///
  /// In en, this message translates to:
  /// **'Appearance'**
  String get appearance;

  /// No description provided for @helpAndSupport.
  ///
  /// In en, this message translates to:
  /// **'Help & Support'**
  String get helpAndSupport;

  /// No description provided for @aboutRoshita.
  ///
  /// In en, this message translates to:
  /// **'About Roshita'**
  String get aboutRoshita;

  /// No description provided for @logOut.
  ///
  /// In en, this message translates to:
  /// **'Log Out'**
  String get logOut;

  /// No description provided for @logOutMessage.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to log out from your account?'**
  String get logOutMessage;

  /// No description provided for @close.
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get close;

  /// No description provided for @yourId.
  ///
  /// In en, this message translates to:
  /// **'Your ID'**
  String get yourId;

  /// No description provided for @copyId.
  ///
  /// In en, this message translates to:
  /// **'Copy ID'**
  String get copyId;

  /// No description provided for @idCopied.
  ///
  /// In en, this message translates to:
  /// **'ID copied.'**
  String get idCopied;

  /// No description provided for @patientQrCode.
  ///
  /// In en, this message translates to:
  /// **'QR code of your patient ID'**
  String get patientQrCode;

  /// No description provided for @ageAndGender.
  ///
  /// In en, this message translates to:
  /// **'Age & Gender'**
  String get ageAndGender;

  /// No description provided for @medicalConditions.
  ///
  /// In en, this message translates to:
  /// **'Medical Conditions'**
  String get medicalConditions;

  /// No description provided for @allergies.
  ///
  /// In en, this message translates to:
  /// **'Allergies'**
  String get allergies;

  /// No description provided for @edit.
  ///
  /// In en, this message translates to:
  /// **'Edit'**
  String get edit;

  /// No description provided for @none.
  ///
  /// In en, this message translates to:
  /// **'None'**
  String get none;

  /// No description provided for @notSet.
  ///
  /// In en, this message translates to:
  /// **'Not set'**
  String get notSet;

  /// No description provided for @changePhoto.
  ///
  /// In en, this message translates to:
  /// **'Change Photo'**
  String get changePhoto;

  /// No description provided for @personalInformation.
  ///
  /// In en, this message translates to:
  /// **'Personal Information'**
  String get personalInformation;

  /// No description provided for @deleteAccount.
  ///
  /// In en, this message translates to:
  /// **'Delete Account'**
  String get deleteAccount;

  /// No description provided for @deleteAccountMessage.
  ///
  /// In en, this message translates to:
  /// **'This permanently deletes your Roshita account, profile, data and chats from the server, and signs you out. This cannot be undone. Enter your password to confirm.'**
  String get deleteAccountMessage;

  /// No description provided for @deleteAccountGoogleMessage.
  ///
  /// In en, this message translates to:
  /// **'This permanently deletes your Roshita account and its data from the server, and signs you out. This cannot be undone. Confirm with your Google account.'**
  String get deleteAccountGoogleMessage;

  /// No description provided for @confirmWithGoogle.
  ///
  /// In en, this message translates to:
  /// **'Confirm with Google'**
  String get confirmWithGoogle;

  /// No description provided for @orUseGoogleToConfirm.
  ///
  /// In en, this message translates to:
  /// **'Signed up with Google? Confirm with Google instead.'**
  String get orUseGoogleToConfirm;

  /// No description provided for @errorReauthenticationFailed.
  ///
  /// In en, this message translates to:
  /// **'We could not confirm it is you. Check your password or Google account and try again.'**
  String get errorReauthenticationFailed;

  /// No description provided for @errorAccountCannotBeDeleted.
  ///
  /// In en, this message translates to:
  /// **'This account cannot be deleted from the app.'**
  String get errorAccountCannotBeDeleted;

  /// No description provided for @errorDeletionConflict.
  ///
  /// In en, this message translates to:
  /// **'Your data changed while deleting. Nothing was deleted. Please try again.'**
  String get errorDeletionConflict;

  /// No description provided for @saveChanges.
  ///
  /// In en, this message translates to:
  /// **'Save Changes'**
  String get saveChanges;

  /// No description provided for @changesSaved.
  ///
  /// In en, this message translates to:
  /// **'Your changes were saved.'**
  String get changesSaved;

  /// No description provided for @enableNotifications.
  ///
  /// In en, this message translates to:
  /// **'Enable Notifications'**
  String get enableNotifications;

  /// No description provided for @enableNotificationsBody.
  ///
  /// In en, this message translates to:
  /// **'Get important updates about your prescriptions and medications'**
  String get enableNotificationsBody;

  /// No description provided for @notificationTypes.
  ///
  /// In en, this message translates to:
  /// **'Notification Types'**
  String get notificationTypes;

  /// No description provided for @medicationReminders.
  ///
  /// In en, this message translates to:
  /// **'Medication Reminders'**
  String get medicationReminders;

  /// No description provided for @medicationRemindersBody.
  ///
  /// In en, this message translates to:
  /// **'Get reminders for your medication schedule'**
  String get medicationRemindersBody;

  /// No description provided for @prescriptionUpdates.
  ///
  /// In en, this message translates to:
  /// **'Prescription Updates'**
  String get prescriptionUpdates;

  /// No description provided for @prescriptionUpdatesBody.
  ///
  /// In en, this message translates to:
  /// **'Be notified about new prescriptions'**
  String get prescriptionUpdatesBody;

  /// No description provided for @appUpdates.
  ///
  /// In en, this message translates to:
  /// **'App Updates'**
  String get appUpdates;

  /// No description provided for @appUpdatesBody.
  ///
  /// In en, this message translates to:
  /// **'Learn about new features and improvements'**
  String get appUpdatesBody;

  /// No description provided for @theme.
  ///
  /// In en, this message translates to:
  /// **'Theme'**
  String get theme;

  /// No description provided for @light.
  ///
  /// In en, this message translates to:
  /// **'Light'**
  String get light;

  /// No description provided for @dark.
  ///
  /// In en, this message translates to:
  /// **'Dark'**
  String get dark;

  /// No description provided for @language.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get language;

  /// No description provided for @languageEnglish.
  ///
  /// In en, this message translates to:
  /// **'English'**
  String get languageEnglish;

  /// No description provided for @languageArabic.
  ///
  /// In en, this message translates to:
  /// **'العربية'**
  String get languageArabic;

  /// No description provided for @faqs.
  ///
  /// In en, this message translates to:
  /// **'FAQs'**
  String get faqs;

  /// No description provided for @faqsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Find answers to common questions'**
  String get faqsSubtitle;

  /// No description provided for @contactUs.
  ///
  /// In en, this message translates to:
  /// **'Contact Us'**
  String get contactUs;

  /// No description provided for @contactUsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Reach out to our team'**
  String get contactUsSubtitle;

  /// No description provided for @reportAnIssue.
  ///
  /// In en, this message translates to:
  /// **'Report an issue'**
  String get reportAnIssue;

  /// No description provided for @reportAnIssueSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Let us know if you find a bug'**
  String get reportAnIssueSubtitle;

  /// No description provided for @searchQuestion.
  ///
  /// In en, this message translates to:
  /// **'Search for a question...'**
  String get searchQuestion;

  /// No description provided for @questionCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 Question} other{{count} Questions}}'**
  String questionCount(int count);

  /// No description provided for @noQuestionsFound.
  ///
  /// In en, this message translates to:
  /// **'No questions match your search.'**
  String get noQuestionsFound;

  /// No description provided for @sectionAccountAndProfile.
  ///
  /// In en, this message translates to:
  /// **'Account & Profile'**
  String get sectionAccountAndProfile;

  /// No description provided for @faqRecognition.
  ///
  /// In en, this message translates to:
  /// **'Medical Recognition'**
  String get faqRecognition;

  /// No description provided for @faqTechnical.
  ///
  /// In en, this message translates to:
  /// **'Technical Issues'**
  String get faqTechnical;

  /// No description provided for @faqGeneral.
  ///
  /// In en, this message translates to:
  /// **'General Questions'**
  String get faqGeneral;

  /// No description provided for @contactHeadline.
  ///
  /// In en, this message translates to:
  /// **'We\'re here to help you'**
  String get contactHeadline;

  /// No description provided for @sendUsMessage.
  ///
  /// In en, this message translates to:
  /// **'Send Us a Message'**
  String get sendUsMessage;

  /// No description provided for @name.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get name;

  /// No description provided for @nameHint.
  ///
  /// In en, this message translates to:
  /// **'Enter your name'**
  String get nameHint;

  /// No description provided for @email.
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get email;

  /// No description provided for @enterEmailHint.
  ///
  /// In en, this message translates to:
  /// **'Enter your email'**
  String get enterEmailHint;

  /// No description provided for @subject.
  ///
  /// In en, this message translates to:
  /// **'Subject'**
  String get subject;

  /// No description provided for @subjectHint.
  ///
  /// In en, this message translates to:
  /// **'What is your inquiry about?'**
  String get subjectHint;

  /// No description provided for @message.
  ///
  /// In en, this message translates to:
  /// **'Message'**
  String get message;

  /// No description provided for @messageHint.
  ///
  /// In en, this message translates to:
  /// **'Write your message here...'**
  String get messageHint;

  /// No description provided for @sendMessage.
  ///
  /// In en, this message translates to:
  /// **'Send Message'**
  String get sendMessage;

  /// No description provided for @messageSentTitle.
  ///
  /// In en, this message translates to:
  /// **'Message Sent!'**
  String get messageSentTitle;

  /// No description provided for @messageSentBody.
  ///
  /// In en, this message translates to:
  /// **'Your message has been sent successfully.\nWe\'ll get back to you soon'**
  String get messageSentBody;

  /// No description provided for @errorRequiredFields.
  ///
  /// In en, this message translates to:
  /// **'Please fill in all the fields.'**
  String get errorRequiredFields;

  /// No description provided for @reportIssueTitle.
  ///
  /// In en, this message translates to:
  /// **'Report an Issue'**
  String get reportIssueTitle;

  /// No description provided for @reportIssueSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Help us improve Roshita'**
  String get reportIssueSubtitle;

  /// No description provided for @issueCategory.
  ///
  /// In en, this message translates to:
  /// **'Issue Category'**
  String get issueCategory;

  /// No description provided for @selectIssueType.
  ///
  /// In en, this message translates to:
  /// **'Select issue type'**
  String get selectIssueType;

  /// No description provided for @issueAppCrash.
  ///
  /// In en, this message translates to:
  /// **'App crashes or freezes'**
  String get issueAppCrash;

  /// No description provided for @issueLogin.
  ///
  /// In en, this message translates to:
  /// **'Login or Registration Problem'**
  String get issueLogin;

  /// No description provided for @issueRecognition.
  ///
  /// In en, this message translates to:
  /// **'Incorrect Medication Recognition'**
  String get issueRecognition;

  /// No description provided for @issueMissingInfo.
  ///
  /// In en, this message translates to:
  /// **'Incorrect or Missing Information'**
  String get issueMissingInfo;

  /// No description provided for @issueOther.
  ///
  /// In en, this message translates to:
  /// **'Other'**
  String get issueOther;

  /// No description provided for @describeIssue.
  ///
  /// In en, this message translates to:
  /// **'Describe the Issue'**
  String get describeIssue;

  /// No description provided for @describeIssueHint.
  ///
  /// In en, this message translates to:
  /// **'Please describe what happened...'**
  String get describeIssueHint;

  /// No description provided for @reportIssueButton.
  ///
  /// In en, this message translates to:
  /// **'Report Issue'**
  String get reportIssueButton;

  /// No description provided for @reportSubmittedTitle.
  ///
  /// In en, this message translates to:
  /// **'Report Submitted!'**
  String get reportSubmittedTitle;

  /// No description provided for @reportSubmittedBody.
  ///
  /// In en, this message translates to:
  /// **'Thank you for helping us improve Roshita.\nOur team will review your report'**
  String get reportSubmittedBody;

  /// No description provided for @aboutTagline.
  ///
  /// In en, this message translates to:
  /// **'Your Smart Medication Assistant'**
  String get aboutTagline;

  /// No description provided for @versionLabel.
  ///
  /// In en, this message translates to:
  /// **'Version {version}'**
  String versionLabel(String version);

  /// No description provided for @aboutBody.
  ///
  /// In en, this message translates to:
  /// **'Roshita is here to help you manage your Medications easily and safely'**
  String get aboutBody;

  /// No description provided for @madeForHealthcare.
  ///
  /// In en, this message translates to:
  /// **'Made for better healthcare'**
  String get madeForHealthcare;

  /// No description provided for @pharmacistWithAccess.
  ///
  /// In en, this message translates to:
  /// **'Pharmacist with Access'**
  String get pharmacistWithAccess;

  /// No description provided for @pharmacistAccessBody.
  ///
  /// In en, this message translates to:
  /// **'Here are the pharmacists who have access to your profile and prescriptions.'**
  String get pharmacistAccessBody;

  /// No description provided for @accessGrantedSince.
  ///
  /// In en, this message translates to:
  /// **'Access granted  •  Since {date}'**
  String accessGrantedSince(String date);

  /// No description provided for @revoke.
  ///
  /// In en, this message translates to:
  /// **'Revoke'**
  String get revoke;

  /// No description provided for @revokeAccess.
  ///
  /// In en, this message translates to:
  /// **'Revoke Access'**
  String get revokeAccess;

  /// No description provided for @revokeAccessMessage.
  ///
  /// In en, this message translates to:
  /// **'Stop {name} from viewing and editing your profile?'**
  String revokeAccessMessage(String name);

  /// No description provided for @revokeAccessNote.
  ///
  /// In en, this message translates to:
  /// **'You can revoke access at any time if you no longer want a pharmacist to view or edit your profile.'**
  String get revokeAccessNote;

  /// No description provided for @noPharmacists.
  ///
  /// In en, this message translates to:
  /// **'No pharmacist has access to your profile.'**
  String get noPharmacists;

  /// No description provided for @accessRequestTitle.
  ///
  /// In en, this message translates to:
  /// **'Access Request'**
  String get accessRequestTitle;

  /// No description provided for @accessRequestDetail.
  ///
  /// In en, this message translates to:
  /// **'{name}, a pharmacist, wants to view and edit your profile and prescriptions.'**
  String accessRequestDetail(String name);

  /// No description provided for @accessAllowsTitle.
  ///
  /// In en, this message translates to:
  /// **'This will allow them to:'**
  String get accessAllowsTitle;

  /// No description provided for @accessAllowsView.
  ///
  /// In en, this message translates to:
  /// **'View your profile'**
  String get accessAllowsView;

  /// No description provided for @accessAllowsEdit.
  ///
  /// In en, this message translates to:
  /// **'Edit your prescriptions and medications'**
  String get accessAllowsEdit;

  /// No description provided for @accept.
  ///
  /// In en, this message translates to:
  /// **'Accept'**
  String get accept;

  /// No description provided for @decline.
  ///
  /// In en, this message translates to:
  /// **'Decline'**
  String get decline;

  /// No description provided for @accessAccepted.
  ///
  /// In en, this message translates to:
  /// **'{name} can now access your profile.'**
  String accessAccepted(String name);

  /// No description provided for @accessDeclined.
  ///
  /// In en, this message translates to:
  /// **'The request was declined.'**
  String get accessDeclined;

  /// No description provided for @noPendingRequest.
  ///
  /// In en, this message translates to:
  /// **'There is no pending access request.'**
  String get noPendingRequest;

  /// No description provided for @filterAllNotifications.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get filterAllNotifications;

  /// No description provided for @filterAccessRequests.
  ///
  /// In en, this message translates to:
  /// **'Access Requests'**
  String get filterAccessRequests;

  /// No description provided for @newLabel.
  ///
  /// In en, this message translates to:
  /// **'New'**
  String get newLabel;

  /// No description provided for @accessRequestSummary.
  ///
  /// In en, this message translates to:
  /// **'{name} has requested to access your profile.'**
  String accessRequestSummary(String name);

  /// No description provided for @newPrescriptionTitle.
  ///
  /// In en, this message translates to:
  /// **'New Prescription'**
  String get newPrescriptionTitle;

  /// No description provided for @minutesAgo.
  ///
  /// In en, this message translates to:
  /// **'{count} min ago'**
  String minutesAgo(int count);

  /// No description provided for @hoursAgo.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 hour ago} other{{count} hours ago}}'**
  String hoursAgo(int count);

  /// No description provided for @daysAgo.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 day ago} other{{count} days ago}}'**
  String daysAgo(int count);

  /// No description provided for @noNotifications.
  ///
  /// In en, this message translates to:
  /// **'Nothing here yet.'**
  String get noNotifications;

  /// No description provided for @reminders.
  ///
  /// In en, this message translates to:
  /// **'Reminders'**
  String get reminders;

  /// No description provided for @addReminder.
  ///
  /// In en, this message translates to:
  /// **'Add Reminder'**
  String get addReminder;

  /// No description provided for @doseCapsules.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 capsule} other{{count} capsules}}'**
  String doseCapsules(int count);

  /// No description provided for @doseTablets.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 tablet} other{{count} tablets}}'**
  String doseTablets(int count);

  /// No description provided for @daily.
  ///
  /// In en, this message translates to:
  /// **'daily'**
  String get daily;

  /// No description provided for @timesDaily.
  ///
  /// In en, this message translates to:
  /// **'{count} times daily'**
  String timesDaily(int count);

  /// No description provided for @asNeeded.
  ///
  /// In en, this message translates to:
  /// **'as needed'**
  String get asNeeded;

  /// No description provided for @pharmacistAccount.
  ///
  /// In en, this message translates to:
  /// **'Pharmacist account'**
  String get pharmacistAccount;

  /// No description provided for @yesterdayAt.
  ///
  /// In en, this message translates to:
  /// **'Yesterday at {time}'**
  String yesterdayAt(String time);

  /// No description provided for @dateAt.
  ///
  /// In en, this message translates to:
  /// **'{date} · {time}'**
  String dateAt(String date, String time);

  /// No description provided for @errorEmptyLicence.
  ///
  /// In en, this message translates to:
  /// **'Please enter your licence or syndicate ID.'**
  String get errorEmptyLicence;

  /// No description provided for @errorEmptyPharmacy.
  ///
  /// In en, this message translates to:
  /// **'Please enter the pharmacy name.'**
  String get errorEmptyPharmacy;

  /// No description provided for @errorMissingLicenceCard.
  ///
  /// In en, this message translates to:
  /// **'Please upload your licence card.'**
  String get errorMissingLicenceCard;

  /// No description provided for @editDetails.
  ///
  /// In en, this message translates to:
  /// **'Edit your details'**
  String get editDetails;

  /// No description provided for @pharmacistLicenceId.
  ///
  /// In en, this message translates to:
  /// **'Pharmacist Licence / Syndicate ID'**
  String get pharmacistLicenceId;

  /// No description provided for @pharmacyName.
  ///
  /// In en, this message translates to:
  /// **'Pharmacy Name'**
  String get pharmacyName;

  /// No description provided for @uploadLicenceCard.
  ///
  /// In en, this message translates to:
  /// **'Upload licence card'**
  String get uploadLicenceCard;

  /// No description provided for @licenceCardFormats.
  ///
  /// In en, this message translates to:
  /// **'JPG, PNG or PDF · up to 10 MB'**
  String get licenceCardFormats;

  /// No description provided for @saveAndResubmit.
  ///
  /// In en, this message translates to:
  /// **'Save & Resubmit'**
  String get saveAndResubmit;

  /// No description provided for @verifyEmail.
  ///
  /// In en, this message translates to:
  /// **'Verify email'**
  String get verifyEmail;

  /// No description provided for @editSubmittedDetails.
  ///
  /// In en, this message translates to:
  /// **'Edit submitted details'**
  String get editSubmittedDetails;

  /// No description provided for @accountUnderReview.
  ///
  /// In en, this message translates to:
  /// **'Account under review'**
  String get accountUnderReview;

  /// No description provided for @verifyingLicence.
  ///
  /// In en, this message translates to:
  /// **'We\'re verifying your licence'**
  String get verifyingLicence;

  /// No description provided for @verifyingLicenceBody.
  ///
  /// In en, this message translates to:
  /// **'This usually takes up to 24 hours. We\'ll email you and send a notification once you\'re approved.'**
  String get verifyingLicenceBody;

  /// No description provided for @accountCreated.
  ///
  /// In en, this message translates to:
  /// **'Account created'**
  String get accountCreated;

  /// No description provided for @emailVerified.
  ///
  /// In en, this message translates to:
  /// **'Email verified'**
  String get emailVerified;

  /// No description provided for @licenceReview.
  ///
  /// In en, this message translates to:
  /// **'Licence review'**
  String get licenceReview;

  /// No description provided for @licenceReviewBody.
  ///
  /// In en, this message translates to:
  /// **'Checking {licence} with the syndicate'**
  String licenceReviewBody(String licence);

  /// No description provided for @clinicalToolsUnlocked.
  ///
  /// In en, this message translates to:
  /// **'Clinical tools unlocked'**
  String get clinicalToolsUnlocked;

  /// No description provided for @whileYouWait.
  ///
  /// In en, this message translates to:
  /// **'While you wait'**
  String get whileYouWait;

  /// No description provided for @whileYouWaitBody.
  ///
  /// In en, this message translates to:
  /// **'Patient lookup, scanning and reports stay locked until your licence is approved.'**
  String get whileYouWaitBody;

  /// No description provided for @licenceVerified.
  ///
  /// In en, this message translates to:
  /// **'Licence verified'**
  String get licenceVerified;

  /// No description provided for @sectionProfessional.
  ///
  /// In en, this message translates to:
  /// **'Professional'**
  String get sectionProfessional;

  /// No description provided for @drugDatabase.
  ///
  /// In en, this message translates to:
  /// **'Drug database & filters'**
  String get drugDatabase;

  /// No description provided for @navPatients.
  ///
  /// In en, this message translates to:
  /// **'Patients'**
  String get navPatients;

  /// No description provided for @doctorDecisions.
  ///
  /// In en, this message translates to:
  /// **'Doctor decisions'**
  String get doctorDecisions;

  /// No description provided for @pharmacistGreetingName.
  ///
  /// In en, this message translates to:
  /// **'Pharmacist {name}!'**
  String pharmacistGreetingName(String name);

  /// No description provided for @pharmacistDashboard.
  ///
  /// In en, this message translates to:
  /// **'Pharmacist Dashboard'**
  String get pharmacistDashboard;

  /// No description provided for @lookupPatient.
  ///
  /// In en, this message translates to:
  /// **'Lookup Patient'**
  String get lookupPatient;

  /// No description provided for @lookupPatientHint.
  ///
  /// In en, this message translates to:
  /// **'By unique code or QR'**
  String get lookupPatientHint;

  /// No description provided for @accessRequestsHint.
  ///
  /// In en, this message translates to:
  /// **'Review & track requests'**
  String get accessRequestsHint;

  /// No description provided for @newPrescriptionHint.
  ///
  /// In en, this message translates to:
  /// **'Capture, extract & run safety check'**
  String get newPrescriptionHint;

  /// No description provided for @pendingReviews.
  ///
  /// In en, this message translates to:
  /// **'Pending Reviews'**
  String get pendingReviews;

  /// No description provided for @pendingReviewsSummary.
  ///
  /// In en, this message translates to:
  /// **'{waiting} waiting · {alerts} with alerts'**
  String pendingReviewsSummary(int waiting, int alerts);

  /// No description provided for @verified.
  ///
  /// In en, this message translates to:
  /// **'Verified'**
  String get verified;

  /// No description provided for @sentToDoctor.
  ///
  /// In en, this message translates to:
  /// **'Sent to doctor'**
  String get sentToDoctor;

  /// No description provided for @todaysActivity.
  ///
  /// In en, this message translates to:
  /// **'Today\'s Activity'**
  String get todaysActivity;

  /// No description provided for @patientsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Find patients and follow their consent'**
  String get patientsSubtitle;

  /// No description provided for @recentPatients.
  ///
  /// In en, this message translates to:
  /// **'Recent patients'**
  String get recentPatients;

  /// No description provided for @accessGranted.
  ///
  /// In en, this message translates to:
  /// **'Access Granted'**
  String get accessGranted;

  /// No description provided for @statusPending.
  ///
  /// In en, this message translates to:
  /// **'Pending'**
  String get statusPending;

  /// No description provided for @accessRevoked.
  ///
  /// In en, this message translates to:
  /// **'Access revoked'**
  String get accessRevoked;

  /// No description provided for @noAccessYet.
  ///
  /// In en, this message translates to:
  /// **'No access yet'**
  String get noAccessYet;

  /// No description provided for @lookupPatientSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Find a patient to request access'**
  String get lookupPatientSubtitle;

  /// No description provided for @byUniqueCode.
  ///
  /// In en, this message translates to:
  /// **'By Unique Code'**
  String get byUniqueCode;

  /// No description provided for @byQrCode.
  ///
  /// In en, this message translates to:
  /// **'By QR Code'**
  String get byQrCode;

  /// No description provided for @or.
  ///
  /// In en, this message translates to:
  /// **'or'**
  String get or;

  /// No description provided for @scanPatientQr.
  ///
  /// In en, this message translates to:
  /// **'Scan Patient QR Code'**
  String get scanPatientQr;

  /// No description provided for @scanPatientQrBody.
  ///
  /// In en, this message translates to:
  /// **'Use the camera to scan the patient\'s QR for quick lookup'**
  String get scanPatientQrBody;

  /// No description provided for @openCamera.
  ///
  /// In en, this message translates to:
  /// **'Open Camera'**
  String get openCamera;

  /// No description provided for @recent.
  ///
  /// In en, this message translates to:
  /// **'Recent'**
  String get recent;

  /// No description provided for @enterPatientCode.
  ///
  /// In en, this message translates to:
  /// **'Enter Patient Unique Code'**
  String get enterPatientCode;

  /// No description provided for @findPatient.
  ///
  /// In en, this message translates to:
  /// **'Find Patient'**
  String get findPatient;

  /// No description provided for @accessRequestSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Request to view the patient\'s medical profile'**
  String get accessRequestSubtitle;

  /// No description provided for @cancelRequest.
  ///
  /// In en, this message translates to:
  /// **'Cancel Request'**
  String get cancelRequest;

  /// No description provided for @requestAccess.
  ///
  /// In en, this message translates to:
  /// **'Request Access'**
  String get requestAccess;

  /// No description provided for @youRequest.
  ///
  /// In en, this message translates to:
  /// **'You Request'**
  String get youRequest;

  /// No description provided for @patientConsent.
  ///
  /// In en, this message translates to:
  /// **'Patient Consent'**
  String get patientConsent;

  /// No description provided for @pendingConsent.
  ///
  /// In en, this message translates to:
  /// **'Pending Patient Consent'**
  String get pendingConsent;

  /// No description provided for @pendingConsentBody.
  ///
  /// In en, this message translates to:
  /// **'Request sent: {time}. Waiting for the patient to accept in the Roshita app.'**
  String pendingConsentBody(String time);

  /// No description provided for @patientConsentBody.
  ///
  /// In en, this message translates to:
  /// **'The patient reviews what you\'ll see and accepts or declines.'**
  String get patientConsentBody;

  /// No description provided for @accessWindowTitle.
  ///
  /// In en, this message translates to:
  /// **'24-hour access window'**
  String get accessWindowTitle;

  /// No description provided for @accessWindowBody.
  ///
  /// In en, this message translates to:
  /// **'Once accepted you can open the profile for 24 hours. The patient can revoke it at any time.'**
  String get accessWindowBody;

  /// No description provided for @patientAccessTitle.
  ///
  /// In en, this message translates to:
  /// **'Patient Access to Medical Profile'**
  String get patientAccessTitle;

  /// No description provided for @accessDeniedTitle.
  ///
  /// In en, this message translates to:
  /// **'Access Denied'**
  String get accessDeniedTitle;

  /// No description provided for @accessDeniedBody.
  ///
  /// In en, this message translates to:
  /// **'You don\'t have active access to this patient\'s medical profile.'**
  String get accessDeniedBody;

  /// No description provided for @whatCanYouDo.
  ///
  /// In en, this message translates to:
  /// **'What can you do?'**
  String get whatCanYouDo;

  /// No description provided for @whatCanYouDoBody.
  ///
  /// In en, this message translates to:
  /// **'Send a new access request to the patient. The profile opens as soon as they approve it.'**
  String get whatCanYouDoBody;

  /// No description provided for @patientAgeGender.
  ///
  /// In en, this message translates to:
  /// **'Age: {age} years · {gender}'**
  String patientAgeGender(int age, String gender);

  /// No description provided for @errorEmptyPatientCode.
  ///
  /// In en, this message translates to:
  /// **'Please enter the patient\'s code.'**
  String get errorEmptyPatientCode;

  /// No description provided for @errorPatientNotFound.
  ///
  /// In en, this message translates to:
  /// **'No patient has this code.'**
  String get errorPatientNotFound;

  /// No description provided for @errorNoMedications.
  ///
  /// In en, this message translates to:
  /// **'Add at least one medication.'**
  String get errorNoMedications;

  /// No description provided for @errorIncompleteMedication.
  ///
  /// In en, this message translates to:
  /// **'Add the strength, dose, frequency and duration of every medication.'**
  String get errorIncompleteMedication;

  /// No description provided for @errorUnverifiedMedication.
  ///
  /// In en, this message translates to:
  /// **'Confirm or correct the unclear medication names first.'**
  String get errorUnverifiedMedication;

  /// No description provided for @errorNotChecked.
  ///
  /// In en, this message translates to:
  /// **'The safety check has not been run for these medications.'**
  String get errorNotChecked;

  /// No description provided for @errorApprovalBlocked.
  ///
  /// In en, this message translates to:
  /// **'This prescription cannot be approved. Send it to a doctor.'**
  String get errorApprovalBlocked;

  /// No description provided for @errorNoteRequired.
  ///
  /// In en, this message translates to:
  /// **'Write a note explaining why you approve it.'**
  String get errorNoteRequired;

  /// No description provided for @errorAlreadyClosed.
  ///
  /// In en, this message translates to:
  /// **'This prescription has already been decided or sent.'**
  String get errorAlreadyClosed;

  /// No description provided for @errorNoDoctorSelected.
  ///
  /// In en, this message translates to:
  /// **'Choose a doctor first.'**
  String get errorNoDoctorSelected;

  /// No description provided for @errorNotesTooLong.
  ///
  /// In en, this message translates to:
  /// **'The notes are longer than 500 characters.'**
  String get errorNotesTooLong;

  /// No description provided for @stepAccess.
  ///
  /// In en, this message translates to:
  /// **'Access'**
  String get stepAccess;

  /// No description provided for @stepUpload.
  ///
  /// In en, this message translates to:
  /// **'Upload'**
  String get stepUpload;

  /// No description provided for @stepReview.
  ///
  /// In en, this message translates to:
  /// **'Review'**
  String get stepReview;

  /// No description provided for @stepReport.
  ///
  /// In en, this message translates to:
  /// **'Report'**
  String get stepReport;

  /// No description provided for @pregnant.
  ///
  /// In en, this message translates to:
  /// **'Pregnant'**
  String get pregnant;

  /// No description provided for @notPregnant.
  ///
  /// In en, this message translates to:
  /// **'Not pregnant'**
  String get notPregnant;

  /// No description provided for @accessApproved.
  ///
  /// In en, this message translates to:
  /// **'Access approved by the patient'**
  String get accessApproved;

  /// No description provided for @accessApprovedBody.
  ///
  /// In en, this message translates to:
  /// **'Granted: {time} · valid for 24 hours'**
  String accessApprovedBody(String time);

  /// No description provided for @tabOverview.
  ///
  /// In en, this message translates to:
  /// **'Overview'**
  String get tabOverview;

  /// No description provided for @tabHistory.
  ///
  /// In en, this message translates to:
  /// **'History'**
  String get tabHistory;

  /// No description provided for @basicInformation.
  ///
  /// In en, this message translates to:
  /// **'Basic Information'**
  String get basicInformation;

  /// No description provided for @bloodType.
  ///
  /// In en, this message translates to:
  /// **'Blood Type'**
  String get bloodType;

  /// No description provided for @height.
  ///
  /// In en, this message translates to:
  /// **'Height'**
  String get height;

  /// No description provided for @weight.
  ///
  /// In en, this message translates to:
  /// **'Weight'**
  String get weight;

  /// No description provided for @centimetres.
  ///
  /// In en, this message translates to:
  /// **'{value} cm'**
  String centimetres(int value);

  /// No description provided for @kilograms.
  ///
  /// In en, this message translates to:
  /// **'{value} kg'**
  String kilograms(int value);

  /// No description provided for @noneRecorded.
  ///
  /// In en, this message translates to:
  /// **'None recorded'**
  String get noneRecorded;

  /// No description provided for @unknownValue.
  ///
  /// In en, this message translates to:
  /// **'Unknown'**
  String get unknownValue;

  /// No description provided for @frequencyOnceDaily.
  ///
  /// In en, this message translates to:
  /// **'Once a day'**
  String get frequencyOnceDaily;

  /// No description provided for @frequencyTwiceDaily.
  ///
  /// In en, this message translates to:
  /// **'Twice daily'**
  String get frequencyTwiceDaily;

  /// No description provided for @frequencyThreeTimesDaily.
  ///
  /// In en, this message translates to:
  /// **'3 times a day'**
  String get frequencyThreeTimesDaily;

  /// No description provided for @frequencyEvery8Hours.
  ///
  /// In en, this message translates to:
  /// **'Every 8 hours'**
  String get frequencyEvery8Hours;

  /// No description provided for @frequencyEvery6Hours.
  ///
  /// In en, this message translates to:
  /// **'Every 6 hours'**
  String get frequencyEvery6Hours;

  /// No description provided for @dayCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 day} other{{count} days}}'**
  String dayCount(int count);

  /// No description provided for @pendingPrescriptions.
  ///
  /// In en, this message translates to:
  /// **'Pending Prescriptions'**
  String get pendingPrescriptions;

  /// No description provided for @pendingPrescriptionsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Prescriptions to review and process'**
  String get pendingPrescriptionsSubtitle;

  /// No description provided for @search.
  ///
  /// In en, this message translates to:
  /// **'Search'**
  String get search;

  /// No description provided for @searchPrescriptions.
  ///
  /// In en, this message translates to:
  /// **'Search by number or patient'**
  String get searchPrescriptions;

  /// No description provided for @queueWithAlerts.
  ///
  /// In en, this message translates to:
  /// **'With Alerts ({count})'**
  String queueWithAlerts(int count);

  /// No description provided for @queueRoutine.
  ///
  /// In en, this message translates to:
  /// **'Routine ({count})'**
  String queueRoutine(int count);

  /// No description provided for @flagSafetyAlert.
  ///
  /// In en, this message translates to:
  /// **'Safety Alert'**
  String get flagSafetyAlert;

  /// No description provided for @flagInteraction.
  ///
  /// In en, this message translates to:
  /// **'Interaction'**
  String get flagInteraction;

  /// No description provided for @flagLowOcr.
  ///
  /// In en, this message translates to:
  /// **'Low OCR'**
  String get flagLowOcr;

  /// No description provided for @flagReview.
  ///
  /// In en, this message translates to:
  /// **'Review'**
  String get flagReview;

  /// No description provided for @patientNameLine.
  ///
  /// In en, this message translates to:
  /// **'Patient: {name}'**
  String patientNameLine(String name);

  /// No description provided for @receivedAt.
  ///
  /// In en, this message translates to:
  /// **'Received: {time}'**
  String receivedAt(String time);

  /// No description provided for @addMedication.
  ///
  /// In en, this message translates to:
  /// **'Add Medication'**
  String get addMedication;

  /// No description provided for @editMedication.
  ///
  /// In en, this message translates to:
  /// **'Edit medication'**
  String get editMedication;

  /// No description provided for @medicationName.
  ///
  /// In en, this message translates to:
  /// **'Medication name'**
  String get medicationName;

  /// No description provided for @strength.
  ///
  /// In en, this message translates to:
  /// **'Strength'**
  String get strength;

  /// No description provided for @confirmed.
  ///
  /// In en, this message translates to:
  /// **'Confirmed'**
  String get confirmed;

  /// No description provided for @matchHigh.
  ///
  /// In en, this message translates to:
  /// **'{percent}% match'**
  String matchHigh(int percent);

  /// No description provided for @matchCheck.
  ///
  /// In en, this message translates to:
  /// **'{percent}% · check'**
  String matchCheck(int percent);

  /// No description provided for @matchVerify.
  ///
  /// In en, this message translates to:
  /// **'{percent}% · verify'**
  String matchVerify(int percent);

  /// No description provided for @dose.
  ///
  /// In en, this message translates to:
  /// **'Dose'**
  String get dose;

  /// No description provided for @select.
  ///
  /// In en, this message translates to:
  /// **'Select'**
  String get select;

  /// No description provided for @frequency.
  ///
  /// In en, this message translates to:
  /// **'Frequency'**
  String get frequency;

  /// No description provided for @duration.
  ///
  /// In en, this message translates to:
  /// **'Duration'**
  String get duration;

  /// No description provided for @handwritingUnclear.
  ///
  /// In en, this message translates to:
  /// **'Handwriting unclear. Check the name and confirm it.'**
  String get handwritingUnclear;

  /// No description provided for @confirmName.
  ///
  /// In en, this message translates to:
  /// **'Confirm name'**
  String get confirmName;

  /// No description provided for @reviewExtractedTitle.
  ///
  /// In en, this message translates to:
  /// **'Review Medication'**
  String get reviewExtractedTitle;

  /// No description provided for @saveAndRunCheck.
  ///
  /// In en, this message translates to:
  /// **'Save & Run Safety Check'**
  String get saveAndRunCheck;

  /// No description provided for @reviewExtractedBody.
  ///
  /// In en, this message translates to:
  /// **'Review these medication details against the prescription and correct anything that looks wrong.'**
  String get reviewExtractedBody;

  /// No description provided for @medicationsCount.
  ///
  /// In en, this message translates to:
  /// **'Medications ({count})'**
  String medicationsCount(int count);

  /// No description provided for @capturePrescription.
  ///
  /// In en, this message translates to:
  /// **'Capture Prescription'**
  String get capturePrescription;

  /// No description provided for @upload.
  ///
  /// In en, this message translates to:
  /// **'Upload'**
  String get upload;

  /// No description provided for @linkedToPatient.
  ///
  /// In en, this message translates to:
  /// **'Linked to {name} · {id}'**
  String linkedToPatient(String name, String id);

  /// No description provided for @viewPhoto.
  ///
  /// In en, this message translates to:
  /// **'View photo'**
  String get viewPhoto;

  /// No description provided for @errorCameraDenied.
  ///
  /// In en, this message translates to:
  /// **'Camera access is off. Allow it in your settings, then try again.'**
  String get errorCameraDenied;

  /// No description provided for @scanQrHint.
  ///
  /// In en, this message translates to:
  /// **'Hold the patient\'s QR code inside the frame.'**
  String get scanQrHint;

  /// No description provided for @scanNeedsConsent.
  ///
  /// In en, this message translates to:
  /// **'Scanning only finds the patient. They still have to approve access.'**
  String get scanNeedsConsent;

  /// No description provided for @notPatientCode.
  ///
  /// In en, this message translates to:
  /// **'That isn\'t a Roshita patient code.'**
  String get notPatientCode;

  /// No description provided for @qrUnsupported.
  ///
  /// In en, this message translates to:
  /// **'Live scanning isn\'t available on this device.'**
  String get qrUnsupported;

  /// No description provided for @qrCameraFailed.
  ///
  /// In en, this message translates to:
  /// **'The camera couldn\'t start.'**
  String get qrCameraFailed;

  /// No description provided for @typeCodeInstead.
  ///
  /// In en, this message translates to:
  /// **'Type the code instead'**
  String get typeCodeInstead;

  /// No description provided for @severityCritical.
  ///
  /// In en, this message translates to:
  /// **'Critical'**
  String get severityCritical;

  /// No description provided for @severityModerate.
  ///
  /// In en, this message translates to:
  /// **'Moderate'**
  String get severityModerate;

  /// No description provided for @severityMinor.
  ///
  /// In en, this message translates to:
  /// **'Minor'**
  String get severityMinor;

  /// No description provided for @highSeverity.
  ///
  /// In en, this message translates to:
  /// **'High Severity'**
  String get highSeverity;

  /// No description provided for @allergyAlert.
  ///
  /// In en, this message translates to:
  /// **'Allergy Alert'**
  String get allergyAlert;

  /// No description provided for @potentialInteraction.
  ///
  /// In en, this message translates to:
  /// **'Potential Interaction'**
  String get potentialInteraction;

  /// No description provided for @rulePenicillinAllergy.
  ///
  /// In en, this message translates to:
  /// **'Amoxicillin is a penicillin. The patient has a documented penicillin allergy.'**
  String get rulePenicillinAllergy;

  /// No description provided for @ruleAmoxicillinWarfarin.
  ///
  /// In en, this message translates to:
  /// **'Amoxicillin with Warfarin may raise INR and bleeding risk.'**
  String get ruleAmoxicillinWarfarin;

  /// No description provided for @ruleCefuroximeCrossReaction.
  ///
  /// In en, this message translates to:
  /// **'Cephalosporin with a penicillin allergy: possible cross-reaction.'**
  String get ruleCefuroximeCrossReaction;

  /// No description provided for @ruleParacetamolWarfarin.
  ///
  /// In en, this message translates to:
  /// **'Regular use above 2 g/day can raise INR. Monitor.'**
  String get ruleParacetamolWarfarin;

  /// No description provided for @ruleAzithromycinWarfarin.
  ///
  /// In en, this message translates to:
  /// **'Azithromycin with Warfarin may raise INR. Monitor.'**
  String get ruleAzithromycinWarfarin;

  /// No description provided for @missingKidneyFunction.
  ///
  /// In en, this message translates to:
  /// **'kidney function'**
  String get missingKidneyFunction;

  /// No description provided for @missingWeight.
  ///
  /// In en, this message translates to:
  /// **'weight'**
  String get missingWeight;

  /// No description provided for @safetyReport.
  ///
  /// In en, this message translates to:
  /// **'Safety Report'**
  String get safetyReport;

  /// No description provided for @reviewMedications.
  ///
  /// In en, this message translates to:
  /// **'Review medications'**
  String get reviewMedications;

  /// No description provided for @approvePrescription.
  ///
  /// In en, this message translates to:
  /// **'Approve Prescription'**
  String get approvePrescription;

  /// No description provided for @searchSaferAlternatives.
  ///
  /// In en, this message translates to:
  /// **'Search Safer Alternatives'**
  String get searchSaferAlternatives;

  /// No description provided for @approvalNote.
  ///
  /// In en, this message translates to:
  /// **'Pharmacist note'**
  String get approvalNote;

  /// No description provided for @approvalNoteHint.
  ///
  /// In en, this message translates to:
  /// **'Required to approve: why is it safe to proceed?'**
  String get approvalNoteHint;

  /// No description provided for @checkedAgainst.
  ///
  /// In en, this message translates to:
  /// **'Checked against {name}\'s allergies and current medications'**
  String checkedAgainst(String name);

  /// No description provided for @notCheckedTitle.
  ///
  /// In en, this message translates to:
  /// **'Not checked'**
  String get notCheckedTitle;

  /// No description provided for @notCheckedBody.
  ///
  /// In en, this message translates to:
  /// **'The sample rules cannot assess: {items}. This is not a safe result.'**
  String notCheckedBody(String items);

  /// No description provided for @noRuleAlerts.
  ///
  /// In en, this message translates to:
  /// **'The sample rules raised no alerts.'**
  String get noRuleAlerts;

  /// No description provided for @missingDataBody.
  ///
  /// In en, this message translates to:
  /// **'Missing data: {items} not recorded. Check is partial.'**
  String missingDataBody(String items);

  /// No description provided for @demoSafetyNote.
  ///
  /// In en, this message translates to:
  /// **'Demo check with a few sample rules. It does not check doses or conditions. Not for clinical use.'**
  String get demoSafetyNote;

  /// No description provided for @doctorFinalDecision.
  ///
  /// In en, this message translates to:
  /// **'Final decision'**
  String get doctorFinalDecision;

  /// No description provided for @criticalBlocks.
  ///
  /// In en, this message translates to:
  /// **'Critical alerts block approval. A doctor must review and decide.'**
  String get criticalBlocks;

  /// No description provided for @uncheckedBlocks.
  ///
  /// In en, this message translates to:
  /// **'An incomplete check blocks approval. A doctor must review and decide.'**
  String get uncheckedBlocks;

  /// No description provided for @alertDetailTitle.
  ///
  /// In en, this message translates to:
  /// **'Safety Alert Detail'**
  String get alertDetailTitle;

  /// No description provided for @minorAlertBody.
  ///
  /// In en, this message translates to:
  /// **'Monitor only. This alert does not block approval.'**
  String get minorAlertBody;

  /// No description provided for @seriousAlertBody.
  ///
  /// In en, this message translates to:
  /// **'A potential safety concern was identified for this prescription.'**
  String get seriousAlertBody;

  /// No description provided for @contraindication.
  ///
  /// In en, this message translates to:
  /// **'Contraindication'**
  String get contraindication;

  /// No description provided for @drugInteraction.
  ///
  /// In en, this message translates to:
  /// **'Drug Interaction'**
  String get drugInteraction;

  /// No description provided for @whyThisAlert.
  ///
  /// In en, this message translates to:
  /// **'Why this alert'**
  String get whyThisAlert;

  /// No description provided for @alertSubject.
  ///
  /// In en, this message translates to:
  /// **'Clash'**
  String get alertSubject;

  /// No description provided for @rule.
  ///
  /// In en, this message translates to:
  /// **'Rule'**
  String get rule;

  /// No description provided for @severity.
  ///
  /// In en, this message translates to:
  /// **'Severity'**
  String get severity;

  /// No description provided for @alertContext.
  ///
  /// In en, this message translates to:
  /// **'Context'**
  String get alertContext;

  /// No description provided for @alertContextBody.
  ///
  /// In en, this message translates to:
  /// **'Triggered by the patient\'s record. The safety rules set the severity. This explanation is fixed sample text.'**
  String get alertContextBody;

  /// No description provided for @prescriptionApproved.
  ///
  /// In en, this message translates to:
  /// **'Prescription Approved'**
  String get prescriptionApproved;

  /// No description provided for @statusLabel.
  ///
  /// In en, this message translates to:
  /// **'Status'**
  String get statusLabel;

  /// No description provided for @addedToCurrent.
  ///
  /// In en, this message translates to:
  /// **'{count} added to current'**
  String addedToCurrent(int count);

  /// No description provided for @scheduleCreated.
  ///
  /// In en, this message translates to:
  /// **'Schedule created'**
  String get scheduleCreated;

  /// No description provided for @patientNotified.
  ///
  /// In en, this message translates to:
  /// **'Patient notified'**
  String get patientNotified;

  /// No description provided for @viewPrescription.
  ///
  /// In en, this message translates to:
  /// **'View Prescription'**
  String get viewPrescription;

  /// No description provided for @backToDashboard.
  ///
  /// In en, this message translates to:
  /// **'Back to Dashboard'**
  String get backToDashboard;

  /// No description provided for @prescriptionApprovedBody.
  ///
  /// In en, this message translates to:
  /// **'{id} was approved and added to the record of {name}.'**
  String prescriptionApprovedBody(String id, String name);

  /// No description provided for @demoDeliveryNote.
  ///
  /// In en, this message translates to:
  /// **'Demo: nothing is really sent, and no reminders or notifications are created.'**
  String get demoDeliveryNote;

  /// No description provided for @classPenicillin.
  ///
  /// In en, this message translates to:
  /// **'Penicillin'**
  String get classPenicillin;

  /// No description provided for @classCephalosporin.
  ///
  /// In en, this message translates to:
  /// **'Cephalosporin'**
  String get classCephalosporin;

  /// No description provided for @classMacrolide.
  ///
  /// In en, this message translates to:
  /// **'Macrolide'**
  String get classMacrolide;

  /// No description provided for @conflictFound.
  ///
  /// In en, this message translates to:
  /// **'Conflict'**
  String get conflictFound;

  /// No description provided for @conflictCaution.
  ///
  /// In en, this message translates to:
  /// **'Caution'**
  String get conflictCaution;

  /// No description provided for @conflictClear.
  ///
  /// In en, this message translates to:
  /// **'Clear'**
  String get conflictClear;

  /// No description provided for @majorInteraction.
  ///
  /// In en, this message translates to:
  /// **'Major interaction'**
  String get majorInteraction;

  /// No description provided for @allergyRiskFor.
  ///
  /// In en, this message translates to:
  /// **'Allergy risk for {name}'**
  String allergyRiskFor(String name);

  /// No description provided for @possibleCrossReaction.
  ///
  /// In en, this message translates to:
  /// **'Caution · possible cross-reaction'**
  String get possibleCrossReaction;

  /// No description provided for @notAssessed.
  ///
  /// In en, this message translates to:
  /// **'Not assessed'**
  String get notAssessed;

  /// No description provided for @noSampleRuleConflict.
  ///
  /// In en, this message translates to:
  /// **'No sample-rule conflict'**
  String get noSampleRuleConflict;

  /// No description provided for @monitorInteraction.
  ///
  /// In en, this message translates to:
  /// **'No allergy alert · monitor with {medication}'**
  String monitorInteraction(String medication);

  /// No description provided for @searchAlternatives.
  ///
  /// In en, this message translates to:
  /// **'Search Alternatives'**
  String get searchAlternatives;

  /// No description provided for @searchAlternativesBody.
  ///
  /// In en, this message translates to:
  /// **'Find therapeutic alternatives and compare two options.'**
  String get searchAlternativesBody;

  /// No description provided for @searchDrug.
  ///
  /// In en, this message translates to:
  /// **'Search for a medication'**
  String get searchDrug;

  /// No description provided for @searchResults.
  ///
  /// In en, this message translates to:
  /// **'Search Results ({count})'**
  String searchResults(int count);

  /// No description provided for @noAlternatives.
  ///
  /// In en, this message translates to:
  /// **'No alternatives are available for this search.'**
  String get noAlternatives;

  /// No description provided for @compareTwo.
  ///
  /// In en, this message translates to:
  /// **'Compare Two'**
  String get compareTwo;

  /// No description provided for @firstDrug.
  ///
  /// In en, this message translates to:
  /// **'First medication'**
  String get firstDrug;

  /// No description provided for @secondDrug.
  ///
  /// In en, this message translates to:
  /// **'Second medication'**
  String get secondDrug;

  /// No description provided for @compare.
  ///
  /// In en, this message translates to:
  /// **'Compare'**
  String get compare;

  /// No description provided for @comparisonTitle.
  ///
  /// In en, this message translates to:
  /// **'Alternatives Comparison'**
  String get comparisonTitle;

  /// No description provided for @addAsSuggestion.
  ///
  /// In en, this message translates to:
  /// **'Add to Report as Suggestion'**
  String get addAsSuggestion;

  /// No description provided for @returnToReport.
  ///
  /// In en, this message translates to:
  /// **'Return to Report'**
  String get returnToReport;

  /// No description provided for @safetyNotice.
  ///
  /// In en, this message translates to:
  /// **'Safety Notice'**
  String get safetyNotice;

  /// No description provided for @comparisonNotice.
  ///
  /// In en, this message translates to:
  /// **'Sample figures for comparison only. They do not replace professional judgment.'**
  String get comparisonNotice;

  /// No description provided for @notRecorded.
  ///
  /// In en, this message translates to:
  /// **'Not recorded'**
  String get notRecorded;

  /// No description provided for @timesADay.
  ///
  /// In en, this message translates to:
  /// **'{count}× daily'**
  String timesADay(int count);

  /// No description provided for @attribute.
  ///
  /// In en, this message translates to:
  /// **'Attribute'**
  String get attribute;

  /// No description provided for @drugClass.
  ///
  /// In en, this message translates to:
  /// **'Drug class'**
  String get drugClass;

  /// No description provided for @form.
  ///
  /// In en, this message translates to:
  /// **'Form'**
  String get form;

  /// No description provided for @usualCourse.
  ///
  /// In en, this message translates to:
  /// **'Usual course'**
  String get usualCourse;

  /// No description provided for @penicillinAllergy.
  ///
  /// In en, this message translates to:
  /// **'Penicillin allergy'**
  String get penicillinAllergy;

  /// No description provided for @withMedication.
  ///
  /// In en, this message translates to:
  /// **'With {name}'**
  String withMedication(String name);

  /// No description provided for @estimatedPrice.
  ///
  /// In en, this message translates to:
  /// **'Est. price'**
  String get estimatedPrice;

  /// No description provided for @priceEgp.
  ///
  /// In en, this message translates to:
  /// **'EGP {price}'**
  String priceEgp(int price);

  /// No description provided for @statusModified.
  ///
  /// In en, this message translates to:
  /// **'Modified'**
  String get statusModified;

  /// No description provided for @statusRejected.
  ///
  /// In en, this message translates to:
  /// **'Rejected'**
  String get statusRejected;

  /// No description provided for @reportsSent.
  ///
  /// In en, this message translates to:
  /// **'Reports Sent'**
  String get reportsSent;

  /// No description provided for @sentAt.
  ///
  /// In en, this message translates to:
  /// **'Sent: {time}'**
  String sentAt(String time);

  /// No description provided for @sampleReportNoDetails.
  ///
  /// In en, this message translates to:
  /// **'The contents of this earlier sample report are not available.'**
  String get sampleReportNoDetails;

  /// No description provided for @reportSentStep.
  ///
  /// In en, this message translates to:
  /// **'Report Sent'**
  String get reportSentStep;

  /// No description provided for @prepareReport.
  ///
  /// In en, this message translates to:
  /// **'Prepare Report'**
  String get prepareReport;

  /// No description provided for @prepareReportBody.
  ///
  /// In en, this message translates to:
  /// **'Document safety findings and add your pharmacist notes.'**
  String get prepareReportBody;

  /// No description provided for @findingAllergy.
  ///
  /// In en, this message translates to:
  /// **'Allergy risk identified'**
  String get findingAllergy;

  /// No description provided for @findingInteraction.
  ///
  /// In en, this message translates to:
  /// **'Interaction risk identified'**
  String get findingInteraction;

  /// No description provided for @findingDose.
  ///
  /// In en, this message translates to:
  /// **'Dose review needed'**
  String get findingDose;

  /// No description provided for @findingAlternative.
  ///
  /// In en, this message translates to:
  /// **'Suggest alternative: {drug}'**
  String findingAlternative(String drug);

  /// No description provided for @safetyFindings.
  ///
  /// In en, this message translates to:
  /// **'Safety Findings'**
  String get safetyFindings;

  /// No description provided for @pharmacistNotesHint.
  ///
  /// In en, this message translates to:
  /// **'Write your notes for the doctor…'**
  String get pharmacistNotesHint;

  /// No description provided for @selectDoctor.
  ///
  /// In en, this message translates to:
  /// **'Select Doctor'**
  String get selectDoctor;

  /// No description provided for @selectDoctorBody.
  ///
  /// In en, this message translates to:
  /// **'Choose a doctor to send the report for a clinical decision.'**
  String get selectDoctorBody;

  /// No description provided for @searchDoctor.
  ///
  /// In en, this message translates to:
  /// **'Search doctor name'**
  String get searchDoctor;

  /// No description provided for @reportToSend.
  ///
  /// In en, this message translates to:
  /// **'Report to Send'**
  String get reportToSend;

  /// No description provided for @reportToSendBody.
  ///
  /// In en, this message translates to:
  /// **'Safety findings and pharmacist notes'**
  String get reportToSendBody;

  /// No description provided for @prescriberNotOnRoshita.
  ///
  /// In en, this message translates to:
  /// **'Prescriber not on Roshita? Share a PDF summary instead.'**
  String get prescriberNotOnRoshita;

  /// No description provided for @exportPdf.
  ///
  /// In en, this message translates to:
  /// **'Export a PDF summary'**
  String get exportPdf;

  /// No description provided for @verifiedDoctor.
  ///
  /// In en, this message translates to:
  /// **'verified'**
  String get verifiedDoctor;

  /// No description provided for @prescriber.
  ///
  /// In en, this message translates to:
  /// **'Prescriber'**
  String get prescriber;

  /// No description provided for @toDoctor.
  ///
  /// In en, this message translates to:
  /// **'To: {name} · {specialty}'**
  String toDoctor(String name, String specialty);

  /// No description provided for @clinicalNotes.
  ///
  /// In en, this message translates to:
  /// **'Pharmacist Clinical Notes'**
  String get clinicalNotes;

  /// No description provided for @reviewedMedicationList.
  ///
  /// In en, this message translates to:
  /// **'Reviewed Medication List'**
  String get reviewedMedicationList;

  /// No description provided for @currentChip.
  ///
  /// In en, this message translates to:
  /// **'Current'**
  String get currentChip;

  /// No description provided for @prescriptionPhoto.
  ///
  /// In en, this message translates to:
  /// **'Prescription photo'**
  String get prescriptionPhoto;

  /// No description provided for @safetyReportAttachment.
  ///
  /// In en, this message translates to:
  /// **'Safety report · {count} critical'**
  String safetyReportAttachment(int count);

  /// No description provided for @patientProfile.
  ///
  /// In en, this message translates to:
  /// **'Patient profile'**
  String get patientProfile;

  /// No description provided for @forDoctorReviewBody.
  ///
  /// In en, this message translates to:
  /// **'This report shares relevant information only. The doctor alone makes the final clinical decision.'**
  String get forDoctorReviewBody;

  /// No description provided for @newFlagged.
  ///
  /// In en, this message translates to:
  /// **'New · flagged'**
  String get newFlagged;

  /// No description provided for @reportSentTo.
  ///
  /// In en, this message translates to:
  /// **'Your report has been sent to {name}.'**
  String reportSentTo(String name);

  /// No description provided for @doctorDecision.
  ///
  /// In en, this message translates to:
  /// **'Doctor Decision'**
  String get doctorDecision;

  /// No description provided for @patientRecordUpdated.
  ///
  /// In en, this message translates to:
  /// **'Patient record updated'**
  String get patientRecordUpdated;

  /// No description provided for @afterDecision.
  ///
  /// In en, this message translates to:
  /// **'After the decision'**
  String get afterDecision;

  /// No description provided for @pendingReviewNote.
  ///
  /// In en, this message translates to:
  /// **'Status: pending clinical review.'**
  String get pendingReviewNote;

  /// No description provided for @errorReportChanged.
  ///
  /// In en, this message translates to:
  /// **'The patient\'s record changed, so the safety report was updated. Review it before approving.'**
  String get errorReportChanged;

  /// No description provided for @viewMedicationDetails.
  ///
  /// In en, this message translates to:
  /// **'View Medication Details'**
  String get viewMedicationDetails;

  /// No description provided for @noMedicationsHere.
  ///
  /// In en, this message translates to:
  /// **'No medications here yet.'**
  String get noMedicationsHere;

  /// No description provided for @medicationDetails.
  ///
  /// In en, this message translates to:
  /// **'Medication Details'**
  String get medicationDetails;

  /// No description provided for @instructionsTitle.
  ///
  /// In en, this message translates to:
  /// **'Instructions'**
  String get instructionsTitle;

  /// No description provided for @takeDose.
  ///
  /// In en, this message translates to:
  /// **'Take {dose}, {times, plural, =1{once daily} =2{twice daily} other{{times} times daily}}.'**
  String takeDose(String dose, int times);

  /// No description provided for @takeDoseAfterMeals.
  ///
  /// In en, this message translates to:
  /// **'Take {dose}, {times, plural, =1{once daily} =2{twice daily} other{{times} times daily}} (after meals).'**
  String takeDoseAfterMeals(String dose, int times);

  /// No description provided for @untilDate.
  ///
  /// In en, this message translates to:
  /// **'Until {date}'**
  String untilDate(String date);

  /// No description provided for @dateRange.
  ///
  /// In en, this message translates to:
  /// **'{start} to {end}'**
  String dateRange(String start, String end);

  /// No description provided for @sideEffectsNote.
  ///
  /// In en, this message translates to:
  /// **'If you experience any side effects, contact your doctor.'**
  String get sideEffectsNote;

  /// No description provided for @addToReminder.
  ///
  /// In en, this message translates to:
  /// **'Add to Reminder'**
  String get addToReminder;

  /// No description provided for @prescriptionDetails.
  ///
  /// In en, this message translates to:
  /// **'Prescription Details'**
  String get prescriptionDetails;

  /// No description provided for @medicationsInPrescription.
  ///
  /// In en, this message translates to:
  /// **'Medications in this Prescription'**
  String get medicationsInPrescription;

  /// No description provided for @itemsCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 item} other{{count} items}}'**
  String itemsCount(int count);

  /// No description provided for @doctorAccount.
  ///
  /// In en, this message translates to:
  /// **'Doctor account'**
  String get doctorAccount;

  /// No description provided for @uploadSyndicateCard.
  ///
  /// In en, this message translates to:
  /// **'Upload syndicate card'**
  String get uploadSyndicateCard;

  /// No description provided for @doctorWhileYouWaitBody.
  ///
  /// In en, this message translates to:
  /// **'Incoming reports and clinical decisions stay locked until your licence is approved.'**
  String get doctorWhileYouWaitBody;

  /// No description provided for @reportsWaiting.
  ///
  /// In en, this message translates to:
  /// **'Reports waiting: {count}'**
  String reportsWaiting(int count);

  /// No description provided for @nameAndAge.
  ///
  /// In en, this message translates to:
  /// **'{name} · {age} years'**
  String nameAndAge(String name, int age);

  /// No description provided for @sharedPatients.
  ///
  /// In en, this message translates to:
  /// **'Patients'**
  String get sharedPatients;

  /// No description provided for @noSharedPatients.
  ///
  /// In en, this message translates to:
  /// **'No patient has shared a profile with you yet.'**
  String get noSharedPatients;

  /// No description provided for @grantedBy.
  ///
  /// In en, this message translates to:
  /// **'Granted by {name} · {time}'**
  String grantedBy(String name, String time);

  /// No description provided for @notCheckedList.
  ///
  /// In en, this message translates to:
  /// **'Not checked by the sample rules: {items}'**
  String notCheckedList(String items);

  /// No description provided for @missingDataList.
  ///
  /// In en, this message translates to:
  /// **'Missing from the record: {items}'**
  String missingDataList(String items);

  /// No description provided for @noSampleAlerts.
  ///
  /// In en, this message translates to:
  /// **'The sample rules raised no alert.'**
  String get noSampleAlerts;

  /// No description provided for @editPrescription.
  ///
  /// In en, this message translates to:
  /// **'Edit Prescription'**
  String get editPrescription;

  /// No description provided for @currentPrescriptionFromReport.
  ///
  /// In en, this message translates to:
  /// **'Current Prescription (From Report)'**
  String get currentPrescriptionFromReport;

  /// No description provided for @reset.
  ///
  /// In en, this message translates to:
  /// **'Reset'**
  String get reset;

  /// No description provided for @chipAllergy.
  ///
  /// In en, this message translates to:
  /// **'Allergy'**
  String get chipAllergy;

  /// No description provided for @chipInteraction.
  ///
  /// In en, this message translates to:
  /// **'Interaction'**
  String get chipInteraction;

  /// No description provided for @chipEdited.
  ///
  /// In en, this message translates to:
  /// **'Edited'**
  String get chipEdited;

  /// No description provided for @chipDoseChanged.
  ///
  /// In en, this message translates to:
  /// **'Dose changed'**
  String get chipDoseChanged;

  /// No description provided for @chipUnchanged.
  ///
  /// In en, this message translates to:
  /// **'Unchanged'**
  String get chipUnchanged;

  /// No description provided for @original.
  ///
  /// In en, this message translates to:
  /// **'Original'**
  String get original;

  /// No description provided for @recheckPassed.
  ///
  /// In en, this message translates to:
  /// **'Safety recheck passed'**
  String get recheckPassed;

  /// No description provided for @recheckWarnings.
  ///
  /// In en, this message translates to:
  /// **'Safety recheck found warnings'**
  String get recheckWarnings;

  /// No description provided for @recheckFailed.
  ///
  /// In en, this message translates to:
  /// **'Safety recheck failed'**
  String get recheckFailed;

  /// No description provided for @runSafetyRecheck.
  ///
  /// In en, this message translates to:
  /// **'Run Safety Recheck'**
  String get runSafetyRecheck;

  /// No description provided for @recheckDone.
  ///
  /// In en, this message translates to:
  /// **'The safety check ran again.'**
  String get recheckDone;

  /// No description provided for @rejectionReason.
  ///
  /// In en, this message translates to:
  /// **'Rejection Reason'**
  String get rejectionReason;

  /// No description provided for @changeAndApprove.
  ///
  /// In en, this message translates to:
  /// **'Change dose & approve'**
  String get changeAndApprove;

  /// No description provided for @changedTo.
  ///
  /// In en, this message translates to:
  /// **'{name} changed to {instructions}'**
  String changedTo(String name, String instructions);

  /// No description provided for @approveReportBody.
  ///
  /// In en, this message translates to:
  /// **'Apply the decision and update the patient\'s medications.'**
  String get approveReportBody;

  /// No description provided for @rejectReportBody.
  ///
  /// In en, this message translates to:
  /// **'Return it to the pharmacist for revision.'**
  String get rejectReportBody;

  /// No description provided for @submittedAt.
  ///
  /// In en, this message translates to:
  /// **'Submitted at'**
  String get submittedAt;

  /// No description provided for @doctorNoteLine.
  ///
  /// In en, this message translates to:
  /// **'Doctor: {note}'**
  String doctorNoteLine(String note);

  /// No description provided for @errorNotYourReport.
  ///
  /// In en, this message translates to:
  /// **'This report is not available to you.'**
  String get errorNotYourReport;

  /// No description provided for @errorNoOutcome.
  ///
  /// In en, this message translates to:
  /// **'Choose a clinical decision first.'**
  String get errorNoOutcome;

  /// No description provided for @errorNoChanges.
  ///
  /// In en, this message translates to:
  /// **'Change the prescription before saving it.'**
  String get errorNoChanges;

  /// No description provided for @errorWrongKindOfChange.
  ///
  /// In en, this message translates to:
  /// **'This change does not match the chosen decision. To replace a drug, choose Substitute drug.'**
  String get errorWrongKindOfChange;

  /// No description provided for @errorRecheckRequired.
  ///
  /// In en, this message translates to:
  /// **'The safety check changed. Review it, then confirm again.'**
  String get errorRecheckRequired;

  /// No description provided for @errorCriticalAlert.
  ///
  /// In en, this message translates to:
  /// **'The changed prescription has a critical alert and cannot be approved.'**
  String get errorCriticalAlert;

  /// No description provided for @doseAndFrequency.
  ///
  /// In en, this message translates to:
  /// **'Dose and frequency'**
  String get doseAndFrequency;

  /// No description provided for @errorRoleNotAllowed.
  ///
  /// In en, this message translates to:
  /// **'This kind of account can\'t be created here.'**
  String get errorRoleNotAllowed;

  /// No description provided for @verification.
  ///
  /// In en, this message translates to:
  /// **'Verification'**
  String get verification;

  /// No description provided for @verificationSubtitle.
  ///
  /// In en, this message translates to:
  /// **'All pharmacists'**
  String get verificationSubtitle;

  /// No description provided for @showPendingApplications.
  ///
  /// In en, this message translates to:
  /// **'Show pending applications'**
  String get showPendingApplications;

  /// No description provided for @searchNameOrLicence.
  ///
  /// In en, this message translates to:
  /// **'Search name or licence ID'**
  String get searchNameOrLicence;

  /// No description provided for @noApplications.
  ///
  /// In en, this message translates to:
  /// **'No applications here.'**
  String get noApplications;

  /// No description provided for @noMatchingApplication.
  ///
  /// In en, this message translates to:
  /// **'No application matches your search.'**
  String get noMatchingApplication;

  /// No description provided for @yesterday.
  ///
  /// In en, this message translates to:
  /// **'Yesterday'**
  String get yesterday;

  /// No description provided for @flagWaitingForPhoto.
  ///
  /// In en, this message translates to:
  /// **'Waiting for a new photo'**
  String get flagWaitingForPhoto;

  /// No description provided for @flagBlurryPhoto.
  ///
  /// In en, this message translates to:
  /// **'Licence photo blurry'**
  String get flagBlurryPhoto;

  /// No description provided for @flagNameMismatch.
  ///
  /// In en, this message translates to:
  /// **'Name doesn\'t match ID'**
  String get flagNameMismatch;

  /// No description provided for @flagNotInRegistry.
  ///
  /// In en, this message translates to:
  /// **'Not active in the register'**
  String get flagNotInRegistry;

  /// No description provided for @reviewApplicant.
  ///
  /// In en, this message translates to:
  /// **'Review applicant'**
  String get reviewApplicant;

  /// No description provided for @cardNotUploaded.
  ///
  /// In en, this message translates to:
  /// **'No picture is uploaded yet. This is a placeholder.'**
  String get cardNotUploaded;

  /// No description provided for @checkName.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get checkName;

  /// No description provided for @checkLicenceId.
  ///
  /// In en, this message translates to:
  /// **'Licence ID'**
  String get checkLicenceId;

  /// No description provided for @checkExpiry.
  ///
  /// In en, this message translates to:
  /// **'Expiry'**
  String get checkExpiry;

  /// No description provided for @checkRegistry.
  ///
  /// In en, this message translates to:
  /// **'Registry'**
  String get checkRegistry;

  /// No description provided for @checkMatches.
  ///
  /// In en, this message translates to:
  /// **'Matches'**
  String get checkMatches;

  /// No description provided for @checkMismatch.
  ///
  /// In en, this message translates to:
  /// **'Doesn\'t match'**
  String get checkMismatch;

  /// No description provided for @checkValid.
  ///
  /// In en, this message translates to:
  /// **'Valid'**
  String get checkValid;

  /// No description provided for @checkExpired.
  ///
  /// In en, this message translates to:
  /// **'Expired'**
  String get checkExpired;

  /// No description provided for @checkChecked.
  ///
  /// In en, this message translates to:
  /// **'Checked'**
  String get checkChecked;

  /// No description provided for @checkFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed'**
  String get checkFailed;

  /// No description provided for @checkNotChecked.
  ///
  /// In en, this message translates to:
  /// **'Not checked'**
  String get checkNotChecked;

  /// No description provided for @registryFound.
  ///
  /// In en, this message translates to:
  /// **'Found · active member'**
  String get registryFound;

  /// No description provided for @registryNotFound.
  ///
  /// In en, this message translates to:
  /// **'No active membership found'**
  String get registryNotFound;

  /// No description provided for @registryNotLookedUp.
  ///
  /// In en, this message translates to:
  /// **'Not looked up'**
  String get registryNotLookedUp;

  /// No description provided for @nothingCheckedWarning.
  ///
  /// In en, this message translates to:
  /// **'Nothing was checked automatically. Check the licence yourself before approving.'**
  String get nothingCheckedWarning;

  /// No description provided for @checksNotPassedWarning.
  ///
  /// In en, this message translates to:
  /// **'Not every check passed. Look into it before approving.'**
  String get checksNotPassedWarning;

  /// No description provided for @confirmCheckedMyself.
  ///
  /// In en, this message translates to:
  /// **'I have checked this licence myself.'**
  String get confirmCheckedMyself;

  /// No description provided for @noteToApplicant.
  ///
  /// In en, this message translates to:
  /// **'Reason for rejecting'**
  String get noteToApplicant;

  /// No description provided for @noteToApplicantHint.
  ///
  /// In en, this message translates to:
  /// **'Needed only to reject. Approving sends no note.'**
  String get noteToApplicantHint;

  /// No description provided for @askForClearerPhoto.
  ///
  /// In en, this message translates to:
  /// **'Ask for a clearer photo'**
  String get askForClearerPhoto;

  /// No description provided for @approveAccount.
  ///
  /// In en, this message translates to:
  /// **'Approve account'**
  String get approveAccount;

  /// No description provided for @rejectApplication.
  ///
  /// In en, this message translates to:
  /// **'Reject'**
  String get rejectApplication;

  /// No description provided for @accountApproved.
  ///
  /// In en, this message translates to:
  /// **'Account approved.'**
  String get accountApproved;

  /// No description provided for @applicationRejected.
  ///
  /// In en, this message translates to:
  /// **'Application rejected.'**
  String get applicationRejected;

  /// No description provided for @photoRequested.
  ///
  /// In en, this message translates to:
  /// **'A clearer photo was requested.'**
  String get photoRequested;

  /// No description provided for @noReviewNote.
  ///
  /// In en, this message translates to:
  /// **'No note was left.'**
  String get noReviewNote;

  /// No description provided for @navVerify.
  ///
  /// In en, this message translates to:
  /// **'Verify'**
  String get navVerify;

  /// No description provided for @administrator.
  ///
  /// In en, this message translates to:
  /// **'Administrator'**
  String get administrator;

  /// No description provided for @errorNotAdmin.
  ///
  /// In en, this message translates to:
  /// **'Only an administrator can do this.'**
  String get errorNotAdmin;

  /// No description provided for @errorUnknownApplicant.
  ///
  /// In en, this message translates to:
  /// **'This application is no longer available.'**
  String get errorUnknownApplicant;

  /// No description provided for @errorApplicantNotWaiting.
  ///
  /// In en, this message translates to:
  /// **'This application is not waiting for a decision.'**
  String get errorApplicantNotWaiting;

  /// No description provided for @errorApplicantNoteRequired.
  ///
  /// In en, this message translates to:
  /// **'Write why you are rejecting this application.'**
  String get errorApplicantNoteRequired;

  /// No description provided for @errorChecksNotConfirmed.
  ///
  /// In en, this message translates to:
  /// **'Confirm that you have checked this licence.'**
  String get errorChecksNotConfirmed;

  /// No description provided for @licenceRejectedChip.
  ///
  /// In en, this message translates to:
  /// **'Licence rejected'**
  String get licenceRejectedChip;

  /// No description provided for @licenceRejectedTitle.
  ///
  /// In en, this message translates to:
  /// **'Your licence was not approved'**
  String get licenceRejectedTitle;

  /// No description provided for @licenceRejectedBody.
  ///
  /// In en, this message translates to:
  /// **'Correct your details and send them again.'**
  String get licenceRejectedBody;

  /// No description provided for @newPhotoChip.
  ///
  /// In en, this message translates to:
  /// **'New photo needed'**
  String get newPhotoChip;

  /// No description provided for @newPhotoTitle.
  ///
  /// In en, this message translates to:
  /// **'We need a clearer photo'**
  String get newPhotoTitle;

  /// No description provided for @newPhotoBody.
  ///
  /// In en, this message translates to:
  /// **'Upload a clearer picture of your licence card and send it again.'**
  String get newPhotoBody;

  /// No description provided for @noteFromReviewer.
  ///
  /// In en, this message translates to:
  /// **'Note from the reviewer'**
  String get noteFromReviewer;

  /// No description provided for @filterAllRoles.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get filterAllRoles;

  /// No description provided for @suspend.
  ///
  /// In en, this message translates to:
  /// **'Suspend'**
  String get suspend;

  /// No description provided for @noMatchingDrug.
  ///
  /// In en, this message translates to:
  /// **'No medication matches.'**
  String get noMatchingDrug;

  /// No description provided for @errorNoConnection.
  ///
  /// In en, this message translates to:
  /// **'No connection. Check your internet and try again.'**
  String get errorNoConnection;

  /// No description provided for @errorTimeout.
  ///
  /// In en, this message translates to:
  /// **'The server took too long to respond. Please try again.'**
  String get errorTimeout;

  /// No description provided for @errorSessionExpired.
  ///
  /// In en, this message translates to:
  /// **'Your session has ended. Please log in again.'**
  String get errorSessionExpired;

  /// No description provided for @errorForbidden.
  ///
  /// In en, this message translates to:
  /// **'You don\'t have permission to do this.'**
  String get errorForbidden;

  /// No description provided for @errorNotFound.
  ///
  /// In en, this message translates to:
  /// **'This could not be found.'**
  String get errorNotFound;

  /// No description provided for @errorConflict.
  ///
  /// In en, this message translates to:
  /// **'This was changed elsewhere. Reload and try again.'**
  String get errorConflict;

  /// No description provided for @errorTooManyRequests.
  ///
  /// In en, this message translates to:
  /// **'Too many requests. Please wait a moment and try again.'**
  String get errorTooManyRequests;

  /// No description provided for @errorServiceUnavailable.
  ///
  /// In en, this message translates to:
  /// **'The service is unavailable right now. Please try again later.'**
  String get errorServiceUnavailable;

  /// No description provided for @errorUpdateRequired.
  ///
  /// In en, this message translates to:
  /// **'This version of Roshita is no longer supported. Please update the app.'**
  String get errorUpdateRequired;

  /// No description provided for @newReminder.
  ///
  /// In en, this message translates to:
  /// **'New Reminder'**
  String get newReminder;

  /// No description provided for @editReminder.
  ///
  /// In en, this message translates to:
  /// **'Edit Reminder'**
  String get editReminder;

  /// No description provided for @reminderMedicationLabel.
  ///
  /// In en, this message translates to:
  /// **'Medication'**
  String get reminderMedicationLabel;

  /// No description provided for @reminderMedicationHint.
  ///
  /// In en, this message translates to:
  /// **'Such as Amoxicillin 500 mg'**
  String get reminderMedicationHint;

  /// No description provided for @reminderDoseHint.
  ///
  /// In en, this message translates to:
  /// **'Such as 1 capsule'**
  String get reminderDoseHint;

  /// No description provided for @reminderQuickSetup.
  ///
  /// In en, this message translates to:
  /// **'Quick setup'**
  String get reminderQuickSetup;

  /// No description provided for @reminderQuickSetupNote.
  ///
  /// In en, this message translates to:
  /// **'Choose how often it is taken and the times are filled in for you. You can still change them.'**
  String get reminderQuickSetupNote;

  /// No description provided for @frequencyEvery12Hours.
  ///
  /// In en, this message translates to:
  /// **'Every 12 hours'**
  String get frequencyEvery12Hours;

  /// No description provided for @frequencyFourTimesDaily.
  ///
  /// In en, this message translates to:
  /// **'4 times a day'**
  String get frequencyFourTimesDaily;

  /// No description provided for @frequencyBedtime.
  ///
  /// In en, this message translates to:
  /// **'At bedtime'**
  String get frequencyBedtime;

  /// No description provided for @mealTimingLabel.
  ///
  /// In en, this message translates to:
  /// **'With food?'**
  String get mealTimingLabel;

  /// No description provided for @mealAnyTime.
  ///
  /// In en, this message translates to:
  /// **'Any time'**
  String get mealAnyTime;

  /// No description provided for @mealBeforeFood.
  ///
  /// In en, this message translates to:
  /// **'Before food'**
  String get mealBeforeFood;

  /// No description provided for @mealWithFood.
  ///
  /// In en, this message translates to:
  /// **'With food'**
  String get mealWithFood;

  /// No description provided for @mealAfterFood.
  ///
  /// In en, this message translates to:
  /// **'After food'**
  String get mealAfterFood;

  /// No description provided for @mealEmptyStomach.
  ///
  /// In en, this message translates to:
  /// **'Empty stomach'**
  String get mealEmptyStomach;

  /// No description provided for @mealBeforeFoodNote.
  ///
  /// In en, this message translates to:
  /// **'Times are 30 minutes before usual meal times.'**
  String get mealBeforeFoodNote;

  /// No description provided for @mealWithFoodNote.
  ///
  /// In en, this message translates to:
  /// **'Times are at usual meal times. Take the dose with the meal.'**
  String get mealWithFoodNote;

  /// No description provided for @mealAfterFoodNote.
  ///
  /// In en, this message translates to:
  /// **'Times are 30 minutes after usual meal times.'**
  String get mealAfterFoodNote;

  /// No description provided for @mealEmptyStomachNote.
  ///
  /// In en, this message translates to:
  /// **'Times are an hour before usual meal times. Wait before eating.'**
  String get mealEmptyStomachNote;

  /// No description provided for @doseSuggestionsLabel.
  ///
  /// In en, this message translates to:
  /// **'Suggested doses'**
  String get doseSuggestionsLabel;

  /// No description provided for @doseHalfTablet.
  ///
  /// In en, this message translates to:
  /// **'Half a tablet'**
  String get doseHalfTablet;

  /// No description provided for @doseMilliliters.
  ///
  /// In en, this message translates to:
  /// **'{amount} ml'**
  String doseMilliliters(String amount);

  /// No description provided for @doseDrops.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 drop} other{{count} drops}}'**
  String doseDrops(int count);

  /// No description provided for @dosePuffs.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 puff} other{{count} puffs}}'**
  String dosePuffs(int count);

  /// No description provided for @doseSachets.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 sachet} other{{count} sachets}}'**
  String doseSachets(int count);

  /// No description provided for @doseInjection.
  ///
  /// In en, this message translates to:
  /// **'1 injection'**
  String get doseInjection;

  /// No description provided for @doseApplyThin.
  ///
  /// In en, this message translates to:
  /// **'Apply a thin layer'**
  String get doseApplyThin;

  /// No description provided for @reminderFrequencyHint.
  ///
  /// In en, this message translates to:
  /// **'Choose how often'**
  String get reminderFrequencyHint;

  /// No description provided for @doseSuggestionHint.
  ///
  /// In en, this message translates to:
  /// **'Choose a suggested dose'**
  String get doseSuggestionHint;

  /// No description provided for @reminderTimesLabel.
  ///
  /// In en, this message translates to:
  /// **'Times'**
  String get reminderTimesLabel;

  /// No description provided for @addReminderTime.
  ///
  /// In en, this message translates to:
  /// **'Add a Time'**
  String get addReminderTime;

  /// No description provided for @removeReminderTime.
  ///
  /// In en, this message translates to:
  /// **'Remove this time'**
  String get removeReminderTime;

  /// No description provided for @reminderNoTimesNote.
  ///
  /// In en, this message translates to:
  /// **'Without a time the medication is kept as needed and no notification is sent.'**
  String get reminderNoTimesNote;

  /// No description provided for @saveReminder.
  ///
  /// In en, this message translates to:
  /// **'Save Reminder'**
  String get saveReminder;

  /// No description provided for @deleteReminder.
  ///
  /// In en, this message translates to:
  /// **'Delete Reminder'**
  String get deleteReminder;

  /// No description provided for @deleteReminderTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete this reminder?'**
  String get deleteReminderTitle;

  /// No description provided for @deleteReminderBody.
  ///
  /// In en, this message translates to:
  /// **'You will no longer be notified about {medication}.'**
  String deleteReminderBody(String medication);

  /// No description provided for @reminderSaved.
  ///
  /// In en, this message translates to:
  /// **'Reminder saved.'**
  String get reminderSaved;

  /// No description provided for @reminderDeleted.
  ///
  /// In en, this message translates to:
  /// **'Reminder deleted.'**
  String get reminderDeleted;

  /// No description provided for @reminderNotificationsDenied.
  ///
  /// In en, this message translates to:
  /// **'Notifications are off for Roshita, so reminders can\'t alert you. Turn them on in your device settings.'**
  String get reminderNotificationsDenied;

  /// No description provided for @reminderInexact.
  ///
  /// In en, this message translates to:
  /// **'Reminders may arrive a few minutes late. Allow \"Alarms & reminders\" for Roshita in your device settings for exact times.'**
  String get reminderInexact;

  /// No description provided for @remindersTurnedOff.
  ///
  /// In en, this message translates to:
  /// **'Medication reminders are turned off in notification settings, so none will be sent.'**
  String get remindersTurnedOff;

  /// No description provided for @openNotificationSettings.
  ///
  /// In en, this message translates to:
  /// **'Notification Settings'**
  String get openNotificationSettings;

  /// No description provided for @noRemindersYet.
  ///
  /// In en, this message translates to:
  /// **'No reminders yet. Add one to be notified when it\'s time for a dose.'**
  String get noRemindersYet;

  /// No description provided for @reminderNotificationTitle.
  ///
  /// In en, this message translates to:
  /// **'Time for your medication'**
  String get reminderNotificationTitle;

  /// No description provided for @reminderNotificationBody.
  ///
  /// In en, this message translates to:
  /// **'{medication} · {dose}'**
  String reminderNotificationBody(String medication, String dose);

  /// No description provided for @errorEmptyReminderMedication.
  ///
  /// In en, this message translates to:
  /// **'Enter the medication\'s name.'**
  String get errorEmptyReminderMedication;

  /// No description provided for @errorTooManyReminderTimes.
  ///
  /// In en, this message translates to:
  /// **'A reminder can have up to 12 times a day.'**
  String get errorTooManyReminderTimes;

  /// No description provided for @markTaken.
  ///
  /// In en, this message translates to:
  /// **'Mark as Taken'**
  String get markTaken;

  /// No description provided for @doseMarkedTaken.
  ///
  /// In en, this message translates to:
  /// **'Marked as taken.'**
  String get doseMarkedTaken;

  /// No description provided for @errorEmailNotVerified.
  ///
  /// In en, this message translates to:
  /// **'Your email address hasn\'t been verified yet. Open the link we sent you, or ask for a new one.'**
  String get errorEmailNotVerified;

  /// No description provided for @errorAwaitingApproval.
  ///
  /// In en, this message translates to:
  /// **'Your account is waiting for an administrator to approve your licence.'**
  String get errorAwaitingApproval;

  /// No description provided for @errorRegistrationRejected.
  ///
  /// In en, this message translates to:
  /// **'Your registration was rejected. Please contact the administrator.'**
  String get errorRegistrationRejected;

  /// No description provided for @errorLicenceRegistered.
  ///
  /// In en, this message translates to:
  /// **'This licence number is already registered.'**
  String get errorLicenceRegistered;

  /// No description provided for @errorEmptyCurrentPassword.
  ///
  /// In en, this message translates to:
  /// **'Enter your current password to change your email or password.'**
  String get errorEmptyCurrentPassword;

  /// No description provided for @errorSameEmail.
  ///
  /// In en, this message translates to:
  /// **'This is already your email address.'**
  String get errorSameEmail;

  /// No description provided for @resendVerificationEmail.
  ///
  /// In en, this message translates to:
  /// **'Resend Verification Email'**
  String get resendVerificationEmail;

  /// No description provided for @verifyEmailLinkBody.
  ///
  /// In en, this message translates to:
  /// **'We sent a link to {email}. Open it, then press the button on the page that opens to verify your address.'**
  String verifyEmailLinkBody(String email);

  /// No description provided for @verifyEmailNotSent.
  ///
  /// In en, this message translates to:
  /// **'Your account was created, but we couldn\'t send the verification email. Ask for a new one below.'**
  String get verifyEmailNotSent;

  /// No description provided for @awaitingApprovalNote.
  ///
  /// In en, this message translates to:
  /// **'After you verify your email, an administrator reviews your licence. You can log in once it is approved.'**
  String get awaitingApprovalNote;

  /// No description provided for @verifiedGoToLogin.
  ///
  /// In en, this message translates to:
  /// **'I\'ve Verified, Log In'**
  String get verifiedGoToLogin;

  /// No description provided for @resetLinkSentBody.
  ///
  /// In en, this message translates to:
  /// **'If a verified account uses {email}, we sent it a link to choose a new password. Open it, set the new password on that page, then log in.'**
  String resetLinkSentBody(String email);

  /// No description provided for @backToLogIn.
  ///
  /// In en, this message translates to:
  /// **'Back to Log In'**
  String get backToLogIn;

  /// No description provided for @sendResetLink.
  ///
  /// In en, this message translates to:
  /// **'Send Reset Link'**
  String get sendResetLink;

  /// No description provided for @linkResent.
  ///
  /// In en, this message translates to:
  /// **'If the account still needs it, a new link has been sent.'**
  String get linkResent;

  /// No description provided for @didntReceiveEmail.
  ///
  /// In en, this message translates to:
  /// **'Didn\'t receive the email?'**
  String get didntReceiveEmail;

  /// No description provided for @resendLink.
  ///
  /// In en, this message translates to:
  /// **'Resend link'**
  String get resendLink;

  /// No description provided for @currentPassword.
  ///
  /// In en, this message translates to:
  /// **'Current Password'**
  String get currentPassword;

  /// No description provided for @currentPasswordHint.
  ///
  /// In en, this message translates to:
  /// **'Needed to change your email or password'**
  String get currentPasswordHint;

  /// No description provided for @emailChangeLinkSent.
  ///
  /// In en, this message translates to:
  /// **'We sent a confirmation link to {email}. Your email changes when you open it.'**
  String emailChangeLinkSent(String email);

  /// No description provided for @passwordChangedLogInAgain.
  ///
  /// In en, this message translates to:
  /// **'Your password was changed. Please log in again.'**
  String get passwordChangedLogInAgain;

  /// No description provided for @takePrescribedDose.
  ///
  /// In en, this message translates to:
  /// **'Take {dose}, {frequency}, {route}.'**
  String takePrescribedDose(String dose, String frequency, String route);

  /// No description provided for @sinceDate.
  ///
  /// In en, this message translates to:
  /// **'Since {date}, with no end date'**
  String sinceDate(String date);

  /// No description provided for @aboutThisDrug.
  ///
  /// In en, this message translates to:
  /// **'About This Medication'**
  String get aboutThisDrug;

  /// No description provided for @drugBankSource.
  ///
  /// In en, this message translates to:
  /// **'From DrugBank. General information, not advice for you.'**
  String get drugBankSource;

  /// No description provided for @prescriptionCancelled.
  ///
  /// In en, this message translates to:
  /// **'Cancelled'**
  String get prescriptionCancelled;

  /// No description provided for @checkSafety.
  ///
  /// In en, this message translates to:
  /// **'Medication Safety Check'**
  String get checkSafety;

  /// No description provided for @accessCode.
  ///
  /// In en, this message translates to:
  /// **'Access Code'**
  String get accessCode;

  /// No description provided for @accessCodeNote.
  ///
  /// In en, this message translates to:
  /// **'Give this code to your pharmacist to open this prescription.'**
  String get accessCodeNote;

  /// No description provided for @codeCopied.
  ///
  /// In en, this message translates to:
  /// **'Code copied.'**
  String get codeCopied;

  /// No description provided for @copyCode.
  ///
  /// In en, this message translates to:
  /// **'Copy Code'**
  String get copyCode;

  /// No description provided for @safetyRisksFound.
  ///
  /// In en, this message translates to:
  /// **'Possible risks were found. Review each one with a doctor or pharmacist.'**
  String get safetyRisksFound;

  /// No description provided for @safetyNoKnownRisks.
  ///
  /// In en, this message translates to:
  /// **'No known risks were found. This is not proof that the medications are safe.'**
  String get safetyNoKnownRisks;

  /// No description provided for @safetyIncomplete.
  ///
  /// In en, this message translates to:
  /// **'Some checks could not be completed, so finding nothing there means nothing.'**
  String get safetyIncomplete;

  /// No description provided for @analyzedAt.
  ///
  /// In en, this message translates to:
  /// **'Checked {moment}'**
  String analyzedAt(String moment);

  /// No description provided for @missingInformation.
  ///
  /// In en, this message translates to:
  /// **'Missing'**
  String get missingInformation;

  /// No description provided for @patientReportedSeverity.
  ///
  /// In en, this message translates to:
  /// **'Patient says {severity}'**
  String patientReportedSeverity(String severity);

  /// No description provided for @checkDrugInteraction.
  ///
  /// In en, this message translates to:
  /// **'Drug interactions'**
  String get checkDrugInteraction;

  /// No description provided for @checkAllergy.
  ///
  /// In en, this message translates to:
  /// **'Allergies'**
  String get checkAllergy;

  /// No description provided for @checkMedicalCondition.
  ///
  /// In en, this message translates to:
  /// **'Medical conditions'**
  String get checkMedicalCondition;

  /// No description provided for @checkAge.
  ///
  /// In en, this message translates to:
  /// **'Age'**
  String get checkAge;

  /// No description provided for @checkPregnancy.
  ///
  /// In en, this message translates to:
  /// **'Pregnancy'**
  String get checkPregnancy;

  /// No description provided for @checkOther.
  ///
  /// In en, this message translates to:
  /// **'Other check'**
  String get checkOther;

  /// No description provided for @statusRisksDetected.
  ///
  /// In en, this message translates to:
  /// **'Risks found'**
  String get statusRisksDetected;

  /// No description provided for @statusNoKnownRisk.
  ///
  /// In en, this message translates to:
  /// **'No known risk'**
  String get statusNoKnownRisk;

  /// No description provided for @statusCouldNotComplete.
  ///
  /// In en, this message translates to:
  /// **'Not checked'**
  String get statusCouldNotComplete;

  /// No description provided for @statusNotApplicable.
  ///
  /// In en, this message translates to:
  /// **'Not applicable'**
  String get statusNotApplicable;

  /// No description provided for @findingKnownInteraction.
  ///
  /// In en, this message translates to:
  /// **'Known interaction'**
  String get findingKnownInteraction;

  /// No description provided for @findingExactAllergy.
  ///
  /// In en, this message translates to:
  /// **'Matches an allergy'**
  String get findingExactAllergy;

  /// No description provided for @findingPossibleAllergy.
  ///
  /// In en, this message translates to:
  /// **'May match an allergy'**
  String get findingPossibleAllergy;

  /// No description provided for @findingSourceMention.
  ///
  /// In en, this message translates to:
  /// **'Mentioned in the drug\'s information'**
  String get findingSourceMention;

  /// No description provided for @findingOther.
  ///
  /// In en, this message translates to:
  /// **'Finding'**
  String get findingOther;

  /// No description provided for @accessCodeForPatient.
  ///
  /// In en, this message translates to:
  /// **'Give this code to the patient. A pharmacist opens the prescription with it.'**
  String get accessCodeForPatient;

  /// No description provided for @addAsTyped.
  ///
  /// In en, this message translates to:
  /// **'Add \"{text}\"'**
  String addAsTyped(String text);

  /// No description provided for @ageYears.
  ///
  /// In en, this message translates to:
  /// **'{age, plural, =1{1 year old} other{{age} years old}}'**
  String ageYears(int age);

  /// No description provided for @alternatives.
  ///
  /// In en, this message translates to:
  /// **'Alternatives'**
  String get alternatives;

  /// No description provided for @approve.
  ///
  /// In en, this message translates to:
  /// **'Approve'**
  String get approve;

  /// No description provided for @assistantDisclaimerTitle.
  ///
  /// In en, this message translates to:
  /// **'Before you ask'**
  String get assistantDisclaimerTitle;

  /// No description provided for @assistantDisclaimerBody.
  ///
  /// In en, this message translates to:
  /// **'Your messages are sent to an external AI service. Roshi gives general information only, can\'t see your records, and is not a substitute for your doctor or pharmacist.'**
  String get assistantDisclaimerBody;

  /// No description provided for @iUnderstand.
  ///
  /// In en, this message translates to:
  /// **'I Understand'**
  String get iUnderstand;

  /// No description provided for @cancelPrescription.
  ///
  /// In en, this message translates to:
  /// **'Cancel Prescription'**
  String get cancelPrescription;

  /// No description provided for @cancellationReason.
  ///
  /// In en, this message translates to:
  /// **'Reason for cancelling'**
  String get cancellationReason;

  /// No description provided for @cancellationReasonHint.
  ///
  /// In en, this message translates to:
  /// **'Why is this prescription cancelled?'**
  String get cancellationReasonHint;

  /// No description provided for @prescriptionWasCancelled.
  ///
  /// In en, this message translates to:
  /// **'Prescription cancelled.'**
  String get prescriptionWasCancelled;

  /// No description provided for @chooseDate.
  ///
  /// In en, this message translates to:
  /// **'Choose a date'**
  String get chooseDate;

  /// No description provided for @choosePatientFirst.
  ///
  /// In en, this message translates to:
  /// **'Choose a linked patient first'**
  String get choosePatientFirst;

  /// No description provided for @dateOfBirth.
  ///
  /// In en, this message translates to:
  /// **'Date of Birth'**
  String get dateOfBirth;

  /// No description provided for @dispense.
  ///
  /// In en, this message translates to:
  /// **'Dispense'**
  String get dispense;

  /// No description provided for @dispensed.
  ///
  /// In en, this message translates to:
  /// **'Medications dispensed.'**
  String get dispensed;

  /// No description provided for @dispenseNote.
  ///
  /// In en, this message translates to:
  /// **'You can hand out part of a medication now and the rest later. The total can\'t exceed what was prescribed.'**
  String get dispenseNote;

  /// No description provided for @dispensingHistory.
  ///
  /// In en, this message translates to:
  /// **'Dispensing History'**
  String get dispensingHistory;

  /// No description provided for @nothingDispensedYet.
  ///
  /// In en, this message translates to:
  /// **'Nothing has been dispensed yet.'**
  String get nothingDispensedYet;

  /// No description provided for @doctorLicenceOptional.
  ///
  /// In en, this message translates to:
  /// **'Doctor\'s licence number (optional)'**
  String get doctorLicenceOptional;

  /// No description provided for @doctorName.
  ///
  /// In en, this message translates to:
  /// **'Prescribing doctor\'s name'**
  String get doctorName;

  /// No description provided for @doctorNameHint.
  ///
  /// In en, this message translates to:
  /// **'As written on the prescription'**
  String get doctorNameHint;

  /// No description provided for @doseAmount.
  ///
  /// In en, this message translates to:
  /// **'Dose'**
  String get doseAmount;

  /// No description provided for @doseUnitLabel.
  ///
  /// In en, this message translates to:
  /// **'Unit'**
  String get doseUnitLabel;

  /// No description provided for @drugBankMatched.
  ///
  /// In en, this message translates to:
  /// **'Matched to DrugBank {id}. It can be checked for interactions.'**
  String drugBankMatched(String id);

  /// No description provided for @durationDays.
  ///
  /// In en, this message translates to:
  /// **'{days, plural, =1{1 day} other{{days} days}}'**
  String durationDays(int days);

  /// No description provided for @durationDaysLabel.
  ///
  /// In en, this message translates to:
  /// **'Duration in days (optional)'**
  String get durationDaysLabel;

  /// No description provided for @errorMessageTooLong.
  ///
  /// In en, this message translates to:
  /// **'Messages can be up to 2000 characters.'**
  String get errorMessageTooLong;

  /// No description provided for @frequencyHint.
  ///
  /// In en, this message translates to:
  /// **'Such as Every 8 hours'**
  String get frequencyHint;

  /// No description provided for @frequencyFieldLabel.
  ///
  /// In en, this message translates to:
  /// **'How often'**
  String get frequencyFieldLabel;

  /// No description provided for @interactsWithOriginal.
  ///
  /// In en, this message translates to:
  /// **'Known interaction with the prescribed drug'**
  String get interactsWithOriginal;

  /// No description provided for @licenceApprovedByAdmin.
  ///
  /// In en, this message translates to:
  /// **'An administrator approved your licence.'**
  String get licenceApprovedByAdmin;

  /// No description provided for @linkPatientHint.
  ///
  /// In en, this message translates to:
  /// **'By the ID they show you'**
  String get linkPatientHint;

  /// No description provided for @linkRequestsSummary.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{None waiting} =1{1 waiting for you} other{{count} waiting for you}}'**
  String linkRequestsSummary(int count);

  /// No description provided for @medicationLabel.
  ///
  /// In en, this message translates to:
  /// **'Medication'**
  String get medicationLabel;

  /// No description provided for @noCandidatesFound.
  ///
  /// In en, this message translates to:
  /// **'None found.'**
  String get noCandidatesFound;

  /// No description provided for @noDrugBankMatch.
  ///
  /// In en, this message translates to:
  /// **'No DrugBank match for \"{query}\". You can still save it as written, but it can\'t be checked for interactions.'**
  String noDrugBankMatch(String query);

  /// No description provided for @noRecordedPrescriptions.
  ///
  /// In en, this message translates to:
  /// **'You haven\'t recorded any prescriptions yet.'**
  String get noRecordedPrescriptions;

  /// No description provided for @notAccessCode.
  ///
  /// In en, this message translates to:
  /// **'That isn\'t a prescription access code.'**
  String get notAccessCode;

  /// No description provided for @notesLabel.
  ///
  /// In en, this message translates to:
  /// **'Notes'**
  String get notesLabel;

  /// No description provided for @openPrescription.
  ///
  /// In en, this message translates to:
  /// **'Open Prescription'**
  String get openPrescription;

  /// No description provided for @openPrescriptionBody.
  ///
  /// In en, this message translates to:
  /// **'Enter the 12-character access code from the patient\'s app. Opening it lets you check and dispense it.'**
  String get openPrescriptionBody;

  /// No description provided for @openPrescriptionHint.
  ///
  /// In en, this message translates to:
  /// **'With the patient\'s access code'**
  String get openPrescriptionHint;

  /// No description provided for @otherIngredientTitle.
  ///
  /// In en, this message translates to:
  /// **'Different active ingredient'**
  String get otherIngredientTitle;

  /// No description provided for @patientDetails.
  ///
  /// In en, this message translates to:
  /// **'Patient'**
  String get patientDetails;

  /// No description provided for @patientEmail.
  ///
  /// In en, this message translates to:
  /// **'Patient\'s email'**
  String get patientEmail;

  /// No description provided for @patientHidden.
  ///
  /// In en, this message translates to:
  /// **'Patient'**
  String get patientHidden;

  /// No description provided for @patientLabel.
  ///
  /// In en, this message translates to:
  /// **'Patient'**
  String get patientLabel;

  /// No description provided for @patientMatchNote.
  ///
  /// In en, this message translates to:
  /// **'The patient must have a Roshita account with this email and date of birth.'**
  String get patientMatchNote;

  /// No description provided for @patientsCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{No patients yet} =1{1 patient} other{{count} patients}}'**
  String patientsCount(int count);

  /// No description provided for @prescribingDoctor.
  ///
  /// In en, this message translates to:
  /// **'Prescribing doctor'**
  String get prescribingDoctor;

  /// No description provided for @prescriptionDate.
  ///
  /// In en, this message translates to:
  /// **'Prescription date'**
  String get prescriptionDate;

  /// No description provided for @quantityLabel.
  ///
  /// In en, this message translates to:
  /// **'Quantity (optional)'**
  String get quantityLabel;

  /// No description provided for @quantityLeft.
  ///
  /// In en, this message translates to:
  /// **'{left} of {total} {unit} left'**
  String quantityLeft(String left, String total, String unit);

  /// No description provided for @quantityToDispense.
  ///
  /// In en, this message translates to:
  /// **'Quantity to hand out {unit}'**
  String quantityToDispense(String unit);

  /// No description provided for @quantityUnitLabel.
  ///
  /// In en, this message translates to:
  /// **'Counted in'**
  String get quantityUnitLabel;

  /// No description provided for @recordPrescription.
  ///
  /// In en, this message translates to:
  /// **'Record Prescription'**
  String get recordPrescription;

  /// No description provided for @recordPrescriptionHint.
  ///
  /// In en, this message translates to:
  /// **'From paper or an electronic copy'**
  String get recordPrescriptionHint;

  /// No description provided for @recordedPrescriptions.
  ///
  /// In en, this message translates to:
  /// **'Recorded Prescriptions'**
  String get recordedPrescriptions;

  /// No description provided for @recordedTodaySummary.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{None today} =1{1 today} other{{count} today}}'**
  String recordedTodaySummary(int count);

  /// No description provided for @reject.
  ///
  /// In en, this message translates to:
  /// **'Reject'**
  String get reject;

  /// No description provided for @routeInhaled.
  ///
  /// In en, this message translates to:
  /// **'Inhaled'**
  String get routeInhaled;

  /// No description provided for @routeInjection.
  ///
  /// In en, this message translates to:
  /// **'Injection'**
  String get routeInjection;

  /// No description provided for @routeLabel.
  ///
  /// In en, this message translates to:
  /// **'Route'**
  String get routeLabel;

  /// No description provided for @routeOral.
  ///
  /// In en, this message translates to:
  /// **'Oral'**
  String get routeOral;

  /// No description provided for @routeTopical.
  ///
  /// In en, this message translates to:
  /// **'Topical'**
  String get routeTopical;

  /// No description provided for @sameIngredientTitle.
  ///
  /// In en, this message translates to:
  /// **'Same active ingredient'**
  String get sameIngredientTitle;

  /// No description provided for @scanAccessCode.
  ///
  /// In en, this message translates to:
  /// **'Scan Access Code'**
  String get scanAccessCode;

  /// No description provided for @scanAccessCodeHint.
  ///
  /// In en, this message translates to:
  /// **'Point the camera at the QR code on the patient\'s prescription screen.'**
  String get scanAccessCodeHint;

  /// No description provided for @searchConditions.
  ///
  /// In en, this message translates to:
  /// **'Search conditions'**
  String get searchConditions;

  /// No description provided for @searchDrugBankHint.
  ///
  /// In en, this message translates to:
  /// **'Search DrugBank by name or brand'**
  String get searchDrugBankHint;

  /// No description provided for @sourceElectronic.
  ///
  /// In en, this message translates to:
  /// **'Electronic copy'**
  String get sourceElectronic;

  /// No description provided for @sourceLabelTitle.
  ///
  /// In en, this message translates to:
  /// **'Recorded from'**
  String get sourceLabelTitle;

  /// No description provided for @sourcePaper.
  ///
  /// In en, this message translates to:
  /// **'Paper'**
  String get sourcePaper;

  /// No description provided for @unverifiedDrug.
  ///
  /// In en, this message translates to:
  /// **'Not matched to DrugBank'**
  String get unverifiedDrug;

  /// No description provided for @unverifiedDrugNote.
  ///
  /// In en, this message translates to:
  /// **'Medications not matched to DrugBank can\'t be checked for interactions.'**
  String get unverifiedDrugNote;

  /// No description provided for @verifiedDrug.
  ///
  /// In en, this message translates to:
  /// **'Matched to DrugBank'**
  String get verifiedDrug;

  /// No description provided for @waitingToDispense.
  ///
  /// In en, this message translates to:
  /// **'Waiting to Dispense'**
  String get waitingToDispense;

  /// No description provided for @waitingToDispenseSummary.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{Nothing waiting} =1{1 prescription} other{{count} prescriptions}}'**
  String waitingToDispenseSummary(int count);

  /// No description provided for @walkInPatient.
  ///
  /// In en, this message translates to:
  /// **'Walk-in patient'**
  String get walkInPatient;

  /// No description provided for @writtenAs.
  ///
  /// In en, this message translates to:
  /// **'Written as {name}'**
  String writtenAs(String name);

  /// No description provided for @errorEmptyAccessCode.
  ///
  /// In en, this message translates to:
  /// **'Enter the prescription\'s access code.'**
  String get errorEmptyAccessCode;

  /// No description provided for @errorEmptyClaimCode.
  ///
  /// In en, this message translates to:
  /// **'Enter the claim code the pharmacist gave you.'**
  String get errorEmptyClaimCode;

  /// No description provided for @errorEmptyReason.
  ///
  /// In en, this message translates to:
  /// **'Write the reason.'**
  String get errorEmptyReason;

  /// No description provided for @errorReasonTooLong.
  ///
  /// In en, this message translates to:
  /// **'The reason is longer than 500 characters.'**
  String get errorReasonTooLong;

  /// No description provided for @errorInvalidDose.
  ///
  /// In en, this message translates to:
  /// **'Enter a dose greater than zero.'**
  String get errorInvalidDose;

  /// No description provided for @errorInvalidDuration.
  ///
  /// In en, this message translates to:
  /// **'Enter a duration of 1 to 3650 days, or leave it empty.'**
  String get errorInvalidDuration;

  /// No description provided for @errorInvalidQuantity.
  ///
  /// In en, this message translates to:
  /// **'Enter a quantity greater than zero, or leave it empty.'**
  String get errorInvalidQuantity;

  /// No description provided for @errorInvalidPrescriptionDate.
  ///
  /// In en, this message translates to:
  /// **'The prescription date can\'t be more than a day ahead or over five years ago.'**
  String get errorInvalidPrescriptionDate;

  /// No description provided for @errorMissingDateOfBirth.
  ///
  /// In en, this message translates to:
  /// **'Choose the patient\'s date of birth.'**
  String get errorMissingDateOfBirth;

  /// No description provided for @errorMissingDoctorName.
  ///
  /// In en, this message translates to:
  /// **'Enter the prescribing doctor\'s name.'**
  String get errorMissingDoctorName;

  /// No description provided for @errorMissingDoseUnit.
  ///
  /// In en, this message translates to:
  /// **'Enter the dose unit, such as mg.'**
  String get errorMissingDoseUnit;

  /// No description provided for @errorMissingDrugName.
  ///
  /// In en, this message translates to:
  /// **'Choose a medication or type its name.'**
  String get errorMissingDrugName;

  /// No description provided for @errorMissingFrequency.
  ///
  /// In en, this message translates to:
  /// **'Enter how often it is taken.'**
  String get errorMissingFrequency;

  /// No description provided for @errorMissingRoute.
  ///
  /// In en, this message translates to:
  /// **'Enter how it is taken, such as Oral.'**
  String get errorMissingRoute;

  /// No description provided for @errorNothingToDispense.
  ///
  /// In en, this message translates to:
  /// **'Enter a quantity for at least one medication.'**
  String get errorNothingToDispense;

  /// No description provided for @errorQuantityTooLarge.
  ///
  /// In en, this message translates to:
  /// **'That is more than what is left to dispense.'**
  String get errorQuantityTooLarge;

  /// No description provided for @errorTooManyItems.
  ///
  /// In en, this message translates to:
  /// **'A prescription can hold up to 50 medications.'**
  String get errorTooManyItems;

  /// No description provided for @notDispensed.
  ///
  /// In en, this message translates to:
  /// **'Not dispensed'**
  String get notDispensed;

  /// No description provided for @partiallyDispensed.
  ///
  /// In en, this message translates to:
  /// **'Partly dispensed'**
  String get partiallyDispensed;

  /// No description provided for @fullyDispensed.
  ///
  /// In en, this message translates to:
  /// **'Fully dispensed'**
  String get fullyDispensed;

  /// No description provided for @quantityNotSpecified.
  ///
  /// In en, this message translates to:
  /// **'No quantity prescribed'**
  String get quantityNotSpecified;

  /// No description provided for @sourceDoctor.
  ///
  /// In en, this message translates to:
  /// **'Written by the doctor'**
  String get sourceDoctor;

  /// No description provided for @sourceUnknown.
  ///
  /// In en, this message translates to:
  /// **'Unknown'**
  String get sourceUnknown;

  /// No description provided for @ringAsAlarm.
  ///
  /// In en, this message translates to:
  /// **'Ring like an alarm'**
  String get ringAsAlarm;

  /// No description provided for @ringAsAlarmNote.
  ///
  /// In en, this message translates to:
  /// **'Plays the alarm sound until you answer, even in silent mode, and shows over the lock screen.'**
  String get ringAsAlarmNote;

  /// No description provided for @snoozeAlarm.
  ///
  /// In en, this message translates to:
  /// **'Snooze 10 min'**
  String get snoozeAlarm;

  /// No description provided for @dismissAlarm.
  ///
  /// In en, this message translates to:
  /// **'Dismiss'**
  String get dismissAlarm;

  /// No description provided for @alarmSnoozed.
  ///
  /// In en, this message translates to:
  /// **'It will ring again in 10 minutes.'**
  String get alarmSnoozed;

  /// No description provided for @alarmChannelName.
  ///
  /// In en, this message translates to:
  /// **'Medication alarms'**
  String get alarmChannelName;

  /// No description provided for @reminderChannelName.
  ///
  /// In en, this message translates to:
  /// **'Medication reminders'**
  String get reminderChannelName;

  /// No description provided for @accessApprovedByPatient.
  ///
  /// In en, this message translates to:
  /// **'Access approved by the patient'**
  String get accessApprovedByPatient;

  /// No description provided for @accessApprovedSince.
  ///
  /// In en, this message translates to:
  /// **'Approved on {date}'**
  String accessApprovedSince(String date);

  /// No description provided for @accessDeclinedBody.
  ///
  /// In en, this message translates to:
  /// **'The patient declined your request to view their medical profile.'**
  String get accessDeclinedBody;

  /// No description provided for @accessRevokedBody.
  ///
  /// In en, this message translates to:
  /// **'Your access to this patient\'s medical profile has been revoked or is no longer active.'**
  String get accessRevokedBody;

  /// No description provided for @accessDurationTitle.
  ///
  /// In en, this message translates to:
  /// **'Until the patient ends it'**
  String get accessDurationTitle;

  /// No description provided for @accessDurationBody.
  ///
  /// In en, this message translates to:
  /// **'Once accepted you can open the profile until the patient revokes your access.'**
  String get accessDurationBody;

  /// No description provided for @accessNone.
  ///
  /// In en, this message translates to:
  /// **'No access'**
  String get accessNone;

  /// No description provided for @accessPending.
  ///
  /// In en, this message translates to:
  /// **'Waiting for the patient'**
  String get accessPending;

  /// No description provided for @accessRequests.
  ///
  /// In en, this message translates to:
  /// **'Access Requests'**
  String get accessRequests;

  /// No description provided for @accessRequestsScope.
  ///
  /// In en, this message translates to:
  /// **'Only requests sent since the app was opened are listed. Approved patients are in the Patients tab.'**
  String get accessRequestsScope;

  /// No description provided for @noAccessRequests.
  ///
  /// In en, this message translates to:
  /// **'No requests sent yet.'**
  String get noAccessRequests;

  /// No description provided for @activityRecorded.
  ///
  /// In en, this message translates to:
  /// **'Recorded'**
  String get activityRecorded;

  /// No description provided for @affectedMedications.
  ///
  /// In en, this message translates to:
  /// **'Medications'**
  String get affectedMedications;

  /// No description provided for @allChecksRan.
  ///
  /// In en, this message translates to:
  /// **'Every check ran. This does not prove the prescription is safe.'**
  String get allChecksRan;

  /// No description provided for @someChecksDidNotRun.
  ///
  /// In en, this message translates to:
  /// **'Some checks could not be completed.'**
  String get someChecksDidNotRun;

  /// No description provided for @alternativesComparison.
  ///
  /// In en, this message translates to:
  /// **'Alternatives Comparison'**
  String get alternativesComparison;

  /// No description provided for @approvedOn.
  ///
  /// In en, this message translates to:
  /// **'Approved on {date}'**
  String approvedOn(String date);

  /// No description provided for @approvedPatientsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Patients who share their profile with you'**
  String get approvedPatientsSubtitle;

  /// No description provided for @biologicalSex.
  ///
  /// In en, this message translates to:
  /// **'Sex'**
  String get biologicalSex;

  /// No description provided for @checkAccess.
  ///
  /// In en, this message translates to:
  /// **'Check My Access'**
  String get checkAccess;

  /// No description provided for @checkAgain.
  ///
  /// In en, this message translates to:
  /// **'Check Again'**
  String get checkAgain;

  /// No description provided for @checkNotRunBody.
  ///
  /// In en, this message translates to:
  /// **'This check could not be completed. Review it yourself.'**
  String get checkNotRunBody;

  /// No description provided for @checkTypeLabel.
  ///
  /// In en, this message translates to:
  /// **'Check'**
  String get checkTypeLabel;

  /// No description provided for @chipCancelled.
  ///
  /// In en, this message translates to:
  /// **'Cancelled'**
  String get chipCancelled;

  /// No description provided for @chipDispensed.
  ///
  /// In en, this message translates to:
  /// **'Dispensed'**
  String get chipDispensed;

  /// No description provided for @chipToDispense.
  ///
  /// In en, this message translates to:
  /// **'To dispense'**
  String get chipToDispense;

  /// No description provided for @comparisonOnly.
  ///
  /// In en, this message translates to:
  /// **'This lists what the drug database holds. It does not rank them or replace clinical judgment.'**
  String get comparisonOnly;

  /// No description provided for @dispensingRecorded.
  ///
  /// In en, this message translates to:
  /// **'Dispensing Recorded'**
  String get dispensingRecorded;

  /// No description provided for @dispensingRecordedBody.
  ///
  /// In en, this message translates to:
  /// **'The dispensing for {id} was recorded.'**
  String dispensingRecordedBody(String id);

  /// No description provided for @doctorFinalDecisionBody.
  ///
  /// In en, this message translates to:
  /// **'A medical professional decides whether an alternative is suitable.'**
  String get doctorFinalDecisionBody;

  /// No description provided for @drugCategories.
  ///
  /// In en, this message translates to:
  /// **'Categories'**
  String get drugCategories;

  /// No description provided for @drugSearchFailed.
  ///
  /// In en, this message translates to:
  /// **'The search could not be completed. Try again.'**
  String get drugSearchFailed;

  /// No description provided for @enterPatientId.
  ///
  /// In en, this message translates to:
  /// **'Enter Patient ID'**
  String get enterPatientId;

  /// No description provided for @patientIdHint.
  ///
  /// In en, this message translates to:
  /// **'Pharmacy ID from the patient\'s My ID screen'**
  String get patientIdHint;

  /// No description provided for @errorChooseMedication.
  ///
  /// In en, this message translates to:
  /// **'Choose the medication to replace.'**
  String get errorChooseMedication;

  /// No description provided for @errorEmptyPatientId.
  ///
  /// In en, this message translates to:
  /// **'Enter the patient ID.'**
  String get errorEmptyPatientId;

  /// No description provided for @errorInvalidPatientId.
  ///
  /// In en, this message translates to:
  /// **'That doesn\'t look like a patient ID.'**
  String get errorInvalidPatientId;

  /// No description provided for @errorNotOnServer.
  ///
  /// In en, this message translates to:
  /// **'This feature isn\'t available on the server yet.'**
  String get errorNotOnServer;

  /// No description provided for @indication.
  ///
  /// In en, this message translates to:
  /// **'Indication'**
  String get indication;

  /// No description provided for @mechanism.
  ///
  /// In en, this message translates to:
  /// **'How it works'**
  String get mechanism;

  /// No description provided for @medicalProfileTitle.
  ///
  /// In en, this message translates to:
  /// **'Medical Profile'**
  String get medicalProfileTitle;

  /// No description provided for @medicationsFromPrescriptions.
  ///
  /// In en, this message translates to:
  /// **'From prescriptions on Roshita. The patient may take other medicines.'**
  String get medicationsFromPrescriptions;

  /// No description provided for @noApprovedPatients.
  ///
  /// In en, this message translates to:
  /// **'No patient has approved your access yet.'**
  String get noApprovedPatients;

  /// No description provided for @noCurrentPrescribed.
  ///
  /// In en, this message translates to:
  /// **'No current medications in these prescriptions.'**
  String get noCurrentPrescribed;

  /// No description provided for @noFindingsIsNotSafety.
  ///
  /// In en, this message translates to:
  /// **'No findings were returned. This is not proof that the prescription is safe.'**
  String get noFindingsIsNotSafety;

  /// No description provided for @noMatchingPatient.
  ///
  /// In en, this message translates to:
  /// **'No patient matches.'**
  String get noMatchingPatient;

  /// No description provided for @noPrescriptionHistory.
  ///
  /// In en, this message translates to:
  /// **'No prescriptions to show.'**
  String get noPrescriptionHistory;

  /// No description provided for @noneInProfile.
  ///
  /// In en, this message translates to:
  /// **'None recorded in the profile'**
  String get noneInProfile;

  /// No description provided for @notCompletedCount.
  ///
  /// In en, this message translates to:
  /// **'{count} not completed'**
  String notCompletedCount(int count);

  /// No description provided for @risksCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{No findings returned} =1{1 risk found} other{{count} risks found}}'**
  String risksCount(int count);

  /// No description provided for @notProvided.
  ///
  /// In en, this message translates to:
  /// **'Not provided'**
  String get notProvided;

  /// No description provided for @notStated.
  ///
  /// In en, this message translates to:
  /// **'Not stated'**
  String get notStated;

  /// No description provided for @openMedicalProfile.
  ///
  /// In en, this message translates to:
  /// **'Open Medical Profile'**
  String get openMedicalProfile;

  /// No description provided for @patientAccess.
  ///
  /// In en, this message translates to:
  /// **'Patient Access'**
  String get patientAccess;

  /// No description provided for @patientConsentExplained.
  ///
  /// In en, this message translates to:
  /// **'The patient accepts or declines in the Roshita app. The server emails you their answer.'**
  String get patientConsentExplained;

  /// No description provided for @patientFactorLabel.
  ///
  /// In en, this message translates to:
  /// **'Patient factor'**
  String get patientFactorLabel;

  /// No description provided for @pendingConsentTitle.
  ///
  /// In en, this message translates to:
  /// **'Pending Patient Consent'**
  String get pendingConsentTitle;

  /// No description provided for @pendingConsentNoTime.
  ///
  /// In en, this message translates to:
  /// **'Waiting for the patient to accept in the Roshita app.'**
  String get pendingConsentNoTime;

  /// No description provided for @pharmacistPrescriptionsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Prescriptions you recorded'**
  String get pharmacistPrescriptionsSubtitle;

  /// No description provided for @pregnancyStatus.
  ///
  /// In en, this message translates to:
  /// **'Pregnancy'**
  String get pregnancyStatus;

  /// No description provided for @prescriptionLabel.
  ///
  /// In en, this message translates to:
  /// **'Prescription'**
  String get prescriptionLabel;

  /// No description provided for @prescriptionsByYou.
  ///
  /// In en, this message translates to:
  /// **'Prescriptions by you: {count}'**
  String prescriptionsByYou(int count);

  /// No description provided for @readOnlyHistory.
  ///
  /// In en, this message translates to:
  /// **'Read only'**
  String get readOnlyHistory;

  /// No description provided for @recordedOn.
  ///
  /// In en, this message translates to:
  /// **'Prescribed: {date}'**
  String recordedOn(String date);

  /// No description provided for @sentOn.
  ///
  /// In en, this message translates to:
  /// **'Sent: {date}'**
  String sentOn(String date);

  /// No description provided for @reportDetailsTitle.
  ///
  /// In en, this message translates to:
  /// **'Report Details'**
  String get reportDetailsTitle;

  /// No description provided for @requestAgainBody.
  ///
  /// In en, this message translates to:
  /// **'Send a new access request to the patient. The profile opens once they approve it.'**
  String get requestAgainBody;

  /// No description provided for @requestProfileForChecks.
  ///
  /// In en, this message translates to:
  /// **'Find the patient to request their profile for these checks'**
  String get requestProfileForChecks;

  /// No description provided for @safetyAlertDetail.
  ///
  /// In en, this message translates to:
  /// **'Safety Alert Detail'**
  String get safetyAlertDetail;

  /// No description provided for @safetyReportTitle.
  ///
  /// In en, this message translates to:
  /// **'Safety Report'**
  String get safetyReportTitle;

  /// No description provided for @saveAndCheck.
  ///
  /// In en, this message translates to:
  /// **'Save & Run Safety Check'**
  String get saveAndCheck;

  /// No description provided for @searchAlternativesTitle.
  ///
  /// In en, this message translates to:
  /// **'Search Alternatives'**
  String get searchAlternativesTitle;

  /// No description provided for @searchAlternativesSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Pick one drug to suggest, or two to compare.'**
  String get searchAlternativesSubtitle;

  /// No description provided for @searchPatientName.
  ///
  /// In en, this message translates to:
  /// **'Search patient name'**
  String get searchPatientName;

  /// No description provided for @selectedToCompare.
  ///
  /// In en, this message translates to:
  /// **'Selected'**
  String get selectedToCompare;

  /// No description provided for @severityLabel.
  ///
  /// In en, this message translates to:
  /// **'Severity'**
  String get severityLabel;

  /// No description provided for @findingSourceLabel.
  ///
  /// In en, this message translates to:
  /// **'Source'**
  String get findingSourceLabel;

  /// No description provided for @stepYouRequest.
  ///
  /// In en, this message translates to:
  /// **'You Request'**
  String get stepYouRequest;

  /// No description provided for @stepPatientConsent.
  ///
  /// In en, this message translates to:
  /// **'Patient Consent'**
  String get stepPatientConsent;

  /// No description provided for @stepAccessGranted.
  ///
  /// In en, this message translates to:
  /// **'Access Granted'**
  String get stepAccessGranted;

  /// No description provided for @tabMedications.
  ///
  /// In en, this message translates to:
  /// **'Medications'**
  String get tabMedications;

  /// No description provided for @typeIdInstead.
  ///
  /// In en, this message translates to:
  /// **'Type the ID instead'**
  String get typeIdInstead;

  /// No description provided for @typeToSearchDrugs.
  ///
  /// In en, this message translates to:
  /// **'Type a drug name to search.'**
  String get typeToSearchDrugs;

  /// No description provided for @shareIdNote.
  ///
  /// In en, this message translates to:
  /// **'Let a pharmacist scan the code or type this ID. It gives no access by itself.'**
  String get shareIdNote;

  /// No description provided for @forYourDoctor.
  ///
  /// In en, this message translates to:
  /// **'Give this number to your doctor.'**
  String get forYourDoctor;

  /// No description provided for @forPharmacies.
  ///
  /// In en, this message translates to:
  /// **'For pharmacies'**
  String get forPharmacies;

  /// No description provided for @pharmacyCodeNote.
  ///
  /// In en, this message translates to:
  /// **'A pharmacist scans this code or types this ID to find you. It gives no access by itself.'**
  String get pharmacyCodeNote;

  /// No description provided for @copyPharmacyId.
  ///
  /// In en, this message translates to:
  /// **'Copy pharmacy ID'**
  String get copyPharmacyId;

  /// No description provided for @pharmacyIdCopied.
  ///
  /// In en, this message translates to:
  /// **'Pharmacy ID copied.'**
  String get pharmacyIdCopied;

  /// No description provided for @pharmacistAccess.
  ///
  /// In en, this message translates to:
  /// **'Pharmacist Access'**
  String get pharmacistAccess;

  /// No description provided for @pharmacistAccessNote.
  ///
  /// In en, this message translates to:
  /// **'Choose which pharmacists can read your medical profile. Pull down to check for new requests.'**
  String get pharmacistAccessNote;

  /// No description provided for @pharmacistRequestsHeading.
  ///
  /// In en, this message translates to:
  /// **'Waiting for your answer'**
  String get pharmacistRequestsHeading;

  /// No description provided for @noPharmacistRequests.
  ///
  /// In en, this message translates to:
  /// **'No requests are waiting.'**
  String get noPharmacistRequests;

  /// No description provided for @authorizedPharmacistsHeading.
  ///
  /// In en, this message translates to:
  /// **'Pharmacists with access'**
  String get authorizedPharmacistsHeading;

  /// No description provided for @noAuthorizedPharmacists.
  ///
  /// In en, this message translates to:
  /// **'No pharmacist has access.'**
  String get noAuthorizedPharmacists;

  /// No description provided for @sharedIfAccepted.
  ///
  /// In en, this message translates to:
  /// **'If you accept, this pharmacist can see your date of birth, sex, pregnancy status, allergies, medical conditions and prescriptions until you remove them.'**
  String get sharedIfAccepted;

  /// No description provided for @pharmacistAskedOn.
  ///
  /// In en, this message translates to:
  /// **'Asked on {date}'**
  String pharmacistAskedOn(String date);

  /// No description provided for @accessSince.
  ///
  /// In en, this message translates to:
  /// **'Has access since {date}'**
  String accessSince(String date);

  /// No description provided for @acceptRequest.
  ///
  /// In en, this message translates to:
  /// **'Accept'**
  String get acceptRequest;

  /// No description provided for @declineRequest.
  ///
  /// In en, this message translates to:
  /// **'Reject'**
  String get declineRequest;

  /// No description provided for @removeAccess.
  ///
  /// In en, this message translates to:
  /// **'Remove access'**
  String get removeAccess;

  /// No description provided for @removeAccessQuestion.
  ///
  /// In en, this message translates to:
  /// **'Remove this pharmacist\'s access?'**
  String get removeAccessQuestion;

  /// No description provided for @removeAccessMessage.
  ///
  /// In en, this message translates to:
  /// **'{name} won\'t be able to read your medical profile any more.'**
  String removeAccessMessage(String name);

  /// No description provided for @removeAccessConfirm.
  ///
  /// In en, this message translates to:
  /// **'Remove'**
  String get removeAccessConfirm;

  /// No description provided for @pharmacistAccepted.
  ///
  /// In en, this message translates to:
  /// **'The pharmacist can now read your profile.'**
  String get pharmacistAccepted;

  /// No description provided for @pharmacistDeclined.
  ///
  /// In en, this message translates to:
  /// **'Request rejected.'**
  String get pharmacistDeclined;

  /// No description provided for @pharmacistAccessRemoved.
  ///
  /// In en, this message translates to:
  /// **'Access removed.'**
  String get pharmacistAccessRemoved;

  /// No description provided for @errorDoctorNumber.
  ///
  /// In en, this message translates to:
  /// **'That\'s not a pharmacy ID. Ask for the ID on their My ID screen, or scan its QR code.'**
  String get errorDoctorNumber;

  /// No description provided for @aboutApplicant.
  ///
  /// In en, this message translates to:
  /// **'About'**
  String get aboutApplicant;

  /// No description provided for @navErasure.
  ///
  /// In en, this message translates to:
  /// **'Erasure'**
  String get navErasure;

  /// No description provided for @erasureTitle.
  ///
  /// In en, this message translates to:
  /// **'Erasure Requests'**
  String get erasureTitle;

  /// No description provided for @erasureSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Walk-in patient details waiting to be erased'**
  String get erasureSubtitle;

  /// No description provided for @erasureNoDetailsNote.
  ///
  /// In en, this message translates to:
  /// **'The patient\'s personal details are never shown here.'**
  String get erasureNoDetailsNote;

  /// No description provided for @noErasureRequests.
  ///
  /// In en, this message translates to:
  /// **'No erasure requests are waiting.'**
  String get noErasureRequests;

  /// No description provided for @erasureRequestTitle.
  ///
  /// In en, this message translates to:
  /// **'Erasure Request'**
  String get erasureRequestTitle;

  /// No description provided for @erasureReasonLabel.
  ///
  /// In en, this message translates to:
  /// **'Reason'**
  String get erasureReasonLabel;

  /// No description provided for @erasureByPatient.
  ///
  /// In en, this message translates to:
  /// **'Asked by the patient'**
  String get erasureByPatient;

  /// No description provided for @erasureByGuardian.
  ///
  /// In en, this message translates to:
  /// **'Asked by a guardian'**
  String get erasureByGuardian;

  /// No description provided for @erasureConsentWithdrawn.
  ///
  /// In en, this message translates to:
  /// **'Consent withdrawn'**
  String get erasureConsentWithdrawn;

  /// No description provided for @erasedByItselfOn.
  ///
  /// In en, this message translates to:
  /// **'Erased automatically on {date}'**
  String erasedByItselfOn(String date);

  /// No description provided for @requestedLabel.
  ///
  /// In en, this message translates to:
  /// **'Requested'**
  String get requestedLabel;

  /// No description provided for @erasedLabel.
  ///
  /// In en, this message translates to:
  /// **'Erased'**
  String get erasedLabel;

  /// No description provided for @automaticErasureLabel.
  ///
  /// In en, this message translates to:
  /// **'Automatic erasure'**
  String get automaticErasureLabel;

  /// No description provided for @eraseDetails.
  ///
  /// In en, this message translates to:
  /// **'Erase personal details'**
  String get eraseDetails;

  /// No description provided for @eraseQuestion.
  ///
  /// In en, this message translates to:
  /// **'Erase these details?'**
  String get eraseQuestion;

  /// No description provided for @eraseWarning.
  ///
  /// In en, this message translates to:
  /// **'This removes the patient\'s name, birth date, guardian details and notes. The prescription and its history stay. It can\'t be undone.'**
  String get eraseWarning;

  /// No description provided for @eraseConfirm.
  ///
  /// In en, this message translates to:
  /// **'Erase'**
  String get eraseConfirm;

  /// No description provided for @detailsErased.
  ///
  /// In en, this message translates to:
  /// **'The personal details were erased.'**
  String get detailsErased;

  /// No description provided for @errorUnknownErasure.
  ///
  /// In en, this message translates to:
  /// **'This request is no longer waiting.'**
  String get errorUnknownErasure;

  /// No description provided for @errorAlreadyErased.
  ///
  /// In en, this message translates to:
  /// **'These details have already been erased.'**
  String get errorAlreadyErased;

  /// No description provided for @errorNoErasureReason.
  ///
  /// In en, this message translates to:
  /// **'Choose a reason for erasing.'**
  String get errorNoErasureReason;

  /// No description provided for @errorErasureNotConfirmed.
  ///
  /// In en, this message translates to:
  /// **'Confirm the erasing first.'**
  String get errorErasureNotConfirmed;

  /// No description provided for @allRoles.
  ///
  /// In en, this message translates to:
  /// **'All roles'**
  String get allRoles;

  /// No description provided for @statusUnknown.
  ///
  /// In en, this message translates to:
  /// **'Unknown status'**
  String get statusUnknown;

  /// No description provided for @reportsToReview.
  ///
  /// In en, this message translates to:
  /// **'Reports to Review'**
  String get reportsToReview;

  /// No description provided for @reportsToReviewHint.
  ///
  /// In en, this message translates to:
  /// **'Alternatives waiting for a decision'**
  String get reportsToReviewHint;

  /// No description provided for @reasonGivenLabel.
  ///
  /// In en, this message translates to:
  /// **'Reason given'**
  String get reasonGivenLabel;

  /// No description provided for @reportsWaitingCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{No reports waiting} =1{1 report waiting} other{{count} reports waiting}}'**
  String reportsWaitingCount(int count);

  /// No description provided for @reportsLoadFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t load. Tap to try again.'**
  String get reportsLoadFailed;

  /// No description provided for @reviewsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Alternatives waiting for your decision, the oldest first.'**
  String get reviewsSubtitle;

  /// No description provided for @noReviewsWaiting.
  ///
  /// In en, this message translates to:
  /// **'No reports are waiting for your decision.'**
  String get noReviewsWaiting;

  /// No description provided for @fromSender.
  ///
  /// In en, this message translates to:
  /// **'From {name}'**
  String fromSender(String name);

  /// No description provided for @reviewReportTitle.
  ///
  /// In en, this message translates to:
  /// **'Review Report'**
  String get reviewReportTitle;

  /// No description provided for @sentByLabel.
  ///
  /// In en, this message translates to:
  /// **'Sent by'**
  String get sentByLabel;

  /// No description provided for @alternativeKindLabel.
  ///
  /// In en, this message translates to:
  /// **'Kind'**
  String get alternativeKindLabel;

  /// No description provided for @helloName.
  ///
  /// In en, this message translates to:
  /// **'Hello, {name}'**
  String helloName(String name);

  /// No description provided for @howCanWeHelp.
  ///
  /// In en, this message translates to:
  /// **'How can we help you today?'**
  String get howCanWeHelp;

  /// No description provided for @quickActions.
  ///
  /// In en, this message translates to:
  /// **'Quick Actions'**
  String get quickActions;

  /// No description provided for @recentActivities.
  ///
  /// In en, this message translates to:
  /// **'Recent Activities'**
  String get recentActivities;

  /// No description provided for @noRecentActivity.
  ///
  /// In en, this message translates to:
  /// **'No reports or access requests to show yet.'**
  String get noRecentActivity;

  /// No description provided for @lastPrescriptionOn.
  ///
  /// In en, this message translates to:
  /// **'Last prescription {date}'**
  String lastPrescriptionOn(String date);

  /// No description provided for @accessRequestActivity.
  ///
  /// In en, this message translates to:
  /// **'Access Request'**
  String get accessRequestActivity;

  /// No description provided for @viewDetails2.
  ///
  /// In en, this message translates to:
  /// **'View details'**
  String get viewDetails2;

  /// No description provided for @findPatientPrompt.
  ///
  /// In en, this message translates to:
  /// **'Enter the patient’s ID, or scan their QR code.'**
  String get findPatientPrompt;

  /// No description provided for @patientNotFound.
  ///
  /// In en, this message translates to:
  /// **'Patient Not Found'**
  String get patientNotFound;

  /// No description provided for @patientNotFoundBody.
  ///
  /// In en, this message translates to:
  /// **'No patient found with this ID.'**
  String get patientNotFoundBody;

  /// No description provided for @sendRequest.
  ///
  /// In en, this message translates to:
  /// **'Send Request'**
  String get sendRequest;

  /// No description provided for @sentRequest.
  ///
  /// In en, this message translates to:
  /// **'Sent Request'**
  String get sentRequest;

  /// No description provided for @requestSentTitle.
  ///
  /// In en, this message translates to:
  /// **'Access Request Sent!'**
  String get requestSentTitle;

  /// No description provided for @requestSentBody.
  ///
  /// In en, this message translates to:
  /// **'Your request has been sent. The patient decides whether to share their profile.'**
  String get requestSentBody;

  /// No description provided for @patientProfileTitle.
  ///
  /// In en, this message translates to:
  /// **'Patient Profile'**
  String get patientProfileTitle;

  /// No description provided for @drugAlternativesTitle.
  ///
  /// In en, this message translates to:
  /// **'Drug Alternatives'**
  String get drugAlternativesTitle;

  /// No description provided for @enterDrugName.
  ///
  /// In en, this message translates to:
  /// **'Enter Drug Name'**
  String get enterDrugName;

  /// No description provided for @drugAlternativesPrompt.
  ///
  /// In en, this message translates to:
  /// **'Search for a drug and tap it to see its possible alternatives.'**
  String get drugAlternativesPrompt;

  /// No description provided for @findAlternatives.
  ///
  /// In en, this message translates to:
  /// **'Find alternatives'**
  String get findAlternatives;

  /// No description provided for @alternativeNotFound.
  ///
  /// In en, this message translates to:
  /// **'Alternative Not Found'**
  String get alternativeNotFound;

  /// No description provided for @alternativeNotFoundBody.
  ///
  /// In en, this message translates to:
  /// **'The drug database lists no alternative for this drug.'**
  String get alternativeNotFoundBody;

  /// No description provided for @drugNotFound.
  ///
  /// In en, this message translates to:
  /// **'Drug Not Found'**
  String get drugNotFound;

  /// No description provided for @drugNotFoundBody.
  ///
  /// In en, this message translates to:
  /// **'No drug in the database matches this name.'**
  String get drugNotFoundBody;

  /// No description provided for @alternativesFor.
  ///
  /// In en, this message translates to:
  /// **'Alternatives for {drug}'**
  String alternativesFor(String drug);

  /// No description provided for @drugGuideTitle.
  ///
  /// In en, this message translates to:
  /// **'Drug Guide'**
  String get drugGuideTitle;

  /// No description provided for @drugGuidePrompt.
  ///
  /// In en, this message translates to:
  /// **'Search for a drug to see its listed strengths and forms.'**
  String get drugGuidePrompt;

  /// No description provided for @noDoseAdvice.
  ///
  /// In en, this message translates to:
  /// **'Roshita does not recommend doses. This is what the drug database lists; the prescriber decides the dose.'**
  String get noDoseAdvice;

  /// No description provided for @listedForms.
  ///
  /// In en, this message translates to:
  /// **'Listed strengths and forms'**
  String get listedForms;

  /// No description provided for @noListedForms.
  ///
  /// In en, this message translates to:
  /// **'The database lists no products for this drug.'**
  String get noListedForms;

  /// No description provided for @drugInformationTitle.
  ///
  /// In en, this message translates to:
  /// **'Drug Information'**
  String get drugInformationTitle;

  /// No description provided for @drugDescription.
  ///
  /// In en, this message translates to:
  /// **'Description'**
  String get drugDescription;

  /// No description provided for @clinicalReviewTitle.
  ///
  /// In en, this message translates to:
  /// **'Clinical Review'**
  String get clinicalReviewTitle;

  /// No description provided for @searchPatientHint.
  ///
  /// In en, this message translates to:
  /// **'Search your records or the drug database'**
  String get searchPatientHint;

  /// No description provided for @searchPharmacistHint.
  ///
  /// In en, this message translates to:
  /// **'Search patients, prescriptions, reports or drugs'**
  String get searchPharmacistHint;

  /// No description provided for @scopeDrugs.
  ///
  /// In en, this message translates to:
  /// **'Drugs'**
  String get scopeDrugs;

  /// No description provided for @scopeMyMedication.
  ///
  /// In en, this message translates to:
  /// **'My Medication'**
  String get scopeMyMedication;

  /// No description provided for @searchPrescriptionsHint.
  ///
  /// In en, this message translates to:
  /// **'Search your prescriptions'**
  String get searchPrescriptionsHint;

  /// No description provided for @searchMedicationsHint.
  ///
  /// In en, this message translates to:
  /// **'Search your medication or the drugs'**
  String get searchMedicationsHint;

  /// No description provided for @searchNoResults.
  ///
  /// In en, this message translates to:
  /// **'No results found'**
  String get searchNoResults;

  /// No description provided for @searchNoResultsBody.
  ///
  /// In en, this message translates to:
  /// **'Try a different spelling or another filter.'**
  String get searchNoResultsBody;

  /// No description provided for @searchTypeMore.
  ///
  /// In en, this message translates to:
  /// **'Type at least {count} letters to search the drug database.'**
  String searchTypeMore(int count);

  /// No description provided for @searchNothingYet.
  ///
  /// In en, this message translates to:
  /// **'There is nothing to search here yet.'**
  String get searchNothingYet;

  /// No description provided for @findByIdInstead.
  ///
  /// In en, this message translates to:
  /// **'Find a patient by ID or QR code'**
  String get findByIdInstead;

  /// No description provided for @searchPatientsNote.
  ///
  /// In en, this message translates to:
  /// **'Only patients who approved you are listed.'**
  String get searchPatientsNote;

  /// No description provided for @addPrescription.
  ///
  /// In en, this message translates to:
  /// **'Add Prescription'**
  String get addPrescription;

  /// No description provided for @drugSearchSlow.
  ///
  /// In en, this message translates to:
  /// **'The drug database is slow to answer. Still searching…'**
  String get drugSearchSlow;

  /// No description provided for @accessGrantedSummary.
  ///
  /// In en, this message translates to:
  /// **'{name} let you view their medical profile.'**
  String accessGrantedSummary(String name);

  /// No description provided for @recordedPrescriptionTitle.
  ///
  /// In en, this message translates to:
  /// **'Prescription Added'**
  String get recordedPrescriptionTitle;

  /// No description provided for @recordedPrescriptionSummary.
  ///
  /// In en, this message translates to:
  /// **'A pharmacist added a prescription written by {name}.'**
  String recordedPrescriptionSummary(String name);

  /// No description provided for @dispensedTitle.
  ///
  /// In en, this message translates to:
  /// **'Medication Dispensed'**
  String get dispensedTitle;

  /// No description provided for @dispensedSummary.
  ///
  /// In en, this message translates to:
  /// **'{name} dispensed {drugs}.'**
  String dispensedSummary(String name, String drugs);

  /// No description provided for @prescriptionCancelledTitle.
  ///
  /// In en, this message translates to:
  /// **'Prescription Cancelled'**
  String get prescriptionCancelledTitle;

  /// No description provided for @prescriptionCancelledSummary.
  ///
  /// In en, this message translates to:
  /// **'A prescription for {drugs} was cancelled.'**
  String prescriptionCancelledSummary(String drugs);

  /// No description provided for @aDoctor.
  ///
  /// In en, this message translates to:
  /// **'A doctor'**
  String get aDoctor;

  /// No description provided for @aPharmacist.
  ///
  /// In en, this message translates to:
  /// **'A pharmacist'**
  String get aPharmacist;

  /// No description provided for @aPatient.
  ///
  /// In en, this message translates to:
  /// **'A patient'**
  String get aPatient;

  /// No description provided for @aMedication.
  ///
  /// In en, this message translates to:
  /// **'a medication'**
  String get aMedication;

  /// No description provided for @notificationsIncomplete.
  ///
  /// In en, this message translates to:
  /// **'Some updates couldn\'t be loaded. Pull down to try again.'**
  String get notificationsIncomplete;

  /// No description provided for @notificationOptions.
  ///
  /// In en, this message translates to:
  /// **'Notification options'**
  String get notificationOptions;

  /// No description provided for @markAsRead.
  ///
  /// In en, this message translates to:
  /// **'Mark as read'**
  String get markAsRead;

  /// No description provided for @markAllAsRead.
  ///
  /// In en, this message translates to:
  /// **'Mark all as read'**
  String get markAllAsRead;

  /// No description provided for @removeNotification.
  ///
  /// In en, this message translates to:
  /// **'Remove'**
  String get removeNotification;

  /// No description provided for @notificationRemoved.
  ///
  /// In en, this message translates to:
  /// **'Notification removed'**
  String get notificationRemoved;

  /// No description provided for @undo.
  ///
  /// In en, this message translates to:
  /// **'Undo'**
  String get undo;

  /// No description provided for @forDoctors.
  ///
  /// In en, this message translates to:
  /// **'For your doctor'**
  String get forDoctors;

  /// No description provided for @pharmacistAccessHint.
  ///
  /// In en, this message translates to:
  /// **'Choose who can read your medical profile'**
  String get pharmacistAccessHint;

  /// No description provided for @viewYourId.
  ///
  /// In en, this message translates to:
  /// **'View Your ID'**
  String get viewYourId;

  /// No description provided for @lastTakenLine.
  ///
  /// In en, this message translates to:
  /// **'{medication} • {when}'**
  String lastTakenLine(String medication, String when);

  /// No description provided for @everyDay.
  ///
  /// In en, this message translates to:
  /// **'Every day'**
  String get everyDay;

  /// No description provided for @forAPeriod.
  ///
  /// In en, this message translates to:
  /// **'For a period'**
  String get forAPeriod;

  /// No description provided for @reminderRepeatLabel.
  ///
  /// In en, this message translates to:
  /// **'Repeat'**
  String get reminderRepeatLabel;

  /// No description provided for @reminderEveryDayNote.
  ///
  /// In en, this message translates to:
  /// **'Reminds you every day until you turn it off.'**
  String get reminderEveryDayNote;

  /// No description provided for @periodStarts.
  ///
  /// In en, this message translates to:
  /// **'Starts'**
  String get periodStarts;

  /// No description provided for @periodEnds.
  ///
  /// In en, this message translates to:
  /// **'Ends'**
  String get periodEnds;

  /// No description provided for @reminderPeriodLine.
  ///
  /// In en, this message translates to:
  /// **'{start} – {end}'**
  String reminderPeriodLine(String start, String end);

  /// No description provided for @reminderEnded.
  ///
  /// In en, this message translates to:
  /// **'Ended on {date}'**
  String reminderEnded(String date);

  /// No description provided for @errorInvalidReminderPeriod.
  ///
  /// In en, this message translates to:
  /// **'The end date can\'t be before the start date.'**
  String get errorInvalidReminderPeriod;

  /// No description provided for @errorReminderPeriodTooLong.
  ///
  /// In en, this message translates to:
  /// **'A period can\'t be longer than a year.'**
  String get errorReminderPeriodTooLong;

  /// No description provided for @errorReminderPeriodEnded.
  ///
  /// In en, this message translates to:
  /// **'That period has already ended.'**
  String get errorReminderPeriodEnded;

  /// No description provided for @doseTakenTitle.
  ///
  /// In en, this message translates to:
  /// **'Dose taken'**
  String get doseTakenTitle;

  /// No description provided for @nextDoseOf.
  ///
  /// In en, this message translates to:
  /// **'Next dose of {medication}'**
  String nextDoseOf(String medication);

  /// No description provided for @noMoreDoses.
  ///
  /// In en, this message translates to:
  /// **'No more doses are scheduled for this medicine.'**
  String get noMoreDoses;

  /// No description provided for @otherMedicines.
  ///
  /// In en, this message translates to:
  /// **'Other medicines'**
  String get otherMedicines;

  /// No description provided for @dueNow.
  ///
  /// In en, this message translates to:
  /// **'Due now'**
  String get dueNow;

  /// No description provided for @doneLabel.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get doneLabel;

  /// No description provided for @viewAllTimes.
  ///
  /// In en, this message translates to:
  /// **'View all times'**
  String get viewAllTimes;

  /// No description provided for @tomorrowAt.
  ///
  /// In en, this message translates to:
  /// **'Tomorrow at {time}'**
  String tomorrowAt(String time);

  /// No description provided for @reminderSchedule.
  ///
  /// In en, this message translates to:
  /// **'Schedule'**
  String get reminderSchedule;

  /// No description provided for @scheduleToday.
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get scheduleToday;

  /// No description provided for @scheduleTomorrow.
  ///
  /// In en, this message translates to:
  /// **'Tomorrow'**
  String get scheduleTomorrow;

  /// No description provided for @doseNotTaken.
  ///
  /// In en, this message translates to:
  /// **'Not taken'**
  String get doseNotTaken;

  /// No description provided for @doseUpcoming.
  ///
  /// In en, this message translates to:
  /// **'Upcoming'**
  String get doseUpcoming;

  /// No description provided for @scheduleShowing.
  ///
  /// In en, this message translates to:
  /// **'Showing the next {count} days.'**
  String scheduleShowing(int count);

  /// No description provided for @scheduleTurnedOff.
  ///
  /// In en, this message translates to:
  /// **'This reminder is turned off, so none of these will ring.'**
  String get scheduleTurnedOff;

  /// No description provided for @scheduleNoTimes.
  ///
  /// In en, this message translates to:
  /// **'This medicine has no times, so it is taken as needed.'**
  String get scheduleNoTimes;

  /// No description provided for @viewSchedule.
  ///
  /// In en, this message translates to:
  /// **'View schedule'**
  String get viewSchedule;

  /// No description provided for @snoozeLabel.
  ///
  /// In en, this message translates to:
  /// **'Snooze'**
  String get snoozeLabel;

  /// No description provided for @snoozeFor.
  ///
  /// In en, this message translates to:
  /// **'Snooze for'**
  String get snoozeFor;

  /// No description provided for @snoozeMinutes.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 minute} other{{count} minutes}}'**
  String snoozeMinutes(int count);

  /// No description provided for @alarmSnoozedFor.
  ///
  /// In en, this message translates to:
  /// **'It will ring again in {duration}.'**
  String alarmSnoozedFor(String duration);

  /// No description provided for @skipDose.
  ///
  /// In en, this message translates to:
  /// **'Skip this dose'**
  String get skipDose;

  /// No description provided for @doseSkippedTitle.
  ///
  /// In en, this message translates to:
  /// **'Dose skipped'**
  String get doseSkippedTitle;

  /// No description provided for @doseSkippedStatus.
  ///
  /// In en, this message translates to:
  /// **'Skipped'**
  String get doseSkippedStatus;

  /// No description provided for @pauseReminders.
  ///
  /// In en, this message translates to:
  /// **'Pause all reminders'**
  String get pauseReminders;

  /// No description provided for @pauseRemindersNote.
  ///
  /// In en, this message translates to:
  /// **'Nothing rings until the day you choose.'**
  String get pauseRemindersNote;

  /// No description provided for @remindersPaused.
  ///
  /// In en, this message translates to:
  /// **'Reminders are paused'**
  String get remindersPaused;

  /// No description provided for @remindersResumeOn.
  ///
  /// In en, this message translates to:
  /// **'They ring again from {date}.'**
  String remindersResumeOn(String date);

  /// No description provided for @resumeNow.
  ///
  /// In en, this message translates to:
  /// **'Resume now'**
  String get resumeNow;

  /// No description provided for @remindersResumed.
  ///
  /// In en, this message translates to:
  /// **'Reminders are on again.'**
  String get remindersResumed;

  /// No description provided for @pauseUntilHelp.
  ///
  /// In en, this message translates to:
  /// **'Reminders ring again from'**
  String get pauseUntilHelp;

  /// No description provided for @remindersPausedUntil.
  ///
  /// In en, this message translates to:
  /// **'Reminders are paused, so nothing rings before {date}.'**
  String remindersPausedUntil(String date);

  /// No description provided for @errorInvalidReminderPause.
  ///
  /// In en, this message translates to:
  /// **'Choose a day after today, within a year.'**
  String get errorInvalidReminderPause;

  /// No description provided for @activeSessions.
  ///
  /// In en, this message translates to:
  /// **'Active sessions'**
  String get activeSessions;

  /// No description provided for @activeSessionsNote.
  ///
  /// In en, this message translates to:
  /// **'These are the devices your account is signed in on.'**
  String get activeSessionsNote;

  /// No description provided for @thisDevice.
  ///
  /// In en, this message translates to:
  /// **'This device'**
  String get thisDevice;

  /// No description provided for @unknownDevice.
  ///
  /// In en, this message translates to:
  /// **'Unknown device'**
  String get unknownDevice;

  /// No description provided for @lastActive.
  ///
  /// In en, this message translates to:
  /// **'Last active {when}'**
  String lastActive(String when);

  /// No description provided for @endSession.
  ///
  /// In en, this message translates to:
  /// **'End session'**
  String get endSession;

  /// No description provided for @endSessionTitle.
  ///
  /// In en, this message translates to:
  /// **'End this session?'**
  String get endSessionTitle;

  /// No description provided for @endSessionMessage.
  ///
  /// In en, this message translates to:
  /// **'That device will be signed out.'**
  String get endSessionMessage;

  /// No description provided for @sessionEnded.
  ///
  /// In en, this message translates to:
  /// **'Session ended.'**
  String get sessionEnded;

  /// No description provided for @logOutEverywhere.
  ///
  /// In en, this message translates to:
  /// **'Sign out of all devices'**
  String get logOutEverywhere;

  /// No description provided for @logOutEverywhereMessage.
  ///
  /// In en, this message translates to:
  /// **'Every device, this one included, will be signed out.'**
  String get logOutEverywhereMessage;

  /// No description provided for @prescriptionAddedSummary.
  ///
  /// In en, this message translates to:
  /// **'A new prescription was added to your account.'**
  String get prescriptionAddedSummary;

  /// No description provided for @accessRejectedTitle.
  ///
  /// In en, this message translates to:
  /// **'Access request declined'**
  String get accessRejectedTitle;

  /// No description provided for @accessRejectedSummary.
  ///
  /// In en, this message translates to:
  /// **'A patient declined your request to see their profile.'**
  String get accessRejectedSummary;

  /// No description provided for @accessRevokedTitle.
  ///
  /// In en, this message translates to:
  /// **'Access ended'**
  String get accessRevokedTitle;

  /// No description provided for @accessRevokedSummary.
  ///
  /// In en, this message translates to:
  /// **'A patient ended your access to their profile.'**
  String get accessRevokedSummary;

  /// No description provided for @newNotificationPush.
  ///
  /// In en, this message translates to:
  /// **'You have a new notification.'**
  String get newNotificationPush;

  /// No description provided for @activeIngredients.
  ///
  /// In en, this message translates to:
  /// **'Active ingredients: {names}'**
  String activeIngredients(String names);

  /// No description provided for @ingredientsNotAllChecked.
  ///
  /// In en, this message translates to:
  /// **'Some ingredients could not be matched to DrugBank, so the checks that need them are incomplete.'**
  String get ingredientsNotAllChecked;

  /// No description provided for @localMedicinesUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Local medicines are temporarily unavailable. Showing DrugBank drugs.'**
  String get localMedicinesUnavailable;

  /// No description provided for @errorRegistrationIncomplete.
  ///
  /// In en, this message translates to:
  /// **'Your registration is not finished. Add your professional details to complete it.'**
  String get errorRegistrationIncomplete;

  /// No description provided for @errorAccountLocked.
  ///
  /// In en, this message translates to:
  /// **'This account is locked for now. Please try again later.'**
  String get errorAccountLocked;

  /// No description provided for @errorGoogleRegistrationRequired.
  ///
  /// In en, this message translates to:
  /// **'No Roshita account uses this Google account yet.'**
  String get errorGoogleRegistrationRequired;

  /// No description provided for @errorAccountLinkingRequired.
  ///
  /// In en, this message translates to:
  /// **'An account with this email already exists. Log in with your email and password, then link Google in the account settings.'**
  String get errorAccountLinkingRequired;

  /// No description provided for @errorGoogleEmailNotVerified.
  ///
  /// In en, this message translates to:
  /// **'Google says this email address is not verified. Use another Google account, or log in with your email.'**
  String get errorGoogleEmailNotVerified;

  /// No description provided for @errorGoogleTokenInvalid.
  ///
  /// In en, this message translates to:
  /// **'Google sign-in could not be confirmed. Please try again.'**
  String get errorGoogleTokenInvalid;

  /// No description provided for @errorGoogleNotConfigured.
  ///
  /// In en, this message translates to:
  /// **'Sign in with Google is not available right now.'**
  String get errorGoogleNotConfigured;

  /// No description provided for @errorGoogleUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Google could not be reached to confirm your sign-in. Please try again later.'**
  String get errorGoogleUnavailable;

  /// No description provided for @errorGoogleAlreadyRegistered.
  ///
  /// In en, this message translates to:
  /// **'This Google account already has an account. Use Continue with Google to log in.'**
  String get errorGoogleAlreadyRegistered;

  /// No description provided for @errorGoogleLinkedElsewhere.
  ///
  /// In en, this message translates to:
  /// **'This Google account belongs to another Roshita account.'**
  String get errorGoogleLinkedElsewhere;

  /// No description provided for @errorAccountHasOtherGoogle.
  ///
  /// In en, this message translates to:
  /// **'This account is already linked to a different Google account.'**
  String get errorAccountHasOtherGoogle;

  /// No description provided for @errorRegistrationAlreadyCompleted.
  ///
  /// In en, this message translates to:
  /// **'This account has already finished its registration.'**
  String get errorRegistrationAlreadyCompleted;

  /// No description provided for @continueWithGoogle.
  ///
  /// In en, this message translates to:
  /// **'Continue with Google'**
  String get continueWithGoogle;

  /// No description provided for @orContinueWith.
  ///
  /// In en, this message translates to:
  /// **'Or Continue With'**
  String get orContinueWith;

  /// No description provided for @googleSignUp.
  ///
  /// In en, this message translates to:
  /// **'Create an account with Google'**
  String get googleSignUp;

  /// No description provided for @professionalDetails.
  ///
  /// In en, this message translates to:
  /// **'Professional details'**
  String get professionalDetails;

  /// No description provided for @googleLicenceNote.
  ///
  /// In en, this message translates to:
  /// **'Google confirms who you are. Add your licence so an administrator can verify it.'**
  String get googleLicenceNote;

  /// No description provided for @completeRegistration.
  ///
  /// In en, this message translates to:
  /// **'Complete registration'**
  String get completeRegistration;

  /// No description provided for @googleAwaitingApproval.
  ///
  /// In en, this message translates to:
  /// **'Registration complete. Your account is waiting for admin verification.'**
  String get googleAwaitingApproval;

  /// No description provided for @linkGoogleAccount.
  ///
  /// In en, this message translates to:
  /// **'Link Google account'**
  String get linkGoogleAccount;

  /// No description provided for @googleLinked.
  ///
  /// In en, this message translates to:
  /// **'Your Google account is now linked.'**
  String get googleLinked;

  /// No description provided for @googleAlreadyLinked.
  ///
  /// In en, this message translates to:
  /// **'This Google account is already linked.'**
  String get googleAlreadyLinked;

  /// No description provided for @navDashboard.
  ///
  /// In en, this message translates to:
  /// **'Dashboard'**
  String get navDashboard;

  /// No description provided for @navUsers.
  ///
  /// In en, this message translates to:
  /// **'Users'**
  String get navUsers;

  /// No description provided for @navMore.
  ///
  /// In en, this message translates to:
  /// **'More'**
  String get navMore;

  /// No description provided for @dashboardTitle.
  ///
  /// In en, this message translates to:
  /// **'Dashboard'**
  String get dashboardTitle;

  /// No description provided for @dashboardSubtitle.
  ///
  /// In en, this message translates to:
  /// **'How Roshita is being used.'**
  String get dashboardSubtitle;

  /// No description provided for @dashUsers.
  ///
  /// In en, this message translates to:
  /// **'Users'**
  String get dashUsers;

  /// No description provided for @dashActiveUsers.
  ///
  /// In en, this message translates to:
  /// **'Active users'**
  String get dashActiveUsers;

  /// No description provided for @dashWaitingReview.
  ///
  /// In en, this message translates to:
  /// **'Waiting for review'**
  String get dashWaitingReview;

  /// No description provided for @dashPatients.
  ///
  /// In en, this message translates to:
  /// **'Patients'**
  String get dashPatients;

  /// No description provided for @dashPharmacists.
  ///
  /// In en, this message translates to:
  /// **'Pharmacists'**
  String get dashPharmacists;

  /// No description provided for @dashPrescriptions.
  ///
  /// In en, this message translates to:
  /// **'Prescriptions'**
  String get dashPrescriptions;

  /// No description provided for @dashSuggestions.
  ///
  /// In en, this message translates to:
  /// **'Alternative suggestions'**
  String get dashSuggestions;

  /// No description provided for @dashStatusActive.
  ///
  /// In en, this message translates to:
  /// **'Active'**
  String get dashStatusActive;

  /// No description provided for @dashStatusCancelled.
  ///
  /// In en, this message translates to:
  /// **'Cancelled'**
  String get dashStatusCancelled;

  /// No description provided for @dashStatusPending.
  ///
  /// In en, this message translates to:
  /// **'Pending'**
  String get dashStatusPending;

  /// No description provided for @dashStatusApproved.
  ///
  /// In en, this message translates to:
  /// **'Approved'**
  String get dashStatusApproved;

  /// No description provided for @dashStatusRejected.
  ///
  /// In en, this message translates to:
  /// **'Rejected'**
  String get dashStatusRejected;

  /// No description provided for @chartNewUsers.
  ///
  /// In en, this message translates to:
  /// **'New patients and pharmacists per month'**
  String get chartNewUsers;

  /// No description provided for @chartDailyPrescriptions.
  ///
  /// In en, this message translates to:
  /// **'Prescriptions per day, last 30 days'**
  String get chartDailyPrescriptions;

  /// No description provided for @chartNoData.
  ///
  /// In en, this message translates to:
  /// **'Nothing to show yet.'**
  String get chartNoData;

  /// No description provided for @recentAdminActions.
  ///
  /// In en, this message translates to:
  /// **'Recent admin actions'**
  String get recentAdminActions;

  /// No description provided for @noAdminActions.
  ///
  /// In en, this message translates to:
  /// **'No actions yet.'**
  String get noAdminActions;

  /// No description provided for @dashLimitations.
  ///
  /// In en, this message translates to:
  /// **'What these figures do not cover'**
  String get dashLimitations;

  /// No description provided for @usersTitle.
  ///
  /// In en, this message translates to:
  /// **'Users'**
  String get usersTitle;

  /// No description provided for @usersSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Every account. Tap one to manage it.'**
  String get usersSubtitle;

  /// No description provided for @searchUsersHint.
  ///
  /// In en, this message translates to:
  /// **'Search name or email'**
  String get searchUsersHint;

  /// No description provided for @allStatuses.
  ///
  /// In en, this message translates to:
  /// **'All statuses'**
  String get allStatuses;

  /// No description provided for @accountActive.
  ///
  /// In en, this message translates to:
  /// **'Active'**
  String get accountActive;

  /// No description provided for @accountSuspended.
  ///
  /// In en, this message translates to:
  /// **'Suspended'**
  String get accountSuspended;

  /// No description provided for @accountDeactivated.
  ///
  /// In en, this message translates to:
  /// **'Deactivated'**
  String get accountDeactivated;

  /// No description provided for @noUsersFound.
  ///
  /// In en, this message translates to:
  /// **'No accounts match.'**
  String get noUsersFound;

  /// No description provided for @showMore.
  ///
  /// In en, this message translates to:
  /// **'Show more'**
  String get showMore;

  /// No description provided for @roleResearcher.
  ///
  /// In en, this message translates to:
  /// **'Researcher'**
  String get roleResearcher;

  /// No description provided for @suspendedUntilDate.
  ///
  /// In en, this message translates to:
  /// **'Suspended until {date}'**
  String suspendedUntilDate(String date);

  /// No description provided for @emailNotConfirmed.
  ///
  /// In en, this message translates to:
  /// **'Email not confirmed'**
  String get emailNotConfirmed;

  /// No description provided for @emailConfirmedLine.
  ///
  /// In en, this message translates to:
  /// **'Email confirmed'**
  String get emailConfirmedLine;

  /// No description provided for @signsInWithPassword.
  ///
  /// In en, this message translates to:
  /// **'Signs in with a password'**
  String get signsInWithPassword;

  /// No description provided for @signsInWithGoogle.
  ///
  /// In en, this message translates to:
  /// **'Signs in with Google'**
  String get signsInWithGoogle;

  /// No description provided for @hasPatientProfileLine.
  ///
  /// In en, this message translates to:
  /// **'Has a patient profile'**
  String get hasPatientProfileLine;

  /// No description provided for @professionalLicenceLine.
  ///
  /// In en, this message translates to:
  /// **'Licence {number} · {status}'**
  String professionalLicenceLine(String number, String status);

  /// No description provided for @accountDetailsTitle.
  ///
  /// In en, this message translates to:
  /// **'Account'**
  String get accountDetailsTitle;

  /// No description provided for @actionEditName.
  ///
  /// In en, this message translates to:
  /// **'Edit name'**
  String get actionEditName;

  /// No description provided for @actionSuspend.
  ///
  /// In en, this message translates to:
  /// **'Suspend'**
  String get actionSuspend;

  /// No description provided for @actionDeactivate.
  ///
  /// In en, this message translates to:
  /// **'Deactivate'**
  String get actionDeactivate;

  /// No description provided for @actionActivate.
  ///
  /// In en, this message translates to:
  /// **'Activate'**
  String get actionActivate;

  /// No description provided for @actionChangeRole.
  ///
  /// In en, this message translates to:
  /// **'Change role'**
  String get actionChangeRole;

  /// No description provided for @actionDeleteAccount.
  ///
  /// In en, this message translates to:
  /// **'Delete account'**
  String get actionDeleteAccount;

  /// No description provided for @userNameSaved.
  ///
  /// In en, this message translates to:
  /// **'Name saved.'**
  String get userNameSaved;

  /// No description provided for @userSuspendedDone.
  ///
  /// In en, this message translates to:
  /// **'Account suspended.'**
  String get userSuspendedDone;

  /// No description provided for @userDeactivatedDone.
  ///
  /// In en, this message translates to:
  /// **'Account deactivated.'**
  String get userDeactivatedDone;

  /// No description provided for @userActivatedDone.
  ///
  /// In en, this message translates to:
  /// **'Account activated.'**
  String get userActivatedDone;

  /// No description provided for @userRoleChangedDone.
  ///
  /// In en, this message translates to:
  /// **'Role changed.'**
  String get userRoleChangedDone;

  /// No description provided for @userDeletedDone.
  ///
  /// In en, this message translates to:
  /// **'Account deleted.'**
  String get userDeletedDone;

  /// No description provided for @adminFullName.
  ///
  /// In en, this message translates to:
  /// **'Full name'**
  String get adminFullName;

  /// No description provided for @reasonOptional.
  ///
  /// In en, this message translates to:
  /// **'Reason (optional)'**
  String get reasonOptional;

  /// No description provided for @suspendTitle.
  ///
  /// In en, this message translates to:
  /// **'Suspend account'**
  String get suspendTitle;

  /// No description provided for @suspendBody.
  ///
  /// In en, this message translates to:
  /// **'They are signed out everywhere and cannot sign in until this date.'**
  String get suspendBody;

  /// No description provided for @suspendUntilLabel.
  ///
  /// In en, this message translates to:
  /// **'Until'**
  String get suspendUntilLabel;

  /// No description provided for @chooseSuspensionDate.
  ///
  /// In en, this message translates to:
  /// **'Choose date'**
  String get chooseSuspensionDate;

  /// No description provided for @deactivateTitle.
  ///
  /// In en, this message translates to:
  /// **'Deactivate account?'**
  String get deactivateTitle;

  /// No description provided for @deactivateBody.
  ///
  /// In en, this message translates to:
  /// **'They are signed out everywhere and cannot sign in until you activate the account.'**
  String get deactivateBody;

  /// No description provided for @activateTitle.
  ///
  /// In en, this message translates to:
  /// **'Activate account?'**
  String get activateTitle;

  /// No description provided for @activateBody.
  ///
  /// In en, this message translates to:
  /// **'They can sign in again. Every device needs a new sign in.'**
  String get activateBody;

  /// No description provided for @changeRoleTitle.
  ///
  /// In en, this message translates to:
  /// **'Change role'**
  String get changeRoleTitle;

  /// No description provided for @changeRoleBody.
  ///
  /// In en, this message translates to:
  /// **'They are signed out. A pharmacist needs an approved profile.'**
  String get changeRoleBody;

  /// No description provided for @deleteAccountTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete this account?'**
  String get deleteAccountTitle;

  /// No description provided for @deleteAccountBody.
  ///
  /// In en, this message translates to:
  /// **'This cannot be undone. Prescriptions stay as anonymous research records. Type DELETE to confirm.'**
  String get deleteAccountBody;

  /// No description provided for @typeDeleteHint.
  ///
  /// In en, this message translates to:
  /// **'DELETE'**
  String get typeDeleteHint;

  /// No description provided for @confirmSuspend.
  ///
  /// In en, this message translates to:
  /// **'Suspend'**
  String get confirmSuspend;

  /// No description provided for @confirmDeactivate.
  ///
  /// In en, this message translates to:
  /// **'Deactivate'**
  String get confirmDeactivate;

  /// No description provided for @confirmActivate.
  ///
  /// In en, this message translates to:
  /// **'Activate'**
  String get confirmActivate;

  /// No description provided for @confirmChangeRole.
  ///
  /// In en, this message translates to:
  /// **'Change'**
  String get confirmChangeRole;

  /// No description provided for @confirmDelete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get confirmDelete;

  /// No description provided for @saveName.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get saveName;

  /// No description provided for @errorNameRequired.
  ///
  /// In en, this message translates to:
  /// **'Enter a name.'**
  String get errorNameRequired;

  /// No description provided for @errorInvalidSuspensionEnd.
  ///
  /// In en, this message translates to:
  /// **'Choose an end date in the future, within a year.'**
  String get errorInvalidSuspensionEnd;

  /// No description provided for @errorDeletionNotConfirmed.
  ///
  /// In en, this message translates to:
  /// **'Type DELETE to confirm.'**
  String get errorDeletionNotConfirmed;

  /// No description provided for @moreTitle.
  ///
  /// In en, this message translates to:
  /// **'More'**
  String get moreTitle;

  /// No description provided for @auditLogTitle.
  ///
  /// In en, this message translates to:
  /// **'Audit log'**
  String get auditLogTitle;

  /// No description provided for @auditLogSubtitle.
  ///
  /// In en, this message translates to:
  /// **'What administrators changed. It cannot be edited.'**
  String get auditLogSubtitle;

  /// No description provided for @allActions.
  ///
  /// In en, this message translates to:
  /// **'All actions'**
  String get allActions;

  /// No description provided for @auditUserActivated.
  ///
  /// In en, this message translates to:
  /// **'Account activated'**
  String get auditUserActivated;

  /// No description provided for @auditUserDeactivated.
  ///
  /// In en, this message translates to:
  /// **'Account deactivated'**
  String get auditUserDeactivated;

  /// No description provided for @auditUserSuspended.
  ///
  /// In en, this message translates to:
  /// **'Account suspended'**
  String get auditUserSuspended;

  /// No description provided for @auditUserRoleChanged.
  ///
  /// In en, this message translates to:
  /// **'Role changed'**
  String get auditUserRoleChanged;

  /// No description provided for @auditUserUpdated.
  ///
  /// In en, this message translates to:
  /// **'Name edited'**
  String get auditUserUpdated;

  /// No description provided for @auditUserDeleted.
  ///
  /// In en, this message translates to:
  /// **'Account deleted'**
  String get auditUserDeleted;

  /// No description provided for @auditBy.
  ///
  /// In en, this message translates to:
  /// **'By {name}'**
  String auditBy(String name);

  /// No description provided for @auditChange.
  ///
  /// In en, this message translates to:
  /// **'{previous} → {next}'**
  String auditChange(String previous, String next);

  /// No description provided for @noAuditEntries.
  ///
  /// In en, this message translates to:
  /// **'Nothing recorded yet.'**
  String get noAuditEntries;

  /// No description provided for @showCharts.
  ///
  /// In en, this message translates to:
  /// **'Show charts'**
  String get showCharts;

  /// No description provided for @hideCharts.
  ///
  /// In en, this message translates to:
  /// **'Hide charts'**
  String get hideCharts;

  /// No description provided for @maintenanceTitle.
  ///
  /// In en, this message translates to:
  /// **'Under maintenance'**
  String get maintenanceTitle;

  /// No description provided for @maintenanceBody.
  ///
  /// In en, this message translates to:
  /// **'Roshita is being worked on. Please try again in a little while.'**
  String get maintenanceBody;

  /// No description provided for @updateRequiredTitle.
  ///
  /// In en, this message translates to:
  /// **'Update Roshita'**
  String get updateRequiredTitle;

  /// No description provided for @latestVersionLine.
  ///
  /// In en, this message translates to:
  /// **'Latest version: {version}'**
  String latestVersionLine(String version);

  /// No description provided for @copyStoreLink.
  ///
  /// In en, this message translates to:
  /// **'Copy the store link'**
  String get copyStoreLink;

  /// No description provided for @storeLinkCopied.
  ///
  /// In en, this message translates to:
  /// **'Link copied'**
  String get storeLinkCopied;

  /// No description provided for @administratorSignIn.
  ///
  /// In en, this message translates to:
  /// **'Administrator sign in'**
  String get administratorSignIn;

  /// No description provided for @announcementsTitle.
  ///
  /// In en, this message translates to:
  /// **'Announcements'**
  String get announcementsTitle;

  /// No description provided for @announcementsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Send a message to users and see past ones.'**
  String get announcementsSubtitle;

  /// No description provided for @announcementTitle.
  ///
  /// In en, this message translates to:
  /// **'Announcement'**
  String get announcementTitle;

  /// No description provided for @newAnnouncement.
  ///
  /// In en, this message translates to:
  /// **'New announcement'**
  String get newAnnouncement;

  /// No description provided for @noAnnouncements.
  ///
  /// In en, this message translates to:
  /// **'Nothing has been announced yet.'**
  String get noAnnouncements;

  /// No description provided for @audienceAll.
  ///
  /// In en, this message translates to:
  /// **'Everyone'**
  String get audienceAll;

  /// No description provided for @sentToAudience.
  ///
  /// In en, this message translates to:
  /// **'Sent to: {audience}'**
  String sentToAudience(String audience);

  /// No description provided for @recipientsCount.
  ///
  /// In en, this message translates to:
  /// **'Recipients: {count}'**
  String recipientsCount(int count);

  /// No description provided for @announcementTitleLabel.
  ///
  /// In en, this message translates to:
  /// **'Title'**
  String get announcementTitleLabel;

  /// No description provided for @announcementBodyLabel.
  ///
  /// In en, this message translates to:
  /// **'Message'**
  String get announcementBodyLabel;

  /// No description provided for @sendAnnouncementTitle.
  ///
  /// In en, this message translates to:
  /// **'Send this announcement?'**
  String get sendAnnouncementTitle;

  /// No description provided for @sendAnnouncementBody.
  ///
  /// In en, this message translates to:
  /// **'It goes to: {audience}. It cannot be taken back.'**
  String sendAnnouncementBody(String audience);

  /// No description provided for @confirmSend.
  ///
  /// In en, this message translates to:
  /// **'Send'**
  String get confirmSend;

  /// No description provided for @announcementSent.
  ///
  /// In en, this message translates to:
  /// **'Sent. Recipients: {count}'**
  String announcementSent(int count);

  /// No description provided for @announcementAlreadySent.
  ///
  /// In en, this message translates to:
  /// **'This announcement was already sent.'**
  String get announcementAlreadySent;

  /// No description provided for @errorAnnouncementIncomplete.
  ///
  /// In en, this message translates to:
  /// **'Enter a title and a message.'**
  String get errorAnnouncementIncomplete;

  /// No description provided for @deliveryRecipients.
  ///
  /// In en, this message translates to:
  /// **'Recipients'**
  String get deliveryRecipients;

  /// No description provided for @deliveryRead.
  ///
  /// In en, this message translates to:
  /// **'Read'**
  String get deliveryRead;

  /// No description provided for @deliveryPushed.
  ///
  /// In en, this message translates to:
  /// **'Pushed to phone'**
  String get deliveryPushed;

  /// No description provided for @deliveryPending.
  ///
  /// In en, this message translates to:
  /// **'Waiting'**
  String get deliveryPending;

  /// No description provided for @deliveryNoPhone.
  ///
  /// In en, this message translates to:
  /// **'No phone registered'**
  String get deliveryNoPhone;

  /// No description provided for @deliveryFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed'**
  String get deliveryFailed;

  /// No description provided for @auditAnnouncementSent.
  ///
  /// In en, this message translates to:
  /// **'Announcement sent'**
  String get auditAnnouncementSent;

  /// No description provided for @auditPharmacistApproved.
  ///
  /// In en, this message translates to:
  /// **'Pharmacist approved'**
  String get auditPharmacistApproved;

  /// No description provided for @auditPharmacistRejected.
  ///
  /// In en, this message translates to:
  /// **'Pharmacist rejected'**
  String get auditPharmacistRejected;

  /// No description provided for @audienceSelected.
  ///
  /// In en, this message translates to:
  /// **'Selected users'**
  String get audienceSelected;

  /// No description provided for @chooseRecipients.
  ///
  /// In en, this message translates to:
  /// **'Choose users'**
  String get chooseRecipients;

  /// No description provided for @doneWithCount.
  ///
  /// In en, this message translates to:
  /// **'Done ({count})'**
  String doneWithCount(int count);

  /// No description provided for @recipientsSkipped.
  ///
  /// In en, this message translates to:
  /// **'Skipped, cannot sign in: {count}'**
  String recipientsSkipped(int count);

  /// No description provided for @errorNoRecipients.
  ///
  /// In en, this message translates to:
  /// **'Choose at least one user.'**
  String get errorNoRecipients;

  /// No description provided for @errorTooManyRecipients.
  ///
  /// In en, this message translates to:
  /// **'Choose no more than 500 users.'**
  String get errorTooManyRecipients;

  /// No description provided for @toDispenseCount.
  ///
  /// In en, this message translates to:
  /// **'To dispense: {count}'**
  String toDispenseCount(int count);

  /// No description provided for @errorUnsupportedAccount.
  ///
  /// In en, this message translates to:
  /// **'This kind of account is not available in this version.'**
  String get errorUnsupportedAccount;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['ar', 'en'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'ar':
      return AppLocalizationsAr();
    case 'en':
      return AppLocalizationsEn();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
