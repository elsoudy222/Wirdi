import '../../../../core/database/local_db.dart';
import '../../../names/data/repositories/names_repository.dart';
import '../datasources/adhkar_local_datasource.dart';
import '../models/adhkar_category.dart';

/// نتيجة بحث في الأذكار: الذكر وبابه وموضعه فيه.
typedef AdhkarSearchHit = ({AdhkarCategory category, int index, Dhikr dhikr});

/// مستودع الأذكار: الأبواب، البحث، والمفضلة المحفوظة محليًا.
abstract class AdhkarRepository {
  Future<List<AdhkarCategory>> getCategories();
  Future<AdhkarCategory?> getCategory(String id);
  Future<List<AdhkarSearchHit>> search(String query);

  /// مفاتيح المفضلة بصيغة "categoryId:index".
  Set<String> get favorites;
  Future<void> toggleFavorite(String key);
  bool isFavorite(String key);

  double get fontScale;
  Future<void> saveFontScale(double scale);
}

class AdhkarRepositoryImpl implements AdhkarRepository {
  AdhkarRepositoryImpl(this._local, this._localDb);

  final AdhkarLocalDataSource _local;
  final LocalDatabase _localDb;

  @override
  Future<List<AdhkarCategory>> getCategories() => _local.getCategories();

  @override
  Future<AdhkarCategory?> getCategory(String id) async {
    final categories = await _local.getCategories();
    for (final category in categories) {
      if (category.id == id) return category;
    }
    return null;
  }

  @override
  Future<List<AdhkarSearchHit>> search(String query) async {
    final categories = await _local.getCategories();
    return searchIn(categories, query);
  }

  /// بحث نقي قابل للاختبار في عناوين الأبواب ونصوص الأذكار،
  /// مع تجاهل التشكيل.
  static List<AdhkarSearchHit> searchIn(
    List<AdhkarCategory> categories,
    String query,
  ) {
    final needle = NamesRepositoryImpl.normalizeArabic(query.trim());
    if (needle.isEmpty) return const [];
    final hits = <AdhkarSearchHit>[];
    for (final category in categories) {
      final titleMatches = NamesRepositoryImpl.normalizeArabic(category.title)
          .contains(needle);
      for (var i = 0; i < category.items.length; i++) {
        final dhikr = category.items[i];
        if (titleMatches ||
            NamesRepositoryImpl.normalizeArabic(dhikr.text).contains(needle)) {
          hits.add((category: category, index: i, dhikr: dhikr));
        }
      }
    }
    return hits;
  }

  @override
  Set<String> get favorites => _localDb.adhkarFavorites.toSet();

  @override
  bool isFavorite(String key) => favorites.contains(key);

  @override
  Future<void> toggleFavorite(String key) async {
    final current = favorites;
    if (current.contains(key)) {
      current.remove(key);
    } else {
      current.add(key);
    }
    await _localDb.saveAdhkarFavorites(current.toList());
  }

  @override
  double get fontScale => _localDb.adhkarFontScale;

  @override
  Future<void> saveFontScale(double scale) {
    return _localDb.saveAdhkarFontScale(scale);
  }
}
