import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../data/repositories/tasbih_repository.dart';

/// حالة المسبحة: الذكر الحالي وهدفه وعدّاد الجلسة والمجموع الكلي.
class TasbihState extends Equatable {
  const TasbihState({
    required this.phrase,
    required this.target,
    required this.sessionCount,
    required this.lifetimeTotals,
    this.targetJustReached = false,
  });

  final String phrase;

  /// الهدف: 33 / 100 / 1000 / 0 (بلا حد).
  final int target;

  /// عدّاد هذه الجلسة للذكر الحالي.
  final int sessionCount;

  /// المجاميع الكلية لكل ذكر.
  final Map<String, int> lifetimeTotals;

  /// لحظة بلوغ الهدف (لإظهار رسالة وتسجيل بند اليوم).
  final bool targetJustReached;

  int get lifetimeForPhrase => lifetimeTotals[phrase] ?? 0;
  bool get hasTarget => target > 0;
  double get progress =>
      hasTarget ? (sessionCount / target).clamp(0.0, 1.0) : 0;

  TasbihState copyWith({
    String? phrase,
    int? target,
    int? sessionCount,
    Map<String, int>? lifetimeTotals,
    bool? targetJustReached,
  }) {
    return TasbihState(
      phrase: phrase ?? this.phrase,
      target: target ?? this.target,
      sessionCount: sessionCount ?? this.sessionCount,
      lifetimeTotals: lifetimeTotals ?? this.lifetimeTotals,
      targetJustReached: targetJustReached ?? this.targetJustReached,
    );
  }

  @override
  List<Object?> get props => [
    phrase,
    target,
    sessionCount,
    lifetimeTotals,
    targetJustReached,
  ];
}

/// Cubit المسبحة: العدّ بالضغط، تبديل الذكر والهدف، وحفظ
/// المجاميع الكلية محليًا.
class TasbihCubit extends Cubit<TasbihState> {
  TasbihCubit(this._repository)
    : super(
        TasbihState(
          phrase: _repository.lastPhrase,
          target: _repository.lastTarget,
          sessionCount: 0,
          lifetimeTotals: _repository.lifetimeTotals,
        ),
      );

  final TasbihRepository _repository;

  /// ضغطة عدّ واحدة: تزيد الجلسة والمجموع الكلي وتحفظه،
  /// وتعلّم لحظة بلوغ الهدف.
  Future<void> tap() async {
    final session = state.sessionCount + 1;
    final totals = Map<String, int>.of(state.lifetimeTotals);
    totals[state.phrase] = (totals[state.phrase] ?? 0) + 1;
    final reached = state.hasTarget && session == state.target;
    emit(
      state.copyWith(
        sessionCount: session,
        lifetimeTotals: totals,
        targetJustReached: reached,
      ),
    );
    await _repository.saveTotals(totals);
  }

  Future<void> setPhrase(String phrase) async {
    await _repository.saveChoice(phrase: phrase);
    emit(
      state.copyWith(phrase: phrase, sessionCount: 0, targetJustReached: false),
    );
  }

  Future<void> setTarget(int target) async {
    await _repository.saveChoice(target: target);
    emit(state.copyWith(target: target, targetJustReached: false));
  }

  /// تصفير عدّاد الجلسة فقط (المجموع الكلي يبقى).
  void resetSession() {
    emit(state.copyWith(sessionCount: 0, targetJustReached: false));
  }
}
