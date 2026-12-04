import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/constants/app_strings.dart';
import '../../../../core/error/failure.dart';
import '../../data/models/prayer_times.dart';
import '../../data/repositories/prayer_repository.dart';
import 'prayer_state.dart';

/// Prayer Cubit. Loads today's (and tomorrow's, for the after-Isha
/// rollover) times from the repository and refreshes the countdown
/// every 30 seconds so "متبقي عليها" stays live.
class PrayerCubit extends Cubit<PrayerState> {
  PrayerCubit(this._repository) : super(const PrayerInitial());

  final PrayerRepository _repository;

  DayPrayerTimes? _today;
  DayPrayerTimes? _tomorrow;
  Timer? _timer;

  Future<void> load() async {
    emit(const PrayerLoading());
    try {
      final now = DateTime.now();
      _today = await _repository.getPrayerTimes(now);
      _tomorrow = await _repository.getPrayerTimes(
        now.add(const Duration(days: 1)),
      );
      _emitLoaded(now);
      _startTimer();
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
