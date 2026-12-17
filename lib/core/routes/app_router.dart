import 'package:go_router/go_router.dart';

import '../../features/adhkar/presentation/pages/adhkar_detail_page.dart';
import '../../features/adhkar/presentation/pages/adhkar_favorites_page.dart';
import '../../features/adhkar/presentation/pages/adhkar_page.dart';
import '../../features/auth/presentation/pages/auth_page.dart';
import '../../features/auth/presentation/pages/sign_up_page.dart';
import '../../features/mushaf/presentation/pages/bookmarks_page.dart';
import '../../features/mushaf/presentation/pages/mushaf_page.dart';
import '../../features/names/presentation/pages/names_page.dart';
import '../../features/onboarding/presentation/pages/onboarding_page.dart';
import '../../features/prayer/presentation/pages/prayer_page.dart';
import '../../features/profile/presentation/pages/profile_page.dart';
import '../../features/qibla/presentation/pages/qibla_page.dart';
import '../../features/settings/presentation/pages/settings_page.dart';
import '../../features/shell/presentation/pages/main_shell_page.dart';
import '../../features/splash/presentation/pages/splash_page.dart';
import '../../features/tasbih/presentation/pages/tasbih_page.dart';
import '../../features/wird/presentation/pages/wird_page.dart';

/// App routes (go_router). M0 routes + M1 auth/home/prayer routes;
/// M3 أضافت الهيكل الرئيسي بالتنقل السفلي (الرئيسية/المصحف/
/// الأذكار/الورد/المزيد) ومسارات الأذكار والمسبحة والأسماء،
/// مع بقاء كل المسارات القديمة تعمل كشاشات كاملة.
abstract final class AppRouter {
  static const String splash = '/';
  static const String onboarding = '/onboarding';
  static const String home = '/home';
  static const String more = '/more';
  static const String auth = '/auth';
  static const String signUp = '/sign-up';
  static const String prayer = '/prayer';
  static const String qibla = '/qibla';
  static const String mushaf = '/mushaf';
  static const String bookmarks = '/bookmarks';
  static const String wird = '/wird';
  static const String adhkar = '/adhkar';
  static const String adhkarCategory = '/adhkar-category';
  static const String adhkarFavorites = '/adhkar-favorites';
  static const String tasbih = '/tasbih';
  static const String names = '/names';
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
      // الهيكل الرئيسي بالتنقل السفلي (M3).
      GoRoute(path: home, builder: (context, state) => const MainShellPage()),
      GoRoute(
        path: more,
        builder: (context, state) => const MainShellPage(initialTab: 4),
      ),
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
      GoRoute(path: adhkar, builder: (context, state) => const AdhkarPage()),
      GoRoute(
        // state.extra يحمل مفتاح باب الأذكار (morning/evening/...).
        path: adhkarCategory,
        builder: (context, state) =>
            AdhkarDetailPage(categoryId: state.extra as String? ?? 'morning'),
      ),
      GoRoute(
        path: adhkarFavorites,
        builder: (context, state) => const AdhkarFavoritesPage(),
      ),
      GoRoute(path: tasbih, builder: (context, state) => const TasbihPage()),
      GoRoute(path: names, builder: (context, state) => const NamesPage()),
      GoRoute(path: profile, builder: (context, state) => const ProfilePage()),
      GoRoute(
        path: settings,
        builder: (context, state) => const SettingsPage(),
      ),
    ],
  );
}
