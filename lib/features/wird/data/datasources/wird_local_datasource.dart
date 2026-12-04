import 'package:drift/drift.dart';

import '../../../../core/database/app_database.dart'
    hide WirdProgress, WirdSettings;
import '../models/wird_progress.dart';
import '../models/wird_settings.dart';

// مصدر بيانات الورد المحلي — جداول Drift فقط.
//
// كيف يُحسب ورد اليوم؟
// - إن وُجد صف ليوم اليوم نستخدمه كما هو.
// - وإلا: نبدأ من نهاية آخر ورد مكتمل (أو صفحة البداية إن لم
//   يُكمل أي ورد بعد)، ونطاق اليوم = pagesPerWird صفحة.
// - إن تجاوزنا الصفحة 604 نعود لصفحة البداية (ختمة جديدة).
class WirdLocalDataSource {
  WirdLocalDataSource(this._db);

  final AppDatabase _db;

  static const int _settingsId = 1;

  // صيغة اليوم: 'YYYY-MM-DD' (مفتاح جدول wird_progress).
  static String dayKey(DateTime date) {
    final month = date.month.toString().padLeft(2, '0');
    final day = date.day.toString().padLeft(2, '0');
    return '${date.year}-$month-$day';
  }

  Future<WirdSettings> getSettings() async {
    final row =
        await (_db.select(_db.wirdSettings)
              ..where((s) => s.id.equals(_settingsId)))
            .getSingleOrNull();
    if (row == null) return const WirdSettings();
    return WirdSettings(
      mode: WirdModeMath.fromString(row.mode),
      amount: row.amount,
      startPage: row.startPage,
    );
  }

  Future<void> saveSettings(WirdSettings settings) async {
    await _db
        .into(_db.wirdSettings)
        .insertOnConflictUpdate(
          WirdSettingsCompanion.insert(
            id: const Value(_settingsId),
            mode: settings.mode.storageValue,
            amount: settings.amount,
            startPage: settings.startPage,
          ),
        );
  }

  Future<WirdProgress?> getProgress(String day) async {
    final row =
        await (_db.select(_db.wirdProgress)
              ..where((p) => p.day.equals(day)))
            .getSingleOrNull();
    return row == null ? null : WirdProgress.fromRow(row);
  }

  Future<void> saveProgress(WirdProgress progress) async {
    await _db
        .into(_db.wirdProgress)
        .insertOnConflictUpdate(
          WirdProgressCompanion.insert(
            day: progress.day,
            fromPage: progress.fromPage,
            toPage: progress.toPage,
            lastPageReached: progress.lastPageReached,
            lastSurah: progress.lastSurah,
            lastAyah: progress.lastAyah,
            completed: Value(progress.completed),
            completedAt: Value(progress.completedAt),
          ),
        );
  }

  // آخر ورد مكتمل (أحدث يوم مكتمل)، أو null إن لم يُكمل أي ورد.
  Future<WirdProgress?> getLastCompleted() async {
    final rows =
        await (_db.select(_db.wirdProgress)
              ..where((p) => p.completed.equals(true))
              ..orderBy([(p) => OrderingTerm.desc(p.day)])
              ..limit(1))
            .get();
    return rows.isEmpty ? null : WirdProgress.fromRow(rows.first);
  }

  Future<int> getCompletedCount() async {
    final rows =
        await (_db.select(_db.wirdProgress)
              ..where((p) => p.completed.equals(true)))
            .get();
    return rows.length;
  }

  // حذف صف اليوم إن لم يُتم بعد — حتى يُعاد حساب نطاق اليوم
  // عند تغيير إعداد الورد (النمط/الكمية).
  Future<void> clearTodayIfUnfinished({DateTime? date}) async {
    final day = dayKey(date ?? DateTime.now());
    final progress = await getProgress(day);
    if (progress != null && !progress.completed) {
      await (_db.delete(_db.wirdProgress)
            ..where((p) => p.day.equals(day)))
          .go();
    }
  }

  // ورد اليوم كاملًا: يحسب النطاق إن لم يكن موجودًا ويحفظه.
  Future<TodayWird> getTodayWird({DateTime? date}) async {
    final settings = await getSettings();
    final now = date ?? DateTime.now();
    final day = dayKey(now);

    var progress = await getProgress(day);
    if (progress == null) {
      final lastCompleted = await getLastCompleted();
      var fromPage = settings.startPage;
      if (lastCompleted != null) {
        fromPage = lastCompleted.toPage + 1;
      }
      // نهاية الختمة: نبدأ ختمة جديدة من صفحة البداية.
      if (fromPage > 604) fromPage = settings.startPage;
      final toPage = (fromPage + settings.pagesPerWird - 1).clamp(
        fromPage,
        604,
      );
      final fromInfo = await _pageInfo(fromPage);
      progress = WirdProgress(
        day: day,
        fromPage: fromPage,
        toPage: toPage,
        // لم يُقرأ شيء بعد: آخر صفحة قبل بداية الورد.
        lastPageReached: fromPage - 1,
        lastSurah: fromInfo?.firstSurah ?? 1,
        lastAyah: fromInfo?.firstAyah ?? 1,
        completed: false,
      );
      await saveProgress(progress);
    }

    final fromInfo = await _pageInfo(progress.fromPage);
    final toInfo = await _pageInfo(progress.toPage);
    final names = await _surahNames();
    final completedCount = await getCompletedCount();
    final upcoming = ((604 - progress.toPage) / settings.pagesPerWird)
        .ceil()
        .clamp(0, 604);

    return TodayWird(
      settings: settings,
      progress: progress,
      fromSurah: fromInfo?.firstSurah ?? 1,
      fromAyah: fromInfo?.firstAyah ?? 1,
      toSurah: toInfo?.lastSurah ?? 114,
      toAyah: toInfo?.lastAyah ?? 6,
      fromSurahName: names[fromInfo?.firstSurah] ?? '',
      toSurahName: names[toInfo?.lastSurah] ?? '',
      previousCompletedCount: completedCount,
      upcomingCount: upcoming,
    );
  }

  // تحديث «أبعد موضع» — يُستدعى تلقائيًا أثناء القراءة.
  // يحفظ فقط إن كان الموضع الجديد أبعد من المحفوظ.
  Future<WirdProgress> reportReadingProgress({
    required int surah,
    required int ayah,
    required int page,
  }) async {
    final today = await getTodayWird();
    final progress = today.progress;
    final isFurther =
        page > progress.lastPageReached ||
        (page == progress.lastPageReached &&
            _isAyahFurther(
              surah,
              ayah,
              progress.lastSurah,
              progress.lastAyah,
            ));
    if (!isFurther) return progress;
    final updated = progress.copyWith(
      lastPageReached: page,
      lastSurah: surah,
      lastAyah: ayah,
    );
    await saveProgress(updated);
    return updated;
  }

  // هل الآية (surah, ayah) أبعد في المصحف من (refSurah, refAyah)؟
  static bool _isAyahFurther(
    int surah,
    int ayah,
    int refSurah,
    int refAyah,
  ) {
    if (surah > refSurah) return true;
    if (surah == refSurah && ayah > refAyah) return true;
    return false;
  }

  Future<MushafPageRow?> _pageInfo(int page) async {
    return (_db.select(_db.mushafPages)
          ..where((p) => p.page.equals(page)))
        .getSingleOrNull();
  }

  Future<Map<int, String>> _surahNames() async {
    final rows = await _db.select(_db.surahs).get();
    return {for (final row in rows) row.number: row.name};
  }
}
