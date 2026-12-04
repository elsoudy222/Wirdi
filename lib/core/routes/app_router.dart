import 'package:go_router/go_router.dart';

import '../../features/auth/presentation/pages/auth_page.dart';
import '../../features/auth/presentation/pages/sign_up_page.dart';
import '../../features/home/presentation/pages/home_page.dart';
import '../../features/mushaf/presentation/pages/bookmarks_page.dart';
import '../../features/mushaf/presentation/pages/mushaf_page.dart';
import '../../features/onboarding/presentation/pages/onboarding_page.dart';
import '../../features/prayer/presentation/pages/prayer_page.dart';
import '../../features/profile/presentation/pages/profile_page.dart';
import '../../features/qibla/presentation/pages/qibla_page.dart';
import '../../features/settings/presentation/pages/settings_page.dart';
import '../../features/splash/presentation/pages/splash_page.dart';
import '../../features/wird/presentation/pages/wird_page.dart';

/// App routes (go_router). M0 routes + M1 auth/home/prayer routes;
/// feature routes are added in their own stage, same pattern.
abstract final class AppRouter {
  static const String splash = '/';
  static const String onboarding = '/onboarding';
  static const String home = '/home';
  static const String auth = '/auth';
  static const String signUp = '/sign-up';
  static const String prayer = '/prayer';
  static const String qibla = '/qibla';
  static const String mushaf = '/mushaf';
  static const String bookmarks = '/bookmarks';
  static const String wird = '/wird';
  static const String profile = '/profile';
  static const String settings = '/settings';

  static final GoRouter router = GoRouter(
    initialLocation: splash,
    routes: [
      GoRoute(path: splash, builder: (context, state) => const SplashPage()),
      GoRoute(
        path: onboarding,
        builder: (context, state) => const OnboardingPage(),
      ),
      GoRoute(path: home, builder: (context, state) => const HomePage()),
      GoRoute(path: auth, builder: (context, state) => const AuthPage()),
      GoRoute(path: signUp, builder: (context, state) => const SignUpPage()),
      GoRoute(path: prayer, builder: (context, state) => const PrayerPage()),
      GoRoute(path: qibla, builder: (context, state) => const QiblaPage()),
      GoRoute(
        // state.extra يحمل رقم الصفحة الأولى (من «تابع القراءة»
        // أو الإشارات)؛ بدونه يفتح المصحف من الصفحة 1.
        path: mushaf,
        builder: (context, state) =>
            MushafPage(initialPage: state.extra as int? ?? 1),
      ),
      GoRoute(
        path: bookmarks,
        builder: (context, state) => const BookmarksPage(),
      ),
      GoRoute(path: wird, builder: (context, state) => const WirdPage()),
      GoRoute(
        path: profile,
        builder: (context, state) => const ProfilePage(),
      ),
      GoRoute(
        path: settings,
        builder: (context, state) => const SettingsPage(),
      ),
    ],
  );
}
