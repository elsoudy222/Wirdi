import 'dart:convert';

import '../../../../core/database/local_db.dart';
import '../../../../core/utils/date_utils.dart';
import '../../../names/data/models/allah_name.dart';
import '../../../names/data/repositories/names_repository.dart';
import '../datasources/daily_local_datasource.dart';
import '../models/daily_checklist.dart';
import '../models/daily_content.dart';

/// محتوى اليوم كاملًا: آية وحديث واسم ودعاء ورسالة.
typedef DailyContentBundle = ({
  DailyVerse verse,
  DailyText hadith,
  AllahName name,
  DailyText dua,
  DailyVerse message,
});

/// مستودع اليوم: قائمة «وردك اليوم» وسلسلة الالتزام والمحتوى
/// اليومي الحتمي حسب التاريخ — كله محلي وأوفلاين.
abstract class DailyRepository {
  Future<DailyContentBundle> contentFor(DateTime date);

  /// بنود القائمة المنجزة في يوم معين.
  Set<DailyChecklistItem> checklistFor(DateTime date);

  Future<void> setChecklistItem(
    DateTime date,
    DailyChecklistItem item,
    bool done,
  );

  /// تسجيل يوم مكتمل (قائمة كاملة أو ورد مكتمل) للسلسلة.
  Future<void> recordStreakDay(DateTime date);

  int streakFor(DateTime today);
}

class DailyRepositoryImpl implements DailyRepository {
  DailyRepositoryImpl(this._local, this._names, this._localDb);

  final DailyLocalDataSource _local;
  final NamesRepository _names;
  final LocalDatabase _localDb;

  @override
  Future<DailyContentBundle> contentFor(DateTime date) async {
    final verses = await _local.verses();
    final messages = await _local.messages();
    final hadith = await _local.hadith();
    final duas = await _local.duas();
    final names = await _names.getNames();
    return (
      verse: verses[dailyIndex(date, verses.length)],
      hadith: hadith[dailyIndex(date, hadith.length, offset: 7)],
      name: names[dailyIndex(date, names.length, offset: 13)],
      dua: duas[dailyIndex(date, duas.length, offset: 21)],
      message: messages[dailyIndex(date, messages.length, offset: 3)],
    );
  }

  Map<String, List<String>> _checklistMap() {
    final raw = _localDb.checklistJson;
    if (raw == null || raw.isEmpty) return {};
    try {
      final decoded = jsonDecode(raw) as Map<String, dynamic>;
      return decoded.map(
        (key, value) => MapEntry(
          key,
          (value as List<dynamic>).map((e) => e as String).toList(),
        ),
      );
    } catch (_) {
      return {};
    }
  }

  @override
  Set<DailyChecklistItem> checklistFor(DateTime date) {
    final keys = _checklistMap()[AppDateUtils.dayKey(date)] ?? const [];
    return keys
        .map(DailyChecklistItemX.fromKey)
        .whereType<DailyChecklistItem>()
        .toSet();
  }

  @override
  Future<void> setChecklistItem(
    DateTime date,
    DailyChecklistItem item,
    bool done,
  ) async {
    final map = _checklistMap();
    final dayKey = AppDateUtils.dayKey(date);
    final keys = (map[dayKey] ?? <String>[]).toSet();
    if (done) {
      keys.add(item.key);
    } else {
      keys.remove(item.key);
    }
    map[dayKey] = keys.toList();
    // الاحتفاظ بآخر ٦٠ يومًا فقط حتى لا تكبر البيانات بلا داعٍ.
    final sortedKeys = map.keys.toList()..sort();
    while (sortedKeys.length > 60) {
      map.remove(sortedKeys.removeAt(0));
    }
    await _localDb.saveChecklistJson(jsonEncode(map));
    // إتمام القائمة كلها يسجل اليوم في السلسلة.
    if (keys.length >= DailyChecklistItem.values.length) {
      await recordStreakDay(date);
    }
  }

  @override
  Future<void> recordStreakDay(DateTime date) async {
    final days = _localDb.streakDays.toSet();
    days.add(AppDateUtils.dayKey(date));
    final sorted = days.toList()..sort();
    // الاحتفاظ بآخر ٣٦٦ يومًا.
    final trimmed = sorted.length > 366
        ? sorted.sublist(sorted.length - 366)
        : sorted;
    await _localDb.saveStreakDays(trimmed);
  }

  @override
  int streakFor(DateTime today) {
    return calculateStreak(_localDb.streakDays.toSet(), today);
  }
}
