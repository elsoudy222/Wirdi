import 'dart:convert';

import 'package:flutter/services.dart';

import '../models/adhkar_category.dart';

/// مصدر الأذكار: ملف حصن المسلم المضمّن في التطبيق
/// (assets/data/adhkar.json: أبواب مختارة + كل أبواب الحصن
/// الـ132 بمجموع 267 ذكرًا) — يعمل أوفلاين بالكامل.
class AdhkarLocalDataSource {
  List<AdhkarCategory>? _cache;

  Future<List<AdhkarCategory>> getCategories() async {
    final cached = _cache;
    if (cached != null) return cached;
    final raw = await rootBundle.loadString('assets/data/adhkar.json');
    final decoded = jsonDecode(raw) as Map<String, dynamic>;
    final categories = (decoded['categories'] as List<dynamic>)
        .map((e) => AdhkarCategory.fromJson(e as Map<String, dynamic>))
        .toList();
    _cache = categories;
    return categories;
  }
}
