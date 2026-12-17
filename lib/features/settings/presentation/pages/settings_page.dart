import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/constants/app_strings.dart';
import '../../../../core/routes/app_router.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../auth/presentation/cubit/auth_cubit.dart';
import '../../../auth/presentation/cubit/auth_state.dart';
import '../../../prayer/presentation/cubit/prayer_cubit.dart';
import '../../data/models/app_settings.dart';
import '../cubit/settings_cubit.dart';

/// شاشة الإعدادات (M3): حجم الخط، المظهر (فاتح/داكن/داكن ليلًا
/// فقط/تلقائي)، تعديل التاريخ الهجري، وتسجيل الخروج.
/// كل الإعدادات تُحفظ محليًا وتُطبق فورًا.
class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text(AppStrings.settingsTitle)),
      body: BlocListener<AuthCubit, AuthState>(
        listener: (context, state) {
          if (state is AuthUnauthenticated) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text(AppStrings.signOutDone)),
            );
            context.go(AppRouter.home);
          }
        },
        child: BlocBuilder<SettingsCubit, SettingsState>(
          builder: (context, state) {
            final settings = state.settings;
            final isDark = Theme.of(context).brightness == Brightness.dark;
            return ListView(
              padding: const EdgeInsets.all(16),
              children: [
                // حجم الخط.
                Text(
                  AppStrings.settingsFontSize,
                  style: AppTextStyles.headline,
                ),
                const SizedBox(height: 8),
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(12),
                    child: Wrap(
                      spacing: 8,
                      children: AppFontSize.values.map((size) {
                        final selected = size == settings.fontSize;
                        return ChoiceChip(
                          label: Text(size.arabicName),
                          selected: selected,
                          selectedColor: AppColors.primary,
                          labelStyle: AppTextStyles.body.copyWith(
                            color: selected
                                ? Colors.white
                                : isDark
                                ? AppColors.textOnDark
                                : AppColors.textDark,
                          ),
                          onSelected: (_) =>
                              context.read<SettingsCubit>().setFontSize(size),
                        );
                      }).toList(),
                    ),
                  ),
                ),
                const SizedBox(height: 24),
                // المظهر.
                Text(AppStrings.settingsTheme, style: AppTextStyles.headline),
                const SizedBox(height: 8),
                Card(
                  child: RadioGroup<AppThemeChoice>(
                    groupValue: settings.themeChoice,
                    onChanged: (value) {
                      if (value != null) {
                        context.read<SettingsCubit>().setThemeChoice(value);
                      }
                    },
                    child: Column(
                      children: AppThemeChoice.values.map((choice) {
                        return RadioListTile<AppThemeChoice>(
                          value: choice,
                          activeColor: AppColors.primary,
                          title: Text(
                            choice.arabicName,
                            style: AppTextStyles.body,
                          ),
                          subtitle: choice == AppThemeChoice.nightOnly
                              ? Text(
                                  AppStrings.settingsNightOnlyNote,
                                  style: AppTextStyles.caption,
                                )
                              : null,
                        );
                      }).toList(),
                    ),
                  ),
                ),
                const SizedBox(height: 24),
                // تعديل التاريخ الهجري.
                Text(
                  AppStrings.settingsHijriAdjust,
                  style: AppTextStyles.headline,
                ),
                const SizedBox(height: 8),
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(12),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          AppStrings.hijriAdjustNote,
                          style: AppTextStyles.bodyMuted,
                        ),
                        const SizedBox(height: 12),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            IconButton(
                              icon: const Icon(Icons.remove_circle_outline),
                              onPressed: settings.hijriAdjustDays > -2
                                  ? () => _setHijri(
                                      context,
                                      settings.hijriAdjustDays - 1,
                                    )
                                  : null,
                            ),
                            Text(
                              settings.hijriAdjustDays > 0
                                  ? '+${settings.hijriAdjustDays}'
                                  : '${settings.hijriAdjustDays}',
                              style: AppTextStyles.headline,
                            ),
                            IconButton(
                              icon: const Icon(Icons.add_circle_outline),
                              onPressed: settings.hijriAdjustDays < 2
                                  ? () => _setHijri(
                                      context,
                                      settings.hijriAdjustDays + 1,
                                    )
                                  : null,
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 24),
                BlocBuilder<AuthCubit, AuthState>(
                  builder: (context, authState) {
                    if (authState is! AuthAuthenticated) {
                      return const SizedBox.shrink();
                    }
                    return Card(
                      child: ListTile(
                        leading: const Icon(
                          Icons.logout,
                          color: AppColors.error,
                        ),
                        title: Text(
                          AppStrings.signOut,
                          style: AppTextStyles.body,
                        ),
                        onTap: () => context.read<AuthCubit>().signOut(),
                      ),
                    );
                  },
                ),
              ],
            );
          },
        ),
      ),
    );
  }

  /// تغيير تعديل الهجري وتحديث مواقيت الصلاة لعرض التاريخ الجديد.
  void _setHijri(BuildContext context, int value) {
    context.read<SettingsCubit>().setHijriAdjust(value);
    try {
      context.read<PrayerCubit>().load();
    } catch (_) {
      // قد لا يكون PrayerCubit متاحًا في عرض مستقل.
    }
  }
}
