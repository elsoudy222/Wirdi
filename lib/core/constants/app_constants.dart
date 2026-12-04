/// App-wide constants. No hardcoded numbers or strings in screens.
abstract final class AppConstants {
  static const String appName = 'وردي';
  static const String appNameWithTashkeel = 'وِرْدِي';

  /// Splash display duration before going to onboarding / home (M0).
  static const Duration splashDuration = Duration(seconds: 2);

  /// Mushaf page count (Madani Mushaf).
  static const int mushafPageCount = 604;

  /// Default daily wird size in pages (user can change it in M2).
  static const int defaultWirdPagesPerDay = 20;

  /// Supabase table names used in later stages (kept here, not in widgets).
  static const String profilesTable = 'profiles';
  static const String wirdProgressTable = 'wird_progress';
  static const String halaqatTable = 'halaqat';
}
