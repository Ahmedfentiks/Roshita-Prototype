import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:roshita/core/utils/theme/app_palette.dart';
import 'package:roshita/core/utils/context_extensions.dart';
import 'package:roshita/core/utils/styles.dart';
import 'package:roshita/features/authentication/presentation/views/helpers/auth_error_messages.dart';
import 'package:roshita/features/authentication/presentation/manager/resend_timer/resend_timer_cubit.dart';
import 'package:roshita/features/authentication/presentation/views/widgets/link_text.dart';

class ResendLinkRow extends StatelessWidget {
  const ResendLinkRow({super.key, required this.email});

  final String email;

  Future<void> _resend(BuildContext context) async {
    final failure = await context.read<ResendTimerCubit>().resend(email);
    if (!context.mounted) return;
    final l10n = context.l10n;
    // The server answers the same whether or not an email went out.
    context.showMessage(
      failure == null ? l10n.linkResent : l10n.failureMessage(failure),
    );
  }

  static String _countdown(int seconds) =>
      '${seconds ~/ 60}:${(seconds % 60).toString().padLeft(2, '0')}';

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final muted = context.colors.textSecondary;
    return BlocBuilder<ResendTimerCubit, int>(
      builder: (context, seconds) => Wrap(
        alignment: WrapAlignment.center,
        crossAxisAlignment: WrapCrossAlignment.center,
        children: [
          Icon(Icons.schedule, size: 14, color: muted),
          const SizedBox(width: 4),
          Text(
            l10n.didntReceiveEmail,
            style: Styles.smallParagraphRegular.copyWith(color: muted),
          ),
          if (seconds > 0)
            Padding(
              padding: const EdgeInsets.all(4),
              child: Text(
                l10n.resendIn(_countdown(seconds)),
                style: Styles.smallParagraphSemiBold.copyWith(
                  color: context.colors.accent,
                ),
              ),
            )
          else
            LinkText(label: l10n.resendLink, onTap: () => _resend(context)),
        ],
      ),
    );
  }
}
