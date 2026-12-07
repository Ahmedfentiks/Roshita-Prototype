import 'package:flutter/material.dart';
import 'package:roshita/core/utils/theme/app_palette.dart';
import 'package:roshita/core/utils/assets_data.dart';
import 'package:roshita/core/utils/context_extensions.dart';
import 'package:roshita/core/utils/styles.dart';
import 'package:roshita/core/widgets/app_icon.dart';
import 'package:roshita/features/home/presentation/views/widgets/home_header_button.dart';

class HomeHeader extends StatelessWidget {
  const HomeHeader({
    super.key,
    required this.name,
    required this.hasUnread,
    required this.onNotifications,
    required this.onReminders,
  });

  final String name;
  final bool hasUnread;
  final VoidCallback onNotifications;
  final VoidCallback onReminders;

  String _greeting(BuildContext context, int hour) {
    if (hour < 12) return context.l10n.goodMorning;
    return hour < 18 ? context.l10n.goodAfternoon : context.l10n.goodEvening;
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return Padding(
      padding: const EdgeInsets.only(top: 32),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Padding(
              padding: const EdgeInsets.only(top: 6),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    _greeting(context, DateTime.now().hour),
                    style: Styles.subtitleSemiBold.copyWith(
                      color: colors.textPrimary,
                    ),
                  ),
                  Text(
                    context.l10n.greetingName(name),
                    style: Styles.mainTitleSemiBold.copyWith(
                      color: colors.textPrimary,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    context.l10n.takeCare,
                    style: Styles.smallParagraphRegular.copyWith(
                      color: colors.textSecondary,
                    ),
                  ),
                ],
              ),
            ),
          ),
          Column(
            children: [
              HomeHeaderButton(
                tooltip: context.l10n.notifications,
                icon: const AppIconData(Icons.notifications_none),
                showDot: hasUnread,
                onPressed: onNotifications,
              ),
              const SizedBox(height: 8),
              HomeHeaderButton(
                tooltip: context.l10n.reminders,
                icon: const AppIconData.svg(AssetsData.reminderClockIcon),
                onPressed: onReminders,
              ),
            ],
          ),
        ],
      ),
    );
  }
}
