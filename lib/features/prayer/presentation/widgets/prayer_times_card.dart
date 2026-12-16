import 'package:flutter/material.dart';

import '../../../../core/constants/app_strings.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/utils/date_utils.dart';
import '../../data/models/prayer_times.dart';

/// Prayer-times card shared by Home (top section) and the Prayer
/// screen: next prayer + time remaining + today's times as chips.
/// Presentation only — all times come from [PrayerCubit].
class PrayerTimesCard extends StatelessWidget {
  const PrayerTimesCard({
    super.key,
    required this.today,
    required this.nextPrayer,
    required this.nextPrayerTime,
    required this.remaining,
    this.onViewAll,
  });

  final DayPrayerTimes today;
  final PrayerName nextPrayer;
  final DateTime nextPrayerTime;
  final Duration remaining;

  /// When set (Home), shows the "view all" button.
  final VoidCallback? onViewAll;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              '${AppStrings.nextPrayer}: ${nextPrayer.arabicName}',
              style: AppTextStyles.title,
            ),
            const SizedBox(height: 4),
            Text(
              '${AppStrings.remainingPrefix} '
              '${DayPrayerTimes.formatRemaining(remaining)}',
              style: AppTextStyles.body.copyWith(
                color: Theme.of(context).brightness == Brightness.dark
                    ? AppColors.goldLight
                    : AppColors.primary,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              today.source == PrayerTimesSource.local
                  ? AppStrings.prayerTimesSourceLocal
                  : AppStrings.prayerTimesSourceRemote,
              style: AppTextStyles.caption,
            ),
            const SizedBox(height: 12),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: today.allTimes.map((prayer) {
                final isNext =
                    prayer.name == nextPrayer && prayer.time == nextPrayerTime;
                return Chip(
                  label: Text(
                    '${prayer.name.arabicName} '
                    '${AppDateUtils.formatTimeOfDay(prayer.time)}',
                  ),
                  backgroundColor: isNext
                      ? AppColors.goldLight
                      : Theme.of(context).brightness == Brightness.dark
                      ? AppColors.darkSurfaceLight
                      : AppColors.cream,
                  labelStyle: AppTextStyles.body.copyWith(
                    color: isNext
                        ? AppColors.primary
                        : Theme.of(context).brightness == Brightness.dark
                        ? AppColors.textOnDark
                        : AppColors.textDark,
                    fontWeight: isNext ? FontWeight.w700 : FontWeight.w400,
                  ),
                );
              }).toList(),
            ),
            if (onViewAll != null) ...[
              const SizedBox(height: 12),
              Align(
                alignment: Alignment.centerLeft,
                child: TextButton(
                  onPressed: onViewAll,
                  child: const Text(AppStrings.viewAllPrayerTimes),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
