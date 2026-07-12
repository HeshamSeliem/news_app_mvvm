import 'package:flutter/material.dart';
import 'package:news_app2/utils/app_colors.dart';
import 'package:news_app2/utils/app_styles.dart';

class AppTheme {
  static final lightTheme = ThemeData(
    primaryColor: AppColors.whiteColor,
     colorScheme: ColorScheme.fromSeed(
    seedColor: AppColors.blueColor,
    surface: AppColors.darkColor,
  ),
    scaffoldBackgroundColor: AppColors.whiteColor,
    appBarTheme: AppBarTheme(
        backgroundColor: AppColors.whiteColor,
        iconTheme: IconThemeData(
          color: AppColors.darkColor
        ),
    ),
    textTheme: TextTheme(
      labelLarge: AppStyles.bold20dark,
      headlineLarge: AppStyles.bold20dark,
      headlineMedium: AppStyles.medium14dark,
      titleLarge: AppStyles.bold30dark
    )
  );
  static final darkTheme = ThemeData(
     colorScheme: ColorScheme.fromSeed(
    seedColor: AppColors.blueColor,
    surface: AppColors.whiteColor,
  ),
    primaryColor: AppColors.darkColor,
    scaffoldBackgroundColor: AppColors.darkColor,
    appBarTheme: AppBarTheme(
        backgroundColor: AppColors.darkColor,
         iconTheme: IconThemeData(
          color: AppColors.whiteColor
        ),
    ),
    textTheme: TextTheme(
      labelLarge: AppStyles.bold20white,
      headlineLarge: AppStyles.bold20white,
      headlineMedium: AppStyles.medium14white,
      titleLarge: AppStyles.bold30white
    )
  );
}