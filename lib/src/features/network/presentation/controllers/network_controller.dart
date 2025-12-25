import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../devices/domain/entities/device.dart';
import '../../../friends/domain/entities/friend.dart';
import '../widgets/network_screen.dart';

/// Provider for the currently selected network tab
final selectedNetworkTabProvider = StateProvider<NetworkTab>((ref) {
  return NetworkTab.devices;
});

/// Provider for the search query
final searchQueryProvider = StateProvider<String>((ref) {
  return '';
});

/// Provider for the list of all devices
/// This will be replaced with actual data source in the future
final devicesProvider = StateProvider<List<Device>>((ref) {
  // Mock data for development
  return [
    Device(
      id: '1',
      name: 'iPhone 15 Pro',
      type: DeviceType.phone,
      currentLocation: DeviceLocation(
        latitude: 37.7749,
        longitude: -122.4194,
        address: 'San Francisco, CA',
        timestamp: DateTime.now().subtract(const Duration(minutes: 5)),
      ),
      batteryLevel: 85,
      lastUpdateTime: DateTime.now().subtract(const Duration(minutes: 5)),
      connectionStatus: ConnectionStatus.online,
    ),
    Device(
      id: '2',
      name: 'iPad Pro',
      type: DeviceType.tablet,
      currentLocation: DeviceLocation(
        latitude: 37.7849,
        longitude: -122.4094,
        address: 'Home',
        timestamp: DateTime.now().subtract(const Duration(hours: 2)),
      ),
      batteryLevel: 42,
      lastUpdateTime: DateTime.now().subtract(const Duration(hours: 2)),
      connectionStatus: ConnectionStatus.online,
    ),
    Device(
      id: '3',
      name: 'MacBook Pro',
      type: DeviceType.laptop,
      currentLocation: null,
      batteryLevel: null,
      lastUpdateTime: DateTime.now().subtract(const Duration(days: 1)),
      connectionStatus: ConnectionStatus.offline,
    ),
  ];
});

/// Provider for the list of all friends
/// This will be replaced with actual data source in the future
final friendsProvider = StateProvider<List<Friend>>((ref) {
  // Mock data for development
  return [
    Friend(
      id: '1',
      name: 'Alice Johnson',
      avatarUrl: null,
      currentLocation: FriendLocation(
        latitude: 37.7849,
        longitude: -122.4094,
        address: 'Downtown, San Francisco',
        timestamp: DateTime.now().subtract(const Duration(minutes: 10)),
        batteryLevel: 72,
      ),
      lastUpdateTime: DateTime.now().subtract(const Duration(minutes: 10)),
      sharingStatus: SharingStatus.active,
    ),
    Friend(
      id: '2',
      name: 'Bob Smith',
      avatarUrl: null,
      currentLocation: FriendLocation(
        latitude: 37.7649,
        longitude: -122.4294,
        address: 'Mission District',
        timestamp: DateTime.now().subtract(const Duration(hours: 1)),
        batteryLevel: 45,
      ),
      lastUpdateTime: DateTime.now().subtract(const Duration(hours: 1)),
      sharingStatus: SharingStatus.active,
    ),
    Friend(
      id: '3',
      name: 'Carol Williams',
      avatarUrl: null,
      currentLocation: null,
      lastUpdateTime: DateTime.now().subtract(const Duration(days: 2)),
      sharingStatus: SharingStatus.paused,
    ),
  ];
});

/// Filters a list of devices based on a search query.
/// Returns devices whose name contains the query (case-insensitive).
/// Requirements: 2.3, 3.4
List<Device> filterDevices(List<Device> devices, String query) {
  if (query.isEmpty) {
    return devices;
  }
  final lowerQuery = query.toLowerCase();
  return devices.where((device) {
    return device.name.toLowerCase().contains(lowerQuery);
  }).toList();
}

/// Filters a list of friends based on a search query.
/// Returns friends whose name contains the query (case-insensitive).
/// Requirements: 2.3, 3.4
List<Friend> filterFriends(List<Friend> friends, String query) {
  if (query.isEmpty) {
    return friends;
  }
  final lowerQuery = query.toLowerCase();
  return friends.where((friend) {
    return friend.name.toLowerCase().contains(lowerQuery);
  }).toList();
}

/// Provider for filtered devices based on search query
final filteredDevicesProvider = Provider<List<Device>>((ref) {
  final devices = ref.watch(devicesProvider);
  final query = ref.watch(searchQueryProvider);
  return filterDevices(devices, query);
});

/// Provider for filtered friends based on search query
final filteredFriendsProvider = Provider<List<Friend>>((ref) {
  final friends = ref.watch(friendsProvider);
  final query = ref.watch(searchQueryProvider);
  return filterFriends(friends, query);
});
