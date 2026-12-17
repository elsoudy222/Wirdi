import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

import 'core/di/injection.dart';
import 'core/routes/app_router.dart';
import 'core/theme/app_text_styles.dart';
import 'core/theme/app_theme.dart';
import 'features/auth/presentation/cubit/auth_cubit.dart';
import 'features/daily/presentation/cubit/daily_cubit.dart';
import 'features/prayer/presentation/cubit/prayer_cubit.dart';
import 'features/settings/data/models/app_settings.dart';
import 'features/settings/presentation/cubit/settings_cubit.dart';
import 'features/wird/presentation/cubit/wird_cubit.dart';
import 'features/wird/presentation/cubit/wird_state.dart';

/// Root widget: MaterialApp with the router, the Wirdi theme and
/// Arabic-only RTL localisation. Arabic is the only supported locale.
///
/// Auth and prayer state live above the router so every screen can
/// read them: [AuthCubit] restores the session at startup,
/// [PrayerCubit] loads today's times at startup. [WirdCubit] also
/// lives here (M2) because Home and the Mushaf both need it:
/// Home shows the current wird, and the Mushaf reports reading
/// progress to it.
///
/// M3: [SettingsCubit] و[DailyCubit] يعيشان هنا أيضًا — الإعدادات
/// تتحكم في الثيم (فاتح/داكن/ليلي/تلقائي) وتكبير النص على مستوى
/// التطبيق كله، وقائمة «وردك اليوم» تستقبل التعليم من الأذكار
/// والمصحف والمسبحة، وإتمام الورد يسجل اليوم في سلسلة الالتزام.
class WirdiApp extends StatelessWidget {
  const WirdiApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<AuthCubit>(create: (_) => sl<AuthCubit>()..checkSession()),
        BlocProvider<PrayerCubit>(create: (_) => sl<PrayerCubit>()..load()),
        BlocProvider<WirdCubit>(create: (_) => sl<WirdCubit>()..load()),
        BlocProvider<SettingsCubit>(create: (_) => sl<SettingsCubit>()..load()),
        BlocProvider<DailyCubit>(create: (_) => sl<DailyCubit>()..load()),
      ],
      child: const _AppShell(),
    );
  }
}

/// هيكل التطبيق تحت الـ Providers: يطبق الثيم وحجم الخط من
/// الإعدادات، ويسجل إتمام الورد في سلسلة الالتزام.
///
/// الحماية بفحص التسجيل لأن اختبار الدخان يبني التطبيق دون
/// تسجيل الاعتماديات (الـ Providers كسولة ولا تُنشأ حتى تُقرأ،
/// فلا يجب أن يقرأها الجذر قسرًا هناك).
class _AppShell extends StatelessWidget {
  const _AppShell();

  @override
  Widget build(BuildContext context) {
    if (!sl.isRegistered<SettingsCubit>()) {
      return _materialApp(isDark: false, fontScale: 1);
    }
    Widget child = BlocBuilder<SettingsCubit, SettingsState>(
      builder: (context, settingsState) {
        return _materialApp(
          isDark: settingsState.isDark,
          fontScale: settingsState.settings.fontSize.scale,
        );
      },
    );
    if (sl.isRegistered<WirdCubit>() && sl.isRegistered<DailyCubit>()) {
      child = BlocListener<WirdCubit, WirdState>(
        // إتمام الورد اليومي يسجل اليوم في سلسلة الالتزام.
        listenWhen: (previous, current) =>
            current is WirdLoaded && current.today.progress.completed,
        listener: (context, state) {
          context.read<DailyCubit>().recordWirdCompleted();
        },
        child: child,
      );
    }
    return child;
  }

  Widget _materialApp({required bool isDark, required double fontScale}) {
    // ألوان النصوص تتبع المظهر الحالي في كل الشاشات.
    AppTextStyles.darkMode = isDark;
    return MaterialApp.router(
      title: 'وردي',
      debugShowCheckedModeBanner: false,
      theme: isDark ? AppTheme.dark : AppTheme.light,
      locale: const Locale('ar'),
      supportedLocales: const [Locale('ar')],
      localizationsDelegates: const [
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      routerConfig: AppRouter.router,
      builder: (context, child) {
        // حجم خط الإعدادات يضرب في تكبير نظام الجهاز.
        final mediaQuery = MediaQuery.of(context);
        final systemScale = mediaQuery.textScaler.scale(1);
        return MediaQuery(
          data: mediaQuery.copyWith(
            textScaler: TextScaler.linear(systemScale * fontScale),
          ),
          child: child ?? const SizedBox.shrink(),
        );
      },
    );
  }
}
