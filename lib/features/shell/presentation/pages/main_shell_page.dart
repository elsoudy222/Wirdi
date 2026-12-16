import 'package:flutter/material.dart';

import '../../../../core/constants/app_strings.dart';
import '../../../adhkar/presentation/pages/adhkar_page.dart';
import '../../../home/presentation/pages/home_page.dart';
import '../../../more/presentation/pages/more_page.dart';
import '../../../mushaf/presentation/pages/mushaf_page.dart';
import '../../../wird/presentation/pages/wird_page.dart';

/// الهيكل الرئيسي (M3): تنقل سفلي بخمسة تبويبات —
/// الرئيسية، المصحف، الأذكار، الورد، المزيد.
/// كل تبويب يحتفظ بشاشته، والروابط المباشرة القديمة
/// (/mushaf، /wird، /prayer...) تظل تعمل كشاشات كاملة.
class MainShellPage extends StatefulWidget {
  const MainShellPage({super.key, this.initialTab = 0});

  /// التبويب المفتوح عند البدء (رابط /more يفتح تبويب المزيد).
  final int initialTab;

  @override
  State<MainShellPage> createState() => _MainShellPageState();
}

class _MainShellPageState extends State<MainShellPage> {
  late int _index = widget.initialTab;

  static const List<Widget> _tabs = [
    HomePage(),
    MushafPage(),
    AdhkarPage(),
    WirdPage(),
    MorePage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(index: _index, children: _tabs),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _index,
        onDestinationSelected: (index) => setState(() => _index = index),
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home),
            label: AppStrings.tabHome,
          ),
          NavigationDestination(
            icon: Icon(Icons.menu_book_outlined),
            selectedIcon: Icon(Icons.menu_book),
            label: AppStrings.tabMushaf,
          ),
          NavigationDestination(
            icon: Icon(Icons.favorite_border),
            selectedIcon: Icon(Icons.favorite),
            label: AppStrings.tabAdhkar,
          ),
          NavigationDestination(
            icon: Icon(Icons.auto_stories_outlined),
            selectedIcon: Icon(Icons.auto_stories),
            label: AppStrings.tabWird,
          ),
          NavigationDestination(
            icon: Icon(Icons.grid_view_outlined),
            selectedIcon: Icon(Icons.grid_view),
            label: AppStrings.tabMore,
          ),
        ],
      ),
    );
  }
}
