import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/constants/app_strings.dart';
import '../../../../core/routes/app_router.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../data/models/daily_checklist.dart';
import '../cubit/daily_cubit.dart';

/// بطاقة «وردك اليوم» في الرئيسية (M3): قائمة يومية من خمسة
/// بنود مع التقدّم وسلسلة الالتزام. علامة الصح للتعليم اليدوي،
/// والضغط على البند يفتح ميزته (أذكار/مصحف/مسبحة).
class DailyChecklistCard extends StatelessWidget {
  const DailyChecklistCard({super.key});

  void _openFeature(BuildContext context, DailyChecklistItem item) {
    switch (item) {
      case DailyChecklistItem.morningAdhkar:
        context.push(AppRouter.adhkarCategory, extra: 'morning');
      case DailyChecklistItem.eveningAdhkar:
        context.push(AppRouter.adhkarCategory, extra: 'evening');
      case DailyChecklistItem.readPage:
        context.push(AppRouter.mushaf);
      case DailyChecklistItem.tasbih100:
        context.push(AppRouter.tasbih);
      case DailyChecklistItem.fivePrayers:
        // الصلوات تعليم يدوي فقط.
        context.read<DailyCubit>().toggleChecklistItem(item);
    }
  }

  IconData _iconFor(DailyChecklistItem item) {
    return switch (item) {
      DailyChecklistItem.morningAdhkar => Icons.wb_sunny,
      DailyChecklistItem.eveningAdhkar => Icons.nightlight_round,
      DailyChecklistItem.readPage => Icons.menu_book,
      DailyChecklistItem.fivePrayers => Icons.mosque,
      DailyChecklistItem.tasbih100 => Icons.fiber_manual_record,
    };
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<DailyCubit, DailyState>(
      builder: (context, state) {
        return Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        AppStrings.dailyChecklistTitle,
                        style: AppTextStyles.headline,
                      ),
                    ),
                    // سلسلة الالتزام.
                    Chip(
                      avatar: const Icon(
                        Icons.local_fire_department,
                        color: AppColors.gold,
                        size: 18,
                      ),
                      label: Text('${AppStrings.streakTitle}: ${state.streak}'),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    Expanded(
                      child: LinearProgressIndicator(
                        value: state.total == 0
                            ? 0
                            : state.doneCount / state.total,
                        backgroundColor:
                            Theme.of(context).brightness == Brightness.dark
                            ? AppColors.darkSurfaceLight
                            : AppColors.cream,
                        color: AppColors.gold,
                        minHeight: 8,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Text(
                      '${state.doneCount}/${state.total}',
                      style: AppTextStyles.title,
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                for (final item in DailyChecklistItem.values)
                  ListTile(
                    contentPadding: EdgeInsets.zero,
                    leading: Icon(
                      _iconFor(item),
                      color: state.done.contains(item)
                          ? AppColors.gold
                          : AppColors.primary,
                    ),
                    title: Text(
                      item.arabicName,
                      style: AppTextStyles.body.copyWith(
                        decoration: state.done.contains(item)
                            ? TextDecoration.lineThrough
                            : null,
                      ),
                    ),
                    trailing: Checkbox(
                      value: state.done.contains(item),
                      activeColor: AppColors.primary,
                      onChanged: (_) =>
                          context.read<DailyCubit>().toggleChecklistItem(item),
                    ),
                    onTap: () => _openFeature(context, item),
                  ),
                if (state.isComplete)
                  Text(
                    AppStrings.dailyChecklistComplete,
                    style: AppTextStyles.body.copyWith(
                      color: AppColors.gold,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
              ],
            ),
          ),
        );
      },
    );
  }
}
