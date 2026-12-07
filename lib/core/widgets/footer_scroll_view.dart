import 'package:flutter/material.dart';
import 'package:roshita/core/widgets/content_width.dart';

/// A page whose actions rest at the bottom of the screen, and scroll with the
/// content when there is not enough room.
class FooterScrollView extends StatelessWidget {
  const FooterScrollView({
    super.key,
    required this.children,
    this.footer = const [],
    this.onRefresh,
  });

  /// Set where the page shows what the server holds: pulling it down reads
  /// that again.
  final Future<void> Function()? onRefresh;

  final List<Widget> children;

  /// Stacked with a gap between them. These must support intrinsic sizing, so
  /// they cannot contain a `LayoutBuilder`.
  final List<Widget> footer;

  @override
  Widget build(BuildContext context) {
    final page = CustomScrollView(
      // A page that fits the screen cannot be pulled otherwise.
      physics: onRefresh == null ? null : const AlwaysScrollableScrollPhysics(),
      slivers: [
        SliverPadding(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 0),
          sliver: SliverToBoxAdapter(
            child: ContentWidth(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: children,
              ),
            ),
          ),
        ),
        SliverFillRemaining(
          hasScrollBody: false,
          child: Padding(
            padding: const EdgeInsets.fromLTRB(16, 24, 16, 16),
            child: Align(
              alignment: Alignment.bottomCenter,
              child: ContentWidth(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    for (final (index, action) in footer.indexed) ...[
                      if (index > 0) const SizedBox(height: 12),
                      action,
                    ],
                  ],
                ),
              ),
            ),
          ),
        ),
      ],
    );
    final refresh = onRefresh;
    return refresh == null
        ? page
        : RefreshIndicator(onRefresh: refresh, child: page);
  }
}
