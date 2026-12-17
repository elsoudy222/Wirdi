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

  // Demo-mode auth profile (M1). Used only while no Supabase project
  // is configured: the account lives on this device only.
  static const String _demoUserIdKey = 'demo_user_id';
  static const String _demoUserNameKey = 'demo_user_name';
  static const String _demoUserEmailKey = 'demo_user_email';
  static const String _demoUserAvatarKey = 'demo_user_avatar';
  static const String _demoUserPhotoKey = 'demo_user_photo';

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

  /// Demo-mode auth profile. Returns null when nobody is signed in
  /// in demo mode. The photo path (if any) is a local file path;
  /// uploading it to the cloud happens in a later stage.
  ({String id, String name, String email, int avatarIndex, String? photoPath})?
  get demoUser {
    final id = _prefs?.getString(_demoUserIdKey);
    final name = _prefs?.getString(_demoUserNameKey);
    final email = _prefs?.getString(_demoUserEmailKey);
    if (id == null || name == null || email == null) return null;
    return (
      id: id,
      name: name,
      email: email,
      avatarIndex: _prefs?.getInt(_demoUserAvatarKey) ?? 0,
      photoPath: _prefs?.getString(_demoUserPhotoKey),
    );
  }

  Future<void> saveDemoUser({
    required String id,
    required String name,
    required String email,
    required int avatarIndex,
    String? photoPath,
  }) async {
    await _prefs?.setString(_demoUserIdKey, id);
    await _prefs?.setString(_demoUserNameKey, name);
    await _prefs?.setString(_demoUserEmailKey, email);
    await _prefs?.setInt(_demoUserAvatarKey, avatarIndex);
    if (photoPath == null) {
      await _prefs?.remove(_demoUserPhotoKey);
    } else {
      await _prefs?.setString(_demoUserPhotoKey, photoPath);
    }
  }

  // Repeat preference (M2, Mushaf): the user's last repeat choice
  // (ayah / range / off + the range). Playback itself is M3; only
  // the choice is stored here so it survives a restart.
  static const String _repeatModeKey = 'repeat_mode';
  static const String _repeatFromKey = 'repeat_from';
  static const String _repeatToKey = 'repeat_to';

  /// Repeat choice as ('surah:ayah') keys, or null when unset.
  ({String mode, String? from, String? to}) get repeatPreference => (
    mode: _prefs?.getString(_repeatModeKey) ?? 'off',
    from: _prefs?.getString(_repeatFromKey),
    to: _prefs?.getString(_repeatToKey),
  );

  Future<void> saveRepeatPreference({
    required String mode,
    String? from,
    String? to,
  }) async {
    await _prefs?.setString(_repeatModeKey, mode);
    if (from == null) {
      await _prefs?.remove(_repeatFromKey);
    } else {
      await _prefs?.setString(_repeatFromKey, from);
    }
    if (to == null) {
      await _prefs?.remove(_repeatToKey);
    } else {
      await _prefs?.setString(_repeatToKey, to);
    }
  }

  Future<void> clearDemoUser() async {
    await _prefs?.remove(_demoUserIdKey);
    await _prefs?.remove(_demoUserNameKey);
    await _prefs?.remove(_demoUserEmailKey);
    await _prefs?.remove(_demoUserAvatarKey);
    await _prefs?.remove(_demoUserPhotoKey);
  }

  // ---- M3: الإعدادات (حجم الخط، المظهر، تعديل الهجري) ----
  static const String _fontSizeKey = 'settings_font_size';
  static const String _themeModeKey = 'settings_theme_mode';
  static const String _hijriAdjustKey = 'settings_hijri_adjust';

  String? get fontSizeSetting => _prefs?.getString(_fontSizeKey);
  String? get themeModeSetting => _prefs?.getString(_themeModeKey);
  int get hijriAdjust => _prefs?.getInt(_hijriAdjustKey) ?? 0;

  Future<void> saveFontSizeSetting(String value) async {
    await _prefs?.setString(_fontSizeKey, value);
  }

  Future<void> saveThemeModeSetting(String value) async {
    await _prefs?.setString(_themeModeKey, value);
  }

  Future<void> saveHijriAdjust(int days) async {
    await _prefs?.setInt(_hijriAdjustKey, days.clamp(-2, 2));
  }

  // ---- M3: وردك اليوم (قائمة يومية + سلسلة الالتزام) ----
  // القائمة تُحفظ خريطة JSON: "2026-12-16": ["morning","tasbih"].
  static const String _checklistKey = 'daily_checklist';
  static const String _streakDaysKey = 'streak_days';

  String? get checklistJson => _prefs?.getString(_checklistKey);

  Future<void> saveChecklistJson(String json) async {
    await _prefs?.setString(_checklistKey, json);
  }

  /// أيام إتمام القائمة أو الورد (yyyy-MM-dd) لحساب السلسلة.
  List<String> get streakDays =>
      _prefs?.getStringList(_streakDaysKey) ?? const [];

  Future<void> saveStreakDays(List<String> days) async {
    await _prefs?.setStringList(_streakDaysKey, days);
  }

  // ---- M3: الأذكار (المفضلة + حجم خط شاشة الذكر) ----
  static const String _adhkarFavoritesKey = 'adhkar_favorites';
  static const String _adhkarFontScaleKey = 'adhkar_font_scale';

  /// مفاتيح الأذكار المفضلة بصيغة "categoryId:index".
  List<String> get adhkarFavorites =>
      _prefs?.getStringList(_adhkarFavoritesKey) ?? const [];

  Future<void> saveAdhkarFavorites(List<String> keys) async {
    await _prefs?.setStringList(_adhkarFavoritesKey, keys);
  }

  double get adhkarFontScale => _prefs?.getDouble(_adhkarFontScaleKey) ?? 1.0;

  Future<void> saveAdhkarFontScale(double scale) async {
    await _prefs?.setDouble(_adhkarFontScaleKey, scale.clamp(0.8, 1.8));
  }

  // ---- M3: المسبحة (مجاميع كلية لكل ذكر + آخر اختيار) ----
  static const String _tasbihTotalsKey = 'tasbih_totals';
  static const String _tasbihPhraseKey = 'tasbih_phrase';
  static const String _tasbihTargetKey = 'tasbih_target';

  String? get tasbihTotalsJson => _prefs?.getString(_tasbihTotalsKey);

  Future<void> saveTasbihTotalsJson(String json) async {
    await _prefs?.setString(_tasbihTotalsKey, json);
  }

  String? get tasbihPhrase => _prefs?.getString(_tasbihPhraseKey);
  int? get tasbihTarget => _prefs?.getInt(_tasbihTargetKey);

  Future<void> saveTasbihChoice({String? phrase, int? target}) async {
    if (phrase != null) await _prefs?.setString(_tasbihPhraseKey, phrase);
    if (target != null) await _prefs?.setInt(_tasbihTargetKey, target);
  }
}
