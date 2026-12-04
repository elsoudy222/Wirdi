import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

import 'core/di/injection.dart';
import 'core/routes/app_router.dart';
import 'core/theme/app_theme.dart';
import 'features/auth/presentation/cubit/auth_cubit.dart';
import 'features/prayer/presentation/cubit/prayer_cubit.dart';
import 'features/wird/presentation/cubit/wird_cubit.dart';

/// Root widget: MaterialApp with the router, the Wirdi theme and
/// Arabic-only RTL localisation. Arabic is the only supported locale.
///
/// Auth and prayer state live above the router so every screen can
/// read them: [AuthCubit] restores the session at startup,
/// [PrayerCubit] loads today's times at startup. [WirdCubit] also
/// lives here (M2) because Home and the Mushaf both need it:
/// Home shows the current wird, and the Mushaf reports reading
/// progress to it.
class WirdiApp extends StatelessWidget {
  const WirdiApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<AuthCubit>(
          create: (_) => sl<AuthCubit>()..checkSession(),
        ),
        BlocProvider<PrayerCubit>(
          create: (_) => sl<PrayerCubit>()..load(),
        ),
        BlocProvider<WirdCubit>(
          create: (_) => sl<WirdCubit>()..load(),
        ),
      ],
      child: MaterialApp.router(
        title: 'وردي',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.light,
        locale: const Locale('ar'),
        supportedLocales: const [Locale('ar')],
        localizationsDelegates: const [
          GlobalMaterialLocalizations.delegate,
          GlobalWidgetsLocalizations.delegate,
          GlobalCupertinoLocalizations.delegate,
        ],
        routerConfig: AppRouter.router,
      ),
    );
  }
}
