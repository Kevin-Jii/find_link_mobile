import 'dart:math';
import 'package:flutter_test/flutter_test.dart';
import 'package:geo_link/src/features/devices/domain/entities/device.dart';
import 'package:geo_link/src/features/friends/domain/entities/friend.dart';
import 'package:geo_link/src/features/network/presentation/controllers/network_controller.dart';

/// **Feature: friend-location-sharing, Property 4: Search Filter Correctness**
/// *For any* search query string and any list of friends/devices, the filtered results
/// SHALL contain only items whose name contains the search query (case-insensitive),
/// and SHALL contain all items that match.
/// **Validates: Requirements 2.3, 3.4**

// Random generators for property-based testing
class SearchFilterGenerators {
  final Random _random;

  SearchFilterGenerators([int? seed]) : _random = Random(seed);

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

  DeviceLocation randomDeviceLocation() {
    return DeviceLocation(
      latitude: randomLatitude(),
      longitude: randomLongitude(),
      address: randomNullableString(),
      timestamp: randomDateTime(),
      accuracy: randomNullableDouble(),
    );
  }

  DeviceLocation? randomNullableDeviceLocation() {
    if (_random.nextBool()) return null;
    return randomDeviceLocation();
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

  FriendLocation? randomNullableFriendLocation() {
    if (_random.nextBool()) return null;
    return randomFriendLocation();
  }

  Device randomDevice([String? name]) {
    return Device(
      id: randomString(10),
      name: name ?? randomString(),
      type: randomEnum(DeviceType.values),
      currentLocation: randomNullableDeviceLocation(),
      batteryLevel: randomNullableInt(),
      lastUpdateTime: randomNullableDateTime(),
      connectionStatus: randomEnum(ConnectionStatus.values),
    );
  }

  Friend randomFriend([String? name]) {
    return Friend(
      id: randomString(10),
      name: name ?? randomString(),
      avatarUrl: randomNullableString(30),
      currentLocation: randomNullableFriendLocation(),
      lastUpdateTime: randomNullableDateTime(),
      sharingStatus: randomEnum(SharingStatus.values),
    );
  }

  List<Device> randomDeviceList([int maxLength = 20]) {
    final length = _random.nextInt(maxLength) + 1;
    return List.generate(length, (_) => randomDevice());
  }

  List<Friend> randomFriendList([int maxLength = 20]) {
    final length = _random.nextInt(maxLength) + 1;
    return List.generate(length, (_) => randomFriend());
  }

  /// Generate a search query that may or may not match items in the list
  String randomSearchQuery([int maxLength = 10]) {
    return randomString(maxLength);
  }
}

void main() {
  group('Property 4: Search Filter Correctness', () {
    const iterations = 100;
    late SearchFilterGenerators gen;

    setUp(() {
      gen = SearchFilterGenerators(42); // Fixed seed for reproducibility
    });

    test('filterDevices: all results contain the query (case-insensitive)', () {
      for (var i = 0; i < iterations; i++) {
        final devices = gen.randomDeviceList();
        final query = gen.randomSearchQuery(5);
        final results = filterDevices(devices, query);

        // All results must contain the query (case-insensitive)
        for (final device in results) {
          expect(
            device.name.toLowerCase().contains(query.toLowerCase()),
            isTrue,
            reason:
                'Iteration $i: Device "${device.name}" does not contain query "$query"',
          );
        }
      }
    });

    test('filterDevices: all matching items are included in results', () {
      for (var i = 0; i < iterations; i++) {
        final devices = gen.randomDeviceList();
        final query = gen.randomSearchQuery(5);
        final results = filterDevices(devices, query);

        // All items that should match must be in results
        final expectedMatches = devices.where(
          (d) => d.name.toLowerCase().contains(query.toLowerCase()),
        );

        expect(
          results.length,
          equals(expectedMatches.length),
          reason:
              'Iteration $i: Expected ${expectedMatches.length} matches but got ${results.length}',
        );

        for (final expected in expectedMatches) {
          expect(
            results.any((r) => r.id == expected.id),
            isTrue,
            reason:
                'Iteration $i: Expected device "${expected.name}" to be in results',
          );
        }
      }
    });

    test('filterDevices: empty query returns all devices', () {
      for (var i = 0; i < iterations; i++) {
        final devices = gen.randomDeviceList();
        final results = filterDevices(devices, '');

        expect(
          results.length,
          equals(devices.length),
          reason: 'Iteration $i: Empty query should return all devices',
        );
      }
    });

    test('filterFriends: all results contain the query (case-insensitive)', () {
      for (var i = 0; i < iterations; i++) {
        final friends = gen.randomFriendList();
        final query = gen.randomSearchQuery(5);
        final results = filterFriends(friends, query);

        // All results must contain the query (case-insensitive)
        for (final friend in results) {
          expect(
            friend.name.toLowerCase().contains(query.toLowerCase()),
            isTrue,
            reason:
                'Iteration $i: Friend "${friend.name}" does not contain query "$query"',
          );
        }
      }
    });

    test('filterFriends: all matching items are included in results', () {
      for (var i = 0; i < iterations; i++) {
        final friends = gen.randomFriendList();
        final query = gen.randomSearchQuery(5);
        final results = filterFriends(friends, query);

        // All items that should match must be in results
        final expectedMatches = friends.where(
          (f) => f.name.toLowerCase().contains(query.toLowerCase()),
        );

        expect(
          results.length,
          equals(expectedMatches.length),
          reason:
              'Iteration $i: Expected ${expectedMatches.length} matches but got ${results.length}',
        );

        for (final expected in expectedMatches) {
          expect(
            results.any((r) => r.id == expected.id),
            isTrue,
            reason:
                'Iteration $i: Expected friend "${expected.name}" to be in results',
          );
        }
      }
    });

    test('filterFriends: empty query returns all friends', () {
      for (var i = 0; i < iterations; i++) {
        final friends = gen.randomFriendList();
        final results = filterFriends(friends, '');

        expect(
          results.length,
          equals(friends.length),
          reason: 'Iteration $i: Empty query should return all friends',
        );
      }
    });

    test('filterDevices: case-insensitive matching works correctly', () {
      // Create devices with known names
      final devices = [
        gen.randomDevice('iPhone Pro'),
        gen.randomDevice('IPAD AIR'),
        gen.randomDevice('macbook'),
        gen.randomDevice('Android Phone'),
      ];

      // Test various case combinations
      expect(filterDevices(devices, 'iphone').length, equals(1));
      expect(filterDevices(devices, 'IPHONE').length, equals(1));
      expect(filterDevices(devices, 'IPhone').length, equals(1));
      expect(filterDevices(devices, 'ipad').length, equals(1));
      expect(filterDevices(devices, 'MACBOOK').length, equals(1));
      expect(filterDevices(devices, 'phone').length,
          equals(2)); // iPhone Pro and Android Phone
    });

    test('filterFriends: case-insensitive matching works correctly', () {
      // Create friends with known names
      final friends = [
        gen.randomFriend('Alice Johnson'),
        gen.randomFriend('BOB SMITH'),
        gen.randomFriend('carol williams'),
        gen.randomFriend('David Lee'),
      ];

      // Test various case combinations
      expect(filterFriends(friends, 'alice').length, equals(1));
      expect(filterFriends(friends, 'ALICE').length, equals(1));
      expect(filterFriends(friends, 'Alice').length, equals(1));
      expect(filterFriends(friends, 'bob').length, equals(1));
      expect(filterFriends(friends, 'CAROL').length, equals(1));
      expect(filterFriends(friends, 'lee').length, equals(1));
    });
  });
}
