import 'package:flutter/material.dart';

/// Severity and status meanings of the design. Each is shown with a label or an
/// icon as well, never by color alone.
enum StatusTone { critical, moderate, minor, safe, missing }

/// The colors of one [StatusTone] in one theme.
@immutable
class StatusColors {
  const StatusColors({
    required this.solid,
    required this.background,
    required this.foreground,
  });

  final Color solid;
  final Color background;
  final Color foreground;

  static const _dark = {
    StatusTone.critical: StatusColors(
      solid: Color(0xFFE5484D),
      background: Color(0xFF4A1C24),
      foreground: Color(0xFFFFB4B8),
    ),
    StatusTone.moderate: StatusColors(
      solid: Color(0xFFF5A524),
      background: Color(0xFF44330F),
      foreground: Color(0xFFFFD48A),
    ),
    StatusTone.minor: StatusColors(
      solid: Color(0xFF75A5F5),
      background: Color(0xFF1F3355),
      foreground: Color(0xFFC9DCF9),
    ),
    StatusTone.safe: StatusColors(
      solid: Color(0xFF3FB68B),
      background: Color(0xFF123D33),
      foreground: Color(0xFF8EE6C4),
    ),
    StatusTone.missing: StatusColors(
      solid: Color(0xFF8B95A5),
      background: Color(0xFF262F3F),
      foreground: Color(0xFFC3C9D3),
    ),
  };

  // Sampled from the light frames of the design.
  static const _light = {
    StatusTone.critical: StatusColors(
      solid: Color(0xFFE5484D),
      background: Color(0xFFFDE8E9),
      foreground: Color(0xFFA81D24),
    ),
    StatusTone.moderate: StatusColors(
      solid: Color(0xFFF5A524),
      background: Color(0xFFFFF3DC),
      foreground: Color(0xFF805300),
    ),
    StatusTone.minor: StatusColors(
      solid: Color(0xFF2F5FC4),
      background: Color(0xFFDEEAFF),
      foreground: Color(0xFF164398),
    ),
    StatusTone.safe: StatusColors(
      solid: Color(0xFF2E9E76),
      background: Color(0xFFE1F5EC),
      foreground: Color(0xFF0B6043),
    ),
    StatusTone.missing: StatusColors(
      solid: Color(0xFF6B7588),
      background: Color(0xFFE8EAF2),
      foreground: Color(0xFF454F61),
    ),
  };
}

extension StatusColorsContext on BuildContext {
  /// Follows the brightness, so it also works below a theme that replaces the
  /// palette extension.
  StatusColors statusColors(StatusTone tone) =>
      Theme.of(this).brightness == Brightness.dark
      ? StatusColors._dark[tone]!
      : StatusColors._light[tone]!;
}
