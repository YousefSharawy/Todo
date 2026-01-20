import 'package:flutter/material.dart';

/// Predefined pastel colors for task cards
class TaskCardColors {
  TaskCardColors._();

  static const List<Color> backgrounds = [
    Color(0xFFF3E5F5), // Light Purple
    Color(0xFFFFEBEE), // Light Pink
    Color(0xFFE8F5E9), // Light Green
    Color(0xFFE3F2FD), // Light Blue
    Color(0xFFFFF3E0), // Light Orange
    Color(0xFFE0F2F1), // Light Teal
  ];

  static const List<Color> borders = [
    Color(0xFFCE93D8), // Purple
    Color(0xFFEF9A9A), // Pink
    Color(0xFFA5D6A7), // Green
    Color(0xFF90CAF9), // Blue
    Color(0xFFFFCC80), // Orange
    Color(0xFF80CBC4), // Teal
  ];

  /// Get consistent color index based on any string/id
  static int getColorIndex(String? id, String fallback) {
    final source = id ?? fallback;
    return source.hashCode.abs() % backgrounds.length;
  }

  /// Get background color for index
  static Color getBackground(int index) => backgrounds[index % backgrounds.length];

  /// Get border color for index
  static Color getBorder(int index) => borders[index % borders.length];
}
