import 'dart:math';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:geo_link/src/features/main/main_shell.dart';
import 'package:geo_link/src/constants/app_colors.dart';

/// **Feature: friend-location-sharing, Property 1: Navigation Tab Selection Consistency**
/// *For any* navigation tab index and any sequence of tab selections, the currently
/// displayed screen SHALL always correspond to the selected tab index, and the
/// selected tab SHALL be visually highlighted.
/// **Validates: Requirements 1.2**

/// **Feature: friend-location-sharing, Property 2: Bottom Navigation Visibility**
/// *For any* main section screen (Map, Devices, Friends, Me), the Bottom_Navigation
/// component SHALL remain visible and functional at the bottom of the screen.
/// **Validates: Requirements 1.3**

void main() {
  const iterations = 100;
  final random = Random(42); // Fixed seed for reproducibility

  // Generator for valid tab indices (0-3)
  int randomTabIndex() => random.nextInt(MainTab.values.length);

  group('Property 1: Navigation Tab Selection Consistency', () {
    testWidgets(
        'selected tab index corresponds to highlighted tab for all indices',
        (WidgetTester tester) async {
      // Test all valid tab indices
      for (final tabIndex in [0, 1, 2, 3]) {
        await tester.pumpWidget(
          MaterialApp(
            theme: ThemeData.dark().copyWith(
              scaffoldBackgroundColor: AppColors.backgroundDark,
            ),
            home: MainShell(
              currentIndex: tabIndex,
              onTabSelected: (_) {},
              child: Center(
                child: Text('Screen $tabIndex'),
              ),
            ),
          ),
        );

        // Verify the bottom navigation bar exists
        final bottomNavBar = find.byType(BottomNavigationBar);
        expect(bottomNavBar, findsOneWidget);

        // Verify the correct tab is selected
        final BottomNavigationBar navBar =
            tester.widget<BottomNavigationBar>(bottomNavBar);
        expect(navBar.currentIndex, equals(tabIndex));

        // Verify the selected tab label matches the expected tab
        final expectedTab = MainTab.values[tabIndex];
        expect(find.text(expectedTab.label), findsOneWidget);
      }
    });

    testWidgets('property: random tab selections update correctly',
        (WidgetTester tester) async {
      for (var i = 0; i < iterations; i++) {
        final initialIndex = randomTabIndex();
        final targetIndex = randomTabIndex();
        int currentIndex = initialIndex;

        await tester.pumpWidget(
          MaterialApp(
            theme: ThemeData.dark(),
            home: StatefulBuilder(
              builder: (context, setState) {
                return MainShell(
                  currentIndex: currentIndex,
                  onTabSelected: (index) {
                    setState(() {
                      currentIndex = index;
                    });
                  },
                  child: Center(
                    child: Text('Screen $currentIndex'),
                  ),
                );
              },
            ),
          ),
        );

        // Tap the target tab
        final targetTab = MainTab.values[targetIndex];
        await tester.tap(find.text(targetTab.label));
        await tester.pumpAndSettle();

        // Verify the current index is updated
        final BottomNavigationBar navBar = tester
            .widget<BottomNavigationBar>(find.byType(BottomNavigationBar));
        expect(navBar.currentIndex, equals(targetIndex),
            reason:
                'Iteration $i: Tab selection from $initialIndex to $targetIndex failed');
      }
    });
  });

  group('Property 2: Bottom Navigation Visibility', () {
    testWidgets('bottom navigation is visible for all main sections',
        (WidgetTester tester) async {
      for (var i = 0; i < iterations; i++) {
        final tabIndex = randomTabIndex();

        await tester.pumpWidget(
          MaterialApp(
            theme: ThemeData.dark().copyWith(
              scaffoldBackgroundColor: AppColors.backgroundDark,
            ),
            home: MainShell(
              currentIndex: tabIndex,
              onTabSelected: (_) {},
              child: Center(
                child: Text('Screen $tabIndex'),
              ),
            ),
          ),
        );

        // Verify bottom navigation bar is present
        expect(find.byType(BottomNavigationBar), findsOneWidget,
            reason:
                'Iteration $i: BottomNavigationBar not found for tab $tabIndex');

        // Verify all four tabs are visible
        for (final tab in MainTab.values) {
          expect(find.text(tab.label), findsOneWidget,
              reason: 'Iteration $i: Tab ${tab.label} not visible');
        }
      }
    });

    testWidgets('bottom navigation has correct styling for all tabs',
        (WidgetTester tester) async {
      for (var i = 0; i < iterations; i++) {
        final tabIndex = randomTabIndex();

        await tester.pumpWidget(
          MaterialApp(
            theme: ThemeData.dark(),
            home: MainShell(
              currentIndex: tabIndex,
              onTabSelected: (_) {},
              child: Center(
                child: Text('Screen $tabIndex'),
              ),
            ),
          ),
        );

        final BottomNavigationBar navBar = tester
            .widget<BottomNavigationBar>(find.byType(BottomNavigationBar));

        // Verify navigation bar type is fixed (all items visible)
        expect(navBar.type, equals(BottomNavigationBarType.fixed),
            reason: 'Iteration $i: Navigation bar type should be fixed');

        // Verify correct colors are applied
        expect(navBar.selectedItemColor, equals(AppColors.primary),
            reason: 'Iteration $i: Selected item color should be primary');
        expect(navBar.unselectedItemColor, equals(AppColors.textSecondary),
            reason:
                'Iteration $i: Unselected item color should be textSecondary');
        expect(navBar.backgroundColor, equals(AppColors.surfaceDark),
            reason: 'Iteration $i: Background color should be surfaceDark');
      }
    });

    testWidgets('bottom navigation has exactly 4 items',
        (WidgetTester tester) async {
      for (var i = 0; i < iterations; i++) {
        final tabIndex = randomTabIndex();

        await tester.pumpWidget(
          MaterialApp(
            theme: ThemeData.dark(),
            home: MainShell(
              currentIndex: tabIndex,
              onTabSelected: (_) {},
              child: Center(
                child: Text('Screen $tabIndex'),
              ),
            ),
          ),
        );

        final BottomNavigationBar navBar = tester
            .widget<BottomNavigationBar>(find.byType(BottomNavigationBar));

        // Verify exactly 4 navigation items (Map, Devices, Friends, Me)
        expect(navBar.items.length, equals(4),
            reason: 'Iteration $i: Should have exactly 4 navigation items');
      }
    });
  });

  group('MainTab enum tests', () {
    test('MainTab has correct labels', () {
      expect(MainTab.map.label, equals('Map'));
      expect(MainTab.devices.label, equals('Devices'));
      expect(MainTab.friends.label, equals('Friends'));
      expect(MainTab.me.label, equals('Me'));
    });

    test('MainTab has correct icons', () {
      expect(MainTab.map.icon, equals(Icons.map_outlined));
      expect(MainTab.devices.icon, equals(Icons.devices_outlined));
      expect(MainTab.friends.icon, equals(Icons.people_outlined));
      expect(MainTab.me.icon, equals(Icons.person_outlined));
    });

    test('MainTab has correct selected icons', () {
      expect(MainTab.map.selectedIcon, equals(Icons.map));
      expect(MainTab.devices.selectedIcon, equals(Icons.devices));
      expect(MainTab.friends.selectedIcon, equals(Icons.people));
      expect(MainTab.me.selectedIcon, equals(Icons.person));
    });
  });
}
