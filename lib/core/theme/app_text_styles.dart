import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'app_colors.dart';

/// Text styles. Two fonts only:
/// - Amiri: the Mushaf text and the logo word وِرْدِي.
/// - Cairo: everything else in the UI.
/// Fonts are loaded via google_fonts at runtime, so no binary font
/// files are committed to the repo.
///
/// الوضع الداكن (M3): [darkMode] يضبطه جذر التطبيق عند تغيّر
/// الإعدادات، فتتبدل ألوان النصوص في كل الشاشات دون تمرير
/// BuildContext في كل مكان. إعادة بناء MaterialApp عند تغيّر
/// الإعدادات تضمن إعادة قراءة هذه الأنماط.
abstract final class AppTextStyles {
  /// هل الوضع الداكن مفعّل الآن؟ (يضبطه app.dart من الإعدادات)
  static bool darkMode = false;

  static Color get _text =>
      darkMode ? AppColors.textOnDark : AppColors.textDark;
  static Color get _muted =>
      darkMode ? AppColors.textMutedOnDark : AppColors.textMuted;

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
    color: _text,
    height: 2.0,
  );

  static TextStyle get headline => GoogleFonts.cairo(
    fontSize: 20,
    fontWeight: FontWeight.w700,
    color: _text,
  );

  static TextStyle get title => GoogleFonts.cairo(
    fontSize: 17,
    fontWeight: FontWeight.w700,
    color: _text,
  );

  static TextStyle get body => GoogleFonts.cairo(
    fontSize: 15,
    fontWeight: FontWeight.w400,
    color: _text,
  );

  static TextStyle get bodyMuted => GoogleFonts.cairo(
    fontSize: 14,
    fontWeight: FontWeight.w400,
    color: _muted,
  );

  static TextStyle get button => GoogleFonts.cairo(
    fontSize: 16,
    fontWeight: FontWeight.w700,
    color: Colors.white,
  );

  static TextStyle get caption => GoogleFonts.cairo(
    fontSize: 12,
    fontWeight: FontWeight.w400,
    color: _muted,
  );
}
