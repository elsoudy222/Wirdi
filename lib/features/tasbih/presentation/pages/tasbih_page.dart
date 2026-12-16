import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/constants/app_strings.dart';
import '../../../../core/di/injection.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../daily/data/models/daily_checklist.dart';
import '../../../daily/presentation/cubit/daily_cubit.dart';
import '../../data/repositories/tasbih_repository.dart';
import '../cubit/tasbih_cubit.dart';

/// شاشة المسبحة (M3): أذكار جاهزة، أهداف ٣٣/١٠٠/١٠٠٠/بلا حد،
/// عدّاد كبير بالضغط، ومجموع الجلسة والمجموع الكلي محفوظان محليًا.
/// بلوغ ١٠٠ يعلّم بند «مسبحة ١٠٠» في قائمة وردك اليوم.
class TasbihPage extends StatelessWidget {
  const TasbihPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider<TasbihCubit>(
      create: (_) => sl<TasbihCubit>(),
      child: const _TasbihView(),
    );
  }
}

class _TasbihView extends StatelessWidget {
  const _TasbihView();

  String _targetLabel(int target) => target == 0 ? '∞' : '$target';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text(AppStrings.tasbihTitle)),
      body: BlocConsumer<TasbihCubit, TasbihState>(
        listenWhen: (previous, current) =>
            !previous.targetJustReached && current.targetJustReached,
        listener: (context, state) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text(AppStrings.tasbihTargetReached)),
          );
          if (state.sessionCount >= 100) {
            try {
              context.read<DailyCubit>().markChecklistItem(
                DailyChecklistItem.tasbih100,
              );
            } catch (_) {
              // الشاشة قد تُعرض مستقلة في الاختبارات دون DailyCubit.
            }
          }
        },
        builder: (context, state) {
          return Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                // اختيار الذكر.
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  alignment: WrapAlignment.center,
                  children: tasbihPhrases.map((phrase) {
                    final selected = phrase == state.phrase;
                    return ChoiceChip(
                      label: Text(phrase),
                      selected: selected,
                      selectedColor: AppColors.primary,
                      labelStyle: AppTextStyles.body.copyWith(
                        color: selected
                            ? Colors.white
                            : Theme.of(context).brightness == Brightness.dark
                            ? AppColors.textOnDark
                            : AppColors.textDark,
                      ),
                      onSelected: (_) =>
                          context.read<TasbihCubit>().setPhrase(phrase),
                    );
                  }).toList(),
                ),
                const SizedBox(height: 16),
                // اختيار الهدف.
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      '${AppStrings.tasbihTarget}:',
                      style: AppTextStyles.bodyMuted,
                    ),
                    const SizedBox(width: 8),
                    ...tasbihTargets.map((target) {
                      final selected = target == state.target;
                      return Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 4),
                        child: ChoiceChip(
                          label: Text(_targetLabel(target)),
                          selected: selected,
                          selectedColor: AppColors.gold,
                          labelStyle: AppTextStyles.body.copyWith(
                            color: selected
                                ? Colors.white
                                : Theme.of(context).brightness ==
                                      Brightness.dark
                                ? AppColors.textOnDark
                                : AppColors.textDark,
                          ),
                          onSelected: (_) =>
                              context.read<TasbihCubit>().setTarget(target),
                        ),
                      );
                    }),
                  ],
                ),
                const Spacer(),
                // العدّاد الكبير: الضغط في أي مكان عليه يعدّ.
                InkWell(
                  onTap: () => context.read<TasbihCubit>().tap(),
                  customBorder: const CircleBorder(),
                  child: Container(
                    width: 240,
                    height: 240,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: AppColors.primary,
                      border: Border.all(color: AppColors.gold, width: 4),
                    ),
                    alignment: Alignment.center,
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          state.phrase,
                          textAlign: TextAlign.center,
                          style: AppTextStyles.mushaf.copyWith(
                            fontSize: 26,
                            color: Colors.white,
                          ),
                        ),
                        Text(
                          '${state.sessionCount}',
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 56,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        if (state.hasTarget)
                          Text(
                            '${AppStrings.tasbihTarget}: ${state.target}',
                            style: const TextStyle(color: Colors.white70),
                          ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                Text(AppStrings.tasbihTapHint, style: AppTextStyles.bodyMuted),
                if (state.hasTarget) ...[
                  const SizedBox(height: 12),
                  LinearProgressIndicator(
                    value: state.progress,
                    backgroundColor:
                        Theme.of(context).brightness == Brightness.dark
                        ? AppColors.darkSurfaceLight
                        : AppColors.cream,
                    color: AppColors.gold,
                    minHeight: 8,
                  ),
                ],
                const Spacer(),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      '${AppStrings.tasbihSession}: ${state.sessionCount}',
                      style: AppTextStyles.body,
                    ),
                    Text(
                      '${AppStrings.tasbihLifetime}: ${state.lifetimeForPhrase}',
                      style: AppTextStyles.body,
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                OutlinedButton.icon(
                  onPressed: () => context.read<TasbihCubit>().resetSession(),
                  icon: const Icon(Icons.restart_alt),
                  label: const Text(AppStrings.tasbihResetSession),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
