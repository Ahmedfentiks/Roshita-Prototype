import 'package:flutter/material.dart';
import 'package:roshita/core/utils/theme/app_palette.dart';
import 'package:roshita/core/utils/theme/status_colors.dart';
import 'package:roshita/core/utils/context_extensions.dart';
import 'package:roshita/core/utils/styles.dart';
import 'package:roshita/core/widgets/app_card.dart';
import 'package:roshita/core/widgets/primary_button.dart';

/// The large round picture, title and explanation of the access screens.
class AccessHero extends StatelessWidget {
  const AccessHero({
    super.key,
    required this.title,
    required this.message,
    required this.actionLabel,
    required this.onAction,
    this.isLoading = false,
  });

  final String title;
  final String message;
  final String actionLabel;
  final VoidCallback onAction;
  final bool isLoading;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const SizedBox(height: 24),
        Center(
          child: Stack(
            clipBehavior: Clip.none,
            children: [
              CircleAvatar(
                radius: 70,
                backgroundColor: colors.tintSoft,
                child: Icon(Icons.lock_outline, size: 64, color: colors.accent),
              ),
              PositionedDirectional(
                end: 4,
                bottom: 8,
                child: CircleAvatar(
                  radius: 18,
                  backgroundColor: context
                      .statusColors(StatusTone.critical)
                      .solid,
                  child: Icon(Icons.block, size: 20, color: colors.surface),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 24),
        Text(
          title,
          textAlign: TextAlign.center,
          style: Styles.mainTitleSemiBold.copyWith(color: colors.textPrimary),
        ),
        const SizedBox(height: 8),
        Text(
          message,
          textAlign: TextAlign.center,
          style: Styles.smallParagraphRegular.copyWith(color: colors.textMuted),
        ),
        const SizedBox(height: 20),
        AppCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                context.l10n.whatCanYouDo,
                style: Styles.smallParagraphSemiBold.copyWith(
                  color: colors.textPrimary,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                context.l10n.requestAgainBody,
                style: Styles.caption.copyWith(color: colors.textMuted),
              ),
            ],
          ),
        ),
        const SizedBox(height: 20),
        PrimaryButton(
          label: actionLabel,
          leadingIcon: Icons.send_outlined,
          isLoading: isLoading,
          onPressed: onAction,
        ),
      ],
    );
  }
}
