import 'package:adhan/adhan.dart';

import '../../../../core/constants/app_constants.dart';
import '../models/prayer_times.dart';

/// On-device prayer-times calculation (adhan package, Egyptian
/// method — the General Authority of Survey angles — Shafi Asr).
/// Works fully offline. Location is Cairo for now; real GPS location
/// comes in a later stage.
class PrayerLocalDataSource {
  DayPrayerTimes getPrayerTimes(DateTime date) {
    final params = CalculationMethod.egyptian.getParameters();
    params.madhab = Madhab.shafi;
    final times = PrayerTimes(
      Coordinates(AppConstants.defaultLatitude, AppConstants.defaultLongitude),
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
      hijriDate: hijriDateString(date),
      source: PrayerTimesSource.local,
    );
  }
}
