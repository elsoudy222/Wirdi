import 'package:adhan/adhan.dart';

import '../../../../core/constants/app_constants.dart';
import '../../../../core/database/local_db.dart';
import '../models/prayer_times.dart';

/// On-device prayer-times calculation (adhan package, Egyptian
/// method — the General Authority of Survey angles — Shafi Asr).
/// Works fully offline. Location defaults to Cairo; M2 passes the
/// real GPS location when available (see [LocationService]).
/// M3: تعديل التاريخ الهجري من الإعدادات يُقرأ من [LocalDatabase].
class PrayerLocalDataSource {
  PrayerLocalDataSource([this._localDb]);

  final LocalDatabase? _localDb;
  DayPrayerTimes getPrayerTimes(
    DateTime date, {
    double latitude = AppConstants.defaultLatitude,
    double longitude = AppConstants.defaultLongitude,
  }) {
    final params = CalculationMethod.egyptian.getParameters();
    params.madhab = Madhab.shafi;
    final times = PrayerTimes(
      Coordinates(latitude, longitude),
      DateComponents.from(date),
      params,
    );
    return DayPrayerTimes(
      date: DateTime(date.year, date.month, date.day),
      fajr: times.fajr,
      sunrise: times.sunrise,
      dhuhr: times.dhuhr,
      asr: times.asr,
      maghrib: times.maghrib,
      isha: times.isha,
      hijriDate: hijriDateString(date, adjustDays: _localDb?.hijriAdjust ?? 0),
      source: PrayerTimesSource.local,
    );
  }
}
