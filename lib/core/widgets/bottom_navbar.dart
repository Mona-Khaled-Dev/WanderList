import 'package:flutter/material.dart';

import '../../features/bucket_list/bucket_list.dart';
import '../../features/explore/explore_screen.dart';
import '../../features/home/home_screen.dart';
import '../../features/profile/profile_screen.dart';

class MainNavigationScreen extends StatefulWidget {
  /// Which tab to open first (0 Home, 1 Explore, 2 Bucket List, 3 Profile).
  final int initialTab;

  const MainNavigationScreen({super.key, this.initialTab = 0});

  /// The tab that is open now, so screens opened on top of it
  /// can highlight the same tab in their bottom bar.
  static int currentTab = 0;

  @override
  State<MainNavigationScreen> createState() => _MainNavigationScreenState();
}

class _MainNavigationScreenState extends State<MainNavigationScreen> {
  late int _selectedIndex = widget.initialTab;

  @override
  void initState() {
    super.initState();
    MainNavigationScreen.currentTab = widget.initialTab;
  }

  void _select(int index) {
    MainNavigationScreen.currentTab = index;
    setState(() => _selectedIndex = index);
  }

  @override
  Widget build(BuildContext context) {
    // Screens are rebuilt when switching tabs, so each one shows fresh data
    final screens = [
      HomeScreen(onTabTap: _select),
      const ExploreScreen(),
      const BucketListScreen(),
      const ProfileScreen(),
    ];

    return Scaffold(
      // The body changes based on the selected tab
      body: screens[_selectedIndex],
      bottomNavigationBar: AppBottomNav(
        currentIndex: _selectedIndex,
        onTap: _select,
      ),
    );
  }
}

/// The bottom bar shown on every screen after sign-in.
///
/// On the main screen it switches tabs. On screens opened on top of it
/// (details, budgets, settings...) tapping a tab goes back to that tab.
class AppBottomNav extends StatelessWidget {
  final int? currentIndex;
  final ValueChanged<int>? onTap;

  const AppBottomNav({super.key, this.currentIndex, this.onTap});

  void _goToTab(BuildContext context, int index) {
    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(
        builder: (context) => MainNavigationScreen(initialTab: index),
      ),
      (route) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    return BottomNavigationBar(
      // "fixed" keeps all 4 labels visible (with 4+ items Flutter
      // otherwise switches to the "shifting" style and hides them)
      type: BottomNavigationBarType.fixed,
      currentIndex: currentIndex ?? MainNavigationScreen.currentTab,
      onTap: onTap ?? (index) => _goToTab(context, index),
      items: const [
        BottomNavigationBarItem(
          icon: Icon(Icons.home_outlined),
          activeIcon: Icon(Icons.home),
          label: 'Home',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.explore_outlined),
          activeIcon: Icon(Icons.explore),
          label: 'Explore',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.bookmark_border),
          activeIcon: Icon(Icons.bookmark),
          label: 'Bucket List',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.person_outline),
          activeIcon: Icon(Icons.person),
          label: 'Profile',
        ),
      ],
    );
  }
}
