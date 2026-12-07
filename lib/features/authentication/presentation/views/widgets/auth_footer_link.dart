import 'package:flutter/material.dart';
import 'package:roshita/core/utils/theme/app_palette.dart';
import 'package:roshita/core/utils/styles.dart';
import 'package:roshita/features/authentication/presentation/views/widgets/link_text.dart';

/// A question followed by a link, e.g. "Don't have an account? Sign Up".
class AuthFooterLink extends StatelessWidget {
  const AuthFooterLink({
    super.key,
    required this.question,
    required this.linkLabel,
    required this.onTap,
  });

  final String question;
  final String linkLabel;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Wrap(
      alignment: WrapAlignment.center,
      crossAxisAlignment: WrapCrossAlignment.center,
      children: [
        Text(
          question,
          style: Styles.smallParagraphRegular.copyWith(
            color: context.colors.textSecondary,
          ),
        ),
        LinkText(label: linkLabel, onTap: onTap),
      ],
    );
  }
}
