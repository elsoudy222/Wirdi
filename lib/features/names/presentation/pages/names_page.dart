import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/constants/app_strings.dart';
import '../../../../core/di/injection.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../data/models/allah_name.dart';
import '../cubit/names_cubit.dart';

/// شاشة أسماء الله الحسنى (M3): شبكة الأسماء الـ99 مع البحث،
/// والضغط على أي اسم يعرض معناه مع زر نسخ للمشاركة.
class NamesPage extends StatelessWidget {
  const NamesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider<NamesCubit>(
      create: (_) => sl<NamesCubit>()..load(),
      child: const _NamesView(),
    );
  }
}

class _NamesView extends StatelessWidget {
  const _NamesView();

  void _showName(BuildContext context, AllahName name) {
    showModalBottomSheet<void>(
      context: context,
      builder: (sheetContext) => Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              name.name,
              style: AppTextStyles.mushaf.copyWith(
                fontSize: 40,
                color: AppColors.primary,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              name.meaning,
              textAlign: TextAlign.center,
              style: AppTextStyles.body,
            ),
            const SizedBox(height: 16),
            OutlinedButton.icon(
              onPressed: () async {
                await Clipboard.setData(
                  ClipboardData(text: '${name.name}: ${name.meaning}'),
                );
                if (sheetContext.mounted) {
                  Navigator.pop(sheetContext);
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text(AppStrings.copiedForShare)),
                  );
                }
              },
              icon: const Icon(Icons.share),
              label: const Text(AppStrings.shareText),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text(AppStrings.namesTitle)),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
            child: Column(
              children: [
                Text(
                  AppStrings.namesIntro,
                  textAlign: TextAlign.center,
                  style: AppTextStyles.mushaf.copyWith(fontSize: 22),
                ),
                const SizedBox(height: 12),
                TextField(
                  onChanged: (value) =>
                      context.read<NamesCubit>().search(value),
                  decoration: InputDecoration(
                    hintText: AppStrings.namesSearchHint,
                    prefixIcon: const Icon(Icons.search),
                    filled: true,
                    fillColor: Theme.of(context).cardTheme.color,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide.none,
                    ),
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: BlocBuilder<NamesCubit, NamesState>(
              builder: (context, state) {
                if (state is NamesLoading) {
                  return const Center(
                    child: CircularProgressIndicator(color: AppColors.primary),
                  );
                }
                if (state is NamesError) {
                  return Center(
                    child: Text(state.message, style: AppTextStyles.body),
                  );
                }
                final names = (state as NamesLoaded).names;
                if (names.isEmpty) {
                  return Center(
                    child: Text(
                      AppStrings.adhkarNoResults,
                      style: AppTextStyles.bodyMuted,
                    ),
                  );
                }
                return GridView.builder(
                  padding: const EdgeInsets.all(16),
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 3,
                    crossAxisSpacing: 12,
                    mainAxisSpacing: 12,
                    childAspectRatio: 0.95,
                  ),
                  itemCount: names.length,
                  itemBuilder: (context, index) {
                    final name = names[index];
                    return InkWell(
                      onTap: () => _showName(context, name),
                      borderRadius: BorderRadius.circular(16),
                      child: Card(
                        margin: EdgeInsets.zero,
                        child: Padding(
                          padding: const EdgeInsets.all(8),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                '${name.number}',
                                style: AppTextStyles.caption.copyWith(
                                  color: AppColors.gold,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Flexible(
                                child: Text(
                                  name.name,
                                  textAlign: TextAlign.center,
                                  style: AppTextStyles.mushaf.copyWith(
                                    fontSize: 20,
                                    height: 1.4,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
