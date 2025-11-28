import 'package:books_app_yudin/core/constants/app_colors.dart';
import 'package:flutter/material.dart';

class AppTheme {
  // Just a small example with a dark and light scaffold, etc. colors can edit later

  final lightTheme = ThemeData(
    textTheme: TextTheme(
      bodyMedium: TextStyle(color: Colors.black),
      bodySmall: TextStyle(color: Colors.black),
      bodyLarge: TextStyle(color: Colors.black),
    ),
    scaffoldBackgroundColor: AppColors.white,
    appBarTheme: AppBarThemeData(
      surfaceTintColor: Colors.transparent,
      backgroundColor: AppColors.white,
    ),
    bottomNavigationBarTheme: BottomNavigationBarThemeData(
      backgroundColor: AppColors.white,
      selectedItemColor: Colors.black,
      unselectedItemColor: Colors.grey,
    ),
  );

  final dartkTheme = ThemeData(
    textTheme: TextTheme(
      bodyMedium: TextStyle(color: AppColors.white),
      bodySmall: TextStyle(color: AppColors.white),
      bodyLarge: TextStyle(color: AppColors.white),
    ),
    inputDecorationTheme: InputDecorationTheme(
      hintStyle: TextStyle(color: AppColors.white),
    ),

    scaffoldBackgroundColor: AppColors.black,

    appBarTheme: AppBarThemeData(
      surfaceTintColor: Colors.transparent,
      backgroundColor: AppColors.black,
    ),
    bottomNavigationBarTheme: BottomNavigationBarThemeData(
      backgroundColor: AppColors.black,
      selectedItemColor: AppColors.white,
      unselectedItemColor: Colors.grey.shade400,
    ),
  );
}
