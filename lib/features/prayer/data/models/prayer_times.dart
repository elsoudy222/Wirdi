import 'package:equatable/equatable.dart';
import 'package:hijri/hijri_calendar.dart';

import '../../../../core/constants/app_strings.dart';

/// The five daily prayers (+ sunrise, which is shown but is never a
/// "next prayer").
enum PrayerName { fajr, sunrise, dhuhr, asr, maghrib, isha }

extension PrayerNameArabic on PrayerName {
  String get arabicName {
    return switch (this) {
      PrayerName.fajr => AppStrings.prayerFajr,
      PrayerName.sunrise => AppStrings.prayerSunrise,
      PrayerName.dhuhr => AppStrings.prayerDhuhr,
      PrayerName.asr => AppStrings.prayerAsr,
      PrayerName.maghrib => AppStrings.prayerMaghrib,
      PrayerName.isha => AppStrings.prayerIsha,
    };
  }
}

/// Where today's times came from.
enum PrayerTimesSource { local, remote }

/// One day of prayer times. Pure data + pure next-prayer logic;
/// calculation (adhan) and the Aladhan fallback live in datasources.
class DayPrayerTimes extends Equatable {
  const DayPrayerTimes({
    required this.date,
    required this.fajr,
    required this.sunrise,
    required this.dhuhr,
    required this.asr,
    required this.maghrib,
    required this.isha,
    required this.hijriDate,
    required this.source,
  });

  final DateTime date;
  final DateTime fajr;
  final DateTime sunrise;
  final DateTime dhuhr;
  final DateTime asr;
  final DateTime maghrib;
  final DateTime isha;

  /// Hijri date as an Arabic string, e.g. "١٥ رمضان ١٤٤٧".
  final String hijriDate;
  final PrayerTimesSource source;

  /// The five prayers in order (sunrise excluded — it is not a prayer).
  List<({PrayerName name, DateTime time})> get prayers => [
    (name: PrayerName.fajr, time: fajr),
    (name: PrayerName.dhuhr, time: dhuhr),
    (name: PrayerName.asr, time: asr),
    (name: PrayerName.maghrib, time: maghrib),
    (name: PrayerName.isha, time: isha),
  ];

  /// All six times in order, including sunrise (for the day list).
  List<({PrayerName name, DateTime time})> get allTimes => [
    (name: PrayerName.fajr, time: fajr),
    (name: PrayerName.sunrise, time: sunrise),
    (name: PrayerName.dhuhr, time: dhuhr),
    (name: PrayerName.asr, time: asr),
    (name: PrayerName.maghrib, time: maghrib),
    (name: PrayerName.isha, time: isha),
  ];

  /// The next prayer today at [now], or null when all of today's
  /// prayers have passed (after Isha — use [nextPrayerAcrossDays]
  /// with tomorrow's times to roll over to Fajr).
  ({PrayerName name, DateTime time})? nextPrayer(DateTime now) {
    for (final prayer in prayers) {
      if (prayer.time.isAfter(now)) return prayer;
    }
    return null;
  }

  /// The next prayer at [now], rolling over to tomorrow's Fajr when
  /// today is over. Pure and unit-tested.
  static ({PrayerName name, DateTime time}) nextPrayerAcrossDays(
    DayPrayerTimes today,
    DayPrayerTimes tomorrow,
    DateTime now,
  ) {
    return today.nextPrayer(now) ??
        (name: PrayerName.fajr, time: tomorrow.fajr);
  }

  /// Formats a countdown as "H:MM" (e.g. "1:24"), or "N دقيقة"
  /// when under an hour. Pure and unit-tested.
  static String formatRemaining(Duration remaining) {
    if (remaining.isNegative) return '0:00';
    final totalMinutes = remaining.inMinutes;
    final hours = totalMinutes ~/ 60;
    final minutes = totalMinutes % 60;
    if (hours == 0) return '$minutes ${AppStrings.minutesRemainingSuffix}';
    return '$hours:${minutes.toString().padLeft(2, '0')}';
  }

  @override
  List<Object?> get props => [
    date,
    fajr,
    sunrise,
    dhuhr,
    asr,
    maghrib,
    isha,
    hijriDate,
    source,
  ];
}

/// Hijri date string for a Gregorian date, in Arabic
/// (e.g. "١٥ رمضان ١٤٤٧"). Pure offline calculation via the hijri
/// package; used by both the local and the remote datasource so the
/// Hijri date never depends on the network.
/// [adjustDays] هو تعديل المستخدم من الإعدادات (−2..+2، M3).
String hijriDateString(DateTime date, {int adjustDays = 0}) {
  HijriCalendar.setLocal('ar');
  final hijri = HijriCalendar.fromDate(date.add(Duration(days: adjustDays)));
  return hijri.toFormat('dd MMMM yyyy');
}
