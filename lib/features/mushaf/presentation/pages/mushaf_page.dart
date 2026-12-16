import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/constants/app_constants.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/di/injection.dart';
import '../../../../core/routes/app_router.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../daily/data/models/daily_checklist.dart';
import '../../../daily/presentation/cubit/daily_cubit.dart';
import '../../../wird/presentation/cubit/wird_cubit.dart';
import '../../data/models/ayah.dart';
import '../../data/models/surah_info.dart';
import '../cubit/mushaf_cubit.dart';
import '../cubit/mushaf_state.dart';
import '../widgets/mushaf_page_content.dart';

// شاشة المصحف (M2): صفحة عثمانية كلاسيكية متصلة، تمرير أفقي
// بين 604 صفحات، قفز لصفحة أو سورة، تفسير بالضغط على الآية،
// وقائمة بالضغطة المطوّلة (نسخ/مفضلة/تلاوة/تكرار).
//
// ملاحظة عن التقدّم: عند فتح كل صفحة نُبلّغ WirdCubit بآخر آية
// فيها، فيُحفظ «أبعد موضع» تلقائيًا — وهذا نصف شرط إتمام الورد.
class MushafPage extends StatelessWidget {
  const MushafPage({super.key, this.initialPage = 1});

  // الصفحة الأولى عند الفتح (من «تابع القراءة» أو الإشارات).
  final int initialPage;

  @override
  Widget build(BuildContext context) {
    return BlocProvider<MushafCubit>(
      create: (_) => sl<MushafCubit>()..loadPage(initialPage),
      child: _MushafView(initialPage: initialPage),
    );
  }
}

class _MushafView extends StatefulWidget {
  const _MushafView({required this.initialPage});

  final int initialPage;

  @override
  State<_MushafView> createState() => _MushafViewState();
}

class _MushafViewState extends State<_MushafView> {
  late final PageController _pageController;
  final TextEditingController _jumpController = TextEditingController();

  // آخر صفحة أبلغنا الورد عنها (حتى لا نكرر التبليغ عند كل
  // تحديث حالة كتفسير أو مفضلة).
  int _lastReportedPage = 0;
  // مفتاح التفسير المعروض حاليًا (حتى لا نعيد فتح الـ sheet).
  String? _shownTafsirKey;

  @override
  void initState() {
    super.initState();
    _pageController = PageController(initialPage: widget.initialPage - 1);
  }

  @override
  void dispose() {
    _pageController.dispose();
    _jumpController.dispose();
    super.dispose();
  }

