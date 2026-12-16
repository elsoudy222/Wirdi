import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/constants/app_strings.dart';
import '../../../../core/routes/app_router.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/widgets/primary_button.dart';
import '../../../../core/widgets/wirdi_logo.dart';

/// Onboarding placeholder (M0): 3 pages, as in the design prototype.
/// Real copy and illustrations are finalised in M1.
class OnboardingPage extends StatefulWidget {
  const OnboardingPage({super.key});

  @override
  State<OnboardingPage> createState() => _OnboardingPageState();
}

class _OnboardingPageState extends State<OnboardingPage> {
  final PageController _controller = PageController();
  int _page = 0;

  static const List<({IconData icon, String title, String body})> _pages = [
    (
      icon: Icons.menu_book,
      title: 'المصحف كامل، أوفلاين',
      body: 'اقرأ من المصحف العثماني كاملًا من غير إنترنت، مع التفسير بضغطة على الآية.',
    ),
    (
      icon: Icons.calendar_today,
      title: 'وردك اليومي والستريك',
      body:
          'حدد وردك بالصفحات أو الأحزاب أو الأجزاء، وتابع تقدمك يومًا بعد يوم.',
    ),
    (
      icon: Icons.groups,
      title: 'تلاوة وحلقات',
      body: 'استمع لأكثر من شيخ، وشارك القراءة مع حلقات حية حسب السورة.',
    ),
  ];

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _finish() => context.go(AppRouter.home);

  @override
  Widget build(BuildContext context) {
    final bool isLast = _page == _pages.length - 1;
    return Scaffold(
      appBar: AppBar(
        // يتبع الثيم (فاتح/داكن) بدل لون ثابت.
        backgroundColor: Theme.of(context).scaffoldBackgroundColor,
        foregroundColor: Theme.of(context).brightness == Brightness.dark
            ? AppColors.textOnDark
            : AppColors.primary,
        title: const WirdiLogo(small: true),
        actions: [
          TextButton(
            onPressed: _finish,
            child: const Text(AppStrings.onboardingSkip),
          ),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: PageView.builder(
              controller: _controller,
              itemCount: _pages.length,
              onPageChanged: (index) => setState(() => _page = index),
              itemBuilder: (context, index) {
                final page = _pages[index];
                return Padding(
                  padding: const EdgeInsets.all(32),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(page.icon, size: 96, color: AppColors.primary),
                      const SizedBox(height: 32),
                      Text(page.title, style: AppTextStyles.headline),
                      const SizedBox(height: 16),
                      Text(
                        page.body,
                        textAlign: TextAlign.center,
                        style: AppTextStyles.body,
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: List.generate(
              _pages.length,
              (index) => Container(
                margin: const EdgeInsets.symmetric(horizontal: 4),
                width: 10,
                height: 10,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: index == _page
                      ? AppColors.primary
                      : AppColors.disabled,
                ),
              ),
            ),
          ),
          const SizedBox(height: 24),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 32),
            child: SizedBox(
              width: double.infinity,
              child: PrimaryButton(
                label: isLast
                    ? AppStrings.onboardingStart
                    : AppStrings.onboardingNext,
                onPressed: () {
                  if (isLast) {
                    _finish();
                  } else {
                    _controller.nextPage(
                      duration: const Duration(milliseconds: 300),
                      curve: Curves.easeInOut,
                    );
                  }
                },
              ),
            ),
          ),
          const SizedBox(height: 32),
        ],
      ),
    );
  }
}
