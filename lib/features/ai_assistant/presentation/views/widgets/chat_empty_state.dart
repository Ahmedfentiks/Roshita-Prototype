import 'package:flutter/material.dart';
import 'package:roshita/core/utils/theme/app_palette.dart';
import 'package:roshita/core/utils/context_extensions.dart';
import 'package:roshita/core/utils/styles.dart';
import 'package:roshita/core/widgets/roshi_avatar.dart';

class ChatEmptyState extends StatelessWidget {
  const ChatEmptyState({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return Align(
      alignment: const Alignment(0, -0.55),
      child: SingleChildScrollView(
        child: Column(
          children: [
            const RoshiAvatar(size: 96),
            const SizedBox(height: 32),
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 24),
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
              decoration: BoxDecoration(
                color: colors.tint,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Text.rich(
                TextSpan(
                  text: context.l10n.assistantPrompt,
                  style: Styles.paragraphRegular.copyWith(
                    color: colors.textSecondary,
                  ),
                  children: [
                    TextSpan(
                      text: context.l10n.assistantShortName,
                      style: Styles.paragraphMedium.copyWith(
                        color: colors.accent,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
