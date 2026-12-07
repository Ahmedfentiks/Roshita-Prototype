import 'package:flutter/material.dart';
import 'package:roshita/core/utils/context_extensions.dart';
import 'package:roshita/features/authentication/presentation/views/widgets/google_icon_button.dart';
import 'package:roshita/features/authentication/presentation/views/widgets/or_divider.dart';

/// "Or Continue With" and the round Google button, under the form of the log
/// in and sign up screens.
class GoogleAuthSection extends StatelessWidget {
  const GoogleAuthSection({super.key, required this.onPressed});

  /// Null while something else is being sent.
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        OrDivider(label: l10n.orContinueWith),
        const SizedBox(height: 16),
        Center(
          child: GoogleIconButton(
            tooltip: l10n.continueWithGoogle,
            onPressed: onPressed,
          ),
        ),
      ],
    );
  }
}
