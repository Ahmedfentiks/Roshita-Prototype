import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';
import 'package:roshita/core/utils/theme/app_palette.dart';

/// The layout a page takes once it has loaded, so the placeholder looks like
/// what will replace it.
enum LoadingShape {
  /// Rows with an avatar and two lines of text: lists of people, records and
  /// requests.
  list,

  /// A title, a few facts and paragraphs in cards: one record opened in full.
  detail,

  /// A row of two figures above a list: a home or dashboard.
  summary,

  /// Alternating message bubbles: a conversation.
  chat,

  /// One short block: a code or a single value.
  code,
}

/// What a page shows while it reads its data: grey shapes where the content
/// will be, with a shimmer moving over them. It rests when the device asks
/// for less motion.
class LoadingPlaceholder extends StatelessWidget {
  const LoadingPlaceholder({
    super.key,
    this.itemCount = 4,
    this.padding = const EdgeInsets.all(16),
    this.shape = LoadingShape.list,
  });

  /// How many shapes are drawn (rows, bubbles or cards, depending on [shape]).
  final int itemCount;
  final EdgeInsetsGeometry padding;
  final LoadingShape shape;

  /// Slower than the package's 1.5 seconds, but still clearly moving.
  static const _period = Duration(milliseconds: 2200);

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return ExcludeSemantics(
      // Shapes that do not fit a short screen are cut off, not overflowed.
      child: SingleChildScrollView(
        physics: const NeverScrollableScrollPhysics(),
        padding: padding,
        child: Shimmer.fromColors(
          period: _period,
          enabled: !MediaQuery.disableAnimationsOf(context),
          baseColor: colors.tint,
          highlightColor: colors.surface,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: switch (shape) {
              LoadingShape.list => [
                for (var i = 0; i < itemCount; i++) const _ListCard(),
              ],
              LoadingShape.detail => const [_DetailCards()],
              LoadingShape.summary => [
                const _SummaryTiles(),
                for (var i = 0; i < itemCount; i++) const _ListCard(),
              ],
              LoadingShape.chat => [
                for (var i = 0; i < itemCount; i++) _Bubble(mine: i.isOdd),
              ],
              LoadingShape.code => const [_CodeBlock()],
            },
          ),
        ),
      ),
    );
  }
}

// Any opaque colour: the shimmer paints over it.
Widget _bar(double height, {double? width, double radius = 6}) => Container(
  height: height,
  width: width,
  decoration: BoxDecoration(
    color: Colors.white,
    borderRadius: BorderRadius.circular(radius),
  ),
);

Widget _card({required Widget child, double radius = 16}) => Padding(
  padding: const EdgeInsets.only(bottom: 12),
  child: Container(
    padding: const EdgeInsets.all(16),
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(radius),
    ),
    child: child,
  ),
);

/// A row with an avatar and two lines of text.
class _ListCard extends StatelessWidget {
  const _ListCard();

  @override
  Widget build(BuildContext context) {
    return _card(
      child: Row(
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: const BoxDecoration(
              color: Colors.grey,
              shape: BoxShape.circle,
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _bar(14, width: 160),
                const SizedBox(height: 10),
                _bar(12),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// A heading, a card of fact rows and a card of paragraph lines.
class _DetailCards extends StatelessWidget {
  const _DetailCards();

  @override
  Widget build(BuildContext context) {
    Widget fact() => Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        children: [_bar(12, width: 90), const Spacer(), _bar(12, width: 120)],
      ),
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _bar(22, width: 200),
        const SizedBox(height: 8),
        _bar(14, width: 120),
        const SizedBox(height: 20),
        _card(child: Column(children: [fact(), fact(), fact()])),
        _bar(16, width: 140),
        const SizedBox(height: 12),
        _card(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              _bar(12),
              const SizedBox(height: 10),
              _bar(12),
              const SizedBox(height: 10),
              _bar(12, width: 180),
            ],
          ),
        ),
      ],
    );
  }
}

/// Two figure tiles side by side.
class _SummaryTiles extends StatelessWidget {
  const _SummaryTiles();

  @override
  Widget build(BuildContext context) {
    Widget tile() => Expanded(
      child: Container(
        height: 96,
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [_bar(12, width: 70), const Spacer(), _bar(22, width: 50)],
        ),
      ),
    );

    return Padding(
      padding: const EdgeInsets.only(bottom: 20),
      child: Row(children: [tile(), const SizedBox(width: 12), tile()]),
    );
  }
}

/// A chat bubble, at the end of the line when it is the user's.
class _Bubble extends StatelessWidget {
  const _Bubble({required this.mine});

  final bool mine;

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: mine
          ? AlignmentDirectional.centerEnd
          : AlignmentDirectional.centerStart,
      child: FractionallySizedBox(
        widthFactor: mine ? 0.55 : 0.75,
        child: _card(
          radius: 18,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _bar(12),
              if (!mine) ...[const SizedBox(height: 8), _bar(12, width: 120)],
            ],
          ),
        ),
      ),
    );
  }
}

/// A caption above a wide block, like a code card.
class _CodeBlock extends StatelessWidget {
  const _CodeBlock();

  @override
  Widget build(BuildContext context) {
    return _card(
      child: Column(
        children: [
          _bar(14, width: 120),
          const SizedBox(height: 16),
          _bar(28, width: 200),
        ],
      ),
    );
  }
}
