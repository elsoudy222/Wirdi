import 'package:equatable/equatable.dart';

import '../../data/models/wird_progress.dart';

// حالات الورد. الشاشة تتفاعل معها فقط.
abstract class WirdState extends Equatable {
  const WirdState();

  @override
  List<Object?> get props => [];
}

class WirdInitial extends WirdState {
  const WirdInitial();
}

class WirdLoading extends WirdState {
  const WirdLoading();
}

class WirdLoaded extends WirdState {
  const WirdLoaded(this.today);

  final TodayWird today;

  // هل يجوز تفعيل زر «أتممت القراءة»؟ الوصول لنهاية الورد
  // (ولم يُتم بعد). الضغط نفسه هو الشرط الثاني للإتمام.
  bool get canComplete => today.canComplete;

  @override
  List<Object?> get props => [today];
}

class WirdError extends WirdState {
  const WirdError(this.message);

  final String message;

  @override
  List<Object?> get props => [message];
}
