import 'package:flutter/material.dart';
import 'package:roshita/core/utils/theme/app_palette.dart';
import 'package:roshita/core/utils/context_extensions.dart';
import 'package:roshita/core/utils/styles.dart';
import 'package:roshita/features/pharmacist/domain/entities/pharmacy_activity.dart';

class TodayActivity extends StatelessWidget {
  const TodayActivity({super.key, required this.day});

  final DailyDashboard day;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colors = context.colors;
    Widget figure(IconData icon, int count, String label) => Expanded(
      child: Column(
        children: [
          Icon(icon, color: colors.accent, size: 22),
          const SizedBox(height: 4),
          Text(
            '$count',
            style: Styles.subtitleSemiBold.copyWith(color: colors.textPrimary),
          ),
          Text(
            label,
            textAlign: TextAlign.center,
            style: Styles.caption.copyWith(color: colors.textMuted),
          ),
        ],
      ),
    );
    return Padding(
      padding: const EdgeInsets.only(top: 12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          figure(
            Icons.verified_user_outlined,
            day.prescriptionsCreated,
            l10n.activityRecorded,
          ),
          figure(
            Icons.groups_outlined,
            day.uniqueRegisteredPatients,
            l10n.navPatients,
          ),
        ],
      ),
    );
  }
}
