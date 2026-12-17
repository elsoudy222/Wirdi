import 'dart:ui' as ui;

import 'package:get_it/get_it.dart';

import '../database/app_database.dart';
import '../database/local_db.dart';
import '../database/quran_seeder.dart';
import '../location/location_service.dart';
import '../notifications/prayer_notifications.dart';
import '../supabase/supabase_service.dart';
import '../../features/adhkar/data/datasources/adhkar_local_datasource.dart';
import '../../features/adhkar/data/repositories/adhkar_repository.dart';
import '../../features/adhkar/presentation/cubit/adhkar_cubit.dart';
import '../../features/auth/data/datasources/auth_local_datasource.dart';
import '../../features/auth/data/datasources/auth_remote_datasource.dart';
import '../../features/auth/data/repositories/auth_repository.dart';
import '../../features/auth/presentation/cubit/auth_cubit.dart';
import '../../features/daily/data/datasources/daily_local_datasource.dart';
import '../../features/daily/data/repositories/daily_repository.dart';
import '../../features/daily/presentation/cubit/daily_cubit.dart';
import '../../features/mushaf/data/datasources/mushaf_local_datasource.dart';
import '../../features/mushaf/data/datasources/mushaf_remote_datasource.dart';
import '../../features/mushaf/data/repositories/mushaf_repository.dart';
import '../../features/mushaf/presentation/cubit/mushaf_cubit.dart';
import '../../features/names/data/datasources/names_local_datasource.dart';
import '../../features/names/data/repositories/names_repository.dart';
import '../../features/names/presentation/cubit/names_cubit.dart';
import '../../features/prayer/data/datasources/prayer_local_datasource.dart';
import '../../features/prayer/data/datasources/prayer_remote_datasource.dart';
import '../../features/prayer/data/repositories/prayer_repository.dart';
import '../../features/prayer/presentation/cubit/prayer_cubit.dart';
import '../../features/settings/data/repositories/settings_repository.dart';
import '../../features/settings/presentation/cubit/settings_cubit.dart';
import '../../features/tasbih/data/repositories/tasbih_repository.dart';
import '../../features/tasbih/presentation/cubit/tasbih_cubit.dart';
import '../../features/wird/data/datasources/wird_local_datasource.dart';
import '../../features/wird/data/datasources/wird_remote_datasource.dart';
import '../../features/wird/data/repositories/wird_repository.dart';
import '../../features/wird/presentation/cubit/wird_cubit.dart';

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
  // M3: LocalDatabase يمرر تعديل التاريخ الهجري من الإعدادات.
  sl.registerLazySingleton<PrayerLocalDataSource>(
    () => PrayerLocalDataSource(sl<LocalDatabase>()),
  );
  sl.registerLazySingleton<PrayerRemoteDataSource>(
    () => PrayerRemoteDataSource(localDb: sl<LocalDatabase>()),
  );
  sl.registerLazySingleton<PrayerRepository>(
    () => PrayerRepositoryImpl(
      sl<PrayerLocalDataSource>(),
      sl<PrayerRemoteDataSource>(),
    ),
  );
  sl.registerFactory<PrayerCubit>(
    () => PrayerCubit(
      sl<PrayerRepository>(),
      locationService: sl<LocationService>(),
      notifications: sl<PrayerNotifications>(),
    ),
  );

  // M2: Drift database + Quran seeding (first run only).
  sl.registerLazySingleton<AppDatabase>(AppDatabase.new);
  sl.registerLazySingleton<QuranSeeder>(() => QuranSeeder(sl<AppDatabase>()));
  await sl<QuranSeeder>().seedIfNeeded();

  // M2: Location (real GPS, Cairo fallback) + prayer notifications.
  sl.registerLazySingleton<LocationService>(LocationService.new);
  sl.registerLazySingleton<PrayerNotifications>(PrayerNotifications.new);

  // M2: Mushaf (Drift local, Quran.com tafsir remote).
  sl.registerLazySingleton<MushafLocalDataSource>(
    () => MushafLocalDataSource(sl<AppDatabase>()),
  );
  sl.registerLazySingleton<MushafRemoteDataSource>(MushafRemoteDataSource.new);
  sl.registerLazySingleton<MushafRepository>(
    () => MushafRepositoryImpl(
      sl<MushafLocalDataSource>(),
      sl<MushafRemoteDataSource>(),
    ),
  );
  sl.registerFactory<MushafCubit>(
    () => MushafCubit(sl<MushafRepository>(), sl<LocalDatabase>()),
  );

  // M2: Wird (Drift local, Supabase best-effort sync).
  sl.registerLazySingleton<WirdLocalDataSource>(
    () => WirdLocalDataSource(sl<AppDatabase>()),
  );
  sl.registerLazySingleton<WirdRemoteDataSource>(
    () => WirdRemoteDataSource(sl<SupabaseService>()),
  );
  sl.registerLazySingleton<WirdRepository>(
    () => WirdRepositoryImpl(
      sl<WirdLocalDataSource>(),
      sl<WirdRemoteDataSource>(),
      sl<SupabaseService>(),
      sl<LocalDatabase>(),
    ),
  );
  sl.registerFactory<WirdCubit>(() => WirdCubit(sl<WirdRepository>()));

  // M3: الإعدادات (حجم الخط، المظهر، تعديل الهجري) — محلية.
  sl.registerLazySingleton<SettingsRepository>(
    () => SettingsRepositoryImpl(sl<LocalDatabase>()),
  );
  sl.registerFactory<SettingsCubit>(
    () => SettingsCubit(
      sl<SettingsRepository>(),
      // وضع «تلقائي» يتبع مظهر الجهاز.
      platformDark: () =>
          ui.PlatformDispatcher.instance.platformBrightness ==
          ui.Brightness.dark,
    ),
  );

  // M3: أسماء الله الحسنى (بيانات مضمّنة أوفلاين).
  sl.registerLazySingleton<NamesLocalDataSource>(NamesLocalDataSource.new);
  sl.registerLazySingleton<NamesRepository>(
    () => NamesRepositoryImpl(sl<NamesLocalDataSource>()),
  );
  sl.registerFactory<NamesCubit>(() => NamesCubit(sl<NamesRepository>()));

  // M3: الأذكار كاملة من حصن المسلم (أوفلاين).
  sl.registerLazySingleton<AdhkarLocalDataSource>(AdhkarLocalDataSource.new);
  sl.registerLazySingleton<AdhkarRepository>(
    () =>
        AdhkarRepositoryImpl(sl<AdhkarLocalDataSource>(), sl<LocalDatabase>()),
  );
  sl.registerFactory<AdhkarCubit>(() => AdhkarCubit(sl<AdhkarRepository>()));

  // M3: المسبحة (مجاميع محلية).
  sl.registerLazySingleton<TasbihRepository>(
    () => TasbihRepositoryImpl(sl<LocalDatabase>()),
  );
  sl.registerFactory<TasbihCubit>(() => TasbihCubit(sl<TasbihRepository>()));

  // M3: المحتوى اليومي وقائمة «وردك اليوم» والسلسلة.
  sl.registerLazySingleton<DailyLocalDataSource>(DailyLocalDataSource.new);
  sl.registerLazySingleton<DailyRepository>(
    () => DailyRepositoryImpl(
      sl<DailyLocalDataSource>(),
      sl<NamesRepository>(),
      sl<LocalDatabase>(),
    ),
  );
  sl.registerFactory<DailyCubit>(() => DailyCubit(sl<DailyRepository>()));
}
