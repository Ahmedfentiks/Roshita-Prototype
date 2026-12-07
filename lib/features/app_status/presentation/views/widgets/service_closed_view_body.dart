import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:roshita/core/utils/context_extensions.dart';
import 'package:roshita/core/utils/styles.dart';
import 'package:roshita/core/utils/theme/app_palette.dart';
import 'package:roshita/core/widgets/app_icon.dart';
import 'package:roshita/core/widgets/icon_badge.dart';
import 'package:roshita/core/widgets/primary_button.dart';
import 'package:roshita/core/widgets/secondary_button.dart';
import 'package:roshita/features/app_status/domain/entities/app_status.dart';

/// The content of [ServiceClosedView].
class ServiceClosedViewBody extends StatefulWidget {
  const ServiceClosedViewBody({
    super.key,
    required this.status,
    required this.isChecking,
    required this.onRetry,
    required this.onSignIn,
  });

  final AppStatus status;
  final bool isChecking;
  final VoidCallback onRetry;
  final VoidCallback? onSignIn;

  @override
  State<ServiceClosedViewBody> createState() => _ServiceClosedViewBodyState();
}

class _ServiceClosedViewBodyState extends State<ServiceClosedViewBody> {
  /// Said on the page: this one is above where messages are shown.
  var _copied = false;

  Future<void> _copy() async {
    await Clipboard.setData(ClipboardData(text: widget.status.storeUrl));
    if (mounted) setState(() => _copied = true);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colors = context.colors;
    final status = widget.status;
    final update = status.updateRequired;
    final body = update
        ? l10n.errorUpdateRequired
        : status.maintenanceMessage.isNotEmpty
        ? status.maintenanceMessage
        : l10n.maintenanceBody;
    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            IconBadge(
              icon: AppIconData(
                update ? Icons.system_update : Icons.build_outlined,
              ),
              size: 112,
              iconSize: 56,
            ),
            const SizedBox(height: 24),
            Text(
              update ? l10n.updateRequiredTitle : l10n.maintenanceTitle,
              textAlign: TextAlign.center,
              style: Styles.titleSemiBold.copyWith(color: colors.textPrimary),
            ),
            const SizedBox(height: 12),
            Text(
              body,
              textAlign: TextAlign.center,
              style: Styles.paragraphRegular.copyWith(color: colors.textMuted),
            ),
            if (update && status.latestVersion.isNotEmpty) ...[
              const SizedBox(height: 8),
              Text(
                l10n.latestVersionLine(status.latestVersion),
                textAlign: TextAlign.center,
                style: Styles.caption.copyWith(color: colors.textMuted),
              ),
            ],
            if (update && status.storeUrl.isNotEmpty) ...[
              const SizedBox(height: 16),
              SelectableText(
                status.storeUrl,
                textAlign: TextAlign.center,
                textDirection: TextDirection.ltr,
                style: Styles.smallParagraphRegular.copyWith(
                  color: colors.accent,
                ),
              ),
              const SizedBox(height: 8),
              SecondaryButton(
                label: _copied ? l10n.storeLinkCopied : l10n.copyStoreLink,
                leadingIcon: _copied ? Icons.check : Icons.copy,
                onPressed: _copy,
              ),
            ],
            const SizedBox(height: 24),
            PrimaryButton(
              label: l10n.retry,
              isLoading: widget.isChecking,
              onPressed: widget.onRetry,
            ),
            if (widget.onSignIn case final signIn?) ...[
              const SizedBox(height: 8),
              TextButton(
                onPressed: signIn,
                child: Text(l10n.administratorSignIn),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
