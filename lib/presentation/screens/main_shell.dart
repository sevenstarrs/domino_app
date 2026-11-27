import 'package:flutter/material.dart';
import '../widgets/navbar_custom.dart';
import 'activity/activity_screen.dart';
import 'home/home_screen.dart';
import 'menu/menu_screen.dart';
import 'profile/profile_screen.dart';

final ValueNotifier<int> shellIndex = ValueNotifier<int>(0);

final ValueNotifier<int?> menuCategoryRequest = ValueNotifier<int?>(null);

class MainShell extends StatefulWidget {
  const MainShell({super.key});

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  final _pages = const [
    HomeScreen(),
    MenuScreen(),
    ActivityScreen(),
    ProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<int>(
      valueListenable: shellIndex,
      builder: (context, index, _) {
        return Scaffold(
          body: IndexedStack(index: index, children: _pages),
          bottomNavigationBar: GlowBottomNav(
            currentIndex: index,
            onTap: (i) => shellIndex.value = i,
          ),
        );
      },
    );
  }
}
