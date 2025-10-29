import 'package:flutter/material.dart';
import 'package:todo/core/resources/color_manager.dart';

class AppTheme {
  static ThemeData get lightTheme {
    return ThemeData(
       colorScheme: ColorScheme.fromSeed(
        seedColor: ColorManager.primary,
        primary: ColorManager.primary,
      ),
      primaryColor: ColorManager.primary,

    );
  }
}
