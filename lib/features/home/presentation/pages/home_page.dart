import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/constants/app_strings.dart';
import '../../../../core/routes/app_router.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/widgets/section_header.dart';
import '../../../../core/widgets/wirdi_logo.dart';
import '../../../auth/presentation/cubit/auth_cubit.dart';
import '../../../auth/presentation/cubit/auth_state.dart';
import '../../../daily/presentation/widgets/daily_cards.dart';
import '../../../daily/presentation/widgets/daily_checklist_card.dart';
import '../../../prayer/presentation/cubit/prayer_cubit.dart';
import '../../../prayer/presentation/cubit/prayer_state.dart';
import '../../../prayer/presentation/widgets/prayer_times_card.dart';
import '../widgets/current_wird_card.dart';

/// Home (M1): prayer-times section at the very top (live data from
/// [PrayerCubit]), then the current-wird card (M0 design, kept).
/// M3 أضافت تحت بطاقة الورد: قائمة «وردك اليوم» مع سلسلة
/// الالتزام، وبطاقات المحتوى اليومي (آية/حديث/اسم/دعاء/رسالة).
class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const WirdiLogo(small: true),
        actions: [
          IconButton(
            icon: const Icon(Icons.mosque),
            tooltip: AppStrings.prayerTimes,
            onPressed: () => context.push(AppRouter.prayer),
          ),
          IconButton(
            icon: const Icon(Icons.person),
            tooltip: AppStrings.profileTitle,
            onPressed: () {
              final state = context.read<AuthCubit>().state;
              context.push(
                state is AuthAuthenticated ? AppRouter.profile : AppRouter.auth,
              );
            },
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const SectionHeader(title: AppStrings.prayerTimes),
          const SizedBox(height: 8),
          BlocBuilder<PrayerCubit, PrayerState>(
            builder: (context, state) {
              if (state is PrayerLoaded) {
                return PrayerTimesCard(
                  today: state.today,
                  nextPrayer: state.nextPrayer,
                  nextPrayerTime: state.nextPrayerTime,
                  remaining: state.remaining,
                  onViewAll: () => context.push(AppRouter.prayer),
                );
              }
              if (state is PrayerError) {
                return Card(
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Text(state.message, style: AppTextStyles.body),
                  ),
                );
              }
              return const Card(
                child: Padding(
                  padding: EdgeInsets.all(16),
                  child: Center(
                    child: CircularProgressIndicator(color: AppColors.primary),
                  ),
                ),
              );
            },
          ),
          const SizedBox(height: 24),
          const CurrentWirdCard(),
          const SizedBox(height: 24),
          const DailyChecklistCard(),
          const SizedBox(height: 24),
          const DailyCards(),
        ],
      ),
    );
  }
}
