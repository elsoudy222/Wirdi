import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/constants/app_strings.dart';
import '../../data/models/daily_checklist.dart';
import '../../data/repositories/daily_repository.dart';

/// حالة اليوم: بنود القائمة المنجزة، سلسلة الالتزام،
/// والمحتوى اليومي (آية/حديث/اسم/دعاء/رسالة).
class DailyState extends Equatable {
  const DailyState({
    this.done = const {},
    this.streak = 0,
    this.content,
    this.error,
  });

  final Set<DailyChecklistItem> done;
  final int streak;
  final DailyContentBundle? content;
  final String? error;

  int get doneCount => done.length;
  int get total => DailyChecklistItem.values.length;
  bool get isComplete => doneCount >= total;

  DailyState copyWith({
    Set<DailyChecklistItem>? done,
    int? streak,
    DailyContentBundle? content,
    String? error,
  }) {
    return DailyState(
      done: done ?? this.done,
      streak: streak ?? this.streak,
      content: content ?? this.content,
      error: error ?? this.error,
    );
  }

  @override
  List<Object?> get props => [done, streak, content, error];
}

/// Cubit اليوم: يحمل قائمة «وردك اليوم» والمحتوى اليومي،
/// ويستقبل تعليم البنود من الميزات الأخرى (أذكار الصباح/المساء،
/// قراءة صفحة، مسبحة ١٠٠) ومن إتمام الورد للسلسلة.
class DailyCubit extends Cubit<DailyState> {
  DailyCubit(this._repository, {DateTime Function()? now})
    : _now = now ?? DateTime.now,
      super(const DailyState());

  final DailyRepository _repository;
  final DateTime Function() _now;

  Future<void> load() async {
    final today = _now();
    try {
      final content = await _repository.contentFor(today);
      emit(
        DailyState(
          done: _repository.checklistFor(today),
          streak: _repository.streakFor(today),
          content: content,
        ),
      );
    } catch (_) {
      emit(
        DailyState(
          done: _repository.checklistFor(today),
          streak: _repository.streakFor(today),
          error: AppStrings.dailyLoadError,
        ),
      );
    }
  }

  /// تعليم بند (أو إلغاؤه) من واجهة القائمة.
  Future<void> toggleChecklistItem(DailyChecklistItem item) async {
    final done = !state.done.contains(item);
    await _setItem(item, done);
  }

  /// تعليم بند من ميزة أخرى عند إتمامها فعليًا.
  Future<void> markChecklistItem(DailyChecklistItem item) async {
    if (state.done.contains(item)) return;
    await _setItem(item, true);
  }

  Future<void> _setItem(DailyChecklistItem item, bool done) async {
    final today = _now();
    await _repository.setChecklistItem(today, item, done);
    emit(
      state.copyWith(
        done: _repository.checklistFor(today),
        streak: _repository.streakFor(today),
      ),
    );
  }

  /// تسجيل إتمام الورد اليومي في سلسلة الالتزام.
  Future<void> recordWirdCompleted() async {
    final today = _now();
    await _repository.recordStreakDay(today);
    emit(state.copyWith(streak: _repository.streakFor(today)));
  }
}
