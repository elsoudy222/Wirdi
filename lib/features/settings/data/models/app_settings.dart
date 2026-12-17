import 'package:equatable/equatable.dart';

import '../../../../core/constants/app_strings.dart';

/// حجم خط واجهة التطبيق (M3): أربع درجات تُطبق كمعامل تكبير
/// للنصوص في جذر التطبيق (MediaQuery textScaler).
enum AppFontSize { small, normal, large, extraLarge }

extension AppFontSizeX on AppFontSize {
  /// معامل تكبير النص لهذه الدرجة.
  double get scale => switch (this) {
    AppFontSize.small => 0.9,
    AppFontSize.normal => 1.0,
    AppFontSize.large => 1.15,
    AppFontSize.extraLarge => 1.3,
  };

  String get arabicName => switch (this) {
    AppFontSize.small => AppStrings.fontSmall,
    AppFontSize.normal => AppStrings.fontNormal,
    AppFontSize.large => AppStrings.fontLarge,
    AppFontSize.extraLarge => AppStrings.fontExtraLarge,
  };

  static AppFontSize fromName(String? name) {
    return AppFontSize.values.firstWhere(
      (value) => value.name == name,
      orElse: () => AppFontSize.normal,
    );
  }
}

/// مظهر التطبيق (M3): فاتح، داكن، داكن ليلًا فقط (٦م–٦ص)،
/// أو تلقائي حسب إعداد الجهاز.
enum AppThemeChoice { light, dark, nightOnly, auto }

extension AppThemeChoiceX on AppThemeChoice {
  String get arabicName => switch (this) {
    AppThemeChoice.light => AppStrings.themeLight,
    AppThemeChoice.dark => AppStrings.themeDark,
    AppThemeChoice.nightOnly => AppStrings.themeNightOnly,
    AppThemeChoice.auto => AppStrings.themeAuto,
  };

  /// هل يُعرض الوضع الداكن في لحظة [now]؟
  /// [platformDark] هو وضع الجهاز الحالي (لاختيار «تلقائي»).
  bool isDarkAt(DateTime now, {required bool platformDark}) {
    return switch (this) {
      AppThemeChoice.light => false,
      AppThemeChoice.dark => true,
      // داكن من ٦ مساءً إلى ٦ صباحًا.
      AppThemeChoice.nightOnly => now.hour >= 18 || now.hour < 6,
      AppThemeChoice.auto => platformDark,
    };
  }

  static AppThemeChoice fromName(String? name) {
    return AppThemeChoice.values.firstWhere(
      (value) => value.name == name,
      orElse: () => AppThemeChoice.light,
    );
  }
}

/// إعدادات التطبيق المحفوظة محليًا (M3).
class AppSettings extends Equatable {
  const AppSettings({
    this.fontSize = AppFontSize.normal,
    this.themeChoice = AppThemeChoice.light,
    this.hijriAdjustDays = 0,
  });

  final AppFontSize fontSize;
  final AppThemeChoice themeChoice;

  /// تعديل التاريخ الهجري بالأيام (-2..+2) لموافقة رؤية الهلال.
  final int hijriAdjustDays;

  AppSettings copyWith({
    AppFontSize? fontSize,
    AppThemeChoice? themeChoice,
    int? hijriAdjustDays,
  }) {
    return AppSettings(
      fontSize: fontSize ?? this.fontSize,
      themeChoice: themeChoice ?? this.themeChoice,
      hijriAdjustDays: (hijriAdjustDays ?? this.hijriAdjustDays).clamp(-2, 2),
    );
  }

  @override
  List<Object?> get props => [fontSize, themeChoice, hijriAdjustDays];
}
