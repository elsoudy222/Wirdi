import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/constants/app_strings.dart';
import '../../../../core/routes/app_router.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/widgets/section_header.dart';
import '../cubit/daily_cubit.dart';

/// بطاقات المحتوى اليومي في الرئيسية (M3): آية اليوم، حديث اليوم،
/// اسم من أسماء الله، دعاء اليوم، ورسالة من القرآن — ثابتة طوال
/// اليوم وتتبدل كل يوم، وقابلة للمشاركة كنص (نسخ للحافظة).
class DailyCards extends StatelessWidget {
  const DailyCards({super.key});

  Future<void> _share(BuildContext context, String text) async {
    await Clipboard.setData(ClipboardData(text: text));
    if (context.mounted) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text(AppStrings.copiedForShare)));
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<DailyCubit, DailyState>(
      builder: (context, state) {
        final content = state.content;
        if (content == null) {
          if (state.error != null) {
            return Text(state.error!, style: AppTextStyles.bodyMuted);
          }
          return const SizedBox.shrink();
        }
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SectionHeader(title: AppStrings.dailyCardsTitle),
            const SizedBox(height: 8),
            _DailyCard(
              title: AppStrings.dailyVerse,
              icon: Icons.menu_book,
              body: content.verse.text,
              footer: content.verse.reference,
              isQuran: true,
              onShare: () => _share(
                context,
                '${content.verse.text}\n— ${content.verse.reference}',
              ),
            ),
            _DailyCard(
              title: AppStrings.dailyHadith,
              icon: Icons.format_quote,
              body: content.hadith.text,
              footer: content.hadith.source,
              onShare: () => _share(
                context,
                '${content.hadith.text}\n— ${content.hadith.source}',
              ),
            ),
            _DailyCard(
              title: AppStrings.dailyName,
              icon: Icons.auto_awesome,
              body: content.name.name,
              footer: content.name.meaning,
              isQuran: true,
              onTap: () => context.push(AppRouter.names),
              onShare: () => _share(
                context,
                '${content.name.name}\n${content.name.meaning}',
              ),
            ),
            _DailyCard(
              title: AppStrings.dailyDua,
              icon: Icons.volunteer_activism,
              body: content.dua.text,
              footer: content.dua.source,
              onShare: () => _share(
                context,
                '${content.dua.text}\n— ${content.dua.source}',
              ),
            ),
            _DailyCard(
              title: AppStrings.dailyMessage,
              icon: Icons.markunread_mailbox,
              body: content.message.text,
              footer: content.message.reflection == null
                  ? content.message.reference
                  : '${content.message.reflection}\n— ${content.message.reference}',
              isQuran: true,
              onShare: () => _share(
                context,
                '${content.message.text}\n${content.message.reflection ?? ''}\n— ${content.message.reference}',
              ),
            ),
          ],
        );
      },
    );
  }
}

class _DailyCard extends StatelessWidget {
  const _DailyCard({
    required this.title,
    required this.icon,
    required this.body,
    required this.footer,
    required this.onShare,
    this.isQuran = false,
    this.onTap,
  });

  final String title;
  final IconData icon;
  final String body;
  final String footer;
  final VoidCallback onShare;
  final bool isQuran;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Icon(icon, color: AppColors.gold),
                  const SizedBox(width: 8),
                  Expanded(child: Text(title, style: AppTextStyles.title)),
                  IconButton(
                    icon: const Icon(Icons.share, size: 20),
                    tooltip: AppStrings.shareText,
                    onPressed: onShare,
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Text(
                body,
                textAlign: isQuran ? TextAlign.center : TextAlign.start,
                style: isQuran
                    ? AppTextStyles.mushaf.copyWith(fontSize: 22, height: 1.9)
                    : AppTextStyles.body.copyWith(height: 1.8),
              ),
              const SizedBox(height: 8),
              Text(footer, style: AppTextStyles.caption),
            ],
          ),
        ),
      ),
    );
  }
}
