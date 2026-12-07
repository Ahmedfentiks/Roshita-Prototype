import 'package:flutter/material.dart';
import 'package:roshita/core/utils/theme/app_palette.dart';
import 'package:roshita/core/utils/styles.dart';
import 'package:roshita/features/settings/domain/entities/faq.dart';

class FaqQuestionTile extends StatefulWidget {
  const FaqQuestionTile({
    super.key,
    required this.item,
    required this.showDivider,
  });

  final FaqItem item;
  final bool showDivider;

  @override
  State<FaqQuestionTile> createState() => _FaqQuestionTileState();
}

class _FaqQuestionTileState extends State<FaqQuestionTile> {
  bool _open = false;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return Column(
      children: [
        if (widget.showDivider)
          Divider(height: 1, indent: 14, endIndent: 14, color: colors.tintSoft),
        Semantics(
          expanded: _open,
          child: InkWell(
            onTap: () => setState(() => _open = !_open),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          widget.item.question,
                          style: Styles.smallParagraphSemiBold.copyWith(
                            color: colors.textPrimary,
                          ),
                        ),
                        if (_open)
                          Text(
                            widget.item.answer,
                            style: Styles.caption.copyWith(
                              color: colors.textSecondary,
                            ),
                          ),
                      ],
                    ),
                  ),
                  Icon(
                    _open ? Icons.keyboard_arrow_down : Icons.keyboard_arrow_up,
                    size: 20,
                    color: colors.textMuted,
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}
