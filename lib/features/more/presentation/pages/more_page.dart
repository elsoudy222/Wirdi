import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/constants/app_strings.dart';
import '../../../../core/routes/app_router.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';

/// عنصر في فهرس «المزيد»: عنوان وأيقونة ومسار (أو قريبًا).
class _CatalogItem {
  const _CatalogItem({
    required this.title,
    required this.icon,
    this.route,
    this.extra,
  });

  final String title;
  final IconData icon;

  /// null يعني الميزة لم تُبنَ بعد وتظهر بعلامة «قريبًا».
  final String? route;
  final Object? extra;
}

class _CatalogGroup {
  const _CatalogGroup({required this.title, required this.items});

  final String title;
  final List<_CatalogItem> items;
}

/// فهرس الميزات كاملًا مجمعًا (M3): ما بُني يفتح شاشته،
/// وما لم يُبنَ بعد معلَّم بوضوح «قريبًا».
const List<_CatalogGroup> _catalog = [
  _CatalogGroup(
    title: AppStrings.moreGroupQuran,
    items: [
      _CatalogItem(
        title: AppStrings.featureMushaf,
        icon: Icons.menu_book,
        route: AppRouter.mushaf,
      ),
      _CatalogItem(
        title: AppStrings.featureBookmarks,
        icon: Icons.bookmark,
        route: AppRouter.bookmarks,
      ),
      _CatalogItem(
        title: AppStrings.featureWird,
        icon: Icons.auto_stories,
        route: AppRouter.wird,
      ),
      // التفسير موجود داخل المصحف (الضغط على الآية).
      _CatalogItem(
        title: AppStrings.featureTafsir,
        icon: Icons.comment,
        route: AppRouter.mushaf,
      ),
      _CatalogItem(title: AppStrings.featureRecitation, icon: Icons.headphones),
      _CatalogItem(title: AppStrings.featureQuranSearch, icon: Icons.search),
      _CatalogItem(title: AppStrings.featureKhatmaPlans, icon: Icons.flag),
    ],
  ),
  _CatalogGroup(
    title: AppStrings.moreGroupWorship,
    items: [
      _CatalogItem(
        title: AppStrings.featureAdhkar,
        icon: Icons.favorite,
        route: AppRouter.adhkar,
      ),
      _CatalogItem(
        title: AppStrings.featureMorningAdhkar,
        icon: Icons.wb_sunny,
        route: AppRouter.adhkarCategory,
        extra: 'morning',
      ),
      _CatalogItem(
        title: AppStrings.featureEveningAdhkar,
        icon: Icons.nightlight_round,
        route: AppRouter.adhkarCategory,
        extra: 'evening',
      ),
      _CatalogItem(
        title: AppStrings.featureTasbih,
        icon: Icons.fiber_manual_record,
        route: AppRouter.tasbih,
      ),
      _CatalogItem(
        title: AppStrings.featurePrayerTimes,
        icon: Icons.mosque,
        route: AppRouter.prayer,
      ),
      _CatalogItem(
        title: AppStrings.featureQibla,
        icon: Icons.explore,
        route: AppRouter.qibla,
      ),
      _CatalogItem(
        title: AppStrings.featureNames,
        icon: Icons.auto_awesome,
        route: AppRouter.names,
      ),
      _CatalogItem(
        title: AppStrings.featureDuas,
        icon: Icons.volunteer_activism,
      ),
      _CatalogItem(title: AppStrings.featureZakat, icon: Icons.calculate),
      _CatalogItem(
        title: AppStrings.featureHijriCalendar,
        icon: Icons.calendar_month,
      ),
    ],
  ),
  _CatalogGroup(
    title: AppStrings.moreGroupKnowledge,
    items: [
      _CatalogItem(title: AppStrings.featureHadith, icon: Icons.book),
      _CatalogItem(
        title: AppStrings.featureNawawi,
        icon: Icons.format_list_numbered,
      ),
      _CatalogItem(title: AppStrings.featureSeerah, icon: Icons.history),
      _CatalogItem(
        title: AppStrings.featureProphetsStories,
        icon: Icons.auto_stories,
      ),
      _CatalogItem(title: AppStrings.featureQuizzes, icon: Icons.quiz),
    ],
  ),
  _CatalogGroup(
    title: AppStrings.moreGroupMyDay,
    items: [
      _CatalogItem(
        title: AppStrings.featureDailyChecklist,
        icon: Icons.checklist,
        route: AppRouter.home,
      ),
      _CatalogItem(
        title: AppStrings.featureSettings,
        icon: Icons.settings,
        route: AppRouter.settings,
      ),
      _CatalogItem(
        title: AppStrings.featureProfile,
        icon: Icons.person,
        route: AppRouter.profile,
      ),
      _CatalogItem(title: AppStrings.featureHalaqat, icon: Icons.groups),
      _CatalogItem(
        title: AppStrings.featureLeaderboard,
        icon: Icons.emoji_events,
      ),
    ],
  ),
];