  void _jumpToPage(int page) {
    if (page < 1 || page > AppConstants.mushafPageCount) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text(AppStrings.pageNumberInvalid)),
      );
      return;
    }
    _pageController.jumpToPage(page - 1);
    context.read<MushafCubit>().loadPage(page);
  }

  // فتح التفسير (نقرة على الآية): يطلب النص من الـ Cubit،
  // والـ sheet يظهر عند وصول الحالة عبر BlocListener.
  void _onTapAyah(Ayah ayah) {
    context.read<MushafCubit>().loadTafsir(ayah);
  }

  // قائمة الضغطة المطوّلة على آية.
  Future<void> _onLongPressAyah(Ayah ayah) async {
    final cubit = context.read<MushafCubit>();
    final state = cubit.state;
    final isFavourite =
        state is MushafLoaded && state.favourites.contains(ayah.key);
    final choice = await showModalBottomSheet<String>(
      context: context,
      builder: (sheetContext) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: const Icon(Icons.menu_book),
              title: const Text(AppStrings.tafsirTitle),
              onTap: () => Navigator.pop(sheetContext, 'tafsir'),
            ),
            ListTile(
              leading: const Icon(Icons.copy),
              title: const Text('نسخ الآية'),
              onTap: () => Navigator.pop(sheetContext, 'copy'),
            ),
            ListTile(
              leading: Icon(
                isFavourite ? Icons.favorite : Icons.favorite_border,
              ),
              title: Text(
                isFavourite ? AppStrings.favouriteRemoved : 'حفظ كمفضلة',
              ),
              onTap: () => Navigator.pop(sheetContext, 'favourite'),
            ),
            ListTile(
              leading: const Icon(Icons.play_arrow),
              title: const Text('تشغيل التلاوة'),
              onTap: () => Navigator.pop(sheetContext, 'recitation'),
            ),
            ListTile(
              leading: const Icon(Icons.repeat),
              title: const Text(AppStrings.repeatAyah),
              onTap: () => Navigator.pop(sheetContext, 'repeat_ayah'),
            ),
            ListTile(
              leading: const Icon(Icons.repeat_on),
              title: const Text(AppStrings.repeatRange),
              onTap: () => Navigator.pop(sheetContext, 'repeat_range'),
            ),
          ],
        ),
      ),
    );
    if (!mounted || choice == null) return;
    switch (choice) {
      case 'tafsir':
        cubit.loadTafsir(ayah);
      case 'copy':
        await Clipboard.setData(ClipboardData(text: ayah.text));
        if (mounted) {
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(const SnackBar(content: Text(AppStrings.ayahCopied)));
        }
      case 'favourite':
        await cubit.toggleFavourite(ayah);
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(
                isFavourite
                    ? AppStrings.favouriteRemoved
                    : AppStrings.favouriteAdded,
              ),
            ),
          );
        }
      case 'recitation':
        // التلاوة الصوتية تأتي في M3 — هنا رسالة فقط.
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text(AppStrings.recitationComing)),
          );
        }
      case 'repeat_ayah':
        await cubit.setRepeatAyah(ayah);
        if (mounted) {
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(const SnackBar(content: Text(AppStrings.repeatSet)));
        }
      case 'repeat_range':
        // النطاق: من هذه الآية إلى آخر آية في الصفحة الحالية.
        final current = cubit.state;
        if (current is MushafLoaded) {
          await cubit.setRepeatRange(ayah, current.lastAyah);
          if (mounted) {
            ScaffoldMessenger.of(
              context,
            ).showSnackBar(const SnackBar(content: Text(AppStrings.repeatSet)));
          }
        }
    }
  }

  // فهرس السور: قائمة للقفز لصفحة بداية أي سورة.
  Future<void> _showSurahList() async {
    final cubit = context.read<MushafCubit>();
    final surahs = await cubit.getSurahs();
    if (!mounted) return;
    final chosen = await showModalBottomSheet<SurahInfo>(
      context: context,
      isScrollControlled: true,
      builder: (sheetContext) => DraggableScrollableSheet(
        expand: false,
        initialChildSize: 0.7,
        builder: (_, scrollController) => Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(16),
              child: Text(
                AppStrings.surahListTitle,
                style: AppTextStyles.headline,
              ),
            ),
            Expanded(
              child: ListView.builder(
                controller: scrollController,
                itemCount: surahs.length,
                itemBuilder: (context, index) {
                  final surah = surahs[index];
                  return ListTile(
                    leading: CircleAvatar(
                      backgroundColor: AppColors.ayahCircle,
                      child: Text(
                        '${surah.number}',
                        style: AppTextStyles.body.copyWith(
                          color: AppColors.primary,
                        ),
                      ),
                    ),
                    title: Text(
                      'سورة ${surah.name}',
                      style: AppTextStyles.body,
                    ),
                    subtitle: Text(
                      '${surah.ayahCount} آية — صفحة ${surah.startPage}',
                      style: AppTextStyles.bodyMuted,
                    ),
                    onTap: () => Navigator.pop(sheetContext, surah),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
    if (chosen != null) _jumpToPage(chosen.startPage);
  }

  // ورقة التفسير: تُفتح عند وصول نص التفسير (أو خطئه) للحالة.
  //
  // تنبيه: الـ bottom sheet مسار (route) جديد، فسياقه ليس ابنًا
  // لـ BlocProvider<MushafCubit> في هذه الصفحة — لذلك نمرّر
  // الـ Cubit نفسه عبر BlocProvider.value داخل الـ sheet، وإلا
  // رمى BlocBuilder داخله «Could not find the correct
  // Provider<MushafCubit>» (خطأ ظهر عند المستخدم في 2026-12-04).
  void _maybeShowTafsir(MushafLoaded state) {
    final key = state.tafsirSurah == null
        ? null
        : '${state.tafsirSurah}:${state.tafsirAyah}';
    if (key == null || key == _shownTafsirKey) return;
    _shownTafsirKey = key;
    final surahName = state.surahNames[state.tafsirSurah] ?? '';
    final cubit = context.read<MushafCubit>();
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      builder: (sheetContext) => BlocProvider.value(
        value: cubit,
        child: DraggableScrollableSheet(
          expand: false,
          initialChildSize: 0.6,
          builder: (_, scrollController) => Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '${AppStrings.tafsirTitle} — سورة $surahName، آية ${state.tafsirAyah}',
                  style: AppTextStyles.headline,
                ),
                Text(AppStrings.tafsirMuyassar, style: AppTextStyles.bodyMuted),
                const SizedBox(height: 12),
                Expanded(
                  child: BlocBuilder<MushafCubit, MushafState>(
                    builder: (context, tafsirState) {
                      if (tafsirState is! MushafLoaded) {
                        return const SizedBox.shrink();
                      }
                      if (tafsirState.tafsirLoading) {
                        return const Center(
                          child: CircularProgressIndicator(
                            color: AppColors.primary,
                          ),
                        );
                      }
                      if (tafsirState.tafsirError != null) {
                        return Text(
                          tafsirState.tafsirError!,
                          style: AppTextStyles.body,
                        );
                      }
                      return SingleChildScrollView(
                        controller: scrollController,
                        child: Text(
                          tafsirState.tafsirText ?? '',
                          style: AppTextStyles.body.copyWith(height: 1.9),
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    ).whenComplete(() {
      _shownTafsirKey = null;
      if (mounted) context.read<MushafCubit>().clearTafsir();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(AppStrings.mushafTitle),
        actions: [
          BlocBuilder<MushafCubit, MushafState>(
            builder: (context, state) {
              final bookmarked = state is MushafLoaded && state.isBookmarked;
              return IconButton(
                icon: Icon(bookmarked ? Icons.bookmark : Icons.bookmark_border),
                tooltip: AppStrings.bookmarksTitle,
                onPressed: () => context.read<MushafCubit>().toggleBookmark(),
              );
            },
          ),
          IconButton(
            icon: const Icon(Icons.list),
            tooltip: AppStrings.surahListTitle,
            onPressed: _showSurahList,
          ),
          IconButton(
            icon: const Icon(Icons.bookmarks),
            tooltip: AppStrings.bookmarksTitle,
            onPressed: () => context.push(AppRouter.bookmarks),
          ),
        ],
      ),
      body: BlocListener<MushafCubit, MushafState>(
        listener: (context, state) {
          if (state is MushafLoaded) {
            // تبليغ الورد بأبعد موضع مرة واحدة لكل صفحة.
            if (state.page != _lastReportedPage) {
              _lastReportedPage = state.page;
              context.read<WirdCubit>().reportReadingProgress(
                surah: state.lastAyah.surah,
                ayah: state.lastAyah.number,
                page: state.page,
              );
              // M3: قراءة صفحة تعلّم بندها في قائمة «وردك اليوم».
              // محمي لأن الشاشة قد تُعرض مستقلة في الاختبارات
              // دون DailyCubit.
              try {
                context.read<DailyCubit>().markChecklistItem(
                  DailyChecklistItem.readPage,
                );
              } catch (_) {}
            }
            _maybeShowTafsir(state);
          }
        },
        child: Column(
          children: [
            // صف القفز لصفحة محددة.
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 4),
              child: Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: _jumpController,
                      keyboardType: TextInputType.number,
                      decoration: const InputDecoration(
                        labelText: AppStrings.pageNumberLabel,
                        border: OutlineInputBorder(),
                        isDense: true,
                      ),
                      onSubmitted: (value) {
                        final page = int.tryParse(value);
                        if (page != null) _jumpToPage(page);
                      },
                    ),
                  ),
                  const SizedBox(width: 8),
                  ElevatedButton(
                    onPressed: () {
                      final page = int.tryParse(_jumpController.text);
                      if (page != null) _jumpToPage(page);
                    },
                    child: const Text(AppStrings.goToPage),
                  ),
                ],
              ),
            ),
            Expanded(
              child: BlocBuilder<MushafCubit, MushafState>(
                builder: (context, state) {
                  if (state is MushafLoading || state is MushafInitial) {
                    return const Center(
                      child: CircularProgressIndicator(
                        color: AppColors.primary,
                      ),
                    );
                  }
                  if (state is MushafError) {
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
                  final loaded = state as MushafLoaded;
                  return PageView.builder(
                    controller: _pageController,
                    itemCount: AppConstants.mushafPageCount,
                    onPageChanged: (index) {
                      context.read<MushafCubit>().loadPage(index + 1);
                    },
                    itemBuilder: (context, index) {
                      // PageView يعرض الصفحة الحالية فقط من الحالة؛
                      // الصفحات المجاورة تُحمَّل عند التمرير إليها.
                      if (index + 1 != loaded.page) {
                        return Container(
                          color: Theme.of(context).brightness == Brightness.dark
                              ? AppColors.darkMushaf
                              : AppColors.mushafCream,
                        );
                      }
                      return MushafPageContent(
                        state: loaded,
                        onTapAyah: _onTapAyah,
                        onLongPressAyah: _onLongPressAyah,
                      );
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
