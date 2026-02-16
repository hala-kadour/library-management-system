import 'package:flutter/cupertino.dart';

import 'app_colors.dart';
import 'app_fonts.dart';

class AppTextStyles {
  AppTextStyles._();

  static TextStyle appBarTitle({
    Color? color,
    double? height,
    double? letterSpacing,
  }) {
    return TextStyle(
      color: color ?? AppColors.primaryColor,
      fontFamily: AppFonts.mainAppFont,
      fontWeight: FontWeight.w700,
      fontSize: 24,
      height: height ?? 1.3,
      letterSpacing: letterSpacing ?? -0.6,
    );
  }

  static TextStyle titleLarge({
    Color? color,
    double? height,
    double? letterSpacing,
  }) {
    return TextStyle(
      color: color ?? AppColors.textPrimary,
      fontFamily: AppFonts.mainAppFont,
      fontWeight: FontWeight.w600,
      fontSize: 18,
      height: height ?? 1.25,
      letterSpacing: letterSpacing ?? 0.0,
    );
  }

  static TextStyle titleMedium({
    Color? color,
    double? height,
    double? letterSpacing,
  }) {
    return TextStyle(
      color: color ?? AppColors.textPrimary,
      fontFamily: AppFonts.mainAppFont,
      fontWeight: FontWeight.w500,
      fontSize: 16,
      height: height ?? 1.5,
      letterSpacing: letterSpacing ?? 0.0,
    );
  }

  static TextStyle bodyLarge({
    Color? color,
    double? height,
    double? letterSpacing,
  }) {
    return TextStyle(
      color: color ?? AppColors.textSecondary,
      fontFamily: AppFonts.mainAppFont,
      fontWeight: FontWeight.w500,
      fontSize: 14,
      height: height ?? 1.5,
      letterSpacing: letterSpacing ?? 0.0,
    );
  }

  static TextStyle bodyMedium({
    Color? color,
    double? height,
    double? letterSpacing,
  }) {
    return TextStyle(
      color: color ?? AppColors.dateColor,
      fontFamily: AppFonts.mainAppFont,
      fontWeight: FontWeight.w500,
      fontSize: 12,
      height: height ?? 1.5,
      letterSpacing: letterSpacing ?? 0.0,
    );
  }

  static TextStyle buttonStyle({
    Color? color,
    double? height,
    double? letterSpacing,
  }) {
    return TextStyle(
      color: color ?? AppColors.whiteColor,
      fontFamily: AppFonts.mainAppFont,
      fontWeight: FontWeight.w500,
      fontSize: 18,
      height: height ?? 1.5,
      letterSpacing: letterSpacing ?? 0.0,
    );
  }

  static TextStyle textFieldHintStyle({
    Color? color,
    double? height,
    double? letterSpacing,
  }) {
    return TextStyle(
      color: color ?? AppColors.textFieldHintColor,
      fontFamily: AppFonts.mainAppFont,
      fontWeight: FontWeight.w400,
      fontSize: 16,
      height: height ?? 1.0,
      letterSpacing: letterSpacing ?? 0.0,
    );
  }
}
