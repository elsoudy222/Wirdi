import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/constants/app_strings.dart';
import '../../../../core/di/injection.dart';
import '../../../../core/routes/app_router.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../data/models/mushaf_page.dart';
import '../cubit/mushaf_cubit.dart';

// صفحة الإشارات المرجعية: صفحات حفظها المستخدم من المصحف.
// الضغط على صفحة يفتحها في المصحف، والمسح (زر الحذف) يزيلها.
class BookmarksPage extends StatefulWidget {
  const BookmarksPage({super.key});

  @override
  State<BookmarksPage> createState() => _BookmarksPageState();
}

class _BookmarksPageState extends State<BookmarksPage> {
  late final MushafCubit _cubit;
  late Future<List<MushafPage>> _bookmarksFuture;
  late Future<Map<int, String>> _namesFuture;

  @override
  void initState() {
    super.initState();
    _cubit = sl<MushafCubit>();
    _bookmarksFuture = _cubit.getBookmarkedPages();
    _namesFuture = _cubit.getSurahNames();
  }

  @override
  void dispose() {
    _cubit.close();
    super.dispose();
  }

  void _refresh() {
    setState(() {
      _bookmarksFuture = _cubit.getBookmarkedPages();
    });
  }

  Future<void> _delete(int page) async {
    await _cubit.removeBookmark(page);
    _refresh();
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text(AppStrings.bookmarkRemoved)),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider<MushafCubit>.value(
      value: _cubit,
      child: Scaffold(
        appBar: AppBar(title: const Text(AppStrings.bookmarksTitle)),
        body: FutureBuilder<List<MushafPage>>(
          future: _bookmarksFuture,
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const Center(
                child: CircularProgressIndicator(color: AppColors.primary),
              );
            }
            final pages = snapshot.data ?? [];
            if (pages.isEmpty) {
              return Center(
                child: Padding(
                  padding: const EdgeInsets.all(24),
                  child: Text(
                    AppStrings.noBookmarks,
                    style: AppTextStyles.body,
                    textAlign: TextAlign.center,
                  ),
                ),
              );
            }
            return FutureBuilder<Map<int, String>>(
              future: _namesFuture,
              builder: (context, namesSnapshot) {
                final names = namesSnapshot.data ?? {};
                return ListView.builder(
                  itemCount: pages.length,
                  itemBuilder: (context, index) {
                    final info = pages[index];
                    return Dismissible(
                      key: ValueKey(info.page),
                      direction: DismissDirection.endToStart,
                      background: Container(
                        color: AppColors.error,
                        alignment: Alignment.centerLeft,
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        child: const Icon(Icons.delete, color: Colors.white),
                      ),
                      onDismissed: (_) => _delete(info.page),
                      child: ListTile(
                        leading: CircleAvatar(
                          backgroundColor: AppColors.ayahCircle,
                          child: Text(
                            '${info.page}',
                            style: AppTextStyles.body.copyWith(
                              color: AppColors.primary,
                            ),
                          ),
                        ),
                        title: Text(
                          'صفحة ${info.page} — الجزء ${info.juz}',
                          style: AppTextStyles.body,
                        ),
                        subtitle: Text(
                          'من سورة ${names[info.firstSurah] ?? ''} آية ${info.firstAyah} '
                          'إلى سورة ${names[info.lastSurah] ?? ''} آية ${info.lastAyah}',
                          style: AppTextStyles.bodyMuted,
                        ),
                        trailing: IconButton(
                          icon: const Icon(Icons.delete_outline),
                          tooltip: AppStrings.bookmarkDelete,
                          onPressed: () => _delete(info.page),
                        ),
                        onTap: () => context.push(
                          AppRouter.mushaf,
                          extra: info.page,
                        ),
                      ),
                    );
                  },
                );
              },
            );
          },
        ),
      ),
    );
  }
}
