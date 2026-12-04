import 'package:get_it/get_it.dart';

import '../database/local_db.dart';
import '../supabase/supabase_service.dart';
import '../../features/auth/data/datasources/auth_local_datasource.dart';
import '../../features/auth/data/datasources/auth_remote_datasource.dart';
import '../../features/auth/data/repositories/auth_repository.dart';
import '../../features/auth/presentation/cubit/auth_cubit.dart';
import '../../features/prayer/data/datasources/prayer_local_datasource.dart';
import '../../features/prayer/data/datasources/prayer_remote_datasource.dart';
import '../../features/prayer/data/repositories/prayer_repository.dart';
import '../../features/prayer/presentation/cubit/prayer_cubit.dart';

/// Service locator. Register services and repositories here only.
/// Cubits are created per-screen and get their repository from here.
final GetIt sl = GetIt.instance;

/// Called once from main() before runApp.
Future<void> setupDependencies() async {
  sl.registerLazySingleton<SupabaseService>(SupabaseService.new);
  sl.registerLazySingleton<LocalDatabase>(LocalDatabase.new);

  await sl<LocalDatabase>().init();
  await sl<SupabaseService>().init();

  // M1: Auth (Supabase when configured, demo mode otherwise).
  sl.registerLazySingleton<AuthLocalDataSource>(
    () => AuthLocalDataSource(sl<LocalDatabase>()),
  );
  sl.registerLazySingleton<AuthRemoteDataSource>(
    () => AuthRemoteDataSource(sl<SupabaseService>()),
  );
  sl.registerLazySingleton<AuthRepository>(
    () => AuthRepositoryImpl(
      sl<SupabaseService>(),
      sl<AuthLocalDataSource>(),
      sl<AuthRemoteDataSource>(),
    ),
  );
  sl.registerFactory<AuthCubit>(() => AuthCubit(sl<AuthRepository>()));

  // M1: Prayer (adhan on-device, Aladhan API as fallback).
  sl.registerLazySingleton<PrayerLocalDataSource>(PrayerLocalDataSource.new);
  sl.registerLazySingleton<PrayerRemoteDataSource>(
    PrayerRemoteDataSource.new,
  );
  sl.registerLazySingleton<PrayerRepository>(
    () => PrayerRepositoryImpl(
      sl<PrayerLocalDataSource>(),
      sl<PrayerRemoteDataSource>(),
    ),
  );
  sl.registerFactory<PrayerCubit>(() => PrayerCubit(sl<PrayerRepository>()));
}
