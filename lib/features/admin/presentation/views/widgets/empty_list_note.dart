import 'package:flutter/material.dart';
import 'package:roshita/core/utils/theme/app_palette.dart';
import 'package:roshita/core/utils/styles.dart';

/// Says why a list shows nothing.
class EmptyListNote extends StatelessWidget {
  const EmptyListNote({super.key, required this.text});

  final String text;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(32),
      child: Text(
        text,
        textAlign: TextAlign.center,
        style: Styles.smallParagraphRegular.copyWith(
          color: context.colors.textMuted,
        ),
      ),
    );
  }
}
