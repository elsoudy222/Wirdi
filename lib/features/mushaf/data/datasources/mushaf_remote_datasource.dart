import 'dart:convert';

import 'package:http/http.dart' as http;

import '../../../../core/error/failure.dart';

// مصدر التفسير عن بُعد — Quran.com API v4، التفسير الميسر (id 16).
//
// GET https://api.quran.com/api/v4/quran/tafsir/16?verse_key=2:255
// الرد: {"tafsir": {"text": "..."}} — النص قد يحمل وسوم HTML
// فنزيلها قبل التخزين. هذا المصدر لا يعرف شيئًا عن قاعدة البيانات؛
// الـ Repository هو من يقرر التخزين المؤقت والرجوع للـ cache.
class MushafRemoteDataSource {
  MushafRemoteDataSource({http.Client? client})
    : _client = client ?? http.Client();

  final http.Client _client;

  static const String _baseUrl = 'https://api.quran.com/api/v4/quran/tafsir';

  // تفسير آية واحدة (التفسير الميسر). يرمي Failure عند أي مشكلة
  // (لا شبكة، رد غير متوقع) — والـ Repository يحوّل ذلك إلى
  // رسالة أوفلاين واضحة إن لم يوجد تفسير محفوظ.
  Future<String> getTafsir(int surah, int ayah) async {
    final uri = Uri.parse('$_baseUrl/16?verse_key=$surah:$ayah');
    http.Response response;
    try {
      response = await _client.get(uri).timeout(const Duration(seconds: 10));
    } catch (_) {
      throw const ServerFailure('لا يوجد اتصال بالإنترنت.');
    }
    if (response.statusCode != 200) {
      throw const ServerFailure('تعذر تحميل التفسير.');
    }
    final body = jsonDecode(response.body) as Map<String, dynamic>;
    final tafsir = body['tafsir'] as Map<String, dynamic>?;
    final rawText = tafsir?['text'] as String?;
    if (rawText == null || rawText.trim().isEmpty) {
      throw const ServerFailure('تعذر تحميل التفسير.');
    }
    return _stripHtml(rawText).trim();
  }

  // إزالة وسوم HTML (مثل <p> و <br>) وفك الكيانات الشائعة.
  static String _stripHtml(String html) {
    var text = html.replaceAll(RegExp(r'<br\s*/?>'), '\n');
    text = text.replaceAll(RegExp(r'<[^>]*>'), '');
    return text
        .replaceAll('&nbsp;', ' ')
        .replaceAll('&amp;', '&')
        .replaceAll('&quot;', '"')
        .replaceAll('&#39;', "'")
        .replaceAll('&lt;', '<')
        .replaceAll('&gt;', '>');
  }
}
