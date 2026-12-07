import 'package:flutter/material.dart';
import 'package:roshita/core/utils/theme/app_palette.dart';

BoxDecoration illustrationCardDecoration(
  BuildContext context, {
  double radius = 14,
}) => BoxDecoration(
  color: context.colors.surface,
  borderRadius: BorderRadius.circular(radius),
  boxShadow: [
    BoxShadow(
      color: context.colors.shadow,
      blurRadius: 18,
      offset: const Offset(0, 8),
    ),
  ],
);
