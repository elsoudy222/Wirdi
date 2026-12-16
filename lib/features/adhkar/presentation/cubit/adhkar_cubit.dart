import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/constants/app_strings.dart';
import '../../data/models/adhkar_category.dart';
import '../../data/repositories/adhkar_repository.dart';

/// حالات شاشة الأذكار الرئيسية (قائمة الأبواب والبحث).
abstract class AdhkarState extends Equatable {
  const AdhkarState();

  @override
  List<Object?> get props => [];
}

class AdhkarLoading extends AdhkarState {
  const AdhkarLoading();
}

class AdhkarLoaded extends AdhkarState {
  const AdhkarLoaded({
    required this.categories,
    required this.favorites,
    this.query = '',
    this.hits = const [],
  });

  final List<AdhkarCategory> categories;

  /// مفاتيح الأذكار المفضلة "categoryId:index".
  final Set<String> favorites;
  final String query;

  /// نتائج البحث (فارغة عندما لا يوجد بحث).
  final List<AdhkarSearchHit> hits;

  bool get isSearching => query.trim().isNotEmpty;

  List<AdhkarCategory> get featured =>
      categories.where((c) => c.featured).toList();

  List<AdhkarCategory> get hisn =>
      categories.where((c) => !c.featured).toList();

  AdhkarLoaded copyWith({Set<String>? favorites}) {
    return AdhkarLoaded(
      categories: categories,
      favorites: favorites ?? this.favorites,
      query: query,
      hits: hits,
    );
  }

  @override
  List<Object?> get props => [categories, favorites, query, hits];
}

class AdhkarError extends AdhkarState {
  const AdhkarError(this.message);

  final String message;

  @override
  List<Object?> get props => [message];
}

/// Cubit قائمة الأذكار: تحميل الأبواب، البحث، والمفضلة.
class AdhkarCubit extends Cubit<AdhkarState> {
  AdhkarCubit(this._repository) : super(const AdhkarLoading());

  final AdhkarRepository _repository;

  Future<void> load() async {
    try {
      final categories = await _repository.getCategories();
      emit(
        AdhkarLoaded(categories: categories, favorites: _repository.favorites),
      );
    } catch (_) {
      emit(const AdhkarError(AppStrings.adhkarLoadError));
    }
  }

  Future<void> search(String query) async {
    final current = state;
    if (current is! AdhkarLoaded) return;
    if (query.trim().isEmpty) {
      emit(
        AdhkarLoaded(
          categories: current.categories,
          favorites: _repository.favorites,
        ),
      );
      return;
    }
    try {
      final hits = await _repository.search(query);
      emit(
        AdhkarLoaded(
          categories: current.categories,
          favorites: _repository.favorites,
          query: query,
          hits: hits,
        ),
      );
    } catch (_) {
      emit(const AdhkarError(AppStrings.adhkarLoadError));
    }
  }

  Future<void> toggleFavorite(String key) async {
    await _repository.toggleFavorite(key);
    final current = state;
    if (current is AdhkarLoaded) {
      emit(current.copyWith(favorites: _repository.favorites));
    }
  }
}

/// حالة جلسة قراءة باب أذكار: الذكر الحالي وعدّاده المتبقي،
/// مع الانتقال التلقائي للذكر التالي عند إتمام التكرار.
class AdhkarSessionState extends Equatable {
  const AdhkarSessionState({
    required this.category,
    required this.index,
    required this.remaining,
    required this.favorites,
    required this.fontScale,
    this.completed = false,
  });

  final AdhkarCategory category;

  /// موضع الذكر الحالي داخل الباب.
  final int index;

  /// مرات التكرار المتبقية للذكر الحالي.
  final int remaining;
  final Set<String> favorites;

  /// معامل حجم خط نص الذكر (يُحفظ محليًا).
  final double fontScale;

  /// أتم المستخدم الباب كله؟
  final bool completed;

  Dhikr get current => category.items[index];
  int get total => category.items.length;
  String get currentKey => '${category.id}:$index';
  bool get currentIsFavorite => favorites.contains(currentKey);

  /// نسبة التقدم داخل الباب (0..1) لشريط التقدم.
  double get progress => total == 0 ? 1 : (index + (completed ? 1 : 0)) / total;

  AdhkarSessionState copyWith({
    int? index,
    int? remaining,
    Set<String>? favorites,
    double? fontScale,
    bool? completed,
  }) {
    return AdhkarSessionState(
      category: category,
      index: index ?? this.index,
      remaining: remaining ?? this.remaining,
      favorites: favorites ?? this.favorites,
      fontScale: fontScale ?? this.fontScale,
      completed: completed ?? this.completed,
    );
  }

  @override
  List<Object?> get props => [
    category,
    index,
    remaining,
    favorites,
    fontScale,
    completed,
  ];
}

/// Cubit جلسة الأذكار: العدّ التنازلي بالضغط، الانتقال التلقائي،
/// إعادة البدء، حجم الخط، والمفضلة.
class AdhkarSessionCubit extends Cubit<AdhkarSessionState> {
  AdhkarSessionCubit(this._repository, AdhkarCategory category)
    : super(
        AdhkarSessionState(
          category: category,
          index: 0,
          remaining: category.items.isEmpty ? 0 : category.items.first.count,
          favorites: _repository.favorites,
          fontScale: _repository.fontScale,
        ),
      );

  final AdhkarRepository _repository;

  /// ضغطة عدّ: تنقص المتبقي، وعند الصفر تنتقل للذكر التالي
  /// تلقائيًا، أو تُتم الباب إن كان الأخير.
  void tap() {
    final current = state;
    if (current.completed || current.total == 0) return;
    if (current.remaining > 1) {
      emit(current.copyWith(remaining: current.remaining - 1));
      return;
    }
    // أتم التكرار المطلوب لهذا الذكر.
    if (current.index + 1 < current.total) {
      final next = current.index + 1;
      emit(
        current.copyWith(
          index: next,
          remaining: current.category.items[next].count,
        ),
      );
    } else {
      emit(current.copyWith(remaining: 0, completed: true));
    }
  }

  /// إعادة الباب من أوله.
  void restart() {
    final current = state;
    emit(
      current.copyWith(
        index: 0,
        remaining: current.total == 0 ? 0 : current.category.items.first.count,
        completed: false,
      ),
    );
  }

  Future<void> toggleFavorite() async {
    await _repository.toggleFavorite(state.currentKey);
    emit(state.copyWith(favorites: _repository.favorites));
  }

  Future<void> setFontScale(double scale) async {
    final clamped = scale.clamp(0.8, 1.8);
    await _repository.saveFontScale(clamped);
    emit(state.copyWith(fontScale: clamped));
  }
}
