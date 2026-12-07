import 'package:flutter/material.dart';
import 'package:roshita/core/widgets/content_width.dart';

/// Scrollable, width-limited page body with the standard side padding.
class ScrollableContent extends StatelessWidget {
  const ScrollableContent({
    super.key,
    required this.children,
    this.crossAxisAlignment = CrossAxisAlignment.stretch,
    this.alwaysScrollable = false,
    this.onRefresh,
  });

  /// Set where the page shows what the server holds: pulling it down reads
  /// that again.
  final Future<void> Function()? onRefresh;

  final List<Widget> children;
  final CrossAxisAlignment crossAxisAlignment;

  /// Set under a [RefreshIndicator]: a page that fits the screen cannot be
  /// pulled otherwise.
  final bool alwaysScrollable;

  @override
  Widget build(BuildContext context) {
    final page = SingleChildScrollView(
      physics: alwaysScrollable || onRefresh != null
          ? const AlwaysScrollableScrollPhysics()
          : null,
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
      child: ContentWidth(
        child: Column(
          crossAxisAlignment: crossAxisAlignment,
          children: children,
        ),
      ),
    );
    final refresh = onRefresh;
    return refresh == null
        ? page
        : RefreshIndicator(onRefresh: refresh, child: page);
  }
}
