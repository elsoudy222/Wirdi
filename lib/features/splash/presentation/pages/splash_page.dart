import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/constants/app_constants.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/routes/app_router.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/widgets/diamond_pattern.dart';
import '../../../../core/widgets/wirdi_logo.dart';

/// Splash screen (M0): the approved logo wordmark, large and centred,
/// on #0C3B2E with the diamond pattern. Recreated in Flutter text —
/// not the binary logo image. After a short delay it goes to
/// onboarding (M1 will check whether onboarding was already seen).
class SplashPage extends StatefulWidget {
  const SplashPage({super.key});

  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage> {
  @override
  void initState() {
    super.initState();
    Future.delayed(AppConstants.splashDuration, () {
      if (mounted) context.go(AppRouter.onboarding);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primary,
      body: DiamondPattern(
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.menu_book, size: 72, color: AppColors.gold),
              const SizedBox(height: 16),
              const WirdiLogo(),
              const SizedBox(height: 8),
              Text(
                AppStrings.appTagline,
                style: Theme.of(context).textTheme.bodyMedium
                    ?.copyWith(color: AppColors.cream),
              ),
              const SizedBox(height: 48),
              const CircularProgressIndicator(color: AppColors.gold),
            ],
          ),
        ),
      ),
    );
  }
}
