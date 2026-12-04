import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'app_colors.dart';

/// Text styles. Two fonts only:
/// - Amiri: the Mushaf text and the logo word وِرْدِي.
/// - Cairo: everything else in the UI.
/// Fonts are loaded via google_fonts at runtime, so no binary font
/// files are committed to the repo.
abstract final class AppTextStyles {
  static TextStyle get logo => GoogleFonts.amiri(
    fontSize: 64,
    fontWeight: FontWeight.w700,
    color: AppColors.goldLight,
    height: 1.4,
  );

  static TextStyle get logoSmall => GoogleFonts.amiri(
    fontSize: 28,
    fontWeight: FontWeight.w700,
    color: AppColors.goldLight,
    height: 1.3,
  );

  static TextStyle get mushaf => GoogleFonts.amiri(
    fontSize: 26,
    fontWeight: FontWeight.w400,
    color: AppColors.textDark,
    height: 2.0,
  );

  static TextStyle get headline => GoogleFonts.cairo(
    fontSize: 20,
    fontWeight: FontWeight.w700,
    color: AppColors.textDark,
  );

  static TextStyle get title => GoogleFonts.cairo(
    fontSize: 17,
    fontWeight: FontWeight.w700,
    color: AppColors.textDark,
  );

  static TextStyle get body => GoogleFonts.cairo(
    fontSize: 15,
    fontWeight: FontWeight.w400,
    color: AppColors.textDark,
  );

  static TextStyle get bodyMuted => GoogleFonts.cairo(
    fontSize: 14,
    fontWeight: FontWeight.w400,
    color: AppColors.textMuted,
  );

  static TextStyle get button => GoogleFonts.cairo(
    fontSize: 16,
    fontWeight: FontWeight.w700,
    color: Colors.white,
  );

  static TextStyle get caption => GoogleFonts.cairo(
    fontSize: 12,
    fontWeight: FontWeight.w400,
    color: AppColors.textMuted,
  );
}
