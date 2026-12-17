import 'dart:convert';

import '../../../../core/database/local_db.dart';

/// أذكار المسبحة الجاهزة (M3).
const List<String> tasbihPhrases = [
  'سبحان الله',
  'الحمد لله',
  'الله أكبر',
  'لا إله إلا الله',
  'أستغفر الله',
  'اللهم صلِّ على محمد',
  'سبحان الله وبحمده',
  'لا حول ولا قوة إلا بالله',
];

/// أهداف المسبحة: 33 / 100 / 1000 / بلا حد (0 = بلا حد).
const List<int> tasbihTargets = [33, 100, 1000, 0];

/// مستودع المسبحة: المجاميع الكلية لكل ذكر وآخر اختيار،
/// محفوظة محليًا وتعمل أوفلاين.
abstract class TasbihRepository {
  /// المجموع الكلي لكل ذكر عبر كل الجلسات.
  Map<String, int> get lifetimeTotals;
  String get lastPhrase;
  int get lastTarget;
  Future<void> saveTotals(Map<String, int> totals);
  Future<void> saveChoice({String? phrase, int? target});
}

class TasbihRepositoryImpl implements TasbihRepository {
  TasbihRepositoryImpl(this._localDb);

  final LocalDatabase _localDb;

  @override
  Map<String, int> get lifetimeTotals {
    final raw = _localDb.tasbihTotalsJson;
    if (raw == null || raw.isEmpty) return {};
    try {
      final decoded = jsonDecode(raw) as Map<String, dynamic>;
      return decoded.map((key, value) => MapEntry(key, value as int));
    } catch (_) {
      return {};
    }
  }

  @override
  String get lastPhrase => _localDb.tasbihPhrase ?? tasbihPhrases.first;

  @override
  int get lastTarget => _localDb.tasbihTarget ?? 100;

  @override
  Future<void> saveTotals(Map<String, int> totals) {
    return _localDb.saveTasbihTotalsJson(jsonEncode(totals));
  }

  @override
  Future<void> saveChoice({String? phrase, int? target}) {
    return _localDb.saveTasbihChoice(phrase: phrase, target: target);
  }
}
