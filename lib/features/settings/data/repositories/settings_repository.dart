import '../../../../core/database/local_db.dart';
import '../models/app_settings.dart';

/// مستودع الإعدادات: قراءة وكتابة محلية فقط (SharedPreferences
/// عبر LocalDatabase)، يعمل أوفلاين وفي الوضع التجريبي.
abstract class SettingsRepository {
  AppSettings load();
  Future<void> saveFontSize(AppFontSize size);
  Future<void> saveThemeChoice(AppThemeChoice choice);
  Future<void> saveHijriAdjust(int days);
}

class SettingsRepositoryImpl implements SettingsRepository {
  SettingsRepositoryImpl(this._localDb);

  final LocalDatabase _localDb;

  @override
  AppSettings load() {
    return AppSettings(
      fontSize: AppFontSizeX.fromName(_localDb.fontSizeSetting),
      themeChoice: AppThemeChoiceX.fromName(_localDb.themeModeSetting),
      hijriAdjustDays: _localDb.hijriAdjust.clamp(-2, 2),
    );
  }

  @override
  Future<void> saveFontSize(AppFontSize size) {
    return _localDb.saveFontSizeSetting(size.name);
  }

  @override
  Future<void> saveThemeChoice(AppThemeChoice choice) {
    return _localDb.saveThemeModeSetting(choice.name);
  }

  @override
  Future<void> saveHijriAdjust(int days) {
    return _localDb.saveHijriAdjust(days.clamp(-2, 2));
  }
}
