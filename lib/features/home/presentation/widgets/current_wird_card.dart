import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/constants/app_strings.dart';
import '../../../../core/routes/app_router.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/widgets/primary_button.dart';
import '../../../../core/widgets/section_header.dart';
import '../../../wird/presentation/cubit/wird_cubit.dart';
import '../../../wird/presentation/cubit/wird_state.dart';

// بطاقة الورد الحالي في الرئيسية (M2 — بيانات حقيقية من WirdCubit).
//
// تعرض نطاق ورد اليوم وشريط تقدّمه وآخر موضع محفوظ تلقائيًا.
// - الضغط على البطاقة يفتح صفحة تفصيل الورد.
// - «تابع قراءة الورد» يفتح المصحف عند آخر موضع.
// - «أتممت القراءة» مقفل حتى الوصول لآخر آية في الورد.
class CurrentWirdCard extends StatelessWidget {
  const CurrentWirdCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SectionHeader(title: AppStrings.currentWird),
        const SizedBox(height: 8),
        BlocBuilder<WirdCubit, WirdState>(
          builder: (context, state) {
            if (state is WirdLoading || state is WirdInitial) {
              return const Card(
                child: Padding(
                  padding: EdgeInsets.all(16),
                  child: Center(
                    child: CircularProgressIndicator(color: AppColors.primary),
                  ),
                ),
              );
            }
            if (state is WirdError) {
              return Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Text(state.message, style: AppTextStyles.body),
                ),
              );
            }
            final loaded = state as WirdLoaded;
            final today = loaded.today;
            final progress = today.progress;
            return InkWell(
              onTap: () => context.push(AppRouter.wird),
              borderRadius: BorderRadius.circular(16),
              child: Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        '${AppStrings.wirdFromTo} سورة ${today.fromSurahName} — آية ${today.fromAyah}، صفحة ${progress.fromPage}',
                        style: AppTextStyles.body,
                      ),
                      Text(
                        '${AppStrings.wirdTo} سورة ${today.toSurahName} — آية ${today.toAyah}، صفحة ${progress.toPage}',
                        style: AppTextStyles.body,
                      ),
                      const SizedBox(height: 12),
                      LinearProgressIndicator(
                        value: progress.progressFraction,
                        backgroundColor:
                            Theme.of(context).brightness == Brightness.dark
                            ? AppColors.darkSurfaceLight
                            : AppColors.cream,
                        color: AppColors.primary,
                        minHeight: 8,
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'وصلت لصفحة ${progress.lastPageReached < progress.fromPage ? progress.fromPage - 1 : progress.lastPageReached} '
                        'من ${progress.toPage} — '
                        '${(progress.progressFraction * 100).round()}%',
                        style: AppTextStyles.bodyMuted,
                      ),
                      const SizedBox(height: 8),
                      Text(
                        '${AppStrings.lastPosition}: '
                        'صفحة ${progress.lastPageReached}، آية ${progress.lastAyah}',
                        style: AppTextStyles.bodyMuted,
                      ),
                      const SizedBox(height: 8),
                      Text(
                        '${AppStrings.previousWirds}: ${today.previousCompletedCount} — '
                        '${AppStrings.upcomingWirds}: ${today.upcomingCount}',
                        style: AppTextStyles.bodyMuted,
                      ),
                      const SizedBox(height: 16),
                      Row(
                        children: [
                          Expanded(
                            child: PrimaryButton(
                              label: AppStrings.continueReading,
                              onPressed: () => context.push(
                                AppRouter.mushaf,
                                extra: progress.lastPageReached.clamp(
                                  progress.fromPage,
                                  progress.toPage,
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: PrimaryButton(
                              label: AppStrings.finishedReading,
                              enabled: loaded.canComplete,
                              onPressed: loaded.canComplete
                                  ? () =>
                                        context.read<WirdCubit>().completeWird()
                                  : null,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ],
    );
  }
}
