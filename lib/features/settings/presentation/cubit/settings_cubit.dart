import 'dart:async';

import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../data/models/app_settings.dart';
import '../../data/repositories/settings_repository.dart';

/// حالة الإعدادات: القيم الحالية + هل الوضع الداكن مفعّل الآن.
/// (الداكن الليلي يتبدل مع الوقت، فالحالة تحمل النتيجة المحسوبة.)
class SettingsState extends Equatable {
  const SettingsState({required this.settings, required this.isDark});

  final AppSettings settings;

  /// الوضع الداكن مفعّل فعليًا في هذه اللحظة.
  final bool isDark;

  SettingsState copyWith({AppSettings? settings, bool? isDark}) {
    return SettingsState(
      settings: settings ?? this.settings,
      isDark: isDark ?? this.isDark,
    );
  }

  @override
  List<Object?> get props => [settings, isDark];
}

/// Cubit الإعدادات (M3): حجم الخط، المظهر، تعديل التاريخ الهجري.
/// يعيش في جذر التطبيق لأن الثيم وتكبير النص يطبقان هناك.
class SettingsCubit extends Cubit<SettingsState> {
  SettingsCubit(
    this._repository, {
    bool Function()? platformDark,
    DateTime Function()? now,
  }) : _platformDark = platformDark ?? (() => false),
       _now = now ?? DateTime.now,
       super(const SettingsState(settings: AppSettings(), isDark: false));

  final SettingsRepository _repository;
  final bool Function() _platformDark;
  final DateTime Function() _now;

  // مؤقّت يعيد حساب «داكن ليلًا فقط» كل دقيقة حتى يتبدل
  // المظهر تلقائيًا عند ٦م/٦ص دون إعادة تشغيل التطبيق.
  Timer? _nightTimer;

  /// تحميل الإعدادات المحفوظة عند بدء التطبيق.
  void load() {
    final settings = _repository.load();
    emit(SettingsState(settings: settings, isDark: _resolveDark(settings)));
    _restartNightTimer();
  }

  bool _resolveDark(AppSettings settings) {
    return settings.themeChoice.isDarkAt(_now(), platformDark: _platformDark());
  }

  void _restartNightTimer() {
    _nightTimer?.cancel();
    if (state.settings.themeChoice != AppThemeChoice.nightOnly) return;
    _nightTimer = Timer.periodic(const Duration(minutes: 1), (_) {
      final dark = _resolveDark(state.settings);
      if (dark != state.isDark) emit(state.copyWith(isDark: dark));
    });
  }

  Future<void> setFontSize(AppFontSize size) async {
    await _repository.saveFontSize(size);
    emit(state.copyWith(settings: state.settings.copyWith(fontSize: size)));
  }

  Future<void> setThemeChoice(AppThemeChoice choice) async {
    await _repository.saveThemeChoice(choice);
    final settings = state.settings.copyWith(themeChoice: choice);
    emit(SettingsState(settings: settings, isDark: _resolveDark(settings)));
    _restartNightTimer();
  }

  Future<void> setHijriAdjust(int days) async {
    final clamped = days.clamp(-2, 2);
    await _repository.saveHijriAdjust(clamped);
    emit(
      state.copyWith(
        settings: state.settings.copyWith(hijriAdjustDays: clamped),
      ),
    );
  }

  @override
  Future<void> close() {
    _nightTimer?.cancel();
    return super.close();
  }
}
