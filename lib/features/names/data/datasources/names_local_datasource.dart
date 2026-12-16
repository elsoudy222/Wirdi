import 'dart:convert';

import 'package:flutter/services.dart';

import '../models/allah_name.dart';

/// مصدر أسماء الله الحسنى: ملف JSON مضمّن في التطبيق
/// (assets/data/names99.json) — يعمل أوفلاين بالكامل.
class NamesLocalDataSource {
  List<AllahName>? _cache;

  Future<List<AllahName>> getNames() async {
    final cached = _cache;
    if (cached != null) return cached;
    final raw = await rootBundle.loadString('assets/data/names99.json');
    final decoded = jsonDecode(raw) as Map<String, dynamic>;
    final names = (decoded['names'] as List<dynamic>)
        .map((e) => AllahName.fromJson(e as Map<String, dynamic>))
        .toList();
    _cache = names;
    return names;
  }
}
