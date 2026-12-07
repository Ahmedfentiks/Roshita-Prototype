// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

  @override
  String get appName => 'روشيتا';

  @override
  String get splashTagline => 'رفيقك الصحي الذكي';

  @override
  String get comingSoon => 'هذه الميزة ستتوفر قريبًا.';

  @override
  String get somethingWentWrong => 'حدث خطأ ما. يرجى المحاولة مرة أخرى.';

  @override
  String get retry => 'إعادة المحاولة';

  @override
  String get skip => 'تخطي';

  @override
  String get next => 'التالي';

  @override
  String get back => 'رجوع';

  @override
  String get onboardingOrganizedTitle => 'رعايتك الصحية، منظّمة';

  @override
  String get onboardingOrganizedBody =>
      'أدر وتابع بسهولة جميع وصفاتك الطبية وسجلاتك الصحية ومواعيد أدويتك في مكان واحد';

  @override
  String get onboardingPrescriptionsTitle => 'افهم وصفاتك الطبية';

  @override
  String get onboardingPrescriptionsBody =>
      'لا مزيد من خط اليد المربك. احصل على جداول جرعات واضحة وتذكيرات بإعادة الصرف وإرشادات صيدلانية موثّقة.';

  @override
  String get illustrationVerified => 'موثّقة';

  @override
  String get illustrationDrugName => 'أموكسيسيلين';

  @override
  String get illustrationDrugStrength => '500 ملغ';

  @override
  String get illustrationDosage => 'كبسولة واحدة  •  مرتان يوميًا (كل 12 ساعة)';

  @override
  String get illustrationTakeWithFood => 'مع الطعام';

  @override
  String get illustrationFullGlass => 'كوب ماء كامل';

  @override
  String get selectYourRole => 'اختر دورك';

  @override
  String get rolePatient => 'مريض';

  @override
  String get rolePharmacist => 'صيدلي';

  @override
  String get signUp => 'إنشاء حساب';

  @override
  String get logIn => 'تسجيل الدخول';

  @override
  String get welcomeBack => 'مرحبًا بعودتك';

  @override
  String get emailAddress => 'البريد الإلكتروني';

  @override
  String get emailHint => 'name@example.com';

  @override
  String get password => 'كلمة المرور';

  @override
  String get passwordHint => 'أدخل كلمة المرور';

  @override
  String get rememberMe => 'تذكرني';

  @override
  String get forgotPasswordLink => 'نسيت كلمة المرور؟';

  @override
  String get noAccountQuestion => 'ليس لديك حساب؟';

  @override
  String get haveAccountQuestion => 'لديك حساب بالفعل؟';

  @override
  String get logInLink => 'تسجيل الدخول';

  @override
  String get joinRoshita => 'انضم إلى روشيتا';

  @override
  String get fullName => 'الاسم الكامل';

  @override
  String get fullNameHint => 'أدخل اسمك الكامل';

  @override
  String get createPassword => 'إنشاء كلمة مرور';

  @override
  String get agreePrefix => 'أوافق على ';

  @override
  String get termsOfServices => 'شروط الخدمة';

  @override
  String get agreeAnd => ' و';

  @override
  String get privacyPolicy => 'سياسة الخصوصية';

  @override
  String get createAccount => 'إنشاء الحساب';

  @override
  String get showPassword => 'إظهار كلمة المرور';

  @override
  String get hidePassword => 'إخفاء كلمة المرور';

  @override
  String get errorIncorrectPassword => 'كلمة المرور غير صحيحة. حاول مرة أخرى.';

  @override
  String get errorAccountNotFound =>
      'لا يوجد حساب بهذا البريد الإلكتروني. سجّل لإنشاء حساب جديد.';

  @override
  String get errorEmailRegistered =>
      'هذا البريد الإلكتروني مسجّل بالفعل. يرجى تسجيل الدخول.';

  @override
  String get errorInvalidEmail => 'يرجى إدخال بريد إلكتروني صحيح.';

  @override
  String get errorWeakPassword =>
      'يجب أن تتكون كلمة المرور من ٨ أحرف على الأقل وتحتوي على حرف كبير وحرف صغير ورقم ورمز.';

  @override
  String get errorEmptyName => 'يرجى إدخال اسمك الكامل.';

  @override
  String get errorEmptyPassword => 'يرجى إدخال كلمة المرور.';

  @override
  String get errorTermsNotAccepted =>
      'يرجى الموافقة على شروط الخدمة وسياسة الخصوصية.';

  @override
  String get errorPasswordMismatch => 'كلمتا المرور غير متطابقتين.';

  @override
  String get errorInvalidCode => 'الرمز غير صحيح. تحقّق منه وحاول مرة أخرى.';

  @override
  String get accountRecovery => 'استعادة الحساب';

  @override
  String get forgotPasswordTitle => 'هل نسيت كلمة المرور؟';

  @override
  String get forgotPasswordBody =>
      'أدخل بريدك الإلكتروني المؤكد وسنرسل إليك رابطًا لاختيار كلمة مرور جديدة.';

  @override
  String get registeredEmailAddress => 'البريد الإلكتروني المسجّل';

  @override
  String get sendVerificationCode => 'إرسال رمز التحقق';

  @override
  String get checkYourEmail => 'تحقّق من بريدك';

  @override
  String get enterCodeSent => 'أدخل الرمز المرسل إلى بريدك الإلكتروني';

  @override
  String get didntReceiveCode => 'لم يصلك الرمز؟';

  @override
  String get resendCode => 'إعادة إرسال الرمز';

  @override
  String resendIn(String time) {
    return 'إعادة الإرسال بعد $time';
  }

  @override
  String get codeResent => 'تم إرسال رمز جديد.';

  @override
  String get verificationCode => 'رمز التحقق';

  @override
  String get createNewPassword => 'إنشاء كلمة مرور جديدة';

  @override
  String get enterNewPassword => 'أدخل كلمة المرور الجديدة';

  @override
  String get newPassword => 'كلمة المرور الجديدة';

  @override
  String get confirmNewPassword => 'تأكيد كلمة المرور الجديدة';

  @override
  String get resetPassword => 'تغيير كلمة المرور';

  @override
  String get passwordResetDone =>
      'تم تغيير كلمة المرور. سجّل الدخول بكلمة المرور الجديدة.';

  @override
  String stepOf(int step, int total) {
    return 'الخطوة $step من $total';
  }

  @override
  String get aboutYouTitle => 'حدّثنا عن نفسك';

  @override
  String get aboutYouBody => 'ساعدنا على تخصيص تجربتك';

  @override
  String get age => 'العمر';

  @override
  String get increaseAge => 'زيادة العمر';

  @override
  String get decreaseAge => 'إنقاص العمر';

  @override
  String get gender => 'الجنس';

  @override
  String get male => 'ذكر';

  @override
  String get female => 'أنثى';

  @override
  String get arePregnant => 'هل أنتِ حامل؟';

  @override
  String get yes => 'نعم';

  @override
  String get no => 'لا';

  @override
  String get medicalConditionsTitle => 'حالاتك المرضية';

  @override
  String get medicalConditionsBody => 'اختر الحالات التي تعاني منها';

  @override
  String get conditionDiabetes => 'السكري';

  @override
  String get conditionHypertension => 'ارتفاع ضغط الدم';

  @override
  String get conditionAsthma => 'الربو';

  @override
  String get conditionKidneyDisease => 'أمراض الكلى';

  @override
  String get conditionHeartDisease => 'أمراض القلب';

  @override
  String get conditionThyroid => 'الغدة الدرقية';

  @override
  String get addOtherCondition => 'إضافة حالة أخرى';

  @override
  String get conditionName => 'اسم الحالة';

  @override
  String get add => 'إضافة';

  @override
  String get cancel => 'إلغاء';

  @override
  String get allergiesTitle => 'هل لديك حساسية؟';

  @override
  String get allergiesBody => 'أخبرنا بأي حساسية تجاه الأدوية';

  @override
  String get searchOrAddAllergy => 'ابحث أو أضف حساسية...';

  @override
  String get currentMedicationsTitle => 'أدويتك الحالية';

  @override
  String get currentMedicationsBody => 'أضف الأدوية التي تتناولها حاليًا';

  @override
  String get searchOrAddMedication => 'ابحث أو أضف دواء...';

  @override
  String get finish => 'إنهاء';

  @override
  String get save => 'حفظ';

  @override
  String removeItem(String item) {
    return 'إزالة $item';
  }

  @override
  String get goodMorning => 'صباح الخير،';

  @override
  String get goodAfternoon => 'طاب نهارك،';

  @override
  String get goodEvening => 'مساء الخير،';

  @override
  String greetingName(String name) {
    return '$name!';
  }

  @override
  String get takeCare => 'اعتنِ بنفسك، خطوة بخطوة';

  @override
  String get patientId => 'رقم المريض';

  @override
  String get viewProfile => 'عرض الملف';

  @override
  String get todaysMedications => 'أدوية اليوم';

  @override
  String get seeAll => 'عرض الكل';

  @override
  String get taken => 'تم تناولها';

  @override
  String get nextMedication => 'الدواء التالي';

  @override
  String get noUpcomingDose => 'لا توجد جرعات أخرى اليوم';

  @override
  String get lastTaken => 'آخر جرعة';

  @override
  String get morningDose => 'جرعة الصباح';

  @override
  String todayAt(String time) {
    return 'اليوم الساعة $time';
  }

  @override
  String get noDoseTakenYet => 'لم يتم تناول أي جرعة بعد';

  @override
  String get activePrescriptions => 'الوصفات النشطة';

  @override
  String activePrescriptionsSummary(int prescriptions, int medications) {
    return 'الوصفات النشطة: $prescriptions • الأدوية: $medications';
  }

  @override
  String get view => 'عرض';

  @override
  String get navHome => 'الرئيسية';

  @override
  String get navPrescriptions => 'الوصفات';

  @override
  String get navMedications => 'الأدوية';

  @override
  String get navProfile => 'حسابي';

  @override
  String get openAssistant => 'فتح المساعد روشي';

  @override
  String get medicationsTitle => 'الأدوية';

  @override
  String get assistantPrompt => 'لديك أي سؤال؟ اسأل ';

  @override
  String get assistantShortName => 'روشي';

  @override
  String get assistantName => 'المساعد روشي';

  @override
  String get assistantSubtitle => 'هنا دائمًا لمساعدتك';

  @override
  String assistantGreeting(String name) {
    return 'مرحبًا $name!\nكيف يمكنني مساعدتك اليوم؟\n\nيمكنك سؤالي عن أدويتك أو وصفاتك الطبية أو أي أسئلة تتعلق بالصحة.';
  }

  @override
  String get askRoshi => 'اسأل روشي...';

  @override
  String get replyToRoshi => 'رد على روشي...';

  @override
  String get send => 'إرسال';

  @override
  String get attach => 'إرفاق';

  @override
  String get more => 'خيارات أخرى';

  @override
  String get share => 'مشاركة';

  @override
  String get pin => 'تثبيت';

  @override
  String get unpin => 'إلغاء التثبيت';

  @override
  String get findInChat => 'بحث في المحادثة';

  @override
  String get delete => 'حذف';

  @override
  String get chatCopied => 'تم نسخ المحادثة.';

  @override
  String get chatPinned => 'تم تثبيت المحادثة.';

  @override
  String get chatUnpinned => 'تم إلغاء تثبيت المحادثة.';

  @override
  String get assistantTyping => 'روشي يكتب...';

  @override
  String get chatHistory => 'سجل المحادثات';

  @override
  String get newConversation => 'محادثة جديدة';

  @override
  String get noConversationsTitle => 'لا توجد محادثات بعد';

  @override
  String get noConversationsBody => 'ستظهر محادثاتك مع روشي هنا.';

  @override
  String get untitledConversation => 'محادثة بدون عنوان';

  @override
  String conversationMessageCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count رسالة',
      many: '$count رسالة',
      few: '$count رسائل',
      two: 'رسالتان',
      one: 'رسالة واحدة',
      zero: 'لا توجد رسائل',
    );
    return '$_temp0';
  }

  @override
  String get deleteConversationTitle => 'حذف هذه المحادثة؟';

  @override
  String get deleteConversationBody =>
      'سيتم حذف المحادثة وجميع رسائلها. لا يمكن التراجع عن ذلك.';

  @override
  String get prescriptionsTitle => 'الوصفات الطبية';

  @override
  String filterAll(int count) {
    return 'الكل ($count)';
  }

  @override
  String filterActive(int count) {
    return 'النشطة ($count)';
  }

  @override
  String filterPrevious(int count) {
    return 'السابقة ($count)';
  }

  @override
  String get statusActive => 'نشطة';

  @override
  String get statusPrevious => 'سابقة';

  @override
  String get noPrescriptions => 'لا توجد وصفات هنا بعد.';

  @override
  String get profileTitle => 'حسابي';

  @override
  String get sectionAccount => 'الحساب';

  @override
  String get sectionPreferences => 'التفضيلات';

  @override
  String get sectionSupport => 'الدعم';

  @override
  String get accountSettings => 'إعدادات الحساب';

  @override
  String get medicalProfile => 'الملف الطبي';

  @override
  String get notifications => 'الإشعارات';

  @override
  String get appearance => 'المظهر';

  @override
  String get helpAndSupport => 'المساعدة والدعم';

  @override
  String get aboutRoshita => 'عن روشيتا';

  @override
  String get logOut => 'تسجيل الخروج';

  @override
  String get logOutMessage => 'هل أنت متأكد من تسجيل الخروج من حسابك؟';

  @override
  String get close => 'إغلاق';

  @override
  String get yourId => 'رقمك التعريفي';

  @override
  String get copyId => 'نسخ الرقم';

  @override
  String get idCopied => 'تم نسخ الرقم.';

  @override
  String get patientQrCode => 'رمز QR لرقم المريض';

  @override
  String get ageAndGender => 'العمر والجنس';

  @override
  String get medicalConditions => 'الحالات المرضية';

  @override
  String get allergies => 'الحساسية';

  @override
  String get edit => 'تعديل';

  @override
  String get none => 'لا يوجد';

  @override
  String get notSet => 'غير محدد';

  @override
  String get changePhoto => 'تغيير الصورة';

  @override
  String get personalInformation => 'المعلومات الشخصية';

  @override
  String get deleteAccount => 'حذف الحساب';

  @override
  String get deleteAccountMessage =>
      'سيؤدي هذا إلى حذف حسابك في روشيتا وملفك الشخصي وبياناتك ومحادثاتك من الخادم نهائيًا، وتسجيل خروجك. لا يمكن التراجع عن ذلك. أدخل كلمة المرور للتأكيد.';

  @override
  String get deleteAccountGoogleMessage =>
      'سيؤدي هذا إلى حذف حسابك في روشيتا وبياناته من الخادم نهائيًا، وتسجيل خروجك. لا يمكن التراجع عن ذلك. أكّد باستخدام حساب جوجل.';

  @override
  String get confirmWithGoogle => 'التأكيد عبر جوجل';

  @override
  String get orUseGoogleToConfirm =>
      'سجّلت عبر جوجل؟ أكّد باستخدام جوجل بدلًا من ذلك.';

  @override
  String get errorReauthenticationFailed =>
      'تعذّر التأكد من هويتك. تحقق من كلمة المرور أو حساب جوجل وحاول مرة أخرى.';

  @override
  String get errorAccountCannotBeDeleted =>
      'لا يمكن حذف هذا الحساب من التطبيق.';

  @override
  String get errorDeletionConflict =>
      'تغيّرت بياناتك أثناء الحذف. لم يُحذف شيء. يرجى المحاولة مرة أخرى.';

  @override
  String get saveChanges => 'حفظ التغييرات';

  @override
  String get changesSaved => 'تم حفظ التغييرات.';

  @override
  String get enableNotifications => 'تفعيل الإشعارات';

  @override
  String get enableNotificationsBody =>
      'احصل على تحديثات مهمة حول وصفاتك وأدويتك';

  @override
  String get notificationTypes => 'أنواع الإشعارات';

  @override
  String get medicationReminders => 'تذكيرات الأدوية';

  @override
  String get medicationRemindersBody => 'احصل على تذكيرات بمواعيد أدويتك';

  @override
  String get prescriptionUpdates => 'تحديثات الوصفات';

  @override
  String get prescriptionUpdatesBody => 'إشعارات بالوصفات الطبية الجديدة';

  @override
  String get appUpdates => 'تحديثات التطبيق';

  @override
  String get appUpdatesBody => 'تعرّف على الميزات والتحسينات الجديدة';

  @override
  String get theme => 'السمة';

  @override
  String get light => 'فاتح';

  @override
  String get dark => 'داكن';

  @override
  String get language => 'اللغة';

  @override
  String get languageEnglish => 'English';

  @override
  String get languageArabic => 'العربية';

  @override
  String get faqs => 'الأسئلة الشائعة';

  @override
  String get faqsSubtitle => 'اعثر على إجابات للأسئلة المتكررة';

  @override
  String get contactUs => 'تواصل معنا';

  @override
  String get contactUsSubtitle => 'راسل فريقنا';

  @override
  String get reportAnIssue => 'الإبلاغ عن مشكلة';

  @override
  String get reportAnIssueSubtitle => 'أخبرنا إذا وجدت خللًا';

  @override
  String get searchQuestion => 'ابحث عن سؤال...';

  @override
  String questionCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count سؤال',
      many: '$count سؤالًا',
      few: '$count أسئلة',
      two: 'سؤالان',
      one: 'سؤال واحد',
      zero: 'لا توجد أسئلة',
    );
    return '$_temp0';
  }

  @override
  String get noQuestionsFound => 'لا توجد أسئلة تطابق بحثك.';

  @override
  String get sectionAccountAndProfile => 'الحساب والملف الشخصي';

  @override
  String get faqRecognition => 'التعرّف على الأدوية';

  @override
  String get faqTechnical => 'المشكلات التقنية';

  @override
  String get faqGeneral => 'أسئلة عامة';

  @override
  String get contactHeadline => 'نحن هنا لمساعدتك';

  @override
  String get sendUsMessage => 'أرسل لنا رسالة';

  @override
  String get name => 'الاسم';

  @override
  String get nameHint => 'أدخل اسمك';

  @override
  String get email => 'البريد الإلكتروني';

  @override
  String get enterEmailHint => 'أدخل بريدك الإلكتروني';

  @override
  String get subject => 'الموضوع';

  @override
  String get subjectHint => 'ما موضوع استفسارك؟';

  @override
  String get message => 'الرسالة';

  @override
  String get messageHint => 'اكتب رسالتك هنا...';

  @override
  String get sendMessage => 'إرسال الرسالة';

  @override
  String get messageSentTitle => 'تم إرسال الرسالة!';

  @override
  String get messageSentBody => 'تم إرسال رسالتك بنجاح.\nسنرد عليك قريبًا';

  @override
  String get errorRequiredFields => 'يرجى ملء جميع الحقول.';

  @override
  String get reportIssueTitle => 'الإبلاغ عن مشكلة';

  @override
  String get reportIssueSubtitle => 'ساعدنا على تحسين روشيتا';

  @override
  String get issueCategory => 'نوع المشكلة';

  @override
  String get selectIssueType => 'اختر نوع المشكلة';

  @override
  String get issueAppCrash => 'توقف التطبيق أو تجمّده';

  @override
  String get issueLogin => 'مشكلة في تسجيل الدخول أو إنشاء الحساب';

  @override
  String get issueRecognition => 'خطأ في التعرّف على الدواء';

  @override
  String get issueMissingInfo => 'معلومات خاطئة أو ناقصة';

  @override
  String get issueOther => 'أخرى';

  @override
  String get describeIssue => 'صف المشكلة';

  @override
  String get describeIssueHint => 'يرجى وصف ما حدث...';

  @override
  String get reportIssueButton => 'إرسال البلاغ';

  @override
  String get reportSubmittedTitle => 'تم إرسال البلاغ!';

  @override
  String get reportSubmittedBody =>
      'شكرًا لمساعدتنا على تحسين روشيتا.\nسيراجع فريقنا بلاغك';

  @override
  String get aboutTagline => 'مساعدك الذكي للأدوية';

  @override
  String versionLabel(String version) {
    return 'الإصدار $version';
  }

  @override
  String get aboutBody => 'روشيتا هنا لمساعدتك على إدارة أدويتك بسهولة وأمان';

  @override
  String get madeForHealthcare => 'صُنع من أجل رعاية صحية أفضل';

  @override
  String get pharmacistWithAccess => 'صيادلة لديهم صلاحية';

  @override
  String get pharmacistAccessBody =>
      'هؤلاء هم الصيادلة الذين يمكنهم الوصول إلى ملفك ووصفاتك الطبية.';

  @override
  String accessGrantedSince(String date) {
    return 'تم منح الصلاحية  •  منذ $date';
  }

  @override
  String get revoke => 'إلغاء الصلاحية';

  @override
  String get revokeAccess => 'إلغاء الصلاحية';

  @override
  String revokeAccessMessage(String name) {
    return 'هل تريد منع $name من عرض ملفك وتعديله؟';
  }

  @override
  String get revokeAccessNote =>
      'يمكنك إلغاء الصلاحية في أي وقت إذا لم تعد ترغب في أن يعرض الصيدلي ملفك أو يعدّله.';

  @override
  String get noPharmacists => 'لا يوجد صيدلي لديه صلاحية على ملفك.';

  @override
  String get accessRequestTitle => 'طلب صلاحية';

  @override
  String accessRequestDetail(String name) {
    return 'يرغب الصيدلي $name في عرض ملفك ووصفاتك الطبية وتعديلها.';
  }

  @override
  String get accessAllowsTitle => 'سيسمح ذلك بما يلي:';

  @override
  String get accessAllowsView => 'عرض ملفك الشخصي';

  @override
  String get accessAllowsEdit => 'تعديل وصفاتك وأدويتك';

  @override
  String get accept => 'قبول';

  @override
  String get decline => 'رفض';

  @override
  String accessAccepted(String name) {
    return 'أصبح بإمكان $name الوصول إلى ملفك.';
  }

  @override
  String get accessDeclined => 'تم رفض الطلب.';

  @override
  String get noPendingRequest => 'لا يوجد طلب صلاحية بانتظار ردك.';

  @override
  String get filterAllNotifications => 'الكل';

  @override
  String get filterAccessRequests => 'طلبات الصلاحية';

  @override
  String get newLabel => 'جديد';

  @override
  String accessRequestSummary(String name) {
    return 'طلب $name الوصول إلى ملفك.';
  }

  @override
  String get newPrescriptionTitle => 'وصفة جديدة';

  @override
  String minutesAgo(int count) {
    return 'منذ $count دقيقة';
  }

  @override
  String hoursAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'منذ $count ساعة',
      few: 'منذ $count ساعات',
      two: 'منذ ساعتين',
      one: 'منذ ساعة',
    );
    return '$_temp0';
  }

  @override
  String daysAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'منذ $count يومًا',
      few: 'منذ $count أيام',
      two: 'منذ يومين',
      one: 'منذ يوم',
    );
    return '$_temp0';
  }

  @override
  String get noNotifications => 'لا يوجد شيء هنا بعد.';

  @override
  String get reminders => 'التذكيرات';

  @override
  String get addReminder => 'إضافة تذكير';

  @override
  String doseCapsules(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count كبسولة',
      few: '$count كبسولات',
      two: 'كبسولتان',
      one: 'كبسولة واحدة',
    );
    return '$_temp0';
  }

  @override
  String doseTablets(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count قرصًا',
      few: '$count أقراص',
      two: 'قرصان',
      one: 'قرص واحد',
    );
    return '$_temp0';
  }

  @override
  String get daily => 'يوميًا';

  @override
  String timesDaily(int count) {
    return '$count مرات يوميًا';
  }

  @override
  String get asNeeded => 'عند الحاجة';

  @override
  String get pharmacistAccount => 'حساب صيدلي';

  @override
  String yesterdayAt(String time) {
    return 'أمس الساعة $time';
  }

  @override
  String dateAt(String date, String time) {
    return '$date · $time';
  }

  @override
  String get errorEmptyLicence => 'يرجى إدخال رقم الترخيص أو القيد النقابي.';

  @override
  String get errorEmptyPharmacy => 'يرجى إدخال اسم الصيدلية.';

  @override
  String get errorMissingLicenceCard => 'يرجى رفع بطاقة الترخيص.';

  @override
  String get editDetails => 'تعديل بياناتك';

  @override
  String get pharmacistLicenceId => 'رقم ترخيص الصيدلي / القيد النقابي';

  @override
  String get pharmacyName => 'اسم الصيدلية';

  @override
  String get uploadLicenceCard => 'رفع بطاقة الترخيص';

  @override
  String get licenceCardFormats => 'JPG أو PNG أو PDF · حتى 10 ميجابايت';

  @override
  String get saveAndResubmit => 'حفظ وإعادة الإرسال';

  @override
  String get verifyEmail => 'تأكيد البريد الإلكتروني';

  @override
  String get editSubmittedDetails => 'تعديل البيانات المرسلة';

  @override
  String get accountUnderReview => 'الحساب قيد المراجعة';

  @override
  String get verifyingLicence => 'نتحقق من ترخيصك';

  @override
  String get verifyingLicenceBody =>
      'يستغرق ذلك عادةً حتى 24 ساعة. سنراسلك ونرسل إشعارًا عند الموافقة.';

  @override
  String get accountCreated => 'تم إنشاء الحساب';

  @override
  String get emailVerified => 'تم تأكيد البريد الإلكتروني';

  @override
  String get licenceReview => 'مراجعة الترخيص';

  @override
  String licenceReviewBody(String licence) {
    return 'يجري التحقق من $licence لدى النقابة';
  }

  @override
  String get clinicalToolsUnlocked => 'فتح الأدوات السريرية';

  @override
  String get whileYouWait => 'أثناء الانتظار';

  @override
  String get whileYouWaitBody =>
      'يظل البحث عن المرضى والمسح والتقارير مقفلة حتى الموافقة على ترخيصك.';

  @override
  String get licenceVerified => 'تم التحقق من الترخيص';

  @override
  String get sectionProfessional => 'المهنة';

  @override
  String get drugDatabase => 'قاعدة بيانات الأدوية والمرشحات';

  @override
  String get navPatients => 'المرضى';

  @override
  String get doctorDecisions => 'قرارات الأطباء';

  @override
  String pharmacistGreetingName(String name) {
    return 'الصيدلي $name!';
  }

  @override
  String get pharmacistDashboard => 'لوحة تحكم الصيدلي';

  @override
  String get lookupPatient => 'البحث عن مريض';

  @override
  String get lookupPatientHint => 'برمز المريض أو QR';

  @override
  String get accessRequestsHint => 'مراجعة الطلبات ومتابعتها';

  @override
  String get newPrescriptionHint => 'التصوير والاستخراج وفحص السلامة';

  @override
  String get pendingReviews => 'مراجعات معلقة';

  @override
  String pendingReviewsSummary(int waiting, int alerts) {
    return '$waiting بالانتظار · $alerts بها تنبيهات';
  }

  @override
  String get verified => 'تم التحقق';

  @override
  String get sentToDoctor => 'أُرسلت للطبيب';

  @override
  String get todaysActivity => 'نشاط اليوم';

  @override
  String get patientsSubtitle => 'ابحث عن المرضى وتابع موافقاتهم';

  @override
  String get recentPatients => 'المرضى الأخيرون';

  @override
  String get accessGranted => 'تم منح الوصول';

  @override
  String get statusPending => 'قيد الانتظار';

  @override
  String get accessRevoked => 'أُلغي الوصول';

  @override
  String get noAccessYet => 'لا يوجد وصول بعد';

  @override
  String get lookupPatientSubtitle => 'ابحث عن مريض لطلب الوصول';

  @override
  String get byUniqueCode => 'برمز المريض';

  @override
  String get byQrCode => 'برمز QR';

  @override
  String get or => 'أو';

  @override
  String get scanPatientQr => 'مسح رمز QR للمريض';

  @override
  String get scanPatientQrBody =>
      'استخدم الكاميرا لمسح رمز المريض للبحث السريع';

  @override
  String get openCamera => 'فتح الكاميرا';

  @override
  String get recent => 'الأخيرة';

  @override
  String get enterPatientCode => 'أدخل رمز المريض';

  @override
  String get findPatient => 'بحث عن المريض';

  @override
  String get accessRequestSubtitle => 'طلب عرض الملف الطبي للمريض';

  @override
  String get cancelRequest => 'إلغاء الطلب';

  @override
  String get requestAccess => 'طلب الوصول';

  @override
  String get youRequest => 'طلبك';

  @override
  String get patientConsent => 'موافقة المريض';

  @override
  String get pendingConsent => 'بانتظار موافقة المريض';

  @override
  String pendingConsentBody(String time) {
    return 'أُرسل الطلب: $time. بانتظار موافقة المريض في تطبيق روشتة.';
  }

  @override
  String get patientConsentBody =>
      'يراجع المريض ما ستطّلع عليه ثم يوافق أو يرفض.';

  @override
  String get accessWindowTitle => 'مدة وصول 24 ساعة';

  @override
  String get accessWindowBody =>
      'بعد الموافقة يمكنك فتح الملف لمدة 24 ساعة، وللمريض إلغاؤها في أي وقت.';

  @override
  String get patientAccessTitle => 'وصول إلى الملف الطبي للمريض';

  @override
  String get accessDeniedTitle => 'تم رفض الوصول';

  @override
  String get accessDeniedBody =>
      'ليس لديك وصول نشط إلى الملف الطبي لهذا المريض.';

  @override
  String get whatCanYouDo => 'ماذا يمكنك أن تفعل؟';

  @override
  String get whatCanYouDoBody =>
      'أرسل طلب وصول جديدًا إلى المريض، وسيُفتح الملف فور موافقته.';

  @override
  String patientAgeGender(int age, String gender) {
    return 'العمر: $age سنة · $gender';
  }

  @override
  String get errorEmptyPatientCode => 'يرجى إدخال رمز المريض.';

  @override
  String get errorPatientNotFound => 'لا يوجد مريض بهذا الرمز.';

  @override
  String get errorNoMedications => 'أضف دواءً واحدًا على الأقل.';

  @override
  String get errorIncompleteMedication =>
      'أضف التركيز والجرعة والتكرار والمدة لكل دواء.';

  @override
  String get errorUnverifiedMedication =>
      'أكّد أو صحّح أسماء الأدوية غير الواضحة أولًا.';

  @override
  String get errorNotChecked => 'لم يُجرَ فحص السلامة لهذه الأدوية.';

  @override
  String get errorApprovalBlocked =>
      'لا يمكن اعتماد هذه الوصفة. أرسلها إلى طبيب.';

  @override
  String get errorNoteRequired => 'اكتب ملاحظة توضح سبب الاعتماد.';

  @override
  String get errorAlreadyClosed => 'هذه الوصفة تم البت فيها أو إرسالها بالفعل.';

  @override
  String get errorNoDoctorSelected => 'اختر طبيبًا أولًا.';

  @override
  String get errorNotesTooLong => 'الملاحظات أطول من 500 حرف.';

  @override
  String get stepAccess => 'الوصول';

  @override
  String get stepUpload => 'الرفع';

  @override
  String get stepReview => 'المراجعة';

  @override
  String get stepReport => 'التقرير';

  @override
  String get pregnant => 'حامل';

  @override
  String get notPregnant => 'غير حامل';

  @override
  String get accessApproved => 'وافق المريض على الوصول';

  @override
  String accessApprovedBody(String time) {
    return 'مُنح: $time · صالح لمدة 24 ساعة';
  }

  @override
  String get tabOverview => 'نظرة عامة';

  @override
  String get tabHistory => 'السجل';

  @override
  String get basicInformation => 'المعلومات الأساسية';

  @override
  String get bloodType => 'فصيلة الدم';

  @override
  String get height => 'الطول';

  @override
  String get weight => 'الوزن';

  @override
  String centimetres(int value) {
    return '$value سم';
  }

  @override
  String kilograms(int value) {
    return '$value كجم';
  }

  @override
  String get noneRecorded => 'لا يوجد مسجل';

  @override
  String get unknownValue => 'غير معروف';

  @override
  String get frequencyOnceDaily => 'مرة يوميًا';

  @override
  String get frequencyTwiceDaily => 'مرتان يوميًا';

  @override
  String get frequencyThreeTimesDaily => '٣ مرات يوميًا';

  @override
  String get frequencyEvery8Hours => 'كل ٨ ساعات';

  @override
  String get frequencyEvery6Hours => 'كل ٦ ساعات';

  @override
  String dayCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count يومًا',
      few: '$count أيام',
      two: 'يومان',
      one: 'يوم واحد',
    );
    return '$_temp0';
  }

  @override
  String get pendingPrescriptions => 'الوصفات المعلقة';

  @override
  String get pendingPrescriptionsSubtitle => 'وصفات بانتظار المراجعة والمعالجة';

  @override
  String get search => 'بحث';

  @override
  String get searchPrescriptions => 'ابحث بالرقم أو اسم المريض';

  @override
  String queueWithAlerts(int count) {
    return 'بها تنبيهات ($count)';
  }

  @override
  String queueRoutine(int count) {
    return 'اعتيادية ($count)';
  }

  @override
  String get flagSafetyAlert => 'تنبيه سلامة';

  @override
  String get flagInteraction => 'تداخل دوائي';

  @override
  String get flagLowOcr => 'قراءة ضعيفة';

  @override
  String get flagReview => 'مراجعة';

  @override
  String patientNameLine(String name) {
    return 'المريض: $name';
  }

  @override
  String receivedAt(String time) {
    return 'وردت: $time';
  }

  @override
  String get addMedication => 'إضافة دواء';

  @override
  String get editMedication => 'تعديل الدواء';

  @override
  String get medicationName => 'اسم الدواء';

  @override
  String get strength => 'التركيز';

  @override
  String get confirmed => 'مؤكد';

  @override
  String matchHigh(int percent) {
    return 'تطابق $percent%';
  }

  @override
  String matchCheck(int percent) {
    return '$percent% · تحقق';
  }

  @override
  String matchVerify(int percent) {
    return '$percent% · يلزم التأكيد';
  }

  @override
  String get dose => 'الجرعة';

  @override
  String get select => 'اختر';

  @override
  String get frequency => 'التكرار';

  @override
  String get duration => 'المدة';

  @override
  String get handwritingUnclear => 'الخط غير واضح. راجع الاسم وأكّده.';

  @override
  String get confirmName => 'تأكيد الاسم';

  @override
  String get reviewExtractedTitle => 'مراجعة الأدوية';

  @override
  String get saveAndRunCheck => 'حفظ وإجراء فحص السلامة';

  @override
  String get reviewExtractedBody =>
      'راجع تفاصيل الأدوية مقابل الوصفة وصحّح أي خطأ.';

  @override
  String medicationsCount(int count) {
    return 'الأدوية ($count)';
  }

  @override
  String get capturePrescription => 'تصوير الوصفة';

  @override
  String get upload => 'رفع';

  @override
  String linkedToPatient(String name, String id) {
    return 'مرتبطة بـ $name · $id';
  }

  @override
  String get viewPhoto => 'عرض الصورة';

  @override
  String get errorCameraDenied =>
      'الوصول إلى الكاميرا متوقف. اسمح به من الإعدادات ثم أعد المحاولة.';

  @override
  String get scanQrHint => 'ضع رمز QR الخاص بالمريض داخل الإطار.';

  @override
  String get scanNeedsConsent =>
      'المسح يعثر على المريض فقط، ولا تزال موافقته على الوصول مطلوبة.';

  @override
  String get notPatientCode => 'هذا ليس رمز مريض في روشتة.';

  @override
  String get qrUnsupported => 'المسح المباشر غير متاح على هذا الجهاز.';

  @override
  String get qrCameraFailed => 'تعذر تشغيل الكاميرا.';

  @override
  String get typeCodeInstead => 'إدخال الرمز يدويًا';

  @override
  String get severityCritical => 'حرج';

  @override
  String get severityModerate => 'متوسط';

  @override
  String get severityMinor => 'طفيف';

  @override
  String get highSeverity => 'خطورة عالية';

  @override
  String get allergyAlert => 'تنبيه حساسية';

  @override
  String get potentialInteraction => 'تداخل محتمل';

  @override
  String get rulePenicillinAllergy =>
      'أموكسيسيلين من البنسلينات، ولدى المريض حساسية موثقة من البنسلين.';

  @override
  String get ruleAmoxicillinWarfarin =>
      'قد يرفع أموكسيسيلين مع الوارفارين قيمة INR وخطر النزيف.';

  @override
  String get ruleCefuroximeCrossReaction =>
      'سيفالوسبورين مع حساسية البنسلين: احتمال حساسية متصالبة.';

  @override
  String get ruleParacetamolWarfarin =>
      'الاستخدام المنتظم لأكثر من 2 جم يوميًا قد يرفع INR. تلزم المتابعة.';

  @override
  String get ruleAzithromycinWarfarin =>
      'قد يرفع أزيثروميسين مع الوارفارين قيمة INR. تلزم المتابعة.';

  @override
  String get missingKidneyFunction => 'وظائف الكلى';

  @override
  String get missingWeight => 'الوزن';

  @override
  String get safetyReport => 'تقرير السلامة';

  @override
  String get reviewMedications => 'مراجعة الأدوية';

  @override
  String get approvePrescription => 'اعتماد الوصفة';

  @override
  String get searchSaferAlternatives => 'البحث عن بدائل أكثر أمانًا';

  @override
  String get approvalNote => 'ملاحظة الصيدلي';

  @override
  String get approvalNoteHint => 'مطلوبة للاعتماد: لماذا يمكن المتابعة؟';

  @override
  String checkedAgainst(String name) {
    return 'فُحصت مقابل حساسية $name وأدويته الحالية';
  }

  @override
  String get notCheckedTitle => 'لم يتم الفحص';

  @override
  String notCheckedBody(String items) {
    return 'لا تستطيع القواعد التجريبية تقييم: $items. هذه ليست نتيجة آمنة.';
  }

  @override
  String get noRuleAlerts => 'لم تُصدر القواعد التجريبية أي تنبيه.';

  @override
  String missingDataBody(String items) {
    return 'بيانات ناقصة: لم يُسجَّل $items. الفحص جزئي.';
  }

  @override
  String get demoSafetyNote =>
      'فحص تجريبي بقواعد قليلة، لا يفحص الجرعات أو الحالات المرضية. غير مخصص للاستخدام الطبي.';

  @override
  String get doctorFinalDecision => 'القرار النهائي';

  @override
  String get criticalBlocks =>
      'التنبيهات الحرجة تمنع الاعتماد. يجب أن يراجع طبيب ويقرر.';

  @override
  String get uncheckedBlocks =>
      'الفحص غير المكتمل يمنع الاعتماد. يجب أن يراجع طبيب ويقرر.';

  @override
  String get alertDetailTitle => 'تفاصيل تنبيه السلامة';

  @override
  String get minorAlertBody => 'للمتابعة فقط. لا يمنع هذا التنبيه الاعتماد.';

  @override
  String get seriousAlertBody => 'رُصدت مشكلة سلامة محتملة في هذه الوصفة.';

  @override
  String get contraindication => 'مانع استعمال';

  @override
  String get drugInteraction => 'تداخل دوائي';

  @override
  String get whyThisAlert => 'سبب هذا التنبيه';

  @override
  String get alertSubject => 'التعارض';

  @override
  String get rule => 'القاعدة';

  @override
  String get severity => 'الخطورة';

  @override
  String get alertContext => 'السياق';

  @override
  String get alertContextBody =>
      'نتج عن سجل المريض. تحدد قواعد السلامة درجة الخطورة، وهذا الشرح نص تجريبي ثابت.';

  @override
  String get prescriptionApproved => 'تم اعتماد الوصفة';

  @override
  String get statusLabel => 'الحالة';

  @override
  String addedToCurrent(int count) {
    return 'أُضيف $count إلى الأدوية الحالية';
  }

  @override
  String get scheduleCreated => 'تم إنشاء الجدول';

  @override
  String get patientNotified => 'إشعار المريض';

  @override
  String get viewPrescription => 'عرض الوصفة';

  @override
  String get backToDashboard => 'العودة إلى لوحة التحكم';

  @override
  String prescriptionApprovedBody(String id, String name) {
    return 'تم اعتماد $id وإضافتها إلى سجل $name.';
  }

  @override
  String get demoDeliveryNote =>
      'نسخة تجريبية: لا يُرسل شيء فعليًا، ولا تُنشأ تذكيرات أو إشعارات.';

  @override
  String get classPenicillin => 'بنسلين';

  @override
  String get classCephalosporin => 'سيفالوسبورين';

  @override
  String get classMacrolide => 'ماكروليد';

  @override
  String get conflictFound => 'تعارض';

  @override
  String get conflictCaution => 'حذر';

  @override
  String get conflictClear => 'لا تعارض';

  @override
  String get majorInteraction => 'تداخل خطير';

  @override
  String allergyRiskFor(String name) {
    return 'خطر حساسية على $name';
  }

  @override
  String get possibleCrossReaction => 'حذر · احتمال حساسية متصالبة';

  @override
  String get notAssessed => 'لم يتم التقييم';

  @override
  String get noSampleRuleConflict => 'لا تعارض في القواعد التجريبية';

  @override
  String monitorInteraction(String medication) {
    return 'لا تنبيه حساسية · تابع مع $medication';
  }

  @override
  String get searchAlternatives => 'البحث عن بدائل';

  @override
  String get searchAlternativesBody => 'ابحث عن بدائل علاجية وقارن بين خيارين.';

  @override
  String get searchDrug => 'ابحث عن دواء';

  @override
  String searchResults(int count) {
    return 'نتائج البحث ($count)';
  }

  @override
  String get noAlternatives => 'لا توجد بدائل لهذا البحث.';

  @override
  String get compareTwo => 'مقارنة خيارين';

  @override
  String get firstDrug => 'الدواء الأول';

  @override
  String get secondDrug => 'الدواء الثاني';

  @override
  String get compare => 'مقارنة';

  @override
  String get comparisonTitle => 'مقارنة البدائل';

  @override
  String get addAsSuggestion => 'إضافة للتقرير كاقتراح';

  @override
  String get returnToReport => 'العودة إلى التقرير';

  @override
  String get safetyNotice => 'تنبيه مهم';

  @override
  String get comparisonNotice =>
      'أرقام تجريبية للمقارنة فقط، ولا تغني عن الحكم المهني.';

  @override
  String get notRecorded => 'غير مسجل';

  @override
  String timesADay(int count) {
    return '$count× يوميًا';
  }

  @override
  String get attribute => 'الخاصية';

  @override
  String get drugClass => 'الفئة الدوائية';

  @override
  String get form => 'الشكل';

  @override
  String get usualCourse => 'المدة المعتادة';

  @override
  String get penicillinAllergy => 'حساسية البنسلين';

  @override
  String withMedication(String name) {
    return 'مع $name';
  }

  @override
  String get estimatedPrice => 'السعر التقريبي';

  @override
  String priceEgp(int price) {
    return '$price ج.م';
  }

  @override
  String get statusModified => 'معدّلة';

  @override
  String get statusRejected => 'مرفوضة';

  @override
  String get reportsSent => 'التقارير المرسلة';

  @override
  String sentAt(String time) {
    return 'أُرسل: $time';
  }

  @override
  String get sampleReportNoDetails =>
      'محتوى هذا التقرير التجريبي السابق غير متاح.';

  @override
  String get reportSentStep => 'تم إرسال التقرير';

  @override
  String get prepareReport => 'إعداد التقرير';

  @override
  String get prepareReportBody => 'وثّق نتائج السلامة وأضف ملاحظاتك.';

  @override
  String get findingAllergy => 'رُصد خطر حساسية';

  @override
  String get findingInteraction => 'رُصد خطر تداخل دوائي';

  @override
  String get findingDose => 'الجرعة تحتاج إلى مراجعة';

  @override
  String findingAlternative(String drug) {
    return 'البديل المقترح: $drug';
  }

  @override
  String get safetyFindings => 'نتائج السلامة';

  @override
  String get pharmacistNotesHint => 'اكتب ملاحظاتك للطبيب…';

  @override
  String get selectDoctor => 'اختيار الطبيب';

  @override
  String get selectDoctorBody =>
      'اختر طبيبًا لإرسال التقرير واتخاذ القرار الطبي.';

  @override
  String get searchDoctor => 'ابحث باسم الطبيب';

  @override
  String get reportToSend => 'التقرير المرسل';

  @override
  String get reportToSendBody => 'نتائج السلامة وملاحظات الصيدلي';

  @override
  String get prescriberNotOnRoshita =>
      'الطبيب الواصف غير مسجل في روشتة؟ شارك ملخص PDF بدلًا من ذلك.';

  @override
  String get exportPdf => 'تصدير ملخص PDF';

  @override
  String get verifiedDoctor => 'موثق';

  @override
  String get prescriber => 'الطبيب الواصف';

  @override
  String toDoctor(String name, String specialty) {
    return 'إلى: $name · $specialty';
  }

  @override
  String get clinicalNotes => 'الملاحظات السريرية للصيدلي';

  @override
  String get reviewedMedicationList => 'قائمة الأدوية المراجَعة';

  @override
  String get currentChip => 'حالي';

  @override
  String get prescriptionPhoto => 'صورة الوصفة';

  @override
  String safetyReportAttachment(int count) {
    return 'تقرير السلامة · $count حرج';
  }

  @override
  String get patientProfile => 'ملف المريض';

  @override
  String get forDoctorReviewBody =>
      'يتضمن هذا التقرير المعلومات ذات الصلة فقط. القرار الطبي النهائي للطبيب وحده.';

  @override
  String get newFlagged => 'جديد · عليه تنبيه';

  @override
  String reportSentTo(String name) {
    return 'أُرسل تقريرك إلى $name.';
  }

  @override
  String get doctorDecision => 'قرار الطبيب';

  @override
  String get patientRecordUpdated => 'تحديث سجل المريض';

  @override
  String get afterDecision => 'بعد صدور القرار';

  @override
  String get pendingReviewNote => 'الحالة: بانتظار المراجعة الطبية.';

  @override
  String get errorReportChanged =>
      'تغيّر سجل المريض فتم تحديث تقرير السلامة. راجعه قبل الاعتماد.';

  @override
  String get viewMedicationDetails => 'عرض تفاصيل الدواء';

  @override
  String get noMedicationsHere => 'لا توجد أدوية هنا بعد.';

  @override
  String get medicationDetails => 'تفاصيل الدواء';

  @override
  String get instructionsTitle => 'التعليمات';

  @override
  String takeDose(String dose, int times) {
    String _temp0 = intl.Intl.pluralLogic(
      times,
      locale: localeName,
      other: '$times مرات يوميًا',
      two: 'مرتين يوميًا',
      one: 'مرة واحدة يوميًا',
    );
    return 'تناول $dose، $_temp0.';
  }

  @override
  String takeDoseAfterMeals(String dose, int times) {
    String _temp0 = intl.Intl.pluralLogic(
      times,
      locale: localeName,
      other: '$times مرات يوميًا',
      two: 'مرتين يوميًا',
      one: 'مرة واحدة يوميًا',
    );
    return 'تناول $dose، $_temp0 (بعد الأكل).';
  }

  @override
  String untilDate(String date) {
    return 'حتى $date';
  }

  @override
  String dateRange(String start, String end) {
    return 'من $start إلى $end';
  }

  @override
  String get sideEffectsNote => 'إذا شعرت بأي آثار جانبية، فتواصل مع طبيبك.';

  @override
  String get addToReminder => 'إضافة إلى التذكيرات';

  @override
  String get prescriptionDetails => 'تفاصيل الوصفة';

  @override
  String get medicationsInPrescription => 'الأدوية في هذه الوصفة';

  @override
  String itemsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count عنصرًا',
      few: '$count عناصر',
      two: 'عنصران',
      one: 'عنصر واحد',
    );
    return '$_temp0';
  }

  @override
  String get doctorAccount => 'حساب طبيب';

  @override
  String get uploadSyndicateCard => 'ارفع كارنيه النقابة';

  @override
  String get doctorWhileYouWaitBody =>
      'تظل التقارير الواردة والقرارات الطبية مغلقة حتى تتم الموافقة على ترخيصك.';

  @override
  String reportsWaiting(int count) {
    return 'تقارير في الانتظار: $count';
  }

  @override
  String nameAndAge(String name, int age) {
    return '$name · $age سنة';
  }

  @override
  String get sharedPatients => 'المرضى';

  @override
  String get noSharedPatients => 'لم يشارك أي مريض ملفه معك بعد.';

  @override
  String grantedBy(String name, String time) {
    return 'منحها $name · $time';
  }

  @override
  String notCheckedList(String items) {
    return 'لم تتحقق منها القواعد التجريبية: $items';
  }

  @override
  String missingDataList(String items) {
    return 'غير مسجل في الملف: $items';
  }

  @override
  String get noSampleAlerts => 'لم تُصدر القواعد التجريبية أي تنبيه.';

  @override
  String get editPrescription => 'تعديل الوصفة';

  @override
  String get currentPrescriptionFromReport => 'الوصفة الحالية (من التقرير)';

  @override
  String get reset => 'إعادة ضبط';

  @override
  String get chipAllergy => 'حساسية';

  @override
  String get chipInteraction => 'تداخل';

  @override
  String get chipEdited => 'معدلة';

  @override
  String get chipDoseChanged => 'تغيرت الجرعة';

  @override
  String get chipUnchanged => 'دون تغيير';

  @override
  String get original => 'الأصلي';

  @override
  String get recheckPassed => 'نجح فحص السلامة';

  @override
  String get recheckWarnings => 'وجد فحص السلامة تحذيرات';

  @override
  String get recheckFailed => 'فشل فحص السلامة';

  @override
  String get runSafetyRecheck => 'إعادة فحص السلامة';

  @override
  String get recheckDone => 'تم إجراء فحص السلامة مرة أخرى.';

  @override
  String get rejectionReason => 'سبب الرفض';

  @override
  String get changeAndApprove => 'تعديل الجرعة واعتماد';

  @override
  String changedTo(String name, String instructions) {
    return 'تغير $name إلى $instructions';
  }

  @override
  String get approveReportBody => 'تطبيق القرار وتحديث أدوية المريض.';

  @override
  String get rejectReportBody => 'إعادته إلى الصيدلي للمراجعة.';

  @override
  String get submittedAt => 'وقت الإرسال';

  @override
  String doctorNoteLine(String note) {
    return 'الطبيب: $note';
  }

  @override
  String get errorNotYourReport => 'هذا التقرير غير متاح لك.';

  @override
  String get errorNoOutcome => 'اختر قرارًا طبيًا أولًا.';

  @override
  String get errorNoChanges => 'غيّر الوصفة قبل حفظها.';

  @override
  String get errorWrongKindOfChange =>
      'هذا التغيير لا يطابق القرار المختار. لاستبدال دواء، اختر استبدال الدواء.';

  @override
  String get errorRecheckRequired =>
      'تغير فحص السلامة. راجعه ثم أكّد مرة أخرى.';

  @override
  String get errorCriticalAlert =>
      'الوصفة المعدلة بها تنبيه خطير ولا يمكن اعتمادها.';

  @override
  String get doseAndFrequency => 'الجرعة والتكرار';

  @override
  String get errorRoleNotAllowed => 'لا يمكن إنشاء هذا النوع من الحسابات هنا.';

  @override
  String get verification => 'التحقق';

  @override
  String get verificationSubtitle => 'كل الصيادلة';

  @override
  String get showPendingApplications => 'عرض الطلبات المعلقة';

  @override
  String get searchNameOrLicence => 'ابحث بالاسم أو رقم الترخيص';

  @override
  String get noApplications => 'لا توجد طلبات هنا.';

  @override
  String get noMatchingApplication => 'لا يوجد طلب يطابق بحثك.';

  @override
  String get yesterday => 'أمس';

  @override
  String get flagWaitingForPhoto => 'في انتظار صورة جديدة';

  @override
  String get flagBlurryPhoto => 'صورة الترخيص غير واضحة';

  @override
  String get flagNameMismatch => 'الاسم لا يطابق الهوية';

  @override
  String get flagNotInRegistry => 'غير مقيد بالسجل';

  @override
  String get reviewApplicant => 'مراجعة مقدم الطلب';

  @override
  String get cardNotUploaded => 'لا يتم رفع صورة بعد. هذا رسم توضيحي فقط.';

  @override
  String get checkName => 'الاسم';

  @override
  String get checkLicenceId => 'رقم الترخيص';

  @override
  String get checkExpiry => 'الانتهاء';

  @override
  String get checkRegistry => 'السجل';

  @override
  String get checkMatches => 'مطابق';

  @override
  String get checkMismatch => 'غير مطابق';

  @override
  String get checkValid => 'ساري';

  @override
  String get checkExpired => 'منتهي';

  @override
  String get checkChecked => 'تم الفحص';

  @override
  String get checkFailed => 'فشل';

  @override
  String get checkNotChecked => 'لم يُفحص';

  @override
  String get registryFound => 'مقيد · عضو نشط';

  @override
  String get registryNotFound => 'لا توجد عضوية سارية';

  @override
  String get registryNotLookedUp => 'لم يتم البحث';

  @override
  String get nothingCheckedWarning =>
      'لم يتم فحص أي شيء تلقائيًا. تحقق من الترخيص بنفسك قبل الاعتماد.';

  @override
  String get checksNotPassedWarning =>
      'لم تنجح كل الفحوصات. راجع الأمر قبل الاعتماد.';

  @override
  String get confirmCheckedMyself => 'لقد تحققت من هذا الترخيص بنفسي.';

  @override
  String get noteToApplicant => 'سبب الرفض';

  @override
  String get noteToApplicantHint =>
      'مطلوب عند الرفض فقط. لا تُرسل ملاحظة عند الاعتماد.';

  @override
  String get askForClearerPhoto => 'طلب صورة أوضح';

  @override
  String get approveAccount => 'اعتماد الحساب';

  @override
  String get rejectApplication => 'رفض';

  @override
  String get accountApproved => 'تم اعتماد الحساب.';

  @override
  String get applicationRejected => 'تم رفض الطلب.';

  @override
  String get photoRequested => 'تم طلب صورة أوضح.';

  @override
  String get noReviewNote => 'لم تُترك ملاحظة.';

  @override
  String get navVerify => 'التحقق';

  @override
  String get administrator => 'مدير النظام';

  @override
  String get errorNotAdmin => 'هذا الإجراء لمدير النظام فقط.';

  @override
  String get errorUnknownApplicant => 'لم يعد هذا الطلب متاحًا.';

  @override
  String get errorApplicantNotWaiting => 'هذا الطلب لا ينتظر قرارًا.';

  @override
  String get errorApplicantNoteRequired => 'اكتب سبب رفض هذا الطلب.';

  @override
  String get errorChecksNotConfirmed => 'أكّد أنك تحققت من هذا الترخيص.';

  @override
  String get licenceRejectedChip => 'تم رفض الترخيص';

  @override
  String get licenceRejectedTitle => 'لم تتم الموافقة على ترخيصك';

  @override
  String get licenceRejectedBody => 'صحح بياناتك وأرسلها مرة أخرى.';

  @override
  String get newPhotoChip => 'مطلوب صورة جديدة';

  @override
  String get newPhotoTitle => 'نحتاج إلى صورة أوضح';

  @override
  String get newPhotoBody => 'ارفع صورة أوضح لكارنيه الترخيص وأرسلها مرة أخرى.';

  @override
  String get noteFromReviewer => 'ملاحظة من المراجع';

  @override
  String get filterAllRoles => 'الكل';

  @override
  String get suspend => 'إيقاف';

  @override
  String get noMatchingDrug => 'لا يوجد دواء مطابق.';

  @override
  String get errorNoConnection =>
      'لا يوجد اتصال. تحقق من الإنترنت وحاول مرة أخرى.';

  @override
  String get errorTimeout => 'استغرق الخادم وقتًا طويلًا للرد. حاول مرة أخرى.';

  @override
  String get errorSessionExpired => 'انتهت جلستك. يرجى تسجيل الدخول مرة أخرى.';

  @override
  String get errorForbidden => 'ليس لديك صلاحية للقيام بذلك.';

  @override
  String get errorNotFound => 'تعذر العثور على هذا.';

  @override
  String get errorConflict =>
      'تم تغيير هذا في مكان آخر. أعد التحميل وحاول مرة أخرى.';

  @override
  String get errorTooManyRequests =>
      'طلبات كثيرة جدًا. انتظر قليلًا ثم حاول مرة أخرى.';

  @override
  String get errorServiceUnavailable =>
      'الخدمة غير متاحة الآن. حاول مرة أخرى لاحقًا.';

  @override
  String get errorUpdateRequired =>
      'لم يعد هذا الإصدار من روشيتا مدعومًا. يرجى تحديث التطبيق.';

  @override
  String get newReminder => 'تذكير جديد';

  @override
  String get editReminder => 'تعديل التذكير';

  @override
  String get reminderMedicationLabel => 'الدواء';

  @override
  String get reminderMedicationHint => 'مثل أموكسيسيلين ٥٠٠ ملغ';

  @override
  String get reminderDoseHint => 'مثل كبسولة واحدة';

  @override
  String get reminderQuickSetup => 'إعداد سريع';

  @override
  String get reminderQuickSetupNote =>
      'اختر عدد مرات تناول الدواء وسنملأ المواعيد لك. يمكنك تعديلها بعد ذلك.';

  @override
  String get frequencyEvery12Hours => 'كل ١٢ ساعة';

  @override
  String get frequencyFourTimesDaily => '٤ مرات يوميًا';

  @override
  String get frequencyBedtime => 'قبل النوم';

  @override
  String get mealTimingLabel => 'علاقته بالأكل';

  @override
  String get mealAnyTime => 'في أي وقت';

  @override
  String get mealBeforeFood => 'قبل الأكل';

  @override
  String get mealWithFood => 'مع الأكل';

  @override
  String get mealAfterFood => 'بعد الأكل';

  @override
  String get mealEmptyStomach => 'على معدة فارغة';

  @override
  String get mealBeforeFoodNote =>
      'المواعيد قبل أوقات الوجبات المعتادة بـ ٣٠ دقيقة.';

  @override
  String get mealWithFoodNote =>
      'المواعيد في أوقات الوجبات المعتادة. تناول الجرعة مع الوجبة.';

  @override
  String get mealAfterFoodNote =>
      'المواعيد بعد أوقات الوجبات المعتادة بـ ٣٠ دقيقة.';

  @override
  String get mealEmptyStomachNote =>
      'المواعيد قبل أوقات الوجبات المعتادة بساعة. انتظر قبل أن تأكل.';

  @override
  String get doseSuggestionsLabel => 'جرعات مقترحة';

  @override
  String get doseHalfTablet => 'نصف قرص';

  @override
  String doseMilliliters(String amount) {
    return '$amount مل';
  }

  @override
  String doseDrops(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count قطرة',
      few: '$count قطرات',
      two: 'قطرتان',
      one: 'قطرة واحدة',
    );
    return '$_temp0';
  }

  @override
  String dosePuffs(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count بخة',
      few: '$count بخات',
      two: 'بخّتان',
      one: 'بخة واحدة',
    );
    return '$_temp0';
  }

  @override
  String doseSachets(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ظرفًا',
      few: '$count ظروف',
      two: 'ظرفان',
      one: 'ظرف واحد',
    );
    return '$_temp0';
  }

  @override
  String get doseInjection => 'حقنة واحدة';

  @override
  String get doseApplyThin => 'ضع طبقة رقيقة';

  @override
  String get reminderFrequencyHint => 'اختر عدد المرات';

  @override
  String get doseSuggestionHint => 'اختر جرعة مقترحة';

  @override
  String get reminderTimesLabel => 'المواعيد';

  @override
  String get addReminderTime => 'إضافة موعد';

  @override
  String get removeReminderTime => 'إزالة هذا الموعد';

  @override
  String get reminderNoTimesNote =>
      'بدون موعد يُحفظ الدواء عند الحاجة ولا يُرسل أي إشعار.';

  @override
  String get saveReminder => 'حفظ التذكير';

  @override
  String get deleteReminder => 'حذف التذكير';

  @override
  String get deleteReminderTitle => 'حذف هذا التذكير؟';

  @override
  String deleteReminderBody(String medication) {
    return 'لن يتم تذكيرك بعد الآن بـ $medication.';
  }

  @override
  String get reminderSaved => 'تم حفظ التذكير.';

  @override
  String get reminderDeleted => 'تم حذف التذكير.';

  @override
  String get reminderNotificationsDenied =>
      'الإشعارات متوقفة لتطبيق روشتة، لذلك لا يمكن للتذكيرات تنبيهك. فعّلها من إعدادات جهازك.';

  @override
  String get reminderInexact =>
      'قد تصل التذكيرات متأخرة بضع دقائق. اسمح بـ \"المنبهات والتذكيرات\" لتطبيق روشتة في إعدادات جهازك لمواعيد دقيقة.';

  @override
  String get remindersTurnedOff =>
      'تذكيرات الأدوية متوقفة في إعدادات الإشعارات، لذلك لن يُرسل أي تذكير.';

  @override
  String get openNotificationSettings => 'إعدادات الإشعارات';

  @override
  String get noRemindersYet =>
      'لا توجد تذكيرات بعد. أضف تذكيرًا ليتم تنبيهك عند موعد الجرعة.';

  @override
  String get reminderNotificationTitle => 'حان موعد دوائك';

  @override
  String reminderNotificationBody(String medication, String dose) {
    return '$medication · $dose';
  }

  @override
  String get errorEmptyReminderMedication => 'أدخل اسم الدواء.';

  @override
  String get errorTooManyReminderTimes =>
      'يمكن أن يحتوي التذكير على ١٢ موعدًا يوميًا كحد أقصى.';

  @override
  String get markTaken => 'تم التناول';

  @override
  String get doseMarkedTaken => 'تم تسجيل الجرعة.';

  @override
  String get errorEmailNotVerified =>
      'لم يتم تأكيد بريدك الإلكتروني بعد. افتح الرابط الذي أرسلناه إليك أو اطلب رابطًا جديدًا.';

  @override
  String get errorAwaitingApproval =>
      'حسابك في انتظار موافقة المسؤول على ترخيصك.';

  @override
  String get errorRegistrationRejected =>
      'تم رفض تسجيلك. يرجى التواصل مع المسؤول.';

  @override
  String get errorLicenceRegistered => 'رقم الترخيص هذا مسجل بالفعل.';

  @override
  String get errorEmptyCurrentPassword =>
      'أدخل كلمة المرور الحالية لتغيير بريدك الإلكتروني أو كلمة المرور.';

  @override
  String get errorSameEmail => 'هذا هو بريدك الإلكتروني بالفعل.';

  @override
  String get resendVerificationEmail => 'إعادة إرسال رسالة التأكيد';

  @override
  String verifyEmailLinkBody(String email) {
    return 'أرسلنا رابطًا إلى $email. افتحه ثم اضغط الزر في الصفحة التي تظهر لتأكيد عنوانك.';
  }

  @override
  String get verifyEmailNotSent =>
      'تم إنشاء حسابك، لكن تعذر إرسال رسالة التأكيد. اطلب رسالة جديدة بالأسفل.';

  @override
  String get awaitingApprovalNote =>
      'بعد تأكيد بريدك الإلكتروني يراجع المسؤول ترخيصك. يمكنك تسجيل الدخول بعد الموافقة عليه.';

  @override
  String get verifiedGoToLogin => 'تم التأكيد، تسجيل الدخول';

  @override
  String resetLinkSentBody(String email) {
    return 'إذا كان هناك حساب مؤكد يستخدم $email فقد أرسلنا إليه رابطًا لاختيار كلمة مرور جديدة. افتحه وعيّن كلمة المرور الجديدة في تلك الصفحة ثم سجّل الدخول.';
  }

  @override
  String get backToLogIn => 'العودة لتسجيل الدخول';

  @override
  String get sendResetLink => 'إرسال رابط إعادة التعيين';

  @override
  String get linkResent =>
      'إذا كان الحساب لا يزال بحاجة إليه، فقد تم إرسال رابط جديد.';

  @override
  String get didntReceiveEmail => 'لم تصلك الرسالة؟';

  @override
  String get resendLink => 'إعادة إرسال الرابط';

  @override
  String get currentPassword => 'كلمة المرور الحالية';

  @override
  String get currentPasswordHint =>
      'مطلوبة لتغيير البريد الإلكتروني أو كلمة المرور';

  @override
  String emailChangeLinkSent(String email) {
    return 'أرسلنا رابط تأكيد إلى $email. سيتغير بريدك الإلكتروني عند فتحه.';
  }

  @override
  String get passwordChangedLogInAgain =>
      'تم تغيير كلمة المرور. يرجى تسجيل الدخول مرة أخرى.';

  @override
  String takePrescribedDose(String dose, String frequency, String route) {
    return 'تناول $dose، $frequency، $route.';
  }

  @override
  String sinceDate(String date) {
    return 'منذ $date، بدون تاريخ انتهاء';
  }

  @override
  String get aboutThisDrug => 'عن هذا الدواء';

  @override
  String get drugBankSource => 'من DrugBank. معلومات عامة وليست نصيحة خاصة بك.';

  @override
  String get prescriptionCancelled => 'ملغاة';

  @override
  String get checkSafety => 'فحص سلامة الأدوية';

  @override
  String get accessCode => 'رمز الوصول';

  @override
  String get accessCodeNote => 'أعطِ هذا الرمز للصيدلي لفتح هذه الوصفة.';

  @override
  String get codeCopied => 'تم نسخ الرمز.';

  @override
  String get copyCode => 'نسخ الرمز';

  @override
  String get safetyRisksFound =>
      'تم العثور على مخاطر محتملة. راجع كلًا منها مع طبيب أو صيدلي.';

  @override
  String get safetyNoKnownRisks =>
      'لم يتم العثور على مخاطر معروفة. هذا ليس دليلًا على أن الأدوية آمنة.';

  @override
  String get safetyIncomplete =>
      'تعذر إكمال بعض الفحوصات، لذا فإن عدم العثور على شيء فيها لا يعني شيئًا.';

  @override
  String analyzedAt(String moment) {
    return 'تم الفحص $moment';
  }

  @override
  String get missingInformation => 'ناقص';

  @override
  String patientReportedSeverity(String severity) {
    return 'حسب المريض: $severity';
  }

  @override
  String get checkDrugInteraction => 'التداخلات الدوائية';

  @override
  String get checkAllergy => 'الحساسية';

  @override
  String get checkMedicalCondition => 'الحالات المرضية';

  @override
  String get checkAge => 'العمر';

  @override
  String get checkPregnancy => 'الحمل';

  @override
  String get checkOther => 'فحص آخر';

  @override
  String get statusRisksDetected => 'توجد مخاطر';

  @override
  String get statusNoKnownRisk => 'لا مخاطر معروفة';

  @override
  String get statusCouldNotComplete => 'لم يُفحص';

  @override
  String get statusNotApplicable => 'لا ينطبق';

  @override
  String get findingKnownInteraction => 'تداخل معروف';

  @override
  String get findingExactAllergy => 'يطابق حساسية';

  @override
  String get findingPossibleAllergy => 'قد يطابق حساسية';

  @override
  String get findingSourceMention => 'مذكور في معلومات الدواء';

  @override
  String get findingOther => 'ملاحظة';

  @override
  String get accessCodeForPatient =>
      'أعطِ هذا الرمز للمريض. يفتح الصيدلي الوصفة به.';

  @override
  String addAsTyped(String text) {
    return 'إضافة \"$text\"';
  }

  @override
  String ageYears(int age) {
    String _temp0 = intl.Intl.pluralLogic(
      age,
      locale: localeName,
      other: 'العمر $age سنة',
      one: 'عمر سنة واحدة',
    );
    return '$_temp0';
  }

  @override
  String get alternatives => 'البدائل';

  @override
  String get approve => 'موافقة';

  @override
  String get assistantDisclaimerTitle => 'قبل أن تسأل';

  @override
  String get assistantDisclaimerBody =>
      'تُرسل رسائلك إلى خدمة ذكاء اصطناعي خارجية. يقدم روشي معلومات عامة فقط، ولا يرى سجلاتك، ولا يغني عن طبيبك أو الصيدلي.';

  @override
  String get iUnderstand => 'فهمت';

  @override
  String get cancelPrescription => 'إلغاء الوصفة';

  @override
  String get cancellationReason => 'سبب الإلغاء';

  @override
  String get cancellationReasonHint => 'لماذا تُلغى هذه الوصفة؟';

  @override
  String get prescriptionWasCancelled => 'تم إلغاء الوصفة.';

  @override
  String get chooseDate => 'اختر تاريخًا';

  @override
  String get choosePatientFirst => 'اختر مريضًا مرتبطًا أولًا';

  @override
  String get dateOfBirth => 'تاريخ الميلاد';

  @override
  String get dispense => 'صرف';

  @override
  String get dispensed => 'تم صرف الأدوية.';

  @override
  String get dispenseNote =>
      'يمكنك صرف جزء من الدواء الآن والباقي لاحقًا. لا يمكن أن يتجاوز الإجمالي الكمية الموصوفة.';

  @override
  String get dispensingHistory => 'سجل الصرف';

  @override
  String get nothingDispensedYet => 'لم يُصرف شيء بعد.';

  @override
  String get doctorLicenceOptional => 'رقم ترخيص الطبيب (اختياري)';

  @override
  String get doctorName => 'اسم الطبيب الواصف';

  @override
  String get doctorNameHint => 'كما هو مكتوب في الوصفة';

  @override
  String get doseAmount => 'الجرعة';

  @override
  String get doseUnitLabel => 'الوحدة';

  @override
  String drugBankMatched(String id) {
    return 'تمت مطابقته مع DrugBank $id. يمكن فحصه للتداخلات.';
  }

  @override
  String durationDays(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days يوم',
      one: 'يوم واحد',
    );
    return '$_temp0';
  }

  @override
  String get durationDaysLabel => 'المدة بالأيام (اختياري)';

  @override
  String get errorMessageTooLong => 'يمكن أن تصل الرسالة إلى ٢٠٠٠ حرف.';

  @override
  String get frequencyHint => 'مثل كل ٨ ساعات';

  @override
  String get frequencyFieldLabel => 'عدد المرات';

  @override
  String get interactsWithOriginal => 'تداخل معروف مع الدواء الموصوف';

  @override
  String get licenceApprovedByAdmin => 'وافق المسؤول على ترخيصك.';

  @override
  String get linkPatientHint => 'بالرقم الذي يريك إياه';

  @override
  String linkRequestsSummary(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count طلبات بانتظارك',
      one: 'طلب واحد بانتظارك',
      zero: 'لا يوجد طلبات',
    );
    return '$_temp0';
  }

  @override
  String get medicationLabel => 'الدواء';

  @override
  String get noCandidatesFound => 'لم يُعثر على شيء.';

  @override
  String noDrugBankMatch(String query) {
    return 'لا يوجد تطابق في DrugBank لـ \"$query\". يمكنك حفظه كما هو مكتوب، لكن لا يمكن فحصه للتداخلات.';
  }

  @override
  String get noRecordedPrescriptions => 'لم تسجل أي وصفات بعد.';

  @override
  String get notAccessCode => 'هذا ليس رمز وصول لوصفة.';

  @override
  String get notesLabel => 'ملاحظات';

  @override
  String get openPrescription => 'فتح وصفة';

  @override
  String get openPrescriptionBody =>
      'أدخل رمز الوصول المكون من ١٢ حرفًا من تطبيق المريض فتحها يتيح لك فحصها وصرفها.';

  @override
  String get openPrescriptionHint => 'برمز وصول المريض';

  @override
  String get otherIngredientTitle => 'مادة فعالة مختلفة';

  @override
  String get patientDetails => 'المريض';

  @override
  String get patientEmail => 'البريد الإلكتروني للمريض';

  @override
  String get patientHidden => 'مريض';

  @override
  String get patientLabel => 'المريض';

  @override
  String get patientMatchNote =>
      'يجب أن يكون للمريض حساب في روشتة بهذا البريد وتاريخ الميلاد.';

  @override
  String patientsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count مرضى',
      one: 'مريض واحد',
      zero: 'لا يوجد مرضى',
    );
    return '$_temp0';
  }

  @override
  String get prescribingDoctor => 'الطبيب الواصف';

  @override
  String get prescriptionDate => 'تاريخ الوصفة';

  @override
  String get quantityLabel => 'الكمية (اختياري)';

  @override
  String quantityLeft(String left, String total, String unit) {
    return 'متبقٍ $left من $total $unit';
  }

  @override
  String quantityToDispense(String unit) {
    return 'الكمية المصروفة $unit';
  }

  @override
  String get quantityUnitLabel => 'الوحدة';

  @override
  String get recordPrescription => 'تسجيل وصفة';

  @override
  String get recordPrescriptionHint => 'من ورقة أو نسخة إلكترونية';

  @override
  String get recordedPrescriptions => 'الوصفات المسجلة';

  @override
  String recordedTodaySummary(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count اليوم',
      one: 'واحدة اليوم',
      zero: 'لا شيء اليوم',
    );
    return '$_temp0';
  }

  @override
  String get reject => 'رفض';

  @override
  String get routeInhaled => 'استنشاق';

  @override
  String get routeInjection => 'حقن';

  @override
  String get routeLabel => 'طريقة الأخذ';

  @override
  String get routeOral => 'عن طريق الفم';

  @override
  String get routeTopical => 'موضعي';

  @override
  String get sameIngredientTitle => 'نفس المادة الفعالة';

  @override
  String get scanAccessCode => 'مسح رمز الوصول';

  @override
  String get scanAccessCodeHint =>
      'وجّه الكاميرا إلى رمز QR في شاشة وصفة المريض.';

  @override
  String get searchConditions => 'ابحث عن الحالات';

  @override
  String get searchDrugBankHint =>
      'ابحث في DrugBank بالاسم أو العلامة التجارية';

  @override
  String get sourceElectronic => 'نسخة إلكترونية';

  @override
  String get sourceLabelTitle => 'مصدر التسجيل';

  @override
  String get sourcePaper => 'ورقة';

  @override
  String get unverifiedDrug => 'غير مطابق مع DrugBank';

  @override
  String get unverifiedDrugNote =>
      'لا يمكن فحص تداخلات الأدوية غير المطابقة مع DrugBank.';

  @override
  String get verifiedDrug => 'مطابق مع DrugBank';

  @override
  String get waitingToDispense => 'بانتظار الصرف';

  @override
  String waitingToDispenseSummary(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count وصفات',
      one: 'وصفة واحدة',
      zero: 'لا شيء بانتظار',
    );
    return '$_temp0';
  }

  @override
  String get walkInPatient => 'مريض بدون حساب';

  @override
  String writtenAs(String name) {
    return 'مكتوب باسم $name';
  }

  @override
  String get errorEmptyAccessCode => 'أدخل رمز الوصول للوصفة.';

  @override
  String get errorEmptyClaimCode =>
      'أدخل رمز المطالبة الذي أعطاك إياه الصيدلي.';

  @override
  String get errorEmptyReason => 'اكتب السبب.';

  @override
  String get errorReasonTooLong => 'السبب أطول من ٥٠٠ حرف.';

  @override
  String get errorInvalidDose => 'أدخل جرعة أكبر من صفر.';

  @override
  String get errorInvalidDuration =>
      'أدخل مدة من ١ إلى ٣٦٥٠ يومًا أو اتركها فارغة.';

  @override
  String get errorInvalidQuantity => 'أدخل كمية أكبر من صفر أو اتركها فارغة.';

  @override
  String get errorInvalidPrescriptionDate =>
      'لا يمكن أن يكون تاريخ الوصفة بعد أكثر من يوم أو قبل أكثر من خمس سنوات.';

  @override
  String get errorMissingDateOfBirth => 'اختر تاريخ ميلاد المريض.';

  @override
  String get errorMissingDoctorName => 'أدخل اسم الطبيب الواصف.';

  @override
  String get errorMissingDoseUnit => 'أدخل وحدة الجرعة، مثل ملغ.';

  @override
  String get errorMissingDrugName => 'اختر دواءً أو اكتب اسمه.';

  @override
  String get errorMissingFrequency => 'أدخل عدد مرات التناول.';

  @override
  String get errorMissingRoute => 'أدخل طريقة الأخذ، مثل عن طريق الفم.';

  @override
  String get errorNothingToDispense => 'أدخل كمية لدواء واحد على الأقل.';

  @override
  String get errorQuantityTooLarge => 'هذا أكثر من المتبقي للصرف.';

  @override
  String get errorTooManyItems => 'يمكن أن تحتوي الوصفة على ٥٠ دواءً كحد أقصى.';

  @override
  String get notDispensed => 'لم تُصرف';

  @override
  String get partiallyDispensed => 'صُرفت جزئيًا';

  @override
  String get fullyDispensed => 'صُرفت بالكامل';

  @override
  String get quantityNotSpecified => 'لم تُحدد كمية';

  @override
  String get sourceDoctor => 'كتبها الطبيب';

  @override
  String get sourceUnknown => 'غير معروف';

  @override
  String get ringAsAlarm => 'رنين مثل المنبه';

  @override
  String get ringAsAlarmNote =>
      'يشغّل صوت المنبه حتى ترد، حتى في الوضع الصامت، ويظهر فوق شاشة القفل.';

  @override
  String get snoozeAlarm => 'غفوة ١٠ دقائق';

  @override
  String get dismissAlarm => 'إغلاق';

  @override
  String get alarmSnoozed => 'سيرن مرة أخرى بعد ١٠ دقائق.';

  @override
  String get alarmChannelName => 'منبهات الأدوية';

  @override
  String get reminderChannelName => 'تذكيرات الأدوية';

  @override
  String get accessApprovedByPatient => 'وافق المريض على الوصول';

  @override
  String accessApprovedSince(String date) {
    return 'تمت الموافقة في $date';
  }

  @override
  String get accessDeclinedBody => 'رفض المريض طلبك للاطلاع على ملفه الطبي.';

  @override
  String get accessRevokedBody =>
      'تم إلغاء وصولك إلى الملف الطبي لهذا المريض أو لم يعد فعالًا.';

  @override
  String get accessDurationTitle => 'حتى ينهيها المريض';

  @override
  String get accessDurationBody =>
      'بعد الموافقة يمكنك فتح الملف حتى يلغي المريض وصولك.';

  @override
  String get accessNone => 'لا يوجد وصول';

  @override
  String get accessPending => 'في انتظار المريض';

  @override
  String get accessRequests => 'طلبات الوصول';

  @override
  String get accessRequestsScope =>
      'تظهر هنا الطلبات المرسلة منذ فتح التطبيق فقط. المرضى الموافقون في تبويب المرضى.';

  @override
  String get noAccessRequests => 'لم تُرسل أي طلبات بعد.';

  @override
  String get activityRecorded => 'المسجلة';

  @override
  String get affectedMedications => 'الأدوية';

  @override
  String get allChecksRan => 'تمت كل الفحوصات، وهذا لا يثبت أن الوصفة آمنة.';

  @override
  String get someChecksDidNotRun => 'تعذر إكمال بعض الفحوصات.';

  @override
  String get alternativesComparison => 'مقارنة البدائل';

  @override
  String approvedOn(String date) {
    return 'وافق في $date';
  }

  @override
  String get approvedPatientsSubtitle => 'المرضى الذين يشاركونك ملفاتهم';

  @override
  String get biologicalSex => 'الجنس';

  @override
  String get checkAccess => 'تحقق من وصولي';

  @override
  String get checkAgain => 'تحقق مرة أخرى';

  @override
  String get checkNotRunBody => 'تعذر إكمال هذا الفحص. راجعه بنفسك.';

  @override
  String get checkTypeLabel => 'الفحص';

  @override
  String get chipCancelled => 'ملغاة';

  @override
  String get chipDispensed => 'تم صرفها';

  @override
  String get chipToDispense => 'للصرف';

  @override
  String get comparisonOnly =>
      'تعرض المقارنة ما في قاعدة بيانات الأدوية فقط، ولا ترتبها ولا تغني عن الحكم الطبي.';

  @override
  String get dispensingRecorded => 'تم تسجيل الصرف';

  @override
  String dispensingRecordedBody(String id) {
    return 'تم تسجيل صرف $id.';
  }

  @override
  String get doctorFinalDecisionBody =>
      'يقرر المختص الطبي ما إذا كان البديل مناسبًا.';

  @override
  String get drugCategories => 'الفئات';

  @override
  String get drugSearchFailed => 'تعذر إتمام البحث. حاول مرة أخرى.';

  @override
  String get enterPatientId => 'أدخل رقم المريض';

  @override
  String get patientIdHint => 'معرّف الصيدلية من شاشة معرّف المريض';

  @override
  String get errorChooseMedication => 'اختر الدواء المراد استبداله.';

  @override
  String get errorEmptyPatientId => 'أدخل رقم المريض.';

  @override
  String get errorInvalidPatientId => 'هذا لا يبدو رقم مريض.';

  @override
  String get errorNotOnServer => 'هذه الخاصية غير متاحة على الخادم بعد.';

  @override
  String get indication => 'دواعي الاستعمال';

  @override
  String get mechanism => 'آلية العمل';

  @override
  String get medicalProfileTitle => 'الملف الطبي';

  @override
  String get medicationsFromPrescriptions =>
      'من الوصفات المسجلة على روشتة. قد يتناول المريض أدوية أخرى.';

  @override
  String get noApprovedPatients => 'لم يوافق أي مريض على وصولك بعد.';

  @override
  String get noCurrentPrescribed => 'لا توجد أدوية حالية في هذه الوصفات.';

  @override
  String get noFindingsIsNotSafety =>
      'لم ترد أي نتائج، وهذا لا يثبت أن الوصفة آمنة.';

  @override
  String get noMatchingPatient => 'لا يوجد مريض مطابق.';

  @override
  String get noPrescriptionHistory => 'لا توجد وصفات للعرض.';

  @override
  String get noneInProfile => 'لا شيء مسجل في الملف';

  @override
  String notCompletedCount(int count) {
    return '$count غير مكتمل';
  }

  @override
  String risksCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'مخاطر: $count',
      one: 'خطر واحد',
      zero: 'لم ترد نتائج',
    );
    return '$_temp0';
  }

  @override
  String get notProvided => 'غير متوفر';

  @override
  String get notStated => 'غير محدد';

  @override
  String get openMedicalProfile => 'فتح الملف الطبي';

  @override
  String get patientAccess => 'وصول المريض';

  @override
  String get patientConsentExplained =>
      'يوافق المريض أو يرفض من تطبيق روشتة، ويرسل الخادم رده إلى بريدك.';

  @override
  String get patientFactorLabel => 'عامل المريض';

  @override
  String get pendingConsentTitle => 'في انتظار موافقة المريض';

  @override
  String get pendingConsentNoTime => 'في انتظار موافقة المريض من تطبيق روشتة.';

  @override
  String get pharmacistPrescriptionsSubtitle => 'الوصفات التي سجلتها';

  @override
  String get pregnancyStatus => 'الحمل';

  @override
  String get prescriptionLabel => 'الوصفة';

  @override
  String prescriptionsByYou(int count) {
    return 'وصفات سجلتها له: $count';
  }

  @override
  String get readOnlyHistory => 'للقراءة فقط';

  @override
  String recordedOn(String date) {
    return 'تاريخ الوصفة: $date';
  }

  @override
  String sentOn(String date) {
    return 'أُرسل: $date';
  }

  @override
  String get reportDetailsTitle => 'تفاصيل التقرير';

  @override
  String get requestAgainBody =>
      'أرسل طلب وصول جديدًا للمريض. يفتح الملف بعد موافقته.';

  @override
  String get requestProfileForChecks =>
      'ابحث عن المريض لطلب ملفه من أجل هذه الفحوصات';

  @override
  String get safetyAlertDetail => 'تفاصيل التنبيه';

  @override
  String get safetyReportTitle => 'تقرير الأمان';

  @override
  String get saveAndCheck => 'حفظ وإجراء فحص الأمان';

  @override
  String get searchAlternativesTitle => 'البحث عن بدائل';

  @override
  String get searchAlternativesSubtitle =>
      'اختر دواءً لاقتراحه أو دواءين للمقارنة.';

  @override
  String get searchPatientName => 'ابحث باسم المريض';

  @override
  String get selectedToCompare => 'المختارة';

  @override
  String get severityLabel => 'درجة الخطورة';

  @override
  String get findingSourceLabel => 'المصدر';

  @override
  String get stepYouRequest => 'طلبك';

  @override
  String get stepPatientConsent => 'موافقة المريض';

  @override
  String get stepAccessGranted => 'تم منح الوصول';

  @override
  String get tabMedications => 'الأدوية';

  @override
  String get typeIdInstead => 'اكتب الرقم بدلًا من ذلك';

  @override
  String get typeToSearchDrugs => 'اكتب اسم دواء للبحث.';

  @override
  String get shareIdNote =>
      'دع الصيدلاني يمسح الرمز أو يكتب هذا الرقم. لا يمنح أي صلاحية وصول بمفرده.';

  @override
  String get forYourDoctor => 'أعطِ هذا الرقم لطبيبك.';

  @override
  String get forPharmacies => 'للصيدليات';

  @override
  String get pharmacyCodeNote =>
      'يمسح الصيدلي هذا الرمز أو يكتب هذا المعرّف للعثور عليك، وهو لا يمنح أي وصول بمفرده.';

  @override
  String get copyPharmacyId => 'نسخ معرّف الصيدلية';

  @override
  String get pharmacyIdCopied => 'تم نسخ معرّف الصيدلية.';

  @override
  String get pharmacistAccess => 'وصول الصيادلة';

  @override
  String get pharmacistAccessNote =>
      'اختر الصيادلة الذين يمكنهم قراءة ملفك الطبي. اسحب لأسفل للتحقق من الطلبات الجديدة.';

  @override
  String get pharmacistRequestsHeading => 'في انتظار ردك';

  @override
  String get noPharmacistRequests => 'لا توجد طلبات في الانتظار.';

  @override
  String get authorizedPharmacistsHeading => 'صيادلة لديهم وصول';

  @override
  String get noAuthorizedPharmacists => 'لا يوجد صيدلي لديه وصول.';

  @override
  String get sharedIfAccepted =>
      'إذا وافقت، يمكن لهذا الصيدلي رؤية تاريخ ميلادك وجنسك وحالة الحمل والحساسية والحالات الطبية والوصفات حتى تزيله.';

  @override
  String pharmacistAskedOn(String date) {
    return 'طلب في $date';
  }

  @override
  String accessSince(String date) {
    return 'لديه وصول منذ $date';
  }

  @override
  String get acceptRequest => 'موافقة';

  @override
  String get declineRequest => 'رفض';

  @override
  String get removeAccess => 'إزالة الوصول';

  @override
  String get removeAccessQuestion => 'إزالة وصول هذا الصيدلي؟';

  @override
  String removeAccessMessage(String name) {
    return 'لن يتمكن $name من قراءة ملفك الطبي بعد الآن.';
  }

  @override
  String get removeAccessConfirm => 'إزالة';

  @override
  String get pharmacistAccepted => 'أصبح بإمكان الصيدلي قراءة ملفك.';

  @override
  String get pharmacistDeclined => 'تم رفض الطلب.';

  @override
  String get pharmacistAccessRemoved => 'تمت إزالة الوصول.';

  @override
  String get errorDoctorNumber =>
      'هذا ليس رقم الصيدلية. اطلب الرقم من شاشة رقمي أو امسح رمز QR.';

  @override
  String get aboutApplicant => 'نبذة';

  @override
  String get navErasure => 'المسح';

  @override
  String get erasureTitle => 'طلبات المسح';

  @override
  String get erasureSubtitle => 'بيانات مرضى بلا حساب في انتظار المسح';

  @override
  String get erasureNoDetailsNote =>
      'لا تظهر البيانات الشخصية للمريض هنا أبدًا.';

  @override
  String get noErasureRequests => 'لا توجد طلبات مسح في الانتظار.';

  @override
  String get erasureRequestTitle => 'طلب مسح';

  @override
  String get erasureReasonLabel => 'السبب';

  @override
  String get erasureByPatient => 'بطلب المريض';

  @override
  String get erasureByGuardian => 'بطلب ولي الأمر';

  @override
  String get erasureConsentWithdrawn => 'سحب الموافقة';

  @override
  String erasedByItselfOn(String date) {
    return 'يُمسح تلقائيًا في $date';
  }

  @override
  String get requestedLabel => 'تاريخ الطلب';

  @override
  String get erasedLabel => 'تاريخ المسح';

  @override
  String get automaticErasureLabel => 'المسح التلقائي';

  @override
  String get eraseDetails => 'مسح البيانات الشخصية';

  @override
  String get eraseQuestion => 'مسح هذه البيانات؟';

  @override
  String get eraseWarning =>
      'يحذف هذا اسم المريض وتاريخ ميلاده وبيانات ولي الأمر والملاحظات، وتبقى الوصفة وسجلها. لا يمكن التراجع عن ذلك.';

  @override
  String get eraseConfirm => 'مسح';

  @override
  String get detailsErased => 'تم مسح البيانات الشخصية.';

  @override
  String get errorUnknownErasure => 'لم يعد هذا الطلب في الانتظار.';

  @override
  String get errorAlreadyErased => 'تم مسح هذه البيانات بالفعل.';

  @override
  String get errorNoErasureReason => 'اختر سبب المسح.';

  @override
  String get errorErasureNotConfirmed => 'أكّد المسح أولًا.';

  @override
  String get allRoles => 'كل الأدوار';

  @override
  String get statusUnknown => 'حالة غير معروفة';

  @override
  String get reportsToReview => 'تقارير للمراجعة';

  @override
  String get reportsToReviewHint => 'بدائل في انتظار قرار';

  @override
  String get reasonGivenLabel => 'السبب المذكور';

  @override
  String reportsWaitingCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'تقارير في الانتظار: $count',
      one: 'تقرير واحد في الانتظار',
      zero: 'لا تقارير في الانتظار',
    );
    return '$_temp0';
  }

  @override
  String get reportsLoadFailed => 'تعذر التحميل. اضغط للمحاولة مرة أخرى.';

  @override
  String get reviewsSubtitle => 'بدائل في انتظار قرارك، الأقدم أولًا.';

  @override
  String get noReviewsWaiting => 'لا توجد تقارير في انتظار قرارك.';

  @override
  String fromSender(String name) {
    return 'من $name';
  }

  @override
  String get reviewReportTitle => 'مراجعة التقرير';

  @override
  String get sentByLabel => 'المرسل';

  @override
  String get alternativeKindLabel => 'النوع';

  @override
  String helloName(String name) {
    return 'مرحبًا، $name';
  }

  @override
  String get howCanWeHelp => 'كيف يمكننا مساعدتك اليوم؟';

  @override
  String get quickActions => 'إجراءات سريعة';

  @override
  String get recentActivities => 'النشاطات الأخيرة';

  @override
  String get noRecentActivity => 'لا توجد تقارير أو طلبات وصول لعرضها بعد.';

  @override
  String lastPrescriptionOn(String date) {
    return 'آخر وصفة $date';
  }

  @override
  String get accessRequestActivity => 'طلب وصول';

  @override
  String get viewDetails2 => 'عرض التفاصيل';

  @override
  String get findPatientPrompt => 'أدخل رقم المريض أو امسح رمز QR الخاص به.';

  @override
  String get patientNotFound => 'لم يتم العثور على المريض';

  @override
  String get patientNotFoundBody => 'لا يوجد مريض بهذا الرقم.';

  @override
  String get sendRequest => 'إرسال طلب';

  @override
  String get sentRequest => 'تم إرسال الطلب';

  @override
  String get requestSentTitle => 'تم إرسال طلب الوصول!';

  @override
  String get requestSentBody => 'تم إرسال طلبك. المريض هو من يقرر مشاركة ملفه.';

  @override
  String get patientProfileTitle => 'ملف المريض';

  @override
  String get drugAlternativesTitle => 'بدائل الأدوية';

  @override
  String get enterDrugName => 'أدخل اسم الدواء';

  @override
  String get drugAlternativesPrompt =>
      'ابحث عن دواء واضغط عليه لعرض بدائله المحتملة.';

  @override
  String get findAlternatives => 'البحث عن بدائل';

  @override
  String get alternativeNotFound => 'لم يتم العثور على بديل';

  @override
  String get alternativeNotFoundBody =>
      'لا تعرض قاعدة بيانات الأدوية بديلًا لهذا الدواء.';

  @override
  String get drugNotFound => 'لم يتم العثور على الدواء';

  @override
  String get drugNotFoundBody => 'لا يوجد دواء في قاعدة البيانات بهذا الاسم.';

  @override
  String alternativesFor(String drug) {
    return 'بدائل $drug';
  }

  @override
  String get drugGuideTitle => 'دليل الأدوية';

  @override
  String get drugGuidePrompt => 'ابحث عن دواء لعرض تركيزاته وأشكاله المسجلة.';

  @override
  String get noDoseAdvice =>
      'روشتة لا تقترح جرعات. هذا ما تعرضه قاعدة بيانات الأدوية، والطبيب هو من يحدد الجرعة.';

  @override
  String get listedForms => 'التركيزات والأشكال المسجلة';

  @override
  String get noListedForms => 'لا تعرض قاعدة البيانات منتجات لهذا الدواء.';

  @override
  String get drugInformationTitle => 'معلومات الدواء';

  @override
  String get drugDescription => 'الوصف';

  @override
  String get clinicalReviewTitle => 'المراجعة السريرية';

  @override
  String get searchPatientHint => 'ابحث في سجلاتك أو في قاعدة الأدوية';

  @override
  String get searchPharmacistHint =>
      'ابحث عن المرضى أو الوصفات أو التقارير أو الأدوية';

  @override
  String get scopeDrugs => 'العقاقير';

  @override
  String get scopeMyMedication => 'أدويتي';

  @override
  String get searchPrescriptionsHint => 'ابحث في وصفاتك الطبية';

  @override
  String get searchMedicationsHint => 'ابحث في أدويتك أو في العقاقير';

  @override
  String get searchNoResults => 'لا توجد نتائج';

  @override
  String get searchNoResultsBody => 'جرّب كتابة مختلفة أو فلترًا آخر.';

  @override
  String searchTypeMore(int count) {
    return 'اكتب $count أحرف على الأقل للبحث في قاعدة الأدوية.';
  }

  @override
  String get searchNothingYet => 'لا يوجد ما يمكن البحث فيه هنا بعد.';

  @override
  String get findByIdInstead => 'ابحث عن مريض بالرقم أو رمز QR';

  @override
  String get searchPatientsNote => 'تظهر هنا فقط المرضى الذين وافقوا على طلبك.';

  @override
  String get addPrescription => 'إضافة وصفة';

  @override
  String get drugSearchSlow =>
      'قاعدة بيانات الأدوية بطيئة في الرد. ما زال البحث جاريًا…';

  @override
  String accessGrantedSummary(String name) {
    return 'يمكنك الآن عرض الملف الطبي لـ $name.';
  }

  @override
  String get recordedPrescriptionTitle => 'تمت إضافة وصفة';

  @override
  String recordedPrescriptionSummary(String name) {
    return 'أضاف صيدلي وصفة طبية كتبها $name.';
  }

  @override
  String get dispensedTitle => 'تم صرف الدواء';

  @override
  String dispensedSummary(String name, String drugs) {
    return 'تم صرف $drugs بواسطة $name.';
  }

  @override
  String get prescriptionCancelledTitle => 'تم إلغاء الوصفة';

  @override
  String prescriptionCancelledSummary(String drugs) {
    return 'تم إلغاء وصفة $drugs.';
  }

  @override
  String get aDoctor => 'طبيب';

  @override
  String get aPharmacist => 'صيدلي';

  @override
  String get aPatient => 'مريض';

  @override
  String get aMedication => 'دواء';

  @override
  String get notificationsIncomplete =>
      'تعذّر تحميل بعض التحديثات. اسحب للأسفل للمحاولة مرة أخرى.';

  @override
  String get notificationOptions => 'خيارات الإشعار';

  @override
  String get markAsRead => 'تحديد كمقروء';

  @override
  String get markAllAsRead => 'تحديد الكل كمقروء';

  @override
  String get removeNotification => 'إزالة';

  @override
  String get notificationRemoved => 'تمت إزالة الإشعار';

  @override
  String get undo => 'تراجع';

  @override
  String get forDoctors => 'لطبيبك';

  @override
  String get pharmacistAccessHint => 'اختر من يمكنه قراءة ملفك الطبي';

  @override
  String get viewYourId => 'عرض هويتك';

  @override
  String lastTakenLine(String medication, String when) {
    return '$medication • $when';
  }

  @override
  String get everyDay => 'كل يوم';

  @override
  String get forAPeriod => 'لفترة محددة';

  @override
  String get reminderRepeatLabel => 'التكرار';

  @override
  String get reminderEveryDayNote => 'يذكّرك كل يوم حتى توقفه.';

  @override
  String get periodStarts => 'تبدأ';

  @override
  String get periodEnds => 'تنتهي';

  @override
  String reminderPeriodLine(String start, String end) {
    return '$start – $end';
  }

  @override
  String reminderEnded(String date) {
    return 'انتهى في $date';
  }

  @override
  String get errorInvalidReminderPeriod =>
      'لا يمكن أن يكون تاريخ الانتهاء قبل تاريخ البدء.';

  @override
  String get errorReminderPeriodTooLong => 'لا يمكن أن تزيد الفترة عن سنة.';

  @override
  String get errorReminderPeriodEnded => 'هذه الفترة انتهت بالفعل.';

  @override
  String get doseTakenTitle => 'تم تسجيل الجرعة';

  @override
  String nextDoseOf(String medication) {
    return 'الجرعة التالية من $medication';
  }

  @override
  String get noMoreDoses => 'لا توجد جرعات أخرى مجدولة لهذا الدواء.';

  @override
  String get otherMedicines => 'أدوية أخرى';

  @override
  String get dueNow => 'حان وقتها';

  @override
  String get doneLabel => 'تم';

  @override
  String get viewAllTimes => 'عرض كل المواعيد';

  @override
  String tomorrowAt(String time) {
    return 'غدًا الساعة $time';
  }

  @override
  String get reminderSchedule => 'الجدول';

  @override
  String get scheduleToday => 'اليوم';

  @override
  String get scheduleTomorrow => 'غدًا';

  @override
  String get doseNotTaken => 'لم تؤخذ';

  @override
  String get doseUpcoming => 'قادمة';

  @override
  String scheduleShowing(int count) {
    return 'يعرض الأيام الـ $count القادمة.';
  }

  @override
  String get scheduleTurnedOff => 'هذا التذكير متوقف، لذا لن يرنّ أي منها.';

  @override
  String get scheduleNoTimes =>
      'لا توجد مواعيد لهذا الدواء، لذا يؤخذ عند الحاجة.';

  @override
  String get viewSchedule => 'عرض الجدول';

  @override
  String get snoozeLabel => 'غفوة';

  @override
  String get snoozeFor => 'غفوة لمدة';

  @override
  String snoozeMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count دقيقة',
      few: '$count دقائق',
      two: 'دقيقتان',
      one: 'دقيقة واحدة',
    );
    return '$_temp0';
  }

  @override
  String alarmSnoozedFor(String duration) {
    return 'سيرن مرة أخرى بعد $duration.';
  }

  @override
  String get skipDose => 'تخطي هذه الجرعة';

  @override
  String get doseSkippedTitle => 'تم تخطي الجرعة';

  @override
  String get doseSkippedStatus => 'تم تخطيها';

  @override
  String get pauseReminders => 'إيقاف كل التذكيرات مؤقتًا';

  @override
  String get pauseRemindersNote => 'لن يرنّ أي تذكير حتى اليوم الذي تختاره.';

  @override
  String get remindersPaused => 'التذكيرات متوقفة مؤقتًا';

  @override
  String remindersResumeOn(String date) {
    return 'ستعمل من جديد ابتداءً من $date.';
  }

  @override
  String get resumeNow => 'استئناف الآن';

  @override
  String get remindersResumed => 'عادت التذكيرات للعمل.';

  @override
  String get pauseUntilHelp => 'تعمل التذكيرات من جديد ابتداءً من';

  @override
  String remindersPausedUntil(String date) {
    return 'التذكيرات متوقفة مؤقتًا، لذا لن يرنّ شيء قبل $date.';
  }

  @override
  String get errorInvalidReminderPause => 'اختر يومًا بعد اليوم وخلال سنة.';

  @override
  String get activeSessions => 'الجلسات النشطة';

  @override
  String get activeSessionsNote =>
      'هذه هي الأجهزة التي سُجّل الدخول فيها إلى حسابك.';

  @override
  String get thisDevice => 'هذا الجهاز';

  @override
  String get unknownDevice => 'جهاز غير معروف';

  @override
  String lastActive(String when) {
    return 'آخر نشاط $when';
  }

  @override
  String get endSession => 'إنهاء الجلسة';

  @override
  String get endSessionTitle => 'إنهاء هذه الجلسة؟';

  @override
  String get endSessionMessage => 'سيتم تسجيل الخروج من ذلك الجهاز.';

  @override
  String get sessionEnded => 'تم إنهاء الجلسة.';

  @override
  String get logOutEverywhere => 'تسجيل الخروج من كل الأجهزة';

  @override
  String get logOutEverywhereMessage =>
      'سيتم تسجيل الخروج من كل الأجهزة، بما فيها هذا الجهاز.';

  @override
  String get prescriptionAddedSummary => 'تمت إضافة وصفة طبية جديدة إلى حسابك.';

  @override
  String get accessRejectedTitle => 'تم رفض طلب الوصول';

  @override
  String get accessRejectedSummary => 'رفض مريض طلبك للاطلاع على ملفه.';

  @override
  String get accessRevokedTitle => 'انتهى الوصول';

  @override
  String get accessRevokedSummary => 'أنهى مريض وصولك إلى ملفه.';

  @override
  String get newNotificationPush => 'لديك إشعار جديد.';

  @override
  String activeIngredients(String names) {
    return 'المواد الفعالة: $names';
  }

  @override
  String get ingredientsNotAllChecked =>
      'تعذّر مطابقة بعض المواد مع DrugBank، لذا تكون الفحوصات التي تحتاجها غير مكتملة.';

  @override
  String get localMedicinesUnavailable =>
      'الأدوية المحلية غير متاحة مؤقتًا. تُعرض أدوية DrugBank.';

  @override
  String get errorRegistrationIncomplete =>
      'لم يكتمل تسجيلك. أضف بياناتك المهنية لإكماله.';

  @override
  String get errorAccountLocked =>
      'هذا الحساب مقفل حاليًا. يرجى المحاولة لاحقًا.';

  @override
  String get errorGoogleRegistrationRequired =>
      'لا يوجد حساب في روشيتا مرتبط بحساب جوجل هذا بعد.';

  @override
  String get errorAccountLinkingRequired =>
      'يوجد حساب بهذا البريد بالفعل. سجّل الدخول بالبريد وكلمة المرور، ثم اربط جوجل من إعدادات الحساب.';

  @override
  String get errorGoogleEmailNotVerified =>
      'تفيد جوجل بأن هذا البريد غير موثّق. استخدم حساب جوجل آخر أو سجّل الدخول ببريدك.';

  @override
  String get errorGoogleTokenInvalid =>
      'تعذّر تأكيد تسجيل الدخول عبر جوجل. يرجى المحاولة مرة أخرى.';

  @override
  String get errorGoogleNotConfigured =>
      'تسجيل الدخول عبر جوجل غير متاح حاليًا.';

  @override
  String get errorGoogleUnavailable =>
      'تعذّر الوصول إلى جوجل لتأكيد تسجيل الدخول. يرجى المحاولة لاحقًا.';

  @override
  String get errorGoogleAlreadyRegistered =>
      'لحساب جوجل هذا حساب بالفعل. استخدم المتابعة عبر جوجل لتسجيل الدخول.';

  @override
  String get errorGoogleLinkedElsewhere =>
      'حساب جوجل هذا مرتبط بحساب آخر في روشيتا.';

  @override
  String get errorAccountHasOtherGoogle =>
      'هذا الحساب مرتبط بالفعل بحساب جوجل مختلف.';

  @override
  String get errorRegistrationAlreadyCompleted =>
      'أنهى هذا الحساب تسجيله بالفعل.';

  @override
  String get continueWithGoogle => 'المتابعة عبر جوجل';

  @override
  String get orContinueWith => 'أو تابع باستخدام';

  @override
  String get googleSignUp => 'إنشاء حساب عبر جوجل';

  @override
  String get professionalDetails => 'البيانات المهنية';

  @override
  String get googleLicenceNote =>
      'جوجل تؤكد هويتك. أضف رقم ترخيصك ليتحقق منه المسؤول.';

  @override
  String get completeRegistration => 'إكمال التسجيل';

  @override
  String get googleAwaitingApproval =>
      'اكتمل التسجيل. حسابك بانتظار تحقق المسؤول.';

  @override
  String get linkGoogleAccount => 'ربط حساب جوجل';

  @override
  String get googleLinked => 'تم ربط حساب جوجل.';

  @override
  String get googleAlreadyLinked => 'حساب جوجل هذا مرتبط بالفعل.';

  @override
  String get navDashboard => 'لوحة التحكم';

  @override
  String get navUsers => 'المستخدمون';

  @override
  String get navMore => 'المزيد';

  @override
  String get dashboardTitle => 'لوحة التحكم';

  @override
  String get dashboardSubtitle => 'كيف يُستخدم روشتة.';

  @override
  String get dashUsers => 'المستخدمون';

  @override
  String get dashActiveUsers => 'المستخدمون النشطون';

  @override
  String get dashWaitingReview => 'بانتظار المراجعة';

  @override
  String get dashPatients => 'المرضى';

  @override
  String get dashPharmacists => 'الصيادلة';

  @override
  String get dashPrescriptions => 'الوصفات';

  @override
  String get dashSuggestions => 'اقتراحات البدائل';

  @override
  String get dashStatusActive => 'نشطة';

  @override
  String get dashStatusCancelled => 'ملغاة';

  @override
  String get dashStatusPending => 'معلقة';

  @override
  String get dashStatusApproved => 'مقبولة';

  @override
  String get dashStatusRejected => 'مرفوضة';

  @override
  String get chartNewUsers => 'مرضى وصيادلة جدد كل شهر';

  @override
  String get chartDailyPrescriptions => 'الوصفات كل يوم، آخر 30 يومًا';

  @override
  String get chartNoData => 'لا شيء لعرضه بعد.';

  @override
  String get recentAdminActions => 'آخر إجراءات المسؤولين';

  @override
  String get noAdminActions => 'لا توجد إجراءات بعد.';

  @override
  String get dashLimitations => 'ما لا تشمله هذه الأرقام';

  @override
  String get usersTitle => 'المستخدمون';

  @override
  String get usersSubtitle => 'كل الحسابات. اضغط على حساب لإدارته.';

  @override
  String get searchUsersHint => 'ابحث بالاسم أو البريد';

  @override
  String get allStatuses => 'كل الحالات';

  @override
  String get accountActive => 'نشط';

  @override
  String get accountSuspended => 'موقوف';

  @override
  String get accountDeactivated => 'معطل';

  @override
  String get noUsersFound => 'لا توجد حسابات مطابقة.';

  @override
  String get showMore => 'عرض المزيد';

  @override
  String get roleResearcher => 'باحث';

  @override
  String suspendedUntilDate(String date) {
    return 'موقوف حتى $date';
  }

  @override
  String get emailNotConfirmed => 'البريد غير مؤكد';

  @override
  String get emailConfirmedLine => 'البريد مؤكد';

  @override
  String get signsInWithPassword => 'يسجل الدخول بكلمة مرور';

  @override
  String get signsInWithGoogle => 'يسجل الدخول بحساب جوجل';

  @override
  String get hasPatientProfileLine => 'لديه ملف مريض';

  @override
  String professionalLicenceLine(String number, String status) {
    return 'الترخيص $number · $status';
  }

  @override
  String get accountDetailsTitle => 'الحساب';

  @override
  String get actionEditName => 'تعديل الاسم';

  @override
  String get actionSuspend => 'إيقاف مؤقت';

  @override
  String get actionDeactivate => 'تعطيل';

  @override
  String get actionActivate => 'تفعيل';

  @override
  String get actionChangeRole => 'تغيير الدور';

  @override
  String get actionDeleteAccount => 'حذف الحساب';

  @override
  String get userNameSaved => 'تم حفظ الاسم.';

  @override
  String get userSuspendedDone => 'تم إيقاف الحساب.';

  @override
  String get userDeactivatedDone => 'تم تعطيل الحساب.';

  @override
  String get userActivatedDone => 'تم تفعيل الحساب.';

  @override
  String get userRoleChangedDone => 'تم تغيير الدور.';

  @override
  String get userDeletedDone => 'تم حذف الحساب.';

  @override
  String get adminFullName => 'الاسم الكامل';

  @override
  String get reasonOptional => 'السبب (اختياري)';

  @override
  String get suspendTitle => 'إيقاف الحساب مؤقتًا';

  @override
  String get suspendBody =>
      'سيتم تسجيل خروجه من كل مكان ولن يستطيع الدخول حتى هذا التاريخ.';

  @override
  String get suspendUntilLabel => 'حتى';

  @override
  String get chooseSuspensionDate => 'اختر التاريخ';

  @override
  String get deactivateTitle => 'تعطيل الحساب؟';

  @override
  String get deactivateBody =>
      'سيتم تسجيل خروجه من كل مكان ولن يستطيع الدخول حتى تفعّل الحساب.';

  @override
  String get activateTitle => 'تفعيل الحساب؟';

  @override
  String get activateBody =>
      'يستطيع تسجيل الدخول مرة أخرى. كل جهاز يحتاج إلى تسجيل دخول جديد.';

  @override
  String get changeRoleTitle => 'تغيير الدور';

  @override
  String get changeRoleBody => 'سيتم تسجيل خروجه. الصيدلي يحتاج إلى ملف معتمد.';

  @override
  String get deleteAccountTitle => 'حذف هذا الحساب؟';

  @override
  String get deleteAccountBody =>
      'لا يمكن التراجع عن ذلك. تبقى الوصفات كسجلات بحثية مجهولة. اكتب DELETE للتأكيد.';

  @override
  String get typeDeleteHint => 'DELETE';

  @override
  String get confirmSuspend => 'إيقاف';

  @override
  String get confirmDeactivate => 'تعطيل';

  @override
  String get confirmActivate => 'تفعيل';

  @override
  String get confirmChangeRole => 'تغيير';

  @override
  String get confirmDelete => 'حذف';

  @override
  String get saveName => 'حفظ';

  @override
  String get errorNameRequired => 'أدخل اسمًا.';

  @override
  String get errorInvalidSuspensionEnd =>
      'اختر تاريخ انتهاء في المستقبل وخلال سنة.';

  @override
  String get errorDeletionNotConfirmed => 'اكتب DELETE للتأكيد.';

  @override
  String get moreTitle => 'المزيد';

  @override
  String get auditLogTitle => 'سجل المراجعة';

  @override
  String get auditLogSubtitle => 'ما غيّره المسؤولون. لا يمكن تعديله.';

  @override
  String get allActions => 'كل الإجراءات';

  @override
  String get auditUserActivated => 'تفعيل حساب';

  @override
  String get auditUserDeactivated => 'تعطيل حساب';

  @override
  String get auditUserSuspended => 'إيقاف حساب';

  @override
  String get auditUserRoleChanged => 'تغيير دور';

  @override
  String get auditUserUpdated => 'تعديل اسم';

  @override
  String get auditUserDeleted => 'حذف حساب';

  @override
  String auditBy(String name) {
    return 'بواسطة $name';
  }

  @override
  String auditChange(String previous, String next) {
    return '$previous ← $next';
  }

  @override
  String get noAuditEntries => 'لم يُسجّل شيء بعد.';

  @override
  String get showCharts => 'عرض الرسوم البيانية';

  @override
  String get hideCharts => 'إخفاء الرسوم البيانية';

  @override
  String get maintenanceTitle => 'تحت الصيانة';

  @override
  String get maintenanceBody => 'نعمل على تحسين روشتة. حاول مرة أخرى بعد قليل.';

  @override
  String get updateRequiredTitle => 'حدّث روشتة';

  @override
  String latestVersionLine(String version) {
    return 'أحدث إصدار: $version';
  }

  @override
  String get copyStoreLink => 'انسخ رابط المتجر';

  @override
  String get storeLinkCopied => 'تم نسخ الرابط';

  @override
  String get administratorSignIn => 'دخول المسؤول';

  @override
  String get announcementsTitle => 'الإعلانات';

  @override
  String get announcementsSubtitle =>
      'أرسل رسالة للمستخدمين واطلع على السابقة.';

  @override
  String get announcementTitle => 'إعلان';

  @override
  String get newAnnouncement => 'إعلان جديد';

  @override
  String get noAnnouncements => 'لم يُرسل أي إعلان بعد.';

  @override
  String get audienceAll => 'الجميع';

  @override
  String sentToAudience(String audience) {
    return 'أُرسل إلى: $audience';
  }

  @override
  String recipientsCount(int count) {
    return 'المستلمون: $count';
  }

  @override
  String get announcementTitleLabel => 'العنوان';

  @override
  String get announcementBodyLabel => 'الرسالة';

  @override
  String get sendAnnouncementTitle => 'إرسال هذا الإعلان؟';

  @override
  String sendAnnouncementBody(String audience) {
    return 'سيصل إلى: $audience. لا يمكن التراجع عنه.';
  }

  @override
  String get confirmSend => 'إرسال';

  @override
  String announcementSent(int count) {
    return 'تم الإرسال. المستلمون: $count';
  }

  @override
  String get announcementAlreadySent => 'سبق إرسال هذا الإعلان.';

  @override
  String get errorAnnouncementIncomplete => 'أدخل عنوانًا ورسالة.';

  @override
  String get deliveryRecipients => 'المستلمون';

  @override
  String get deliveryRead => 'قرأوه';

  @override
  String get deliveryPushed => 'وصل للهاتف';

  @override
  String get deliveryPending => 'قيد الإرسال';

  @override
  String get deliveryNoPhone => 'لا يوجد هاتف مسجل';

  @override
  String get deliveryFailed => 'فشل';

  @override
  String get auditAnnouncementSent => 'إرسال إعلان';

  @override
  String get auditPharmacistApproved => 'قبول صيدلي';

  @override
  String get auditPharmacistRejected => 'رفض صيدلي';

  @override
  String get audienceSelected => 'مستخدمون محددون';

  @override
  String get chooseRecipients => 'اختر المستخدمين';

  @override
  String doneWithCount(int count) {
    return 'تم ($count)';
  }

  @override
  String recipientsSkipped(int count) {
    return 'تم تخطيهم لعدم قدرتهم على الدخول: $count';
  }

  @override
  String get errorNoRecipients => 'اختر مستخدمًا واحدًا على الأقل.';

  @override
  String get errorTooManyRecipients => 'لا تختر أكثر من 500 مستخدم.';

  @override
  String toDispenseCount(int count) {
    return 'بانتظار الصرف: $count';
  }

  @override
  String get errorUnsupportedAccount =>
      'هذا النوع من الحسابات غير متاح في هذا الإصدار.';
}
