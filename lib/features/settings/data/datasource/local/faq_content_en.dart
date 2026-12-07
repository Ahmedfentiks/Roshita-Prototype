import 'package:roshita/features/settings/domain/entities/faq.dart';

/// Built in help content in English. Draft copy that the team should review.
const englishFaqs = <FaqCategory>[
  FaqCategory(
    topic: FaqTopic.account,
    items: [
      FaqItem(
        question: 'How can I change my personal information?',
        answer:
            'You can update your email and profile details from the profile '
            'section in the app.',
      ),
      FaqItem(
        question: 'How can I reset my password?',
        answer:
            'Tap "forgot password?" on the log in screen and follow the '
            'verification code sent to your email.',
      ),
      FaqItem(
        question: 'Can I delete my account?',
        answer:
            'Yes. Open Account Settings from your profile and choose Delete '
            'Account.',
      ),
    ],
  ),
  FaqCategory(
    topic: FaqTopic.technical,
    items: [
      FaqItem(
        question: 'The app closes unexpectedly. What should I do?',
        answer:
            'Restart the app and install the latest version. If it keeps '
            'happening, use Report an issue.',
      ),
      FaqItem(
        question: 'Why am I not getting notifications?',
        answer:
            'Check that notifications are enabled in Roshita and in your '
            'device settings.',
      ),
      FaqItem(
        question: 'How do I change the language?',
        answer: 'Open Appearance from your profile and choose EN or AR.',
      ),
      FaqItem(
        question: 'Does Roshita have a dark theme?',
        answer: 'Yes. Choose Dark in the Appearance screen.',
      ),
    ],
  ),
  FaqCategory(
    topic: FaqTopic.general,
    items: [
      FaqItem(
        question: 'Does Roshita replace medical advice?',
        answer:
            'No. Roshita helps you stay organized and does not replace your '
            'doctor or pharmacist.',
      ),
      FaqItem(
        question: 'What is Roshita?',
        answer:
            'A health companion that helps you manage your prescriptions and '
            'medications.',
      ),
      FaqItem(
        question: 'What is my patient ID for?',
        answer: 'It identifies you to your pharmacist.',
      ),
      FaqItem(
        question: 'Where do I find my patient ID?',
        answer: 'Tap the patient ID card on the home screen.',
      ),
      FaqItem(
        question: 'Who can use Roshita?',
        answer:
            'Patients and approved pharmacists.',
      ),
      FaqItem(
        question: 'How do I update my allergies?',
        answer: 'Open Medical Profile and tap Edit next to Allergies.',
      ),
      FaqItem(
        question: 'How do I contact the team?',
        answer: 'Use Contact Us in Help & Support.',
      ),
      FaqItem(
        question: 'Can I log out?',
        answer: 'Yes, from the bottom of your profile.',
      ),
    ],
  ),
];
