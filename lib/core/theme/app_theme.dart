import 'package:flutter/material.dart';
import 'package:news_c16/core/theme/app_colors.dart';

abstract class AppTheme {
  static ThemeData darkTheme = ThemeData(
    colorScheme: ColorScheme(
      brightness: Brightness.dark,
      primary: AppColors.White,
      onPrimary: AppColors.black,
      secondary: AppColors.black,
      onSecondary: AppColors.White,
      error: Colors.red,
      onError: AppColors.White,
      surface: AppColors.black,
      onSurface: AppColors.White,
    ),
  );
  static ThemeData lightTheme = ThemeData(
    colorScheme: ColorScheme(
      brightness: Brightness.light,
      primary: AppColors.black,
      onPrimary: AppColors.White,
      secondary: AppColors.White,
      onSecondary: AppColors.black,
      error: Colors.red,
      onError: AppColors.White,
      surface: AppColors.White,
      onSurface: AppColors.black,
    ),
  );
}
