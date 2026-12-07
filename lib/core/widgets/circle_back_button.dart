import 'package:flutter/material.dart';
import 'package:roshita/core/utils/context_extensions.dart';
import 'package:roshita/core/widgets/circle_icon_button.dart';

class CircleBackButton extends StatelessWidget {
  const CircleBackButton({super.key, required this.onPressed});

  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return CircleIconButton(
      icon: Icons.arrow_back,
      tooltip: context.l10n.back,
      onPressed: onPressed,
    );
  }
}
