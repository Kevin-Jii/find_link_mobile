import 'dart:math';
import 'package:flutter_test/flutter_test.dart';
import 'package:geo_link/src/features/friends/domain/entities/friend.dart';
import 'package:geo_link/src/features/devices/domain/entities/device.dart';
import 'package:geo_link/src/features/map/presentation/utils/map_marker_builder.dart';

/// **Feature: friend-location-sharing, Property 3: Map Markers Correspond to Data**
/// *For any* list of friends and devices with location data, the map SHALL display
/// exactly one marker for each entity that has a valid location, and no markers
/// for entities without location data.
/// **Validates: Requirements 2.1**

// Random generators for property-based testing
class MapTestGenerators {
  final Random _random;

  MapTestGenerators([int? seed]) : _random = Random(seed);

  String randomString([int maxLength = 20]) {
    final length = _random.nextInt(maxLength) + 1;
    return String.fromCharCodes(
        List.generate(length, (_) => 97 + _random.nextInt(26)));
  }

  String? randomNullableString([int maxLength = 20]) {
    if (_random.nextBool()) return null;
    return randomString(maxLength);
  }

  double randomLatitude() => (_random.nextDouble() * 180) - 90;

  double randomLongitude() => (_random.nextDouble() * 360) - 180;

  double? randomNullableDouble([double max = 100]) {
    if (_random.nextBool()) return null;
    return _random.nextDouble() * max;
  }

  int? randomNullableInt([int max = 100]) {
    if (_random.nextBool()) return null;
    return _random.nextInt(max + 1);
  }

  DateTime randomDateTime() {
    return DateTime.fromMillisecondsSinceEpoch(
        1577836800000 + _random.nextInt(1000000000));
  }

  DateTime? randomNullableDateTime() {
    if (_random.nextBool()) return null;
    return randomDateTime();
  }

  T randomEnum<T>(List<T> values) {
    return values[_random.nextInt(values.length)];
  }

  FriendLocation randomFriendLocation() {
    return FriendLocation(
      latitude: randomLatitude(),
      longitude: randomLongitude(),
      address: randomNullableString(),
      addressDetail: randomNullableString(),
      timestamp: randomDateTime(),
      accuracy: randomNullableDouble(),
      speed: randomNullableDouble(50),
      batteryLevel: randomNullableInt(),
    );
  }

  DeviceLocation randomDeviceLocation() {
    return DeviceLocation(
      latitude: randomLatitude(),
      longitude: randomLongitude(),
      address: randomNullableString(),
      timestamp: randomDateTime(),
      accuracy: randomNullableDouble(),
    );
  }

  /// Generate a friend with a guaranteed location
  Friend randomFriendWithLocation() {
    return Friend(
      id: randomString(10),
      name: randomString(),
      avatarUrl: randomNullableString(30),
      currentLocation: randomFriendLocation(),
      lastUpdateTime: randomNullableDateTime(),
      sharingStatus: randomEnum(SharingStatus.values),
    );
  }

  /// Generate a friend without a location
  Friend randomFriendWithoutLocation() {
    return Friend(
      id: randomString(10),
      name: randomString(),
      avatarUrl: randomNullableString(30),
      currentLocation: null,
      lastUpdateTime: randomNullableDateTime(),
      sharingStatus: randomEnum(SharingStatus.values),
    );
  }

  /// Generate a device with a guaranteed location
  Device randomDeviceWithLocation() {
    return Device(
      id: randomString(10),
      name: randomString(),
      type: randomEnum(DeviceType.values),
      currentLocation: randomDeviceLocation(),
      batteryLevel: randomNullableInt(),
      lastUpdateTime: randomNullableDateTime(),
      connectionStatus: randomEnum(ConnectionStatus.values),
    );
  }

  /// Generate a device without a location
  Device randomDeviceWithoutLocation() {
    return Device(
      id: randomString(10),
      name: randomString(),
      type: randomEnum(DeviceType.values),
      currentLocation: null,
      batteryLevel: randomNullableInt(),
      lastUpdateTime: randomNullableDateTime(),
      connectionStatus: randomEnum(ConnectionStatus.values),
    );
  }

  /// Generate a random list of friends (some with location, some without)
  List<Friend> randomFriendList([int maxSize = 10]) {
    final size = _random.nextInt(maxSize + 1);
    return List.generate(size, (_) {
      return _random.nextBool()
          ? randomFriendWithLocation()
          : randomFriendWithoutLocation();
    });
  }

  /// Generate a random list of devices (some with location, some without)
  List<Device> randomDeviceList([int maxSize = 10]) {
    final size = _random.nextInt(maxSize + 1);
    return List.generate(size, (_) {
      return _random.nextBool()
          ? randomDeviceWithLocation()
          : randomDeviceWithoutLocation();
    });
  }
}