/// شاشة «المزيد» (M3): بحث في الميزات وفهرس مجمع ببلاطات،
/// بهوية وردي، والميزات القادمة معلَّمة «قريبًا».
class MorePage extends StatefulWidget {
  const MorePage({super.key});

  @override
  State<MorePage> createState() => _MorePageState();
}

class _MorePageState extends State<MorePage> {
  String _query = '';

  void _open(_CatalogItem item) {
    final route = item.route;
    if (route == null) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text(AppStrings.comingSoonNote)));
      return;
    }
    if (route == AppRouter.home) {
      context.go(AppRouter.home);
      return;
    }
    context.push(route, extra: item.extra);
  }

  @override
  Widget build(BuildContext context) {
    final query = _query.trim();
    final groups = _catalog
        .map(
          (group) => _CatalogGroup(
            title: group.title,
            items: query.isEmpty
                ? group.items
                : group.items
                      .where((item) => item.title.contains(query))
                      .toList(),
          ),
        )
        .where((group) => group.items.isNotEmpty)
        .toList();

    return Scaffold(
      appBar: AppBar(title: const Text(AppStrings.tabMore)),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
            child: TextField(
              onChanged: (value) => setState(() => _query = value),
              decoration: InputDecoration(
                hintText: AppStrings.moreSearchHint,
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
            child: groups.isEmpty
                ? Center(
                    child: Text(
                      AppStrings.moreNoResults,
                      style: AppTextStyles.bodyMuted,
                    ),
                  )
                : ListView(
                    padding: const EdgeInsets.all(16),
                    children: [
                      for (final group in groups) ...[
                        Text(group.title, style: AppTextStyles.headline),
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
                          itemCount: group.items.length,
                          itemBuilder: (context, index) {
                            final item = group.items[index];
                            final comingSoon = item.route == null;
                            return InkWell(
                              onTap: () => _open(item),
                              borderRadius: BorderRadius.circular(16),
                              child: Card(
                                margin: EdgeInsets.zero,
                                child: Stack(
                                  children: [
                                    Padding(
                                      padding: const EdgeInsets.all(8),
                                      child: Column(
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
                                        children: [
                                          Icon(
                                            item.icon,
                                            size: 32,
                                            color: comingSoon
                                                ? AppColors.textMuted
                                                : AppColors.primary,
                                          ),
                                          const SizedBox(height: 8),
                                          Flexible(
                                            child: Text(
                                              item.title,
                                              textAlign: TextAlign.center,
                                              style: AppTextStyles.body
                                                  .copyWith(
                                                    fontWeight: FontWeight.w700,
                                                    color: comingSoon
                                                        ? AppColors.textMuted
                                                        : null,
                                                  ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                    if (comingSoon)
                                      const PositionedDirectional(
                                        top: 6,
                                        end: 6,
                                        child: Chip(
                                          label: Text(
                                            AppStrings.comingSoon,
                                            style: TextStyle(fontSize: 10),
                                          ),
                                          visualDensity: VisualDensity.compact,
                                          backgroundColor: AppColors.gold,
                                          labelStyle: TextStyle(
                                            color: Colors.white,
                                          ),
                                        ),
                                      ),
                                  ],
                                ),
                              ),
                            );
                          },
                        ),
                        const SizedBox(height: 24),
                      ],
                    ],
                  ),
          ),
        ],
      ),
    );
  }
}
