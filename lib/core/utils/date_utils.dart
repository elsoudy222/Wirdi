/// Small date helpers (streak calculation in M5, etc.).
/// Kept in core so every feature uses the same day boundary.
abstract final class AppDateUtils {
  /// Formats a time of day as 24-hour "HH:mm", e.g. "05:12".
  static String formatTimeOfDay(DateTime time) {
    final hour = time.hour.toString().padLeft(2, '0');
    final minute = time.minute.toString().padLeft(2, '0');
    return '$hour:$minute';
  }

  /// True when two dates fall on the same calendar day.
  static bool isSameDay(DateTime a, DateTime b) {
    return a.year == b.year && a.month == b.month && a.day == b.day;
  }

  /// True when [b] is the calendar day right after [a].
  static bool isNextDay(DateTime a, DateTime b) {
    final next = DateTime(a.year, a.month, a.day + 1);
    return isSameDay(next, b);
  }

  /// مفتاح اليوم بصيغة yyyy-MM-dd (للقائمة اليومية والسلسلة).
  static String dayKey(DateTime date) {
    final month = date.month.toString().padLeft(2, '0');
    final day = date.day.toString().padLeft(2, '0');
    return '${date.year}-$month-$day';
  }

  /// عدد الأيام منذ بداية التقويم — أساس اختيار المحتوى اليومي
  /// الحتمي (نفس المحتوى طوال اليوم، ويتبدل كل يوم).
  static int daysSinceEpoch(DateTime date) {
    final utc = DateTime.utc(date.year, date.month, date.day);
    return utc.difference(DateTime.utc(1970)).inDays;
  }
}
