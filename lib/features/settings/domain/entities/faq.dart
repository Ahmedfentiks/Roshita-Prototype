import 'package:equatable/equatable.dart';

enum FaqTopic { account, technical, general }

class FaqItem extends Equatable {
  const FaqItem({required this.question, required this.answer});

  final String question;
  final String answer;

  @override
  List<Object?> get props => [question, answer];
}

class FaqCategory extends Equatable {
  const FaqCategory({required this.topic, required this.items});

  final FaqTopic topic;
  final List<FaqItem> items;

  /// This category reduced to the items matching [query], or null if none do.
  FaqCategory? matching(String query) {
    final needle = query.trim().toLowerCase();
    if (needle.isEmpty) return this;
    final matches = items
        .where(
          (item) =>
              item.question.toLowerCase().contains(needle) ||
              item.answer.toLowerCase().contains(needle),
        )
        .toList();
    return matches.isEmpty ? null : FaqCategory(topic: topic, items: matches);
  }

  @override
  List<Object?> get props => [topic, items];
}
