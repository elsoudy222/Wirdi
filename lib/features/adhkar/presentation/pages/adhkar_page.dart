import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/constants/app_strings.dart';
import '../../../../core/di/injection.dart';
import '../../../../core/routes/app_router.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/widgets/section_header.dart';
import '../../data/models/adhkar_category.dart';
import '../cubit/adhkar_cubit.dart';
import '../widgets/adhkar_icon.dart';

/// شاشة الأذكار (M3): أبواب مختارة في الأعلى (الصباح، المساء،
/// بعد الصلاة، النوم...)، ثم كل أبواب حصن المسلم الـ132، مع بحث
/// في النصوص والأبواب ومدخل للمفضلة. كل البيانات أوفلاين.
class AdhkarPage extends StatelessWidget {
  const AdhkarPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider<AdhkarCubit>(
      create: (_) => sl<AdhkarCubit>()..load(),
      child: const _AdhkarView(),
    );
  }
}

class _AdhkarView extends StatelessWidget {
  const _AdhkarView();

  void _openCategory(BuildContext context, AdhkarCategory category) {
    context.push(AppRouter.adhkarCategory, extra: category.id);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text(AppStrings.adhkarTitle)),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
            child: TextField(
              onChanged: (value) => context.read<AdhkarCubit>().search(value),
              decoration: InputDecoration(
                hintText: AppStrings.adhkarSearchHint,
                prefixIcon: const Icon(Icons.search),
                filled: true,
                fillColor: Theme.of(context).cardTheme.color,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
          ),
          Expanded(
            child: BlocBuilder<AdhkarCubit, AdhkarState>(
              builder: (context, state) {
                if (state is AdhkarLoading) {
                  return const Center(
                    child: CircularProgressIndicator(color: AppColors.primary),
                  );
                }
                if (state is AdhkarError) {
                  return Center(
                    child: Text(state.message, style: AppTextStyles.body),
                  );
                }
                final loaded = state as AdhkarLoaded;
                if (loaded.isSearching) {
                  return _searchResults(context, loaded);
                }
                return ListView(
                  padding: const EdgeInsets.all(16),
                  children: [
                    // مدخل المفضلة.
                    Card(
                      child: ListTile(
                        leading: const Icon(
                          Icons.favorite,
                          color: AppColors.gold,
                        ),
                        title: Text(
                          AppStrings.adhkarFavorites,
                          style: AppTextStyles.body,
                        ),
                        trailing: Text(
                          '${loaded.favorites.length}',
                          style: AppTextStyles.bodyMuted,
                        ),
                        onTap: () => context.push(AppRouter.adhkarFavorites),
                      ),
                    ),
                    const SizedBox(height: 24),
                    const SectionHeader(title: AppStrings.adhkarFeatured),
                    const SizedBox(height: 8),
                    GridView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      gridDelegate:
                          const SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 3,
                            crossAxisSpacing: 12,
                            mainAxisSpacing: 12,
                            childAspectRatio: 0.92,
                          ),
                      itemCount: loaded.featured.length,
                      itemBuilder: (context, index) {
                        final category = loaded.featured[index];
                        return InkWell(
                          onTap: () => _openCategory(context, category),
                          borderRadius: BorderRadius.circular(16),
                          child: Card(
                            margin: EdgeInsets.zero,
                            child: Padding(
                              padding: const EdgeInsets.all(8),
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Icon(
                                    adhkarIcon(category.icon),
                                    size: 32,
                                    color: AppColors.primary,
                                  ),
                                  const SizedBox(height: 8),
                                  Flexible(
                                    child: Text(
                                      category.title,
                                      textAlign: TextAlign.center,
                                      style: AppTextStyles.body.copyWith(
                                        fontWeight: FontWeight.w700,
                                      ),
                                    ),
                                  ),
                                  Text(
                                    '${category.items.length}',
                                    style: AppTextStyles.caption,
                                  ),
                                ],
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                    const SizedBox(height: 24),
                    const SectionHeader(title: AppStrings.adhkarAllHisn),
                    const SizedBox(height: 8),
                    Card(
                      child: Column(
                        children: [
                          for (final category in loaded.hisn)
                            ListTile(
                              leading: const Icon(
                                Icons.auto_stories,
                                color: AppColors.primary,
                              ),
                              title: Text(
                                category.title,
                                style: AppTextStyles.body,
                              ),
                              trailing: Text(
                                '${category.items.length}',
                                style: AppTextStyles.bodyMuted,
                              ),
                              onTap: () => _openCategory(context, category),
                            ),
                        ],
                      ),
                    ),
                  ],
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _searchResults(BuildContext context, AdhkarLoaded state) {
    if (state.hits.isEmpty) {
      return Center(
        child: Text(AppStrings.adhkarNoResults, style: AppTextStyles.bodyMuted),
      );
    }
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: state.hits.length,
      itemBuilder: (context, index) {
        final hit = state.hits[index];
        return Card(
          child: ListTile(
            title: Text(
              hit.dhikr.text,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: AppTextStyles.body,
            ),
            subtitle: Text(hit.category.title, style: AppTextStyles.caption),
            onTap: () => _openCategory(context, hit.category),
          ),
        );
      },
    );
  }
}
