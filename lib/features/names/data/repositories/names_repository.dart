import '../datasources/names_local_datasource.dart';
import '../models/allah_name.dart';

/// مستودع أسماء الله الحسنى: القائمة الكاملة والبحث فيها.
/// البحث يتجاهل التشكيل حتى يجد المستخدم الاسم بكتابة عادية.
abstract class NamesRepository {
  Future<List<AllahName>> getNames();
  Future<List<AllahName>> search(String query);
}

class NamesRepositoryImpl implements NamesRepository {
  NamesRepositoryImpl(this._local);

  final NamesLocalDataSource _local;

  @override
  Future<List<AllahName>> getNames() => _local.getNames();

  @override
  Future<List<AllahName>> search(String query) async {
    final names = await _local.getNames();
    return filterNames(names, query);
  }

  /// تصفية نقية قابلة للاختبار: تطابق في الاسم أو المعنى،
  /// مع تجاهل التشكيل وعلامات التطويل.
  static List<AllahName> filterNames(List<AllahName> names, String query) {
    final needle = normalizeArabic(query.trim());
    if (needle.isEmpty) return names;
    return names.where((name) {
      return normalizeArabic(name.name).contains(needle) ||
          normalizeArabic(name.meaning).contains(needle);
    }).toList();
  }

  /// إزالة التشكيل (الحركات) لتسهيل البحث العربي.
  static String normalizeArabic(String text) {
    return text.replaceAll(RegExp(r'[\u064B-\u065F\u0670\u0640]'), '');
  }
}
