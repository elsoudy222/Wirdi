// M2 tests: the bundled Quran JSON seeds an in-memory Drift
// database with the right counts (114 surahs, 6236 ayahs,
// 604 pages), page 1 starts at Al-Fatiha 1:1 and page 604 ends
// at An-Nas 114:6. Seeding is idempotent.
import 'dart:ffi';

import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sqlite3/open.dart';
import 'package:wirdi/core/database/app_database.dart';
import 'package:wirdi/core/database/quran_seeder.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  // The test VM ships libsqlite3.so.0 but no libsqlite3.so
  // dev symlink, and the sqlite3 loader only tries the
  // unversioned name — so point it at the versioned library.
  // (On a real device drift_flutter bundles its own sqlite3.)
  open.overrideFor(
    OperatingSystem.linux,
    () => DynamicLibrary.open('libsqlite3.so.0'),
  );

  test('seeded database has the full Quran with correct boundaries', () async {
    final db = AppDatabase.forTesting(NativeDatabase.memory());
    addTearDown(() async {
      await db.close();
    });

    await QuranSeeder(db).seedIfNeeded();

    final ayahs = await db.select(db.ayahs).get();
    expect(ayahs.length, 6236);

    final surahs = await db.select(db.surahs).get();
    expect(surahs.length, 114);

    final pages = await db.select(db.mushafPages).get();
    expect(pages.length, 604);

    // Every ayah is on a valid page (1..604) and juz (1..30).
    expect(
      ayahs.every((a) => a.page >= 1 && a.page <= 604),
      isTrue,
    );
    expect(
      ayahs.every((a) => a.juz >= 1 && a.juz <= 30),
      isTrue,
    );

    // Page 1 starts at Al-Fatiha 1:1 (the Basmala).
    final page1 =
        await (db.select(db.ayahs)
              ..where((a) => a.page.equals(1))
              ..orderBy([
                (a) => OrderingTerm.asc(a.surah),
                (a) => OrderingTerm.asc(a.ayah),
              ]))
            .get();
    expect(page1.first.surah, 1);
    expect(page1.first.ayah, 1);
    expect(page1.first.ayahText, contains('بِسْمِ'));

    // Page 604 ends at An-Nas 114:6.
    final page604 =
        await (db.select(db.ayahs)
              ..where((a) => a.page.equals(604))
              ..orderBy([
                (a) => OrderingTerm.asc(a.surah),
                (a) => OrderingTerm.asc(a.ayah),
              ]))
            .get();
    expect(page604.last.surah, 114);
    expect(page604.last.ayah, 6);

    // Seeding twice does not duplicate rows.
    await QuranSeeder(db).seedIfNeeded();
    expect((await db.select(db.ayahs).get()).length, 6236);
    expect((await db.select(db.mushafPages).get()).length, 604);
  });
}
