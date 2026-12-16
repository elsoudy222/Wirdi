// M1 tests: next-prayer calculation (pure model logic) and the
// on-device adhan calculation for Cairo (Egyptian method).
import 'package:flutter_test/flutter_test.dart';
import 'package:wirdi/features/prayer/data/datasources/prayer_local_datasource.dart';
import 'package:wirdi/features/prayer/data/datasources/prayer_remote_datasource.dart';
import 'package:wirdi/features/prayer/data/models/prayer_times.dart';
import 'package:wirdi/features/prayer/data/repositories/prayer_repository.dart';

DayPrayerTimes _day(DateTime date) {
  return DayPrayerTimes(
    date: date,
    fajr: DateTime(date.year, date.month, date.day, 5, 12),
    sunrise: DateTime(date.year, date.month, date.day, 6, 40),
    dhuhr: DateTime(date.year, date.month, date.day, 11, 58),
    asr: DateTime(date.year, date.month, date.day, 15, 2),
    maghrib: DateTime(date.year, date.month, date.day, 17, 28),
    isha: DateTime(date.year, date.month, date.day, 18, 48),
    hijriDate: '١٥ رمضان ١٤٤٧',
    source: PrayerTimesSource.local,
  );
}

void main() {
  group('DayPrayerTimes.nextPrayer', () {
    final today = _day(DateTime(2026, 12, 4));
    final tomorrow = _day(DateTime(2026, 12, 5));

    test('before Fajr the next prayer is Fajr', () {
      final next = today.nextPrayer(DateTime(2026, 12, 4, 4, 0));
      expect(next?.name, PrayerName.fajr);
    });

    test('between Dhuhr and Asr the next prayer is Asr', () {
      final next = today.nextPrayer(DateTime(2026, 12, 4, 12, 30));
      expect(next?.name, PrayerName.asr);
    });

    test('after Maghrib the next prayer is Isha', () {
      final next = today.nextPrayer(DateTime(2026, 12, 4, 18, 0));
      expect(next?.name, PrayerName.isha);
    });

    test('after Isha there is no next prayer today', () {
      expect(today.nextPrayer(DateTime(2026, 12, 4, 19, 0)), isNull);
    });

    test('after Isha the rollover gives tomorrow Fajr', () {
      final next = DayPrayerTimes.nextPrayerAcrossDays(
        today,
        tomorrow,
        DateTime(2026, 12, 4, 19, 0),
      );
      expect(next.name, PrayerName.fajr);
      expect(next.time, DateTime(2026, 12, 5, 5, 12));
    });

    test('sunrise is never the next prayer', () {
      // 06:00 is after Fajr (05:12) and before sunrise (06:40):
      // the next prayer is Dhuhr, not sunrise.
      final next = today.nextPrayer(DateTime(2026, 12, 4, 6, 0));
      expect(next?.name, PrayerName.dhuhr);
    });
  });

  group('DayPrayerTimes.formatRemaining', () {
    test('formats hours and minutes as H:MM', () {
      expect(
        DayPrayerTimes.formatRemaining(const Duration(hours: 1, minutes: 24)),
        '1:24',
      );
      expect(
        DayPrayerTimes.formatRemaining(const Duration(hours: 2, minutes: 5)),
        '2:05',
      );
    });

    test('under an hour it reads as minutes', () {
      expect(
        DayPrayerTimes.formatRemaining(const Duration(minutes: 32)),
        '32 دقيقة',
      );
    });

    test('negative durations clamp to zero', () {
      expect(
        DayPrayerTimes.formatRemaining(const Duration(minutes: -5)),
        '0:00',
      );
    });
  });

  group('adhan local calculation (Cairo, Egyptian method)', () {
    test('times are ordered and the Hijri date is Arabic', () {
      final times = PrayerLocalDataSource().getPrayerTimes(
        DateTime(2026, 12, 4),
      );
      expect(times.fajr.isBefore(times.sunrise), isTrue);
      expect(times.sunrise.isBefore(times.dhuhr), isTrue);
      expect(times.dhuhr.isBefore(times.asr), isTrue);
      expect(times.asr.isBefore(times.maghrib), isTrue);
      expect(times.maghrib.isBefore(times.isha), isTrue);
      expect(times.source, PrayerTimesSource.local);
      expect(times.hijriDate, isNotEmpty);
      // Arabic-Indic digits, no Latin digits in the Hijri string.
      expect(RegExp(r'[0-9]').hasMatch(times.hijriDate), isFalse);
    });
  });

  group('PrayerRepository', () {
    late PrayerRepository repository;
    late PrayerLocalDataSource local;

    setUp(() {
      local = PrayerLocalDataSource();
      repository = PrayerRepositoryImpl(local, PrayerRemoteDataSource());
    });

    test('getNextPrayer an hour before Dhuhr is Dhuhr', () async {
      final times = local.getPrayerTimes(DateTime(2026, 12, 4));
      final now = times.dhuhr.subtract(const Duration(hours: 1));
      final next = await repository.getNextPrayer(now);
      expect(next.name, PrayerName.dhuhr);
      expect(next.time, times.dhuhr);
    });

    test(
      'getNextPrayer an hour after Isha rolls over to tomorrow Fajr',
      () async {
        final times = local.getPrayerTimes(DateTime(2026, 12, 4));
        final tomorrow = local.getPrayerTimes(DateTime(2026, 12, 5));
        final now = times.isha.add(const Duration(hours: 1));
        final next = await repository.getNextPrayer(now);
        expect(next.name, PrayerName.fajr);
        expect(next.time, tomorrow.fajr);
      },
    );
  });
}
