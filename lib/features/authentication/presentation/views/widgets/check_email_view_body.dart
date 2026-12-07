import 'package:flutter/material.dart';
import 'package:roshita/core/utils/context_extensions.dart';
import 'package:roshita/core/widgets/info_note.dart';
import 'package:roshita/core/widgets/primary_button.dart';
import 'package:roshita/features/authentication/presentation/views/widgets/centered_heading.dart';
import 'package:roshita/features/authentication/presentation/views/widgets/email_sent_badge.dart';
import 'package:roshita/features/authentication/presentation/views/widgets/resend_link_row.dart';
import 'package:roshita/features/authentication/presentation/views/check_email_view.dart';

/// The content of [CheckEmailView].
class CheckEmailViewBody extends StatelessWidget {
  const CheckEmailViewBody({
    super.key,
    required this.email,
    required this.purpose,
    required this.onLogIn,
    this.emailSent = true,
    this.needsApproval = false,
  });

  final String email;
  final EmailLinkPurpose purpose;
  final VoidCallback onLogIn;

  /// False when the account was created but its email could not be sent.
  final bool emailSent;

  /// Whether an administrator still has to approve the account.
  final bool needsApproval;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final isVerification = purpose == EmailLinkPurpose.verification;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const SizedBox(height: 52),
        const Center(child: EmailSentBadge()),
        const SizedBox(height: 20),
        CenteredHeading(
          title: l10n.checkYourEmail,
          body: isVerification
              ? l10n.verifyEmailLinkBody(email)
              : l10n.resetLinkSentBody(email),
        ),
        const SizedBox(height: 24),
        if (!emailSent) ...[
          InfoNote(text: l10n.verifyEmailNotSent),
          const SizedBox(height: 16),
        ],
        if (needsApproval) ...[
          InfoNote(text: l10n.awaitingApprovalNote),
          const SizedBox(height: 16),
        ],
        ResendLinkRow(email: email),
        const SizedBox(height: 32),
        PrimaryButton(
          label: isVerification ? l10n.verifiedGoToLogin : l10n.backToLogIn,
          showArrow: true,
          onPressed: onLogIn,
        ),
      ],
    );
  }
}
