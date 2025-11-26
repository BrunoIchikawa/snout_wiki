import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'app_colors.dart';

/// Estilos tipográficos padrão para o tema.
class AppTextStyles {
  static TextStyle get appTitle => GoogleFonts.specialElite(
        fontSize: 26,
        letterSpacing: 2,
        color: AppColors.textOnDark,
      );

  static TextStyle get appSubtitle => GoogleFonts.specialElite(
        fontSize: 14,
        letterSpacing: 1.2,
        color: AppColors.mutedText,
      );

  static TextStyle get sectionTitle => GoogleFonts.specialElite(
        fontSize: 18,
        letterSpacing: 1,
        color: AppColors.textPrimary,
      );

  static TextStyle get fieldLabel => GoogleFonts.specialElite(
        fontSize: 14,
        letterSpacing: 0.8,
        color: AppColors.textPrimary,
      );

  static TextStyle get body => GoogleFonts.courierPrime(
        fontSize: 14,
        height: 1.4,
        color: AppColors.textPrimary,
      );

  static TextStyle get bodyMuted => GoogleFonts.courierPrime(
        fontSize: 13,
        height: 1.35,
        color: AppColors.mutedText,
      );

  static TextStyle get bodyBold => GoogleFonts.courierPrime(
        fontSize: 14,
        fontWeight: FontWeight.w700,
        height: 1.4,
        color: AppColors.textPrimary,
      );

  static TextStyle get badge => GoogleFonts.specialElite(
        fontSize: 12,
        letterSpacing: 1.2,
        color: AppColors.textOnDark,
      );

  static TextStyle get smallMuted => GoogleFonts.courierPrime(
        fontSize: 12,
        color: AppColors.mutedText,
      );
}
