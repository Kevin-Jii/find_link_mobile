import 'package:flutter/material.dart';

import '../../constants/app_colors.dart';

/// Main navigation tabs for the app
enum MainTab {
  map,
  devices,
  friends,
  me;

  String get label {
    switch (this) {
      case MainTab.map:
        return 'Map';
      case MainTab.devices:
        return 'Devices';
      case MainTab.friends:
        return 'Friends';
      case MainTab.me:
        return 'Me';
    }
  }

  IconData get icon {
    switch (this) {
      case MainTab.map:
        return Icons.map_outlined;
      case MainTab.devices:
        return Icons.devices_outlined;
      case MainTab.friends:
        return Icons.people_outlined;
      case MainTab.me:
        return Icons.person_outlined;
    }
  }

  IconData get selectedIcon {
    switch (this) {
      case MainTab.map:
        return Icons.map;
      case MainTab.devices:
        return Icons.devices;
      case MainTab.friends:
        return Icons.people;
      case MainTab.me:
        return Icons.person;
    }
  }
}

/// Main shell widget containing bottom navigation bar
/// Requirements: 1.1, 1.3
class MainShell extends StatelessWidget {
  const MainShell({
    super.key,
    required this.child,
    required this.currentIndex,
    required this.onTabSelected,
  });

  final Widget child;
  final int currentIndex;
  final ValueChanged<int> onTabSelected;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: child,
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: currentIndex,
        onTap: onTabSelected,
        type: BottomNavigationBarType.fixed,
        backgroundColor: AppColors.surfaceDark,
        selectedItemColor: AppColors.primary,
        unselectedItemColor: AppColors.textSecondary,
        items: MainTab.values.map((tab) {
          return BottomNavigationBarItem(
            icon: Icon(tab.icon),
            activeIcon: Icon(tab.selectedIcon),
            label: tab.label,
          );
        }).toList(),
      ),
    );
  }
}
