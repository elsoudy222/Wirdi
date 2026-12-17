import '../../../../core/constants/app_strings.dart';

/// بنود قائمة «وردك اليوم» (M3).
enum DailyChecklistItem {
  morningAdhkar,
  eveningAdhkar,
  readPage,
  fivePrayers,
  tasbih100,
}

extension DailyChecklistItemX on DailyChecklistItem {
  /// مفتاح الحفظ المحلي.
  String get key => name;

  String get arabicName => switch (this) {
    DailyChecklistItem.morningAdhkar => AppStrings.checklistMorning,
    DailyChecklistItem.eveningAdhkar => AppStrings.checklistEvening,
    DailyChecklistItem.readPage => AppStrings.checklistReadPage,
    DailyChecklistItem.fivePrayers => AppStrings.checklistPrayers,
    DailyChecklistItem.tasbih100 => AppStrings.checklistTasbih,
  };

  static DailyChecklistItem? fromKey(String key) {
    for (final item in DailyChecklistItem.values) {
      if (item.key == key) return item;
    }
    return null;
  }
}

/// حساب سلسلة الالتزام: أيام متتالية أُتمت فيها القائمة أو الورد،
/// منتهية اليوم أو أمس (حتى لا تنكسر السلسلة قبل إتمام اليوم).
int calculateStreak(Set<String> completedDays, DateTime today) {
  String keyOf(DateTime date) {
    final month = date.month.toString().padLeft(2, '0');
    final day = date.day.toString().padLeft(2, '0');
    return '${date.year}-$month-$day';
  }

  var cursor = DateTime(today.year, today.month, today.day);
  if (!completedDays.contains(keyOf(cursor))) {
    cursor = cursor.subtract(const Duration(days: 1));
    if (!completedDays.contains(keyOf(cursor))) return 0;
  }
  var streak = 0;
  while (completedDays.contains(keyOf(cursor))) {
    streak++;
    cursor = cursor.subtract(const Duration(days: 1));
  }
  return streak;
}
