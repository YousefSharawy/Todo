import 'package:flutter/material.dart';
import 'package:todo/core/resources/color_manager.dart';

class AppTheme {
  static ThemeData get lightTheme {
    return ThemeData(
      scaffoldBackgroundColor: ColorManager.background,
      colorScheme: ColorScheme.fromSeed(
        seedColor: ColorManager.black,
        primary: ColorManager.black,
      ),
      primaryColor: ColorManager.black,
    );
  }
}
