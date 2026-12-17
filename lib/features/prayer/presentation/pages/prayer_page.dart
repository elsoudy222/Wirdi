import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/constants/app_strings.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/utils/date_utils.dart';
import '../../../../core/widgets/section_header.dart';
import '../../data/models/prayer_times.dart';
import '../cubit/prayer_cubit.dart';
import '../cubit/prayer_state.dart';
import '../widgets/prayer_times_card.dart';

/// Prayer-times screen (M1): full day list, Hijri date, next prayer
/// and time remaining. Times come from [PrayerCubit] (adhan on-device
/// calculation, Aladhan API as fallback).
class PrayerPage extends StatelessWidget {
  const PrayerPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text(AppStrings.prayerTimes)),
      body: BlocBuilder<PrayerCubit, PrayerState>(
        builder: (context, state) {
          if (state is PrayerLoading || state is PrayerInitial) {
            return const Center(
              child: CircularProgressIndicator(color: AppColors.primary),
            );
          }
          if (state is PrayerError) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Text(state.message, style: AppTextStyles.body),
              ),
            );
          }
          final loaded = state as PrayerLoaded;
          final today = loaded.today;
          return ListView(
            padding: const EdgeInsets.all(16),
            children: [
              Text(
                '${AppStrings.hijriDateLabel}: ${today.hijriDate}',
                style: AppTextStyles.title,
              ),
              const SizedBox(height: 16),
              PrayerTimesCard(
                today: today,
                nextPrayer: loaded.nextPrayer,
                nextPrayerTime: loaded.nextPrayerTime,
                remaining: loaded.remaining,
              ),
              const SizedBox(height: 24),
              const SectionHeader(title: AppStrings.prayerTimes),
              const SizedBox(height: 8),
              Card(
                child: Column(
                  children: today.allTimes.map((prayer) {
                    final isNext =
                        prayer.name == loaded.nextPrayer &&
                        prayer.time == loaded.nextPrayerTime;
                    return ListTile(
                      leading: Icon(
                        prayer.name == PrayerName.sunrise
                            ? Icons.wb_sunny
                            : Icons.mosque,
                        color: isNext ? AppColors.gold : AppColors.primary,
                      ),
                      title: Text(
                        prayer.name.arabicName,
                        style: AppTextStyles.body.copyWith(
                          fontWeight: isNext
                              ? FontWeight.w700
                              : FontWeight.w400,
                        ),
                      ),
                      trailing: Text(
                        AppDateUtils.formatTimeOfDay(prayer.time),
                        style: AppTextStyles.title.copyWith(
                          color: isNext
                              ? Theme.of(context).brightness == Brightness.dark
                                    ? AppColors.goldLight
                                    : AppColors.primary
                              : Theme.of(context).brightness == Brightness.dark
                              ? AppColors.textOnDark
                              : AppColors.textDark,
                        ),
                      ),
                    );
                  }).toList(),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
