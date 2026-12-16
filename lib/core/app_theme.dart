

import 'package:flutter/material.dart';
import 'package:spend_wise/core/app_colors.dart';

class AppTheme{
  static final ThemeData lightTheme = ThemeData(
    useMaterial3: true,
    scaffoldBackgroundColor: AppColors.background,

    //color scheme is the application color system
    colorScheme: ColorScheme.fromSeed(
  seedColor: AppColors.green,
    primary: AppColors.green,
    surface: AppColors.background,
  ),

      //this will be the default styling for appbars in the application

      appBarTheme: const AppBarTheme(
  backgroundColor: AppColors.background,
  foregroundColor: AppColors.primary,
  elevation: 0,
  centerTitle: false,
  ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: AppColors.background,

      contentPadding: const EdgeInsets.all(16),

      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
      ),

      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(
          color: AppColors.border,
        ),
      ),

      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(
          color: AppColors.green,
        ),
      ),
    ),

  );
}