void main() {
  group('Property 3: Map Markers Correspond to Data', () {
    const iterations = 100;
    late MapTestGenerators gen;

    setUp(() {
      gen = MapTestGenerators(42); // Fixed seed for reproducibility
    });

    test('marker count equals entities with valid locations', () {
      for (var i = 0; i < iterations; i++) {
        final friends = gen.randomFriendList();
        final devices = gen.randomDeviceList();

        // Count entities with valid locations
        final friendsWithLocation =
            friends.where((f) => f.currentLocation != null).length;
        final devicesWithLocation =
            devices.where((d) => d.currentLocation != null).length;
        final expectedMarkerCount = friendsWithLocation + devicesWithLocation;

        // Build markers
        final markers = MapMarkerBuilder.buildMarkers(
          friends: friends,
          devices: devices,
          onMarkerTapped: (_, __) {},
        );

        expect(markers.length, equals(expectedMarkerCount),
            reason:
                'Iteration $i: Expected $expectedMarkerCount markers but got ${markers.length}');
      }
    });

    test('each entity with location has exactly one marker', () {
      for (var i = 0; i < iterations; i++) {
        final friends = gen.randomFriendList();
        final devices = gen.randomDeviceList();

        final markers = MapMarkerBuilder.buildMarkers(
          friends: friends,
          devices: devices,
          onMarkerTapped: (_, __) {},
        );

        // Check each friend with location has a marker
        for (final friend in friends) {
          if (friend.currentLocation != null) {
            final hasMarker =
                markers.any((m) => m.markerId.value == 'friend_${friend.id}');
            expect(hasMarker, isTrue,
                reason:
                    'Iteration $i: Friend ${friend.id} with location should have a marker');
          }
        }

        // Check each device with location has a marker
        for (final device in devices) {
          if (device.currentLocation != null) {
            final hasMarker =
                markers.any((m) => m.markerId.value == 'device_${device.id}');
            expect(hasMarker, isTrue,
                reason:
                    'Iteration $i: Device ${device.id} with location should have a marker');
          }
        }
      }
    });

    test('entities without location have no markers', () {
      for (var i = 0; i < iterations; i++) {
        final friends = gen.randomFriendList();
        final devices = gen.randomDeviceList();

        final markers = MapMarkerBuilder.buildMarkers(
          friends: friends,
          devices: devices,
          onMarkerTapped: (_, __) {},
        );

        // Check no friend without location has a marker
        for (final friend in friends) {
          if (friend.currentLocation == null) {
            final hasMarker =
                markers.any((m) => m.markerId.value == 'friend_${friend.id}');
            expect(hasMarker, isFalse,
                reason:
                    'Iteration $i: Friend ${friend.id} without location should not have a marker');
          }
        }

        // Check no device without location has a marker
        for (final device in devices) {
          if (device.currentLocation == null) {
            final hasMarker =
                markers.any((m) => m.markerId.value == 'device_${device.id}');
            expect(hasMarker, isFalse,
                reason:
                    'Iteration $i: Device ${device.id} without location should not have a marker');
          }
        }
      }
    });

    test('marker positions match entity locations', () {
      for (var i = 0; i < iterations; i++) {
        final friends = gen.randomFriendList();
        final devices = gen.randomDeviceList();

        final markers = MapMarkerBuilder.buildMarkers(
          friends: friends,
          devices: devices,
          onMarkerTapped: (_, __) {},
        );

        // Check friend marker positions
        for (final friend in friends) {
          if (friend.currentLocation != null) {
            final marker = markers
                .firstWhere((m) => m.markerId.value == 'friend_${friend.id}');
            expect(marker.position.latitude,
                equals(friend.currentLocation!.latitude),
                reason:
                    'Iteration $i: Friend ${friend.id} marker latitude mismatch');
            expect(marker.position.longitude,
                equals(friend.currentLocation!.longitude),
                reason:
                    'Iteration $i: Friend ${friend.id} marker longitude mismatch');
          }
        }

        // Check device marker positions
        for (final device in devices) {
          if (device.currentLocation != null) {
            final marker = markers
                .firstWhere((m) => m.markerId.value == 'device_${device.id}');
            expect(marker.position.latitude,
                equals(device.currentLocation!.latitude),
                reason:
                    'Iteration $i: Device ${device.id} marker latitude mismatch');
            expect(marker.position.longitude,
                equals(device.currentLocation!.longitude),
                reason:
                    'Iteration $i: Device ${device.id} marker longitude mismatch');
          }
        }
      }
    });

    test('countMarkersForData matches actual marker count', () {
      for (var i = 0; i < iterations; i++) {
        final friends = gen.randomFriendList();
        final devices = gen.randomDeviceList();

        final expectedCount = MapMarkerBuilder.countMarkersForData(
          friends: friends,
          devices: devices,
        );

        final markers = MapMarkerBuilder.buildMarkers(
          friends: friends,
          devices: devices,
          onMarkerTapped: (_, __) {},
        );

        expect(markers.length, equals(expectedCount),
            reason:
                'Iteration $i: countMarkersForData should match actual marker count');
      }
    });

    test('empty lists produce no markers', () {
      final markers = MapMarkerBuilder.buildMarkers(
        friends: [],
        devices: [],
        onMarkerTapped: (_, __) {},
      );

      expect(markers.isEmpty, isTrue,
          reason: 'Empty lists should produce no markers');
    });

    test('all entities without location produce no markers', () {
      for (var i = 0; i < iterations; i++) {
        final friends = List.generate(
            gen._random.nextInt(10), (_) => gen.randomFriendWithoutLocation());
        final devices = List.generate(
            gen._random.nextInt(10), (_) => gen.randomDeviceWithoutLocation());

        final markers = MapMarkerBuilder.buildMarkers(
          friends: friends,
          devices: devices,
          onMarkerTapped: (_, __) {},
        );

        expect(markers.isEmpty, isTrue,
            reason:
                'Iteration $i: All entities without location should produce no markers');
      }
    });
  });
}
