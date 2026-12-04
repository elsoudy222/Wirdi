import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/constants/app_constants.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/error/failure.dart';
import '../../../../core/location/location_service.dart';
import '../../../../core/notifications/prayer_notifications.dart';
import '../../data/models/prayer_times.dart';
import '../../data/repositories/prayer_repository.dart';
import 'prayer_state.dart';

/// Prayer Cubit. Loads today's (and tomorrow's, for the after-Isha
/// rollover) times from the repository and refreshes the countdown
/// every 30 seconds so "متبقي عليها" stays live.
///
/// M2: the real GPS location is resolved first (Cairo fallback when
/// unavailable), and after the times load, today's prayer
/// notifications are scheduled — both steps are failure-proof and
/// never block the times themselves.
class PrayerCubit extends Cubit<PrayerState> {
  PrayerCubit(
    this._repository, {
    LocationService? locationService,
    PrayerNotifications? notifications,
  }) : _locationService = locationService ?? LocationService(),
       _notifications = notifications ?? PrayerNotifications(),
       super(const PrayerInitial());

  final PrayerRepository _repository;
  final LocationService _locationService;
  final PrayerNotifications _notifications;

  DayPrayerTimes? _today;
  DayPrayerTimes? _tomorrow;
  Timer? _timer;

  // آخر إحداثيات فعّالة استُخدمت في الحساب (لإعادة الحساب بها).
  double _latitude = AppConstants.defaultLatitude;
  double _longitude = AppConstants.defaultLongitude;

  Future<void> load() async {
    emit(const PrayerLoading());
    try {
      // 1) الموقع الحقيقي أولًا — يرجع القاهرة عند أي مشكلة.
      final location = await _locationService.getCurrentLocation();
      _latitude = location.latitude;
      _longitude = location.longitude;

      final now = DateTime.now();
      _today = await _repository.getPrayerTimes(
        now,
        latitude: _latitude,
        longitude: _longitude,
      );
      _tomorrow = await _repository.getPrayerTimes(
        now.add(const Duration(days: 1)),
        latitude: _latitude,
        longitude: _longitude,
      );
      _emitLoaded(now);
      _startTimer();
      // 2) جدولة إشعارات اليوم — فشلها لا يمنع عرض المواقيت.
      final today = _today;
      if (today != null) {
        unawaited(
          _notifications.scheduleForDay(
            today.prayers
                .map((p) => (label: p.name.arabicName, time: p.time))
                .toList(),
            fajr: today.fajr,
          ),
        );
      }
    } on Failure catch (failure) {
      emit(PrayerError(failure.message));
    } catch (_) {
      emit(const PrayerError(AppStrings.prayerLoadError));
    }
  }

  void _emitLoaded(DateTime now) {
    final today = _today;
    final tomorrow = _tomorrow;
    if (today == null || tomorrow == null) return;
    final next = DayPrayerTimes.nextPrayerAcrossDays(today, tomorrow, now);
    emit(
      PrayerLoaded(
        today: today,
        nextPrayer: next.name,
        nextPrayerTime: next.time,
        remaining: next.time.difference(now),
      ),
    );
  }

  void _startTimer() {
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 30), (_) {
      final today = _today;
      if (today == null) return;
      final now = DateTime.now();
      // A new day started — reload everything.
      if (now.day != today.date.day ||
          now.month != today.date.month ||
          now.year != today.date.year) {
        unawaited(load());
        return;
      }
      _emitLoaded(now);
    });
  }

  @override
  Future<void> close() {
    _timer?.cancel();
    return super.close();
  }
}
