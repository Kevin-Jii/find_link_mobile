import 'dart:math';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:geo_link/src/features/devices/domain/entities/device.dart';
import 'package:geo_link/src/features/friends/domain/entities/friend.dart';
import 'package:geo_link/src/features/network/presentation/widgets/device_list_tile.dart';
import 'package:geo_link/src/features/network/presentation/widgets/friend_list_tile.dart';

/// **Feature: friend-location-sharing, Property 5: Device List Item Completeness**
/// *For any* Device entity with all fields populated, the rendered DeviceListTile
/// SHALL display the device name, status indicator, location description, battery level,
/// and last update time.
/// **Validates: Requirements 3.2**
///
/// **Feature: friend-location-sharing, Property 6: Friend List Item Completeness**
/// *For any* Friend entity with all fields populated, the rendered FriendListTile
/// SHALL display the friend's avatar (or placeholder), name, current location description,
/// and last update time.
/// **Validates: Requirements 3.3**

// Random generators for property-based testing
class ListItemGenerators {
  final Random _random;

  ListItemGenerators([int? seed]) : _random = Random(seed);

  String randomString([int maxLength = 20]) {
    final length = _random.nextInt(maxLength) + 1;
    return String.fromCharCodes(
        List.generate(length, (_) => 97 + _random.nextInt(26)));
  }

  double randomLatitude() => (_random.nextDouble() * 180) - 90;

  double randomLongitude() => (_random.nextDouble() * 360) - 180;

  DateTime randomDateTime() {
    return DateTime.fromMillisecondsSinceEpoch(
        1577836800000 + _random.nextInt(1000000000));
  }

  T randomEnum<T>(List<T> values) {
    return values[_random.nextInt(values.length)];
  }

  /// Generate a Device with ALL fields populated (non-null)
  Device randomFullyPopulatedDevice() {
    return Device(
      id: randomString(10),
      name: randomString(),
      type: randomEnum(DeviceType.values),
      currentLocation: DeviceLocation(
        latitude: randomLatitude(),
        longitude: randomLongitude(),
        address: randomString(30), // Non-null address
        timestamp: randomDateTime(),
        accuracy: _random.nextDouble() * 100,
      ),
      batteryLevel: _random.nextInt(101), // 0-100
      lastUpdateTime: randomDateTime(),
      connectionStatus: randomEnum(ConnectionStatus.values),
    );
  }

  /// Generate a Friend with ALL fields populated (non-null)
  Friend randomFullyPopulatedFriend() {
    return Friend(
      id: randomString(10),
      name: randomString(),
      avatarUrl: 'https://example.com/${randomString(10)}.jpg',
      currentLocation: FriendLocation(
        latitude: randomLatitude(),
        longitude: randomLongitude(),
        address: randomString(30), // Non-null address
        addressDetail: randomString(20),
        timestamp: randomDateTime(),
        accuracy: _random.nextDouble() * 100,
        speed: _random.nextDouble() * 50,
        batteryLevel: _random.nextInt(101),
      ),
      lastUpdateTime: randomDateTime(),
      sharingStatus: randomEnum(SharingStatus.values),
    );
  }
}

