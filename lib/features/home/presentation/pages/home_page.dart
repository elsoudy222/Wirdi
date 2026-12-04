import 'package:flutter/material.dart';

import '../../../../core/constants/app_strings.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/widgets/primary_button.dart';
import '../../../../core/widgets/section_header.dart';
import '../../../../core/widgets/wirdi_logo.dart';

/// Home placeholder (M0), following the approved design:
/// prayer-times section at the very top, then the current-wird card.
/// Times and progress below are placeholders — M1/M2 replace them
/// with the adhan calculation and the real Wird repository.
class HomePage extends StatelessWidget {
  const HomePage({super.key});

  // Placeholder prayer times (M1: replace with Prayer feature data).
  static const List<({String name, String time})> _prayerTimes = [
    (name: 'الفجر', time: '05:12'),
    (name: 'الشروق', time: '06:40'),
    (name: 'الظهر', time: '11:58'),
    (name: 'العصر', time: '15:02'),
    (name: 'المغرب', time: '17:28'),
    (name: 'العشاء', time: '18:48'),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const WirdiLogo(small: true)),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const SectionHeader(title: AppStrings.prayerTimes),
          const SizedBox(height: 8),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '${AppStrings.nextPrayer}: العصر',
                    style: AppTextStyles.title,
                  ),
                  const SizedBox(height: 4),
                  const Text(
                    'متبقي عليها 1:24 — الأوقات أدناه تجريبية في M0',
                    style: TextStyle(color: AppColors.textMuted),
                  ),
                  const SizedBox(height: 12),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: _prayerTimes
                        .map(
                          (p) => Chip(
                            label: Text('${p.name} ${p.time}'),
                            backgroundColor: AppColors.cream,
                          ),
                        )
                        .toList(),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 24),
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
                          onPressed: () {},
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: PrimaryButton(
                          label: AppStrings.finishedReading,
                          enabled: false,
                          onPressed: null,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Text(
                    AppStrings.placeholderNote,
                    style: AppTextStyles.caption,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
