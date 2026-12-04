import 'dart:convert';

import 'package:drift/drift.dart';
import 'package:flutter/services.dart';

import 'app_database.dart';

// يملأ قاعدة البيانات بنص القرآن وتقسيم الصفحات عند أول تشغيل.
//
// الفكرة: ملفا JSON المضمّنان في التطبيق (assets/data) هما مصدر
// الحقيقة، لكن القراءة منهما في كل مرة بطيئة؛ لذلك ننسخ محتواهما
// مرة واحدة إلى جداول Drift، وبعدها يقرأ التطبيق من قاعدة البيانات
// فقط. العملية idempotent: إن كان جدول الآيات غير فارغ نتخطاها
// تمامًا، فلا تتكرر أبدًا حتى لو أُعيد تشغيل التطبيق.
class QuranSeeder {
  QuranSeeder(this._db);

  final AppDatabase _db;

  // مسارا ملفي البيانات المضمّنين (مصرّح بهما في pubspec.yaml).
  static const String quranAsset = 'assets/data/quran_uthmani.json';
  static const String pagesAsset = 'assets/data/mushaf_pages.json';

  Future<void> seedIfNeeded() async {
    // فحص سريع: هل توجد آية واحدة على الأقل؟ إن وُجدت فالبيانات
    // مزروعة من قبل، ولا نفعل شيئًا.
    final existing =
        await (_db.select(_db.ayahs)..limit(1)).get();
    if (existing.isNotEmpty) return;

    final quranJson =
        jsonDecode(await rootBundle.loadString(quranAsset))
            as Map<String, dynamic>;
    final pagesJson =
        jsonDecode(await rootBundle.loadString(pagesAsset)) as List<dynamic>;

    final surahsJson = quranJson['surahs'] as List<dynamic>;

    // نبني كل الصفوف في الذاكرة أولًا، ثم ندخلها دفعة واحدة
    // داخل batch واحد (معاملة واحدة) حتى تكون العملية ذرّية:
    // إما أن تُزرع كل البيانات أو لا شيء منها.
    final ayahCompanions = <AyahsCompanion>[];
    final surahCompanions = <SurahsCompanion>[];
    for (final surahJson in surahsJson) {
      final surahMap = surahJson as Map<String, dynamic>;
      final surahNumber = surahMap['number'] as int;
      final ayahsJson = surahMap['ayahs'] as List<dynamic>;
      var startPage = 604;
      for (final ayahJson in ayahsJson) {
        final ayahMap = ayahJson as Map<String, dynamic>;
        final page = ayahMap['page'] as int;
        if (page < startPage) startPage = page;
        ayahCompanions.add(
          AyahsCompanion.insert(
            surah: surahNumber,
            ayah: ayahMap['number'] as int,
            page: page,
            juz: ayahMap['juz'] as int,
            ayahText: ayahMap['text'] as String,
          ),
        );
      }
      surahCompanions.add(
        SurahsCompanion.insert(
          number: Value(surahNumber),
          name: surahMap['name'] as String,
          ayahCount: ayahsJson.length,
          startPage: startPage,
        ),
      );
    }

    final pageCompanions = <MushafPagesCompanion>[];
    for (final pageJson in pagesJson) {
      final pageMap = pageJson as Map<String, dynamic>;
      pageCompanions.add(
        MushafPagesCompanion.insert(
          page: Value(pageMap['page'] as int),
          firstSurah: pageMap['firstSurah'] as int,
          firstAyah: pageMap['firstAyah'] as int,
          lastSurah: pageMap['lastSurah'] as int,
          lastAyah: pageMap['lastAyah'] as int,
          juz: pageMap['juz'] as int,
        ),
      );
    }

    await _db.batch((batch) {
      batch.insertAll(_db.ayahs, ayahCompanions);
      batch.insertAll(_db.surahs, surahCompanions);
      batch.insertAll(_db.mushafPages, pageCompanions);
    });
  }
}
