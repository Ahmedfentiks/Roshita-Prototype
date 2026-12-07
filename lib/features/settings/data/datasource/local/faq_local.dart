import 'package:roshita/features/settings/data/datasource/local/faq_content_ar.dart';
import 'package:roshita/features/settings/data/datasource/local/faq_content_en.dart';
import 'package:roshita/features/settings/domain/entities/app_preferences.dart';
import 'package:roshita/features/settings/domain/entities/faq.dart';

/// Built in help content, one set per language.
class FaqLocal {
  const FaqLocal();

  List<FaqCategory> fetch(AppLanguage language) => switch (language) {
    AppLanguage.en => englishFaqs,
    AppLanguage.ar => arabicFaqs,
  };
}
