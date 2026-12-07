import 'package:flutter/material.dart';
import 'package:roshita/core/utils/theme/app_palette.dart';
import 'package:roshita/core/utils/theme/status_colors.dart';
import 'package:roshita/core/utils/context_extensions.dart';
import 'package:roshita/core/utils/styles.dart';
import 'package:roshita/core/widgets/app_card.dart';
import 'package:roshita/features/admin/domain/entities/licence_applicant.dart';
import 'package:roshita/features/authentication/domain/entities/licence_checks.dart';

/// Each detail of an application beside the result of checking it.
class LicenceCheckRows extends StatelessWidget {
  const LicenceCheckRows({super.key, required this.applicant});

  final LicenceApplicant applicant;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final checks = applicant.checks;
    final expiry = checks.expiresOn;
    final isExpired = expiry != null && !expiry.isAfter(DateTime.now());

    (String, StatusTone) result(
      CheckResult check, {
      required String passed,
      required String failed,
    }) => switch (check) {
      CheckResult.passed => (passed, StatusTone.safe),
      CheckResult.failed => (failed, StatusTone.critical),
      CheckResult.notChecked => (l10n.checkNotChecked, StatusTone.missing),
    };
    (String, StatusTone) matches(CheckResult check) =>
        result(check, passed: l10n.checkMatches, failed: l10n.checkMismatch);

    final rows = [
      (l10n.checkName, applicant.fullName, matches(checks.name)),
      (
        l10n.checkLicenceId,
        '\u2066${applicant.application.licenceId}\u2069',
        matches(checks.licenceId),
      ),
      (
        l10n.checkExpiry,
        expiry == null ? l10n.unknownValue : context.formatMonthYear(expiry),
        expiry == null
            ? (l10n.checkNotChecked, StatusTone.missing)
            : isExpired
            ? (l10n.checkExpired, StatusTone.critical)
            : (l10n.checkValid, StatusTone.safe),
      ),
      (
        l10n.checkRegistry,
        switch (checks.registry) {
          CheckResult.passed => l10n.registryFound,
          CheckResult.failed => l10n.registryNotFound,
          CheckResult.notChecked => l10n.registryNotLookedUp,
        },
        result(
          checks.registry,
          passed: l10n.checkChecked,
          failed: l10n.checkFailed,
        ),
      ),
    ];
    final colors = context.colors;

    return AppCard(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      child: Column(
        children: [
          for (final (index, (label, value, status)) in rows.indexed) ...[
            if (index > 0) Divider(height: 1, color: colors.tint),
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 10),
              child: MergeSemantics(
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      flex: 3,
                      child: Text(
                        label,
                        style: Styles.smallParagraphRegular.copyWith(
                          color: colors.textMuted,
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      flex: 5,
                      child: Text(
                        value,
                        style: Styles.smallParagraphRegular.copyWith(
                          color: colors.textPrimary,
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      flex: 4,
                      child: Text(
                        status.$1,
                        textAlign: TextAlign.end,
                        style: Styles.smallParagraphRegular.copyWith(
                          color: context.statusColors(status.$2).foreground,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}
