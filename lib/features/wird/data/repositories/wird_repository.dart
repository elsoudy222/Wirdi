import '../../../../core/database/local_db.dart';
import '../../../../core/supabase/supabase_service.dart';
import '../models/wird_progress.dart';
import '../models/wird_settings.dart';
import '../datasources/wird_local_datasource.dart';
import '../datasources/wird_remote_datasource.dart';

// واجهة مستودع الورد — الـ Cubit يكلمها مباشرة (لا UseCase).
// قابلة للاستبدال بـ fake في الاختبارات.
abstract class WirdRepository {
  Future<WirdSettings> getSettings();
  Future<void> saveSettings(WirdSettings settings);
  Future<TodayWird> getTodayWird();
  Future<WirdProgress> reportReadingProgress({
    required int surah,
    required int ayah,
    required int page,
  });
  // يُتم ورد اليوم. لا يُستدعى إلا بعد تحقق الـ Cubit من شرطي
  // الإتمام (الوصول للنهاية + ضغط الزر).
  Future<WirdProgress> completeToday();
}

class WirdRepositoryImpl implements WirdRepository {
  WirdRepositoryImpl(
    this._local,
    this._remote,
    this._supabase,
    this._localDb,
  );

  final WirdLocalDataSource _local;
  final WirdRemoteDataSource _remote;
  final SupabaseService _supabase;
  final LocalDatabase _localDb;

  @override
  Future<WirdSettings> getSettings() => _local.getSettings();

  @override
  Future<void> saveSettings(WirdSettings settings) async {
    await _local.saveSettings(settings);
    // تغيير الإعداد يعيد حساب نطاق ورد اليوم (إن لم يُتم بعد).
    await _local.clearTodayIfUnfinished();
  }

  @override
  Future<TodayWird> getTodayWird() => _local.getTodayWird();

  @override
  Future<WirdProgress> reportReadingProgress({
    required int surah,
    required int ayah,
    required int page,
  }) async {
    final progress = await _local.reportReadingProgress(
      surah: surah,
      ayah: ayah,
      page: page,
    );
    // مرآة الموضع الأخير في SharedPreferences (M0/M1 API) حتى
    // تبقى «آخر موضع» متاحة حتى قبل اكتمال زراعة Drift.
    await _localDb.saveLastPosition(surah: surah, ayah: ayah, page: page);
    return progress;
  }

  @override
  Future<WirdProgress> completeToday() async {
    final today = await _local.getTodayWird();
    final completed = today.progress.copyWith(
      completed: true,
      completedAt: DateTime.now(),
    );
    await _local.saveProgress(completed);
    // مزامنة أفضل جهد: لا تكسر الإتمام المحلي أبدًا.
    await _syncBestEffort(completed);
    return completed;
  }

  // مزامنة Supabase كأفضل جهد: تُستدعى فقط عند وجود مشروع
  // ومستخدم مسجّل، وأي فشل يُبتلع بصمت.
  Future<void> _syncBestEffort(WirdProgress progress) async {
    try {
      if (!_supabase.isConfigured) return;
      final userId = _supabase.client.auth.currentUser?.id;
      if (userId == null) return;
      await _remote.upsertProgress(userId: userId, progress: progress);
    } catch (_) {
      // فشل المزامنة لا يظهر للمستخدم ولا يلغي الإتمام.
    }
  }
}
