import 'package:flutter/material.dart';
import 'package:roshita/core/widgets/app_icon.dart';

class SettingsTileData {
  const SettingsTileData({
    required this.icon,
    required this.title,
    required this.onTap,
    this.subtitle,
  });

  final AppIconData icon;
  final String title;
  final String? subtitle;
  final VoidCallback onTap;
}