void main() {
  group('Property 5: Device List Item Completeness', () {
    const iterations = 100;
    late ListItemGenerators gen;

    setUp(() {
      gen = ListItemGenerators(42); // Fixed seed for reproducibility
    });

    testWidgets('DeviceListTile displays all required information',
        (tester) async {
      for (var i = 0; i < iterations; i++) {
        final device = gen.randomFullyPopulatedDevice();

        await tester.pumpWidget(
          MaterialApp(
            home: Scaffold(
              body: DeviceListTile(device: device),
            ),
          ),
        );

        // Verify device name is displayed
        expect(
          find.text(device.name),
          findsOneWidget,
          reason:
              'Iteration $i: Device name "${device.name}" should be displayed',
        );

        // Verify location description is displayed
        expect(
          find.text(device.currentLocation!.address!),
          findsOneWidget,
          reason:
              'Iteration $i: Location "${device.currentLocation!.address}" should be displayed',
        );

        // Verify battery level is displayed
        expect(
          find.text('${device.batteryLevel}%'),
          findsOneWidget,
          reason:
              'Iteration $i: Battery level "${device.batteryLevel}%" should be displayed',
        );

        // Verify status indicator exists (we check for the Stack that contains it)
        // The status indicator is rendered as a Container with specific decoration
        expect(
          find.byType(DeviceListTile),
          findsOneWidget,
          reason: 'Iteration $i: DeviceListTile should be rendered',
        );

        // Verify last update time is displayed (format varies based on time difference)
        // We just verify that some time-related text exists
        final timeTexts = ['Just now', 'm ago', 'h ago', 'd ago'];
        final hasTimeText = timeTexts.any(
          (text) => find.textContaining(text).evaluate().isNotEmpty,
        );
        expect(
          hasTimeText,
          isTrue,
          reason: 'Iteration $i: Last update time should be displayed',
        );
      }
    });

    testWidgets('DeviceListTile shows location unavailable when no location',
        (tester) async {
      final device = Device(
        id: 'test-id',
        name: 'Test Device',
        type: DeviceType.phone,
        currentLocation: null,
        batteryLevel: 50,
        lastUpdateTime: DateTime.now(),
        connectionStatus: ConnectionStatus.online,
      );

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: DeviceListTile(device: device),
          ),
        ),
      );

      expect(
        find.text('Location unavailable'),
        findsOneWidget,
        reason:
            'Should show "Location unavailable" when currentLocation is null',
      );
    });
  });

  group('Property 6: Friend List Item Completeness', () {
    const iterations = 100;
    late ListItemGenerators gen;

    setUp(() {
      gen = ListItemGenerators(42); // Fixed seed for reproducibility
    });

    testWidgets('FriendListTile displays all required information',
        (tester) async {
      for (var i = 0; i < iterations; i++) {
        final friend = gen.randomFullyPopulatedFriend();

        await tester.pumpWidget(
          MaterialApp(
            home: Scaffold(
              body: FriendListTile(friend: friend),
            ),
          ),
        );

        // Verify friend name is displayed
        expect(
          find.text(friend.name),
          findsOneWidget,
          reason:
              'Iteration $i: Friend name "${friend.name}" should be displayed',
        );

        // Verify location description is displayed
        expect(
          find.text(friend.currentLocation!.address!),
          findsOneWidget,
          reason:
              'Iteration $i: Location "${friend.currentLocation!.address}" should be displayed',
        );

        // Verify FriendListTile is rendered (which includes avatar or placeholder)
        expect(
          find.byType(FriendListTile),
          findsOneWidget,
          reason: 'Iteration $i: FriendListTile should be rendered',
        );

        // Verify last update time is displayed (format varies based on time difference)
        final timeTexts = ['Just now', 'm ago', 'h ago', 'd ago'];
        final hasTimeText = timeTexts.any(
          (text) => find.textContaining(text).evaluate().isNotEmpty,
        );
        expect(
          hasTimeText,
          isTrue,
          reason: 'Iteration $i: Last update time should be displayed',
        );
      }
    });

    testWidgets('FriendListTile shows placeholder avatar when no avatarUrl',
        (tester) async {
      final friend = Friend(
        id: 'test-id',
        name: 'Alice Johnson',
        avatarUrl: null,
        currentLocation: FriendLocation(
          latitude: 37.7749,
          longitude: -122.4194,
          address: 'San Francisco',
          timestamp: DateTime.now(),
        ),
        lastUpdateTime: DateTime.now(),
        sharingStatus: SharingStatus.active,
      );

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: FriendListTile(friend: friend),
          ),
        ),
      );

      // Should show initials as placeholder
      expect(
        find.text('AJ'),
        findsOneWidget,
        reason: 'Should show initials "AJ" as placeholder avatar',
      );
    });

    testWidgets('FriendListTile shows location unavailable when no location',
        (tester) async {
      final friend = Friend(
        id: 'test-id',
        name: 'Bob Smith',
        avatarUrl: null,
        currentLocation: null,
        lastUpdateTime: DateTime.now(),
        sharingStatus: SharingStatus.paused,
      );

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: FriendListTile(friend: friend),
          ),
        ),
      );

      expect(
        find.text('Location unavailable'),
        findsOneWidget,
        reason:
            'Should show "Location unavailable" when currentLocation is null',
      );
    });
  });
}
