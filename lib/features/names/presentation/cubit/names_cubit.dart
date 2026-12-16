import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/constants/app_strings.dart';
import '../../data/models/allah_name.dart';
import '../../data/repositories/names_repository.dart';

/// حالات شاشة أسماء الله الحسنى.
abstract class NamesState extends Equatable {
  const NamesState();

  @override
  List<Object?> get props => [];
}

class NamesLoading extends NamesState {
  const NamesLoading();
}

class NamesLoaded extends NamesState {
  const NamesLoaded({required this.names, this.query = ''});

  /// الأسماء المعروضة (بعد البحث إن وُجد).
  final List<AllahName> names;
  final String query;

  @override
  List<Object?> get props => [names, query];
}

class NamesError extends NamesState {
  const NamesError(this.message);

  final String message;

  @override
  List<Object?> get props => [message];
}

/// Cubit أسماء الله الحسنى: تحميل القائمة والبحث فيها.
class NamesCubit extends Cubit<NamesState> {
  NamesCubit(this._repository) : super(const NamesLoading());

  final NamesRepository _repository;

  Future<void> load() async {
    try {
      final names = await _repository.getNames();
      emit(NamesLoaded(names: names));
    } catch (_) {
      emit(const NamesError(AppStrings.namesLoadError));
    }
  }

  Future<void> search(String query) async {
    try {
      final names = await _repository.search(query);
      emit(NamesLoaded(names: names, query: query));
    } catch (_) {
      emit(const NamesError(AppStrings.namesLoadError));
    }
  }
}
