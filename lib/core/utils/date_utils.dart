/// Small date helpers (streak calculation in M5, etc.).
/// Kept in core so every feature uses the same day boundary.
abstract final class AppDateUtils {
  /// True when two dates fall on the same calendar day.
  static bool isSameDay(DateTime a, DateTime b) {
    return a.year == b.year && a.month == b.month && a.day == b.day;
  }

  /// True when [b] is the calendar day right after [a].
  static bool isNextDay(DateTime a, DateTime b) {
    final next = DateTime(a.year, a.month, a.day + 1);
    return isSameDay(next, b);
  }
}
