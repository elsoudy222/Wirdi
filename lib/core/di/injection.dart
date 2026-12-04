import 'package:get_it/get_it.dart';

import '../database/local_db.dart';
import '../supabase/supabase_service.dart';

/// Service locator. Register services and repositories here only.
/// Cubits are created per-screen and get their repository from here.
final GetIt sl = GetIt.instance;

/// Called once from main() before runApp.
Future<void> setupDependencies() async {
  sl.registerLazySingleton<SupabaseService>(SupabaseService.new);
  sl.registerLazySingleton<LocalDatabase>(LocalDatabase.new);

  await sl<LocalDatabase>().init();
  await sl<SupabaseService>().init();
}
