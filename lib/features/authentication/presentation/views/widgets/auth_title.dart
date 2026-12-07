import 'package:flutter/material.dart';
import 'package:roshita/core/utils/theme/app_palette.dart';
import 'package:roshita/core/utils/styles.dart';
import 'package:roshita/core/widgets/info_pill.dart';

/// The screen title, below an optional account type pill.
class AuthTitle extends StatelessWidget {
  const AuthTitle({
    super.key,
    required this.title,
    this.badge,
    this.icon = Icons.person,
  });

  final String? badge;
  final String title;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (badge != null) ...[
          InfoPill(label: badge!, icon: icon, horizontalPadding: 24),
          const SizedBox(height: 12),
        ],
        Text(
          title,
          style: Styles.mainTitleSemiBold.copyWith(
            color: context.colors.textPrimary,
          ),
        ),
      ],
    );
  }
}
