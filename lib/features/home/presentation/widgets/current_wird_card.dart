import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/constants/app_strings.dart';
import '../../../../core/routes/app_router.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/widgets/primary_button.dart';
import '../../../../core/widgets/section_header.dart';

/// Current-wird card (M0 design, kept in M1).
///
/// "تابع قراءة الورد" opens the Mushaf screen; "أتممت القراءة" stays
/// locked until the last ayah of the wird is reached — real progress
/// tracking is wired in M2.
class CurrentWirdCard extends StatelessWidget {
  const CurrentWirdCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SectionHeader(title: AppStrings.currentWird),
        const SizedBox(height: 8),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'من سورة الفاتحة — آية 1، صفحة 1',
                  style: AppTextStyles.body,
                ),
                Text(
                  'إلى سورة البقرة — آية 141، صفحة 21',
                  style: AppTextStyles.body,
                ),
                const SizedBox(height: 12),
                const LinearProgressIndicator(
                  value: 0.7,
                  backgroundColor: AppColors.cream,
                  color: AppColors.primary,
                  minHeight: 8,
                ),
                const SizedBox(height: 8),
                Text(
                  'وصلت لصفحة 15 من 21 — 70%',
                  style: AppTextStyles.bodyMuted,
                ),
                const SizedBox(height: 8),
                Text(
                  '${AppStrings.lastPosition}: سورة البقرة — آية 95، صفحة 15',
                  style: AppTextStyles.bodyMuted,
                ),
                const SizedBox(height: 16),
                Row(
                  children: [
                    Expanded(
                      child: PrimaryButton(
                        label: AppStrings.continueReading,
                        onPressed: () => context.push(AppRouter.mushaf),
                      ),
                    ),
                    const SizedBox(width: 12),
                    const Expanded(
                      child: PrimaryButton(
                        label: AppStrings.finishedReading,
                        enabled: false,
                        onPressed: null,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
