import 'package:fitness_app/core/theme/app_colors.dart';
import 'package:flutter/material.dart';

abstract final class AppTheme {
  static const _fontFamily = 'PlusJakartaSans';

  static ThemeData light() {
    TextStyle font(
      double size,
      FontWeight weight, {
      double? height,
      double? letterSpacing,
      double? wordSpacing,
    }) {
      return TextStyle(
        fontFamily: _fontFamily,
        fontSize: size,
        fontWeight: weight,
        height: height,
        letterSpacing: letterSpacing,
        wordSpacing: wordSpacing,
        color: AppColors.dark,
      );
    }

    return ThemeData(
      fontFamily: _fontFamily,
      colorScheme: ColorScheme.fromSeed(
        seedColor: AppColors.primary,
      ).copyWith(primary: AppColors.primary, surface: Colors.white),
      scaffoldBackgroundColor: Colors.white,
      appBarTheme: AppBarTheme(
        backgroundColor: Colors.white,
        foregroundColor: AppColors.dark,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        titleTextStyle: font(18, FontWeight.w600),
      ),
      textTheme: TextTheme(
        headlineSmall: font(24, FontWeight.w600),
        titleLarge: font(18, FontWeight.w600),
        titleMedium: font(18, FontWeight.w600),
        titleSmall: font(16, FontWeight.w600),
        bodyLarge: font(
          14,
          FontWeight.w400,
          letterSpacing: -0.5,
          wordSpacing: 2,
        ),
        bodyMedium: font(
          14,
          FontWeight.w400,
          height: 22 / 14,
          letterSpacing: -0.5,
          wordSpacing: 1,
        ),
        bodySmall: font(12, FontWeight.w400),
        labelLarge: font(14, FontWeight.w500),
        labelMedium: font(12, FontWeight.w500),
        labelSmall: font(11, FontWeight.w400),
      ),
    );
  }
}
