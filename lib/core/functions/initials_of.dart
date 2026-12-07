import 'package:flutter/material.dart';

/// Up to two initials, leaving out a leading "Dr.".
String initialsOf(String name) {
  final words = name
      .trim()
      .replaceFirst(RegExp(r'^(dr\.?|د\.)\s+', caseSensitive: false), '')
      .split(RegExp(r'\s+'))
      .where((word) => word.isNotEmpty);
  return [for (final word in words.take(2)) word.characters.first.toUpperCase()]
      .join();
}
