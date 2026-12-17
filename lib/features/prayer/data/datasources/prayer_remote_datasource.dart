import 'dart:convert';

import 'package:http/http.dart' as http;

import '../../../../core/constants/app_constants.dart';
import '../../../../core/database/local_db.dart';
import '../../../../core/error/failure.dart';
import '../models/prayer_times.dart';

/// Aladhan API fallback (https://aladhan.com/prayer-times-api).
///
/// Used only when the on-device adhan calculation fails. Method 5
/// is the Egyptian General Authority of Survey — the same method as
/// the local calculation — so the two sources agree. Times are
/// returned as "HH:mm" on the requested date.
class PrayerRemoteDataSource {
  PrayerRemoteDataSource({http.Client? client, this._localDb})
    : _client = client ?? http.Client();

  final http.Client _client;
  final LocalDatabase? _localDb;

  static const String _baseUrl = 'https://api.aladhan.com/v1/timings';

  Future<DayPrayerTimes> getPrayerTimes(
    DateTime date, {
    double latitude = AppConstants.defaultLatitude,
    double longitude = AppConstants.defaultLongitude,
  }) async {
    final day = date.day.toString().padLeft(2, '0');
    final month = date.month.toString().padLeft(2, '0');
    final uri = Uri.parse(
      '$_baseUrl/$day-$month-${date.year}'
      '?latitude=$latitude'
      '&longitude=$longitude'
      '&method=5',
    );
    http.Response response;
    try {
      response = await _client.get(uri).timeout(const Duration(seconds: 10));
    } catch (_) {
      throw const ServerFailure('تعذر الوصول لخدمة مواقيت الصلاة.');
    }
    if (response.statusCode != 200) {
      throw const ServerFailure('تعذر الوصول لخدمة مواقيت الصلاة.');
    }
    final body = jsonDecode(response.body) as Map<String, dynamic>;
    final data = body['data'] as Map<String, dynamic>?;
    final timings = data?['timings'] as Map<String, dynamic>?;
    if (timings == null) {
      throw const ServerFailure('رد غير متوقع من خدمة مواقيت الصلاة.');
    }
    DateTime parse(String key) => _parseTime(date, timings[key] as String?);
    return DayPrayerTimes(
      date: DateTime(date.year, date.month, date.day),
      fajr: parse('Fajr'),
      sunrise: parse('Sunrise'),
      dhuhr: parse('Dhuhr'),
      asr: parse('Asr'),
      maghrib: parse('Maghrib'),
      isha: parse('Isha'),
      hijriDate: hijriDateString(date, adjustDays: _localDb?.hijriAdjust ?? 0),
      source: PrayerTimesSource.remote,
    );
  }

  DateTime _parseTime(DateTime date, String? value) {
    if (value == null || value.isEmpty) {
      throw const ServerFailure('رد غير متوقع من خدمة مواقيت الصلاة.');
    }
    // Aladhan returns "HH:mm"; strip any "(...)" suffix defensively.
    final clean = value.split('(').first.trim();
    final parts = clean.split(':');
    if (parts.length != 2) {
      throw const ServerFailure('رد غير متوقع من خدمة مواقيت الصلاة.');
    }
    final hour = int.tryParse(parts[0]);
    final minute = int.tryParse(parts[1]);
    if (hour == null || minute == null) {
      throw const ServerFailure('رد غير متوقع من خدمة مواقيت الصلاة.');
    }
    return DateTime(date.year, date.month, date.day, hour, minute);
  }
}
