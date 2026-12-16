import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/constants/app_strings.dart';
import '../../../../core/routes/app_router.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/widgets/primary_button.dart';
import '../../../../core/widgets/section_header.dart';
import '../../data/models/wird_settings.dart';
import '../cubit/wird_cubit.dart';
import '../cubit/wird_state.dart';

// شاشة «الورد الحالي»: تفصيل ورد اليوم (من/إلى بالسور والآيات)،
// شريط تقدّم الختمة، عدّادا الأوراد السابقة والقادمة، زر الإتمام
// (مقفل حتى الوصول لنهاية الورد)، وقسم إعداد الورد (النمط +
// الكمية) مع حساب مدة الختمة «تختم في N يوم».
class WirdPage extends StatefulWidget {
  const WirdPage({super.key});

  @override
  State<WirdPage> createState() => _WirdPageState();
}

class _WirdPageState extends State<WirdPage> {
  WirdMode _selectedMode = WirdMode.pages;
  int _selectedAmount = 20;
  bool _settingsDirty = false;

  // خيارات الكمية حسب النمط (قيم معقولة لكل نمط).
  List<int> get _amountOptions {
    return switch (_selectedMode) {
      WirdMode.pages => [5, 10, 20, 30, 40],
      WirdMode.ahzab => [1, 2, 3, 4, 6],
      WirdMode.ajzaa => [1, 2, 3],
    };
  }

  void _applySettingsToSelection(WirdSettings settings) {
    if (_settingsDirty) return;
    _selectedMode = settings.mode;
    _selectedAmount = settings.amount;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text(AppStrings.wirdTitle)),
      body: BlocBuilder<WirdCubit, WirdState>(
        builder: (context, state) {
          if (state is WirdLoading || state is WirdInitial) {
            return const Center(
              child: CircularProgressIndicator(color: AppColors.primary),
            );
          }
          if (state is WirdError) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Text(
                  state.message,
                  style: AppTextStyles.body,
                  textAlign: TextAlign.center,
                ),
              ),
            );
          }
          final loaded = state as WirdLoaded;
          final today = loaded.today;
          final progress = today.progress;
          _applySettingsToSelection(today.settings);
          final previewSettings = WirdSettings(
            mode: _selectedMode,
            amount: _selectedAmount,
            startPage: today.settings.startPage,
          );

          return ListView(
            padding: const EdgeInsets.all(16),
            children: [
              // نطاق ورد اليوم.
              const SectionHeader(title: AppStrings.currentWird),
              const SizedBox(height: 8),
              Card(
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
                                  ? () {
                                      context.read<WirdCubit>().completeWird();
                                      ScaffoldMessenger.of(context)
                                          .showSnackBar(
                                            const SnackBar(
                                              content: Text(
                                                AppStrings.wirdCompletedToday,
                                              ),
                                            ),
                                          );
                                    }
                                  : null,
                            ),
                          ),
                        ],
                      ),
                      if (!loaded.canComplete && !progress.completed)
                        Padding(
                          padding: const EdgeInsets.only(top: 8),
                          child: Text(
                            AppStrings.wirdCompleteLocked,
                            style: AppTextStyles.bodyMuted,
                          ),
                        ),
                      if (progress.completed)
                        Padding(
                          padding: const EdgeInsets.only(top: 8),
                          child: Text(
                            AppStrings.wirdCompletedToday,
                            style: AppTextStyles.body.copyWith(
                              color: AppColors.primary,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 24),
              // تقدّم الختمة.
              const SectionHeader(title: AppStrings.wirdProgressLabel),
              const SizedBox(height: 8),
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      LinearProgressIndicator(
                        value: today.khatmaFraction,
                        backgroundColor:
                            Theme.of(context).brightness == Brightness.dark
                            ? AppColors.darkSurfaceLight
                            : AppColors.cream,
                        color: AppColors.gold,
                        minHeight: 8,
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'صفحة ${progress.toPage} من 604 — '
                        '${(today.khatmaFraction * 100).round()}%',
                        style: AppTextStyles.bodyMuted,
                      ),
                      const SizedBox(height: 8),
                      Text(
                        '${AppStrings.previousWirds}: ${today.previousCompletedCount}',
                        style: AppTextStyles.body,
                      ),
                      Text(
                        '${AppStrings.upcomingWirds}: ${today.upcomingCount}',
                        style: AppTextStyles.body,
                      ),
                      if (progress.toPage >= 604)
                        Padding(
                          padding: const EdgeInsets.only(top: 8),
                          child: Text(
                            AppStrings.khatmaComplete,
                            style: AppTextStyles.body.copyWith(
                              color: AppColors.primary,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 24),
              // إعداد الورد.
              const SectionHeader(title: AppStrings.wirdSetupTitle),
              const SizedBox(height: 8),
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Wrap(
                        spacing: 8,
                        children: WirdMode.values.map((mode) {
                          final selected = _selectedMode == mode;
                          return ChoiceChip(
                            label: Text(mode.arabicName),
                            selected: selected,
                            selectedColor: AppColors.primary,
                            labelStyle: AppTextStyles.body.copyWith(
                              color: selected
                                  ? Colors.white
                                  : Theme.of(context).brightness ==
                                        Brightness.dark
                                  ? AppColors.textOnDark
                                  : AppColors.textDark,
                            ),
                            onSelected: (_) {
                              setState(() {
                                _selectedMode = mode;
                                _selectedAmount = switch (mode) {
                                  WirdMode.pages => 20,
                                  WirdMode.ahzab => 2,
                                  WirdMode.ajzaa => 1,
                                };
                                _settingsDirty = true;
                              });
                            },
                          );
                        }).toList(),
                      ),
                      const SizedBox(height: 12),
                      Text(
                        '${AppStrings.wirdAmountLabel}: $_selectedAmount ${_selectedMode.arabicName}',
                        style: AppTextStyles.body,
                      ),
                      Wrap(
                        spacing: 8,
                        children: _amountOptions.map((amount) {
                          final selected = _selectedAmount == amount;
                          return ChoiceChip(
                            label: Text('$amount'),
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
                            onSelected: (_) {
                              setState(() {
                                _selectedAmount = amount;
                                _settingsDirty = true;
                              });
                            },
                          );
                        }).toList(),
                      ),
                      const SizedBox(height: 12),
                      Text(
                        '${AppStrings.khatmaInDaysPrefix} '
                        '${previewSettings.khatmaDays} '
                        '${AppStrings.khatmaInDaysSuffix}',
                        style: AppTextStyles.body.copyWith(
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: 16),
                      PrimaryButton(
                        label: AppStrings.wirdSaveSettings,
                        onPressed: () {
                          context.read<WirdCubit>().updateSettings(
                            previewSettings,
                          );
                          setState(() => _settingsDirty = false);
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text(AppStrings.wirdSettingsSaved),
                            ),
                          );
                        },
                      ),
                    ],
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
