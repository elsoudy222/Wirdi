import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/constants/app_strings.dart';
import '../../../../core/di/injection.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../daily/data/models/daily_checklist.dart';
import '../../../daily/presentation/cubit/daily_cubit.dart';
import '../../data/models/adhkar_category.dart';
import '../../data/repositories/adhkar_repository.dart';
import '../cubit/adhkar_cubit.dart';

/// شاشة قراءة باب أذكار (M3): اضغط على البطاقة للعدّ التنازلي،
/// وعند إتمام تكرار الذكر ينتقل تلقائيًا للتالي. فيها تقدّم
/// (مثال ٣/١٧)، حجم خط قابل للتعديل، إعادة، مصدر، مفضلة، مشاركة.
///
/// إتمام أذكار الصباح/المساء يعلّم بندها في قائمة «وردك اليوم».
class AdhkarDetailPage extends StatelessWidget {
  const AdhkarDetailPage({super.key, required this.categoryId});

  final String categoryId;

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<AdhkarCategory?>(
      future: sl<AdhkarRepository>().getCategory(categoryId),
      builder: (context, snapshot) {
        final category = snapshot.data;
        if (category == null) {
          return Scaffold(
            appBar: AppBar(title: const Text(AppStrings.adhkarTitle)),
            body: Center(
              child: snapshot.connectionState == ConnectionState.waiting
                  ? const CircularProgressIndicator(color: AppColors.primary)
                  : Text(AppStrings.adhkarLoadError, style: AppTextStyles.body),
            ),
          );
        }
        return BlocProvider<AdhkarSessionCubit>(
          create: (_) => AdhkarSessionCubit(sl<AdhkarRepository>(), category),
          child: _AdhkarDetailView(category: category),
        );
      },
    );
  }
}

class _AdhkarDetailView extends StatelessWidget {
  const _AdhkarDetailView({required this.category});

  final AdhkarCategory category;

  void _onCompleted(BuildContext context) {
    // تعليم بند الصباح/المساء في قائمة اليوم (إن وُجد DailyCubit).
    try {
      final item = switch (category.id) {
        'morning' => DailyChecklistItem.morningAdhkar,
        'evening' => DailyChecklistItem.eveningAdhkar,
        _ => null,
      };
      if (item != null) {
        context.read<DailyCubit>().markChecklistItem(item);
      }
    } catch (_) {
      // الشاشة قد تُعرض مستقلة في الاختبارات دون DailyCubit.
    }
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(const SnackBar(content: Text(AppStrings.adhkarCompleted)));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(category.title),
        actions: [
          BlocBuilder<AdhkarSessionCubit, AdhkarSessionState>(
            builder: (context, state) {
              return IconButton(
                icon: Icon(
                  state.currentIsFavorite
                      ? Icons.favorite
                      : Icons.favorite_border,
                ),
                onPressed: () =>
                    context.read<AdhkarSessionCubit>().toggleFavorite(),
              );
            },
          ),
          IconButton(
            icon: const Icon(Icons.share),
            tooltip: AppStrings.shareText,
            onPressed: () async {
              final state = context.read<AdhkarSessionCubit>().state;
              await Clipboard.setData(
                ClipboardData(
                  text: '${state.current.text}\n— ${state.current.source}',
                ),
              );
              if (context.mounted) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text(AppStrings.copiedForShare)),
                );
              }
            },
          ),
        ],
      ),
      body: BlocConsumer<AdhkarSessionCubit, AdhkarSessionState>(
        listenWhen: (previous, current) =>
            !previous.completed && current.completed,
        listener: (context, state) => _onCompleted(context),
        builder: (context, state) {
          return Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                Row(
                  children: [
                    Text(
                      '${state.index + 1}/${state.total}',
                      style: AppTextStyles.title,
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: LinearProgressIndicator(
                        value: state.completed
                            ? 1
                            : (state.index + 1) / state.total,
                        backgroundColor:
                            Theme.of(context).brightness == Brightness.dark
                            ? AppColors.darkSurfaceLight
                            : AppColors.cream,
                        color: AppColors.gold,
                        minHeight: 8,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                Expanded(
                  child: InkWell(
                    onTap: () => context.read<AdhkarSessionCubit>().tap(),
                    borderRadius: BorderRadius.circular(16),
                    child: Card(
                      margin: EdgeInsets.zero,
                      child: Padding(
                        padding: const EdgeInsets.all(20),
                        child: Column(
                          children: [
                            Expanded(
                              child: SingleChildScrollView(
                                child: Text(
                                  state.current.text,
                                  textAlign: TextAlign.center,
                                  style: AppTextStyles.mushaf.copyWith(
                                    fontSize: 24 * state.fontScale,
                                    height: 1.9,
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(height: 12),
                            Text(
                              '${AppStrings.adhkarSourceLabel}: ${state.current.source}',
                              style: AppTextStyles.caption,
                            ),
                            const SizedBox(height: 12),
                            Container(
                              width: 84,
                              height: 84,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: state.completed
                                    ? AppColors.gold
                                    : AppColors.primary,
                              ),
                              alignment: Alignment.center,
                              child: state.completed
                                  ? const Icon(
                                      Icons.check,
                                      color: Colors.white,
                                      size: 40,
                                    )
                                  : Text(
                                      '${state.remaining}',
                                      style: const TextStyle(
                                        color: Colors.white,
                                        fontSize: 32,
                                        fontWeight: FontWeight.w700,
                                      ),
                                    ),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              state.completed
                                  ? AppStrings.adhkarCompleted
                                  : AppStrings.adhkarTapToCount,
                              style: AppTextStyles.bodyMuted,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    // حجم الخط: تصغير وتكبير.
                    Row(
                      children: [
                        Text(
                          AppStrings.adhkarFontSize,
                          style: AppTextStyles.bodyMuted,
                        ),
                        IconButton(
                          icon: const Icon(Icons.text_decrease),
                          onPressed: () => context
                              .read<AdhkarSessionCubit>()
                              .setFontScale(state.fontScale - 0.1),
                        ),
                        IconButton(
                          icon: const Icon(Icons.text_increase),
                          onPressed: () => context
                              .read<AdhkarSessionCubit>()
                              .setFontScale(state.fontScale + 0.1),
                        ),
                      ],
                    ),
                    OutlinedButton.icon(
                      onPressed: () =>
                          context.read<AdhkarSessionCubit>().restart(),
                      icon: const Icon(Icons.restart_alt),
                      label: const Text(AppStrings.adhkarRestart),
                    ),
                  ],
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
