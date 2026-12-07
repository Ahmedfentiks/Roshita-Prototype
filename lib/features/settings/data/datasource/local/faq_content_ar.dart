import 'package:roshita/features/settings/domain/entities/faq.dart';

/// Built in help content in Arabic. Draft copy that the team should review.
const arabicFaqs = <FaqCategory>[
  FaqCategory(
    topic: FaqTopic.account,
    items: [
      FaqItem(
        question: 'كيف أغيّر معلوماتي الشخصية؟',
        answer:
            'يمكنك تحديث بريدك الإلكتروني وبياناتك من قسم حسابي في التطبيق.',
      ),
      FaqItem(
        question: 'كيف أعيد تعيين كلمة المرور؟',
        answer:
            'اضغط على "نسيت كلمة المرور؟" في شاشة تسجيل الدخول واتبع رمز '
            'التحقق المرسل إلى بريدك.',
      ),
      FaqItem(
        question: 'هل يمكنني حذف حسابي؟',
        answer: 'نعم. افتح إعدادات الحساب من حسابي واختر حذف الحساب.',
      ),
    ],
  ),
  FaqCategory(
    topic: FaqTopic.technical,
    items: [
      FaqItem(
        question: 'يتوقف التطبيق فجأة. ماذا أفعل؟',
        answer:
            'أعد تشغيل التطبيق وثبّت أحدث إصدار. إذا استمرت المشكلة فاستخدم '
            'الإبلاغ عن مشكلة.',
      ),
      FaqItem(
        question: 'لماذا لا تصلني الإشعارات؟',
        answer: 'تأكد من تفعيل الإشعارات في روشيتا وفي إعدادات جهازك.',
      ),
      FaqItem(
        question: 'كيف أغيّر اللغة؟',
        answer: 'افتح المظهر من حسابي واختر EN أو AR.',
      ),
      FaqItem(
        question: 'هل يوجد وضع داكن في روشيتا؟',
        answer: 'نعم. اختر داكن من شاشة المظهر.',
      ),
    ],
  ),
  FaqCategory(
    topic: FaqTopic.general,
    items: [
      FaqItem(
        question: 'هل تُغني روشيتا عن الاستشارة الطبية؟',
        answer:
            'لا. تساعدك روشيتا على تنظيم أدويتك ولا تحل محل طبيبك أو الصيدلي.',
      ),
      FaqItem(
        question: 'ما هي روشيتا؟',
        answer: 'رفيق صحي يساعدك على إدارة وصفاتك الطبية وأدويتك.',
      ),
      FaqItem(
        question: 'ما فائدة رقم المريض؟',
        answer: 'يعرّف بك لدى الصيدلي.',
      ),
      FaqItem(
        question: 'أين أجد رقم المريض؟',
        answer: 'اضغط على بطاقة رقم المريض في الشاشة الرئيسية.',
      ),
      FaqItem(
        question: 'من يمكنه استخدام روشيتا؟',
        answer:
            'يمكن للمرضى استخدامها حاليًا. حسابات الصيادلة والأطباء ضمن '
            'الخطة.',
      ),
      FaqItem(
        question: 'كيف أحدّث بيانات الحساسية؟',
        answer: 'افتح الملف الطبي واضغط تعديل بجانب الحساسية.',
      ),
      FaqItem(
        question: 'كيف أتواصل مع الفريق؟',
        answer: 'استخدم تواصل معنا في المساعدة والدعم.',
      ),
      FaqItem(
        question: 'هل يمكنني تسجيل الخروج؟',
        answer: 'نعم، من أسفل صفحة حسابي.',
      ),
    ],
  ),
];
