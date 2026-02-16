import 'package:flutter/material.dart';

import 'app_colors.dart';
import 'app_fonts.dart';
import 'app_text_styles.dart';

class AppTheme {
  const AppTheme._();

  static ThemeData getAppTheme() {
    return ThemeData(
      fontFamily: AppFonts.mainAppFont,
      scaffoldBackgroundColor: AppColors.backgroundColor,
      primaryColor: AppColors.primaryColor,
      disabledColor: AppColors.disabledColor,
      brightness: Brightness.light,
      colorScheme: ColorScheme.fromSeed(
        seedColor: AppColors.primaryColor,
        brightness: Brightness.light,
        primary: AppColors.primaryColor,
        onPrimary: AppColors.whiteColor,
        surface: AppColors.whiteColor,
        onSurface: AppColors.textPrimary,
        onSurfaceVariant: AppColors.textSecondary,
      ),
      appBarTheme: AppBarTheme(
        toolbarHeight: 60,
        backgroundColor: AppColors.whiteColor,
        elevation: 0,
        actionsPadding: EdgeInsetsDirectional.only(end: 16.0),
        titleTextStyle: AppTextStyles.appBarTitle(),
      ),
      cardTheme: CardThemeData(
        color: AppColors.cardColor,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12.0),
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          alignment: Alignment.center,
          fixedSize: Size(double.infinity, 54),
          backgroundColor: AppColors.primaryColor,
          foregroundColor: AppColors.whiteColor,
          elevation: 2.0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadiusGeometry.circular(12.0),
          ),
          padding: EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
          textStyle: AppTextStyles.buttonStyle(),
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          alignment: Alignment.center,
          backgroundColor: Colors.transparent,
          foregroundColor: AppColors.disabledColor,
        ),
      ),
      snackBarTheme: SnackBarThemeData(
        backgroundColor: AppColors.primaryLighterShadeColor,
        contentTextStyle: TextStyle(color: AppColors.primaryDarkerShadeColor),
      ),
      iconTheme: IconThemeData(color: AppColors.primaryColor, size: 16.0),
      floatingActionButtonTheme: FloatingActionButtonThemeData(
        backgroundColor: AppColors.primaryColor,
        foregroundColor: AppColors.whiteColor,
        shape: CircleBorder(),
        elevation: 0.0,
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: AppColors.textFieldBackgroundColor,
        hintStyle: AppTextStyles.textFieldHintStyle(),
        suffixIconColor: AppColors.primaryDarkerShadeColor,
        border: OutlineInputBorder(
          borderSide: BorderSide(color: AppColors.textFieldBorderColor),
          borderRadius: BorderRadius.circular(8.0),
        ),
        focusedBorder: OutlineInputBorder(
          borderSide: BorderSide(color: AppColors.textFieldBorderColor),
          borderRadius: BorderRadius.circular(8.0),
        ),
        enabledBorder: OutlineInputBorder(
          borderSide: BorderSide(color: AppColors.textFieldBorderColor),
          borderRadius: BorderRadius.circular(8.0),
        ),
      ),
    );
  }
}
