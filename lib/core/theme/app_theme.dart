import 'package:flutter/material.dart';
import 'app_colors.dart';

ThemeData appTheme() {
  return ThemeData(
    useMaterial3: true,
    scaffoldBackgroundColor: AppColors.bg,
    fontFamily: 'Manrope',
    colorScheme: ColorScheme.dark(
      primary: AppColors.primary,
      surface: AppColors.card,
    ),
  );
}
