import 'package:flutter/material.dart';
import 'package:roshita/core/utils/theme/app_palette.dart';
import 'package:roshita/core/utils/styles.dart';
import 'package:roshita/core/widgets/app_card.dart';

/// One of the square shortcuts at the top of the pharmacist's home.
class QuickActionCard extends StatelessWidget {
  const QuickActionCard({
    super.key,
    required this.icon,
    required this.label,
    required this.onTap,
    this.count = 0,
  });

  static const width = 112.0;

  final IconData icon;
  final String label;
  final VoidCallback onTap;

  /// Something waiting, shown over the icon when there is any.
  final int count;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return SizedBox(
      width: width,
      child: AppCard(
        color: colors.tint,
        elevated: false,
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 14),
        onTap: onTap,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Badge(
              isLabelVisible: count > 0,
              label: Text('$count'),
              child: Icon(icon, size: 28, color: colors.accent),
            ),
            const SizedBox(height: 8),
            Text(
              label,
              textAlign: TextAlign.center,
              style: Styles.captionMedium.copyWith(color: colors.textPrimary),
            ),
          ],
        ),
      ),
    );
  }
}
