// M2 tests: the real WirdLocalDataSource end to end (seeded
// in-memory database): today's wird range, reading progress,
// and the completion rule against real page boundaries.
import 'dart:ffi';

import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sqlite3/open.dart';
import 'package:wirdi/core/database/app_database.dart'
    hide WirdProgress, WirdSettings;
import 'package:wirdi/core/database/quran_seeder.dart';
import 'package:wirdi/features/wird/data/datasources/wird_local_datasource.dart';
import 'package:wirdi/features/wird/data/models/wird_settings.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  // See mushaf_seed_test.dart: point the loader at libsqlite3.so.0.
  open.overrideFor(
    OperatingSystem.linux,
    () => DynamicLibrary.open('libsqlite3.so.0'),
  );

  late AppDatabase db;
  late WirdLocalDataSource local;

  setUp(() async {
    db = AppDatabase.forTesting(NativeDatabase.memory());
    await QuranSeeder(db).seedIfNeeded();
    local = WirdLocalDataSource(db);
  });

  tearDown(() async {
    await db.close();
  });

  test('default settings give a 20-page wird from page 1', () async {
    final today = await local.getTodayWird();
    expect(today.settings.pagesPerWird, 20);
    expect(today.progress.fromPage, 1);
    expect(today.progress.toPage, 20);
    expect(today.fromSurah, 1);
    expect(today.fromAyah, 1);
    expect(today.progress.completed, isFalse);
    expect(today.canComplete, isFalse);
  });

  test('reaching the last ayah of the wird unlocks completion', () async {
    final today = await local.getTodayWird();
    // نبلّغ بآخر آية في الورد (أيًا كانت) — يجب أن يفتح ذلك الزر.
    final updated = await local.reportReadingProgress(
      surah: today.toSurah,
      ayah: today.toAyah,
      page: today.progress.toPage,
    );
    expect(updated.hasReachedEnd(today.toSurah, today.toAyah), isTrue);
    final reloaded = await local.getTodayWird();
    expect(reloaded.canComplete, isTrue);
    expect(reloaded.progress.completed, isFalse);
  });

  test('changing settings recomputes today\'s range', () async {
    await local.saveSettings(
      const WirdSettings(mode: WirdMode.pages, amount: 10),
    );
    final today = await local.getTodayWird();
    expect(today.progress.fromPage, 1);
    expect(today.progress.toPage, 10);
    expect(today.settings.khatmaDays, 61);
  });
}
