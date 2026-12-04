import '../models/prayer_times.dart';
import '../datasources/prayer_local_datasource.dart';
import '../datasources/prayer_remote_datasource.dart';

/// Prayer repository. The Cubit calls this directly — no UseCase layer.
///
/// Rule: the on-device adhan calculation is the primary source
/// (offline-first). The Aladhan API is only a fallback when the
/// local calculation throws.
abstract class PrayerRepository {
  Future<DayPrayerTimes> getPrayerTimes(DateTime date);

  /// The next prayer at [now], rolling over to tomorrow's Fajr
  /// after Isha.
  Future<({PrayerName name, DateTime time})> getNextPrayer(DateTime now);
}

class PrayerRepositoryImpl implements PrayerRepository {
  PrayerRepositoryImpl(this._local, this._remote);

  final PrayerLocalDataSource _local;
  final PrayerRemoteDataSource _remote;

  @override
  Future<DayPrayerTimes> getPrayerTimes(DateTime date) async {
    try {
      return _local.getPrayerTimes(date);
    } catch (_) {
      // Local calculation failed — try the Aladhan API instead.
      return _remote.getPrayerTimes(date);
    }
  }

  @override
  Future<({PrayerName name, DateTime time})> getNextPrayer(DateTime now) async {
    final today = await getPrayerTimes(now);
    final next = today.nextPrayer(now);
    if (next != null) return next;
    final tomorrow = await getPrayerTimes(now.add(const Duration(days: 1)));
    return (name: PrayerName.fajr, time: tomorrow.fajr);
  }
}
