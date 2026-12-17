import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/constants/app_strings.dart';
import '../../../../core/di/injection.dart';
import '../../../../core/routes/app_router.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../data/repositories/adhkar_repository.dart';

/// أذكاري المفضلة (M3): قائمة الأذكار المحفوظة بالقلب،
/// والضغط على أي منها يفتح بابه.
class AdhkarFavoritesPage extends StatelessWidget {
  const AdhkarFavoritesPage({super.key});

  @override
  Widget build(BuildContext context) {
    final repository = sl<AdhkarRepository>();
    return Scaffold(
      appBar: AppBar(title: const Text(AppStrings.adhkarFavorites)),
      body: FutureBuilder(
        future: repository.getCategories(),
        builder: (context, snapshot) {
          final categories = snapshot.data;
          if (categories == null) {
            return const Center(
              child: CircularProgressIndicator(color: AppColors.primary),
            );
          }
          final favorites = repository.favorites;
          final entries = <({String title, String text, String id})>[];
          for (final category in categories) {
            for (var i = 0; i < category.items.length; i++) {
              if (favorites.contains('${category.id}:$i')) {
                entries.add((
                  title: category.title,
                  text: category.items[i].text,
                  id: category.id,
                ));
              }
            }
          }
          if (entries.isEmpty) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Text(
                  AppStrings.adhkarNoFavorites,
                  textAlign: TextAlign.center,
                  style: AppTextStyles.bodyMuted,
                ),
              ),
            );
          }
          return ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: entries.length,
            itemBuilder: (context, index) {
              final entry = entries[index];
              return Card(
                child: ListTile(
                  leading: const Icon(Icons.favorite, color: AppColors.gold),
                  title: Text(
                    entry.text,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: AppTextStyles.body,
                  ),
                  subtitle: Text(entry.title, style: AppTextStyles.caption),
                  onTap: () =>
                      context.push(AppRouter.adhkarCategory, extra: entry.id),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
