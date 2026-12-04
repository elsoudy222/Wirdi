import 'package:drift/drift.dart';

import '../../../../core/database/app_database.dart';
import '../models/ayah.dart';
import '../models/mushaf_page.dart';
import '../models/surah_info.dart';

// مصدر البيانات المحلي للمصحف — يقرأ ويكتب في جداول Drift فقط.
// لا شبكة هنا أبدًا: المصحف يعمل أوفلاين بالكامل بعد أول زراعة.
class MushafLocalDataSource {
  MushafLocalDataSource(this._db);

  final AppDatabase _db;

  // كل آيات صفحة واحدة، مرتبة بالسورة ثم الآية.
  Future<List<Ayah>> getPageAyahs(int page) async {
    final rows =
        await (_db.select(_db.ayahs)
              ..where((a) => a.page.equals(page))
              ..orderBy([
                (a) => OrderingTerm.asc(a.surah),
                (a) => OrderingTerm.asc(a.ayah),
              ]))
            .get();
    return rows.map(Ayah.fromRow).toList();
  }

  // معلومات صفحة (أول/آخر آية + الجزء).
  Future<MushafPage?> getPageInfo(int page) async {
    final row =
        await (_db.select(_db.mushafPages)
              ..where((p) => p.page.equals(page)))
            .getSingleOrNull();
    return row == null ? null : MushafPage.fromRow(row);
  }

  // قائمة السور الـ 114 مع صفحة بداية كل سورة.
  Future<List<SurahInfo>> getSurahs() async {
    final rows =
        await (_db.select(_db.surahs)
              ..orderBy([(s) => OrderingTerm.asc(s.number)]))
            .get();
    return rows.map(SurahInfo.fromRow).toList();
  }

  // آية واحدة بمفتاحها (سورة:آية).
  Future<Ayah?> getAyah(int surah, int ayah) async {
    final row =
        await (_db.select(_db.ayahs)
              ..where(
                (a) => a.surah.equals(surah) & a.ayah.equals(ayah),
              ))
            .getSingleOrNull();
    return row == null ? null : Ayah.fromRow(row);
  }

  // خريطة رقم السورة ← اسمها (لعرض أسماء السور في رأس الصفحة).
  Future<Map<int, String>> getSurahNames() async {
    final rows = await _db.select(_db.surahs).get();
    return {for (final row in rows) row.number: row.name};
  }

  // --- الإشارات المرجعية (صفحات) ---

  Future<List<int>> getBookmarkPages() async {
    final rows =
        await (_db.select(_db.bookmarks)
              ..orderBy([(b) => OrderingTerm.desc(b.createdAt)]))
            .get();
    return rows.map((row) => row.page).toList();
  }

  Future<bool> isBookmarked(int page) async {
    final row =
        await (_db.select(_db.bookmarks)
              ..where((b) => b.page.equals(page)))
            .getSingleOrNull();
    return row != null;
  }

  Future<void> addBookmark(int page) async {
    await _db
        .into(_db.bookmarks)
        .insertOnConflictUpdate(
          BookmarksCompanion.insert(
            page: Value(page),
            createdAt: DateTime.now(),
          ),
        );
  }

  Future<void> removeBookmark(int page) async {
    await (_db.delete(_db.bookmarks)
          ..where((b) => b.page.equals(page)))
        .go();
  }

  // --- المفضلة (آيات) ---

  Future<List<Ayah>> getFavourites() async {
    final rows =
        await (_db.select(_db.favourites)
              ..orderBy([
                (f) => OrderingTerm.asc(f.surah),
                (f) => OrderingTerm.asc(f.ayah),
              ]))
            .get();
    final favourites = <Ayah>[];
    for (final row in rows) {
      final ayah = await getAyah(row.surah, row.ayah);
      if (ayah != null) favourites.add(ayah);
    }
    return favourites;
  }

  Future<bool> isFavourite(int surah, int ayah) async {
    final row =
        await (_db.select(_db.favourites)
              ..where(
                (f) => f.surah.equals(surah) & f.ayah.equals(ayah),
              ))
            .getSingleOrNull();
    return row != null;
  }

  Future<void> addFavourite(int surah, int ayah) async {
    await _db
        .into(_db.favourites)
        .insertOnConflictUpdate(
          FavouritesCompanion.insert(surah: surah, ayah: ayah),
        );
  }

  Future<void> removeFavourite(int surah, int ayah) async {
    await (_db.delete(_db.favourites)
          ..where((f) => f.surah.equals(surah) & f.ayah.equals(ayah)))
        .go();
  }

  // --- التفسير المخزّن (cache) ---

  Future<String?> getCachedTafsir(int surah, int ayah) async {
    final row =
        await (_db.select(_db.tafsirs)
              ..where(
                (t) => t.surah.equals(surah) & t.ayah.equals(ayah),
              ))
            .getSingleOrNull();
    return row?.tafsirText;
  }

  Future<void> cacheTafsir(int surah, int ayah, String text) async {
    await _db
        .into(_db.tafsirs)
        .insertOnConflictUpdate(
          TafsirsCompanion.insert(
            surah: surah,
            ayah: ayah,
            tafsirText: text,
            cachedAt: DateTime.now(),
          ),
        );
  }
}
