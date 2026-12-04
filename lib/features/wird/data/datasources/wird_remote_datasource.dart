import '../../../../core/supabase/supabase_service.dart';
import '../models/wird_progress.dart';

// مصدر بيانات الورد عن بُعد — مزامنة تقدّم اليوم مع Supabase
// (جدول wird_progress) كأفضل جهد (best-effort).
//
// القواعد:
// - لا تُستدعى المزامنة إلا عند وجود مشروع Supabase ومستخدم
//   مسجّل دخول (يتحقق الـ Repository قبل النداء).
// - أي فشل هنا يُبتلع في الـ Repository: إتمام الورد محليًا
//   لا يتأثر أبدًا بفشل الشبكة، ولا يرى المستخدم أي خطأ.
class WirdRemoteDataSource {
  WirdRemoteDataSource(this._supabase);

  final SupabaseService _supabase;

  Future<void> upsertProgress({
    required String userId,
    required WirdProgress progress,
  }) async {
    await _supabase.client
        .from('wird_progress')
        .upsert({
          'user_id': userId,
          'day': progress.day,
          'from_page': progress.fromPage,
          'to_page': progress.toPage,
          'last_page_reached': progress.lastPageReached,
          'last_surah': progress.lastSurah,
          'last_ayah': progress.lastAyah,
          'completed': progress.completed,
          'completed_at': progress.completedAt?.toIso8601String(),
        }, onConflict: 'user_id,day');
  }
}
