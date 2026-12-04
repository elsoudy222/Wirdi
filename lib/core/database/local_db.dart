import 'package:shared_preferences/shared_preferences.dart';

/// Local offline storage (M0).
///
/// M0 stores only small settings with SharedPreferences: the last
/// reading position and whether onboarding was seen. The full offline
/// database (Mushaf text, tafsir, Hadith, Adhkar — Drift/SQLite tables)
/// is added in M2, behind this same class's API, so no screen changes.
class LocalDatabase {
  static const String _lastSurahKey = 'last_surah';
  static const String _lastAyahKey = 'last_ayah';
  static const String _lastPageKey = 'last_page';
  static const String _onboardingSeenKey = 'onboarding_seen';

  SharedPreferences? _prefs;

  Future<void> init() async {
    _prefs = await SharedPreferences.getInstance();
  }

  bool get onboardingSeen => _prefs?.getBool(_onboardingSeenKey) ?? false;

  Future<void> setOnboardingSeen() async {
    await _prefs?.setBool(_onboardingSeenKey, true);
  }

  /// Last reading position, e.g. Al-Baqarah, ayah 95, page 15.
  ({int surah, int ayah, int page}) get lastPosition => (
    surah: _prefs?.getInt(_lastSurahKey) ?? 2,
    ayah: _prefs?.getInt(_lastAyahKey) ?? 95,
    page: _prefs?.getInt(_lastPageKey) ?? 15,
  );

  Future<void> saveLastPosition({
    required int surah,
    required int ayah,
    required int page,
  }) async {
    await _prefs?.setInt(_lastSurahKey, surah);
    await _prefs?.setInt(_lastAyahKey, ayah);
    await _prefs?.setInt(_lastPageKey, page);
  }
}
