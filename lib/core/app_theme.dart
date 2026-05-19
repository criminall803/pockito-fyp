import 'package:flutter/material.dart';

import 'app_colors.dart';

class AppTheme {

  static ThemeData darkTheme = ThemeData(

    scaffoldBackgroundColor:
    AppColors.background,

    brightness: Brightness.dark,

    primaryColor: AppColors.primary,

    fontFamily: 'Roboto',

    inputDecorationTheme: InputDecorationTheme(

      filled: true,

      fillColor: AppColors.card,

      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
      ),
    ),
  );
}