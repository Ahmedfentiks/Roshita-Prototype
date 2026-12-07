import 'package:flutter/material.dart';
import 'package:roshita/core/utils/theme/app_palette.dart';
import 'package:roshita/core/utils/context_extensions.dart';
import 'package:roshita/core/utils/styles.dart';
import 'package:roshita/features/authentication/presentation/views/widgets/auth_checkbox.dart';

class TermsAgreementRow extends StatelessWidget {
  const TermsAgreementRow({
    super.key,
    required this.value,
    required this.onChanged,
  });

  final bool value;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final linkStyle = Styles.smallParagraphSemiBold.copyWith(
      color: context.colors.accent,
    );
    WidgetSpan link(String label) => WidgetSpan(
      alignment: PlaceholderAlignment.baseline,
      baseline: TextBaseline.alphabetic,
      child: GestureDetector(
        onTap: context.showComingSoon,
        child: Text(label, style: linkStyle),
      ),
    );

    return Row(
      children: [
        AuthCheckbox(
          value: value,
          onChanged: onChanged,
          semanticLabel:
              '${l10n.agreePrefix}${l10n.termsOfServices}'
              '${l10n.agreeAnd}${l10n.privacyPolicy}',
        ),
        const SizedBox(width: 4),
        Expanded(
          child: Text.rich(
            TextSpan(
              style: Styles.smallParagraphRegular.copyWith(
                color: context.colors.textSecondary,
              ),
              children: [
                TextSpan(text: l10n.agreePrefix),
                link(l10n.termsOfServices),
                TextSpan(text: l10n.agreeAnd),
                link(l10n.privacyPolicy),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
