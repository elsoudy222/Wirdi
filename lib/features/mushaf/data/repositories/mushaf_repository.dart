import '../../../../core/constants/app_strings.dart';
import '../../../../core/error/failure.dart';
import '../models/ayah.dart';
import '../models/mushaf_page.dart';
import '../models/surah_info.dart';
import '../datasources/mushaf_local_datasource.dart';
import '../datasources/mushaf_remote_datasource.dart';

// محتوى صفحة مصحف كاملة: معلومات الصفحة + آياتها + أسماء السور
// التي تظهر فيها (لرأس الصفحة).
class MushafPageContent {
  const MushafPageContent({
    required this.info,
    required this.ayahs,
    required this.surahNames,
  });

  final MushafPage info;
  final List<Ayah> ayahs;
  // رقم السورة ← اسمها.
  final Map<int, String> surahNames;

  // آخر آية في الصفحة — «أبعد موضع» يصل إليه القارئ بفتحها.
  Ayah get lastAyah => ayahs.last;
}

// واجهة مستودع المصحف — الـ Cubit يكلم هذه الواجهة مباشرة،
// فتبقى قابلة للاستبدال بـ fake في الاختبارات.
abstract class MushafRepository {
  Future<MushafPageContent> getPage(int page);
  Future<List<SurahInfo>> getSurahs();
  Future<Map<int, String>> getSurahNames();
  Future<String> getTafsir(int surah, int ayah);
  Future<List<int>> getBookmarkPages();
  Future<List<MushafPage>> getBookmarkedPages();
  Future<bool> isBookmarked(int page);
  Future<void> toggleBookmark(int page);
  Future<void> removeBookmark(int page);
  Future<List<Ayah>> getFavourites();
  Future<bool> isFavourite(int surah, int ayah);
  Future<void> toggleFavourite(int surah, int ayah);
}

class MushafRepositoryImpl implements MushafRepository {
  MushafRepositoryImpl(this._local, this._remote);

  final MushafLocalDataSource _local;
  final MushafRemoteDataSource _remote;

  @override
  Future<MushafPageContent> getPage(int page) async {
    final info = await _local.getPageInfo(page);
    if (info == null) {
      throw const NotFoundFailure(AppStrings.mushafLoadError);
    }
    final ayahs = await _local.getPageAyahs(page);
    if (ayahs.isEmpty) {
      throw const NotFoundFailure(AppStrings.mushafLoadError);
    }
    final names = await _local.getSurahNames();
    return MushafPageContent(info: info, ayahs: ayahs, surahNames: names);
  }

  @override
  Future<List<SurahInfo>> getSurahs() => _local.getSurahs();

  @override
  Future<Map<int, String>> getSurahNames() => _local.getSurahNames();

  // التفسير: المحفوظ أولًا (يعمل أوفلاين)، ثم الشبكة مع التخزين،
  // ثم رسالة أوفلاين واضحة — ولا نرمي استثناءً يوقف الشاشة أبدًا
  // دون رسالة يفهمها المستخدم.
  @override
  Future<String> getTafsir(int surah, int ayah) async {
    final cached = await _local.getCachedTafsir(surah, ayah);
    if (cached != null && cached.isNotEmpty) return cached;
    try {
      final text = await _remote.getTafsir(surah, ayah);
      await _local.cacheTafsir(surah, ayah, text);
      return text;
    } on Failure {
      throw const ServerFailure(AppStrings.tafsirOffline);
    }
  }

  @override
  Future<List<int>> getBookmarkPages() => _local.getBookmarkPages();

  // معلومات الصفحات المحفوظة (للعرض في صفحة الإشارات).
  @override
  Future<List<MushafPage>> getBookmarkedPages() async {
    final pages = await _local.getBookmarkPages();
    final infos = <MushafPage>[];
    for (final page in pages) {
      final info = await _local.getPageInfo(page);
      if (info != null) infos.add(info);
    }
    return infos;
  }

  @override
  Future<bool> isBookmarked(int page) => _local.isBookmarked(page);

  @override
  Future<void> removeBookmark(int page) => _local.removeBookmark(page);

  @override
  Future<void> toggleBookmark(int page) async {
    if (await _local.isBookmarked(page)) {
      await _local.removeBookmark(page);
    } else {
      await _local.addBookmark(page);
    }
  }

  @override
  Future<List<Ayah>> getFavourites() => _local.getFavourites();

  @override
  Future<bool> isFavourite(int surah, int ayah) =>
      _local.isFavourite(surah, ayah);

  @override
  Future<void> toggleFavourite(int surah, int ayah) async {
    if (await _local.isFavourite(surah, ayah)) {
      await _local.removeFavourite(surah, ayah);
    } else {
      await _local.addFavourite(surah, ayah);
    }
  }
}
