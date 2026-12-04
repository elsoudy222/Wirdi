import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/constants/app_strings.dart';
import '../../../../core/error/failure.dart';
import '../../data/models/wird_settings.dart';
import '../../data/repositories/wird_repository.dart';
import 'wird_state.dart';

// Cubit الورد: يحمّل ورد اليوم، ويستقبل تقدّم القراءة تلقائيًا
// من المصحف، ويُتم الورد عند الضغط — بشرطين معًا.
//
// قاعدة الإتمام (صارمة):
// - وصول القارئ لآخر آية في الورد (يُحدَّث تلقائيًا أثناء القراءة
//   عبر reportReadingProgress)،
// - + ضغط «أتممت القراءة» (completeWird).
// لا يكفي أحدهما وحده: الزر يبقى مقفلًا حتى الوصول للنهاية،
// والوصول وحده لا يُتم الورد دون الضغط.
class WirdCubit extends Cubit<WirdState> {
  WirdCubit(this._repository) : super(const WirdInitial());

  final WirdRepository _repository;

  Future<void> load() async {
    emit(const WirdLoading());
    try {
      final today = await _repository.getTodayWird();
      emit(WirdLoaded(today));
    } on Failure catch (failure) {
      emit(WirdError(failure.message));
    } catch (_) {
      emit(const WirdError(AppStrings.wirdLoadError));
    }
  }

  // يُستدعى من المصحف عند فتح صفحة جديدة: يحفظ أبعد موضع
  // وصل إليه القارئ، ويحدّث حالة الزر (مقفل/مفتوح).
  Future<void> reportReadingProgress({
    required int surah,
    required int ayah,
    required int page,
  }) async {
    final current = state;
    if (current is! WirdLoaded) return;
    try {
      final progress = await _repository.reportReadingProgress(
        surah: surah,
        ayah: ayah,
        page: page,
      );
      emit(WirdLoaded(current.today.copyWith(progress: progress)));
    } catch (_) {
      // فشل حفظ التقدّم لا يوقف القراءة ولا يظهر خطأ.
    }
  }

  // إتمام ورد اليوم: يعمل فقط عندما يكون الزر مفتوحًا
  // (الوصول للنهاية + لم يُتم بعد). أي استدعاء قبل ذلك يُتجاهل.
  Future<void> completeWird() async {
    final current = state;
    if (current is! WirdLoaded) return;
    if (!current.canComplete) return;
    try {
      final progress = await _repository.completeToday();
      emit(WirdLoaded(current.today.copyWith(progress: progress)));
    } on Failure catch (failure) {
      emit(WirdError(failure.message));
    } catch (_) {
      emit(const WirdError(AppStrings.wirdLoadError));
    }
  }

  // تغيير إعداد الورد (النمط + الكمية) ثم إعادة حساب ورد اليوم.
  Future<void> updateSettings(WirdSettings settings) async {
    try {
      await _repository.saveSettings(settings);
      final today = await _repository.getTodayWird();
      emit(WirdLoaded(today));
    } on Failure catch (failure) {
      emit(WirdError(failure.message));
    } catch (_) {
      emit(const WirdError(AppStrings.wirdLoadError));
    }
  }
}
