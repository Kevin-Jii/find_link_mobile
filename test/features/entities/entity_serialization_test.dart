import 'dart:math';
import 'package:flutter_test/flutter_test.dart';
import 'package:geo_link/src/features/friends/domain/entities/friend.dart';
import 'package:geo_link/src/features/devices/domain/entities/device.dart';
import 'package:geo_link/src/features/location/domain/entities/friend_location.dart';
import 'package:geo_link/src/features/location/domain/entities/device_location.dart';
import 'package:geo_link/src/features/settings/domain/entities/user_settings.dart';

/// **Feature: friend-location-sharing, Property 10: Entity JSON Serialization Round-Trip**
/// *For any* valid Friend, Device, FriendLocation, DeviceLocation, or UserSettings entity,
/// serializing to JSON and then deserializing back SHALL produce an entity equivalent to the original.
/// **Validates: Requirements 9.4, 9.5**

// Random generators for property-based testing
class EntityGenerators {
  final Random _random;

  EntityGenerators([int? seed]) : _random = Random(seed);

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
        1577836800000 + _random.nextInt(1000000000)); // 2020-01-01 onwards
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

  FriendLocation? randomNullableFriendLocation() {
    if (_random.nextBool()) return null;
    return randomFriendLocation();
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

  Friend randomFriend() {
    return Friend(
      id: randomString(10),
      name: randomString(),
      avatarUrl: randomNullableString(30),
      currentLocation: randomNullableFriendLocation(),
      lastUpdateTime: randomNullableDateTime(),
      sharingStatus: randomEnum(SharingStatus.values),
    );
  }

  Device randomDevice() {
    return Device(
      id: randomString(10),
      name: randomString(),
      type: randomEnum(DeviceType.values),
      currentLocation: randomNullableDeviceLocation(),
      batteryLevel: randomNullableInt(),
      lastUpdateTime: randomNullableDateTime(),
      connectionStatus: randomEnum(ConnectionStatus.values),
    );
  }

  UserSettings randomUserSettings() {
    return UserSettings(
      shareMyLocation: _random.nextBool(),
      shareWith: randomEnum(ShareWith.values),
      ghostMode: _random.nextBool(),
      smartAlerts: _random.nextBool(),
      sosAlerts: _random.nextBool(),
      mapStyle: randomEnum(MapStyle.values),
      distanceUnit: randomEnum(DistanceUnit.values),
    );
  }
}

void main() {
  group('Property 10: Entity JSON Serialization Round-Trip', () {
    const iterations = 100;
    late EntityGenerators gen;

    setUp(() {
      gen = EntityGenerators(42); // Fixed seed for reproducibility
    });

    test('FriendLocation serialization round-trip', () {
      for (var i = 0; i < iterations; i++) {
        final location = gen.randomFriendLocation();
        final json = location.toJson();
        final restored = FriendLocation.fromJson(json);
        expect(restored, equals(location),
            reason: 'Iteration $i: FriendLocation round-trip failed');
      }
    });

    test('DeviceLocation serialization round-trip', () {
      for (var i = 0; i < iterations; i++) {
        final location = gen.randomDeviceLocation();
        final json = location.toJson();
        final restored = DeviceLocation.fromJson(json);
        expect(restored, equals(location),
            reason: 'Iteration $i: DeviceLocation round-trip failed');
      }
    });

    test('Friend serialization round-trip', () {
      for (var i = 0; i < iterations; i++) {
        final friend = gen.randomFriend();
        final json = friend.toJson();
        final restored = Friend.fromJson(json);
        expect(restored, equals(friend),
            reason: 'Iteration $i: Friend round-trip failed');
      }
    });

    test('Device serialization round-trip', () {
      for (var i = 0; i < iterations; i++) {
        final device = gen.randomDevice();
        final json = device.toJson();
        final restored = Device.fromJson(json);
        expect(restored, equals(device),
            reason: 'Iteration $i: Device round-trip failed');
      }
    });

    test('UserSettings serialization round-trip', () {
      for (var i = 0; i < iterations; i++) {
        final settings = gen.randomUserSettings();
        final json = settings.toJson();
        final restored = UserSettings.fromJson(json);
        expect(restored, equals(settings),
            reason: 'Iteration $i: UserSettings round-trip failed');
      }
    });
  });
}
