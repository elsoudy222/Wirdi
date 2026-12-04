import 'package:equatable/equatable.dart';

import '../../data/models/prayer_times.dart';

/// Prayer states. The UI reacts to these only; it never calculates
/// times itself.
abstract class PrayerState extends Equatable {
  const PrayerState();

  @override
  List<Object?> get props => [];
}

class PrayerInitial extends PrayerState {
  const PrayerInitial();
}

class PrayerLoading extends PrayerState {
  const PrayerLoading();
}

class PrayerLoaded extends PrayerState {
  const PrayerLoaded({
    required this.today,
    required this.nextPrayer,
    required this.nextPrayerTime,
    required this.remaining,
  });

  final DayPrayerTimes today;
  final PrayerName nextPrayer;
  final DateTime nextPrayerTime;

  /// Time left until [nextPrayerTime]; refreshed every 30 seconds.
  final Duration remaining;

  @override
  List<Object?> get props => [today, nextPrayer, nextPrayerTime, remaining];
}

class PrayerError extends PrayerState {
  const PrayerError(this.message);

  final String message;

  @override
  List<Object?> get props => [message];
}
