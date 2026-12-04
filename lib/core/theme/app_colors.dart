import 'package:flutter/material.dart';

/// Wirdi brand colours. Every screen must use these constants —
/// never hardcode a colour in a widget.
abstract final class AppColors {
  /// Primary dark green — splash background, logo background, app bars.
  static const Color primary = Color(0xFF0C3B2E);

  /// Slightly lighter green, for the diamond pattern on the splash.
  static const Color primaryLight = Color(0xFF14503F);

  /// Gold accent — logo word, buttons, highlights.
  static const Color gold = Color(0xFFC9A227);

  /// Soft gold, for borders and secondary highlights.
  static const Color goldLight = Color(0xFFE3C766);

  /// Cream — main background of the app (light theme only for now).
  static const Color cream = Color(0xFFFAF6EC);

  /// Mushaf page cream, a touch warmer than the app background.
  static const Color mushafCream = Color(0xFFFDF6E3);

  /// Cards / surfaces on top of the cream background.
  static const Color surface = Color(0xFFFFFFFF);

  /// Main text on cream.
  static const Color textDark = Color(0xFF1E2A24);

  /// Secondary text.
  static const Color textMuted = Color(0xFF6B7A70);

  /// Light green circle behind ayah numbers.
  static const Color ayahCircle = Color(0xFFD6E8C8);

  /// Disabled / locked state.
  static const Color disabled = Color(0xFFC9C2B0);

  static const Color error = Color(0xFFB3261E);

  /// Backgrounds for the 5 built-in default avatars (sign-up picker).
  static const List<Color> avatarBackgrounds = [
    primary,
    primaryLight,
    gold,
    goldLight,
    ayahCircle,
  ];
}
