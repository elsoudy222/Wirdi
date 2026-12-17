import 'dart:convert';

import 'package:flutter/services.dart';

import '../models/daily_content.dart';

/// مصدر المحتوى اليومي: ملف مضمّن (assets/data/daily_content.json)
/// فيه آيات ورسائل وأحاديث وأدعية مختارة — يعمل أوفلاين.
class DailyLocalDataSource {
  List<DailyVerse>? _verses;
  List<DailyVerse>? _messages;
  List<DailyText>? _hadith;
  List<DailyText>? _duas;

  Future<void> _loadIfNeeded() async {
    if (_verses != null) return;
    final raw = await rootBundle.loadString('assets/data/daily_content.json');
    final decoded = jsonDecode(raw) as Map<String, dynamic>;
    _verses = (decoded['verses'] as List<dynamic>)
        .map((e) => DailyVerse.fromJson(e as Map<String, dynamic>))
        .toList();
    _messages = (decoded['messages'] as List<dynamic>)
        .map((e) => DailyVerse.fromJson(e as Map<String, dynamic>))
        .toList();
    _hadith = (decoded['hadith'] as List<dynamic>)
        .map((e) => DailyText.fromJson(e as Map<String, dynamic>))
        .toList();
    _duas = (decoded['duas'] as List<dynamic>)
        .map((e) => DailyText.fromJson(e as Map<String, dynamic>))
        .toList();
  }

  Future<List<DailyVerse>> verses() async {
    await _loadIfNeeded();
    return _verses!;
  }

  Future<List<DailyVerse>> messages() async {
    await _loadIfNeeded();
    return _messages!;
  }

  Future<List<DailyText>> hadith() async {
    await _loadIfNeeded();
    return _hadith!;
  }

  Future<List<DailyText>> duas() async {
    await _loadIfNeeded();
    return _duas!;
  }
}
