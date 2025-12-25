import 'package:geolocator/geolocator.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../devices/domain/entities/device.dart';
import '../../../friends/domain/entities/friend.dart';

part 'map_controller.g.dart';

/// State for the map screen
class MapState {
  const MapState({
    this.friends = const [],
    this.devices = const [],
    this.selectedFriend,
    this.selectedDevice,
    this.searchQuery = '',
    this.isLoading = false,
  });

  final List<Friend> friends;
  final List<Device> devices;
  final Friend? selectedFriend;
  final Device? selectedDevice;
  final String searchQuery;
  final bool isLoading;

  MapState copyWith({
    List<Friend>? friends,
    List<Device>? devices,
    Friend? selectedFriend,
    Device? selectedDevice,
    String? searchQuery,
    bool? isLoading,
    bool clearSelectedFriend = false,
    bool clearSelectedDevice = false,
  }) {
    return MapState(
      friends: friends ?? this.friends,
      devices: devices ?? this.devices,
      selectedFriend:
          clearSelectedFriend ? null : (selectedFriend ?? this.selectedFriend),
      selectedDevice:
          clearSelectedDevice ? null : (selectedDevice ?? this.selectedDevice),
      searchQuery: searchQuery ?? this.searchQuery,
      isLoading: isLoading ?? this.isLoading,
    );
  }
}

/// Controller for the map screen
/// Manages friends/devices data, marker selection, and location services
@riverpod
class MapController extends _$MapController {
  @override
  MapState build() {
    // Initialize with mock data for development
    return MapState(
      friends: _getMockFriends(),
      devices: _getMockDevices(),
    );
  }

  /// Select a marker on the map
  void selectMarker(String id, bool isFriend) {
    if (isFriend) {
      final friend = state.friends.firstWhere(
        (f) => f.id == id,
        orElse: () => state.friends.first,
      );
      state = state.copyWith(
        selectedFriend: friend,
        clearSelectedDevice: true,
      );
    } else {
      final device = state.devices.firstWhere(
        (d) => d.id == id,
        orElse: () => state.devices.first,
      );
      state = state.copyWith(
        selectedDevice: device,
        clearSelectedFriend: true,
      );
    }
  }

  /// Clear the current selection
  void clearSelection() {
    state = state.copyWith(
      clearSelectedFriend: true,
      clearSelectedDevice: true,
    );
  }

  /// Search for friends/devices by name
  void search(String query) {
    state = state.copyWith(searchQuery: query);
    // Filter logic can be added here if needed
  }

  /// Get the user's current location
  Future<Position?> getCurrentLocation() async {
    try {
      final permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        final requested = await Geolocator.requestPermission();
        if (requested == LocationPermission.denied ||
            requested == LocationPermission.deniedForever) {
          return null;
        }
      }

      if (permission == LocationPermission.deniedForever) {
        return null;
      }

      return await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high,
      );
    } catch (e) {
      return null;
    }
  }

  /// Navigate to a location using external maps app
  Future<void> navigateToLocation(double latitude, double longitude) async {
    final url = Uri.parse(
      'https://www.google.com/maps/dir/?api=1&destination=$latitude,$longitude',
    );
    if (await canLaunchUrl(url)) {
      await launchUrl(url, mode: LaunchMode.externalApplication);
    }
  }

  // Mock data for development
  List<Friend> _getMockFriends() {
    return [
      Friend(
        id: '1',
        name: 'Alice Chen',
        avatarUrl: null,
        currentLocation: FriendLocation(
          latitude: 37.7849,
          longitude: -122.4094,
          address: 'Union Square, San Francisco',
          addressDetail: '333 Post St',
          timestamp: DateTime.now().subtract(const Duration(minutes: 5)),
          accuracy: 10.0,
          speed: 0.0,
          batteryLevel: 85,
        ),
        lastUpdateTime: DateTime.now().subtract(const Duration(minutes: 5)),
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
          addressDetail: '2500 Mission St',
          timestamp: DateTime.now().subtract(const Duration(minutes: 15)),
          accuracy: 15.0,
          speed: 5.2,
          batteryLevel: 42,
        ),
        lastUpdateTime: DateTime.now().subtract(const Duration(minutes: 15)),
        sharingStatus: SharingStatus.active,
      ),
    ];
  }

  List<Device> _getMockDevices() {
    return [
      Device(
        id: '1',
        name: 'iPhone 15 Pro',
        type: DeviceType.phone,
        currentLocation: DeviceLocation(
          latitude: 37.7749,
          longitude: -122.4194,
          address: 'Financial District',
          timestamp: DateTime.now().subtract(const Duration(minutes: 2)),
          accuracy: 5.0,
        ),
        batteryLevel: 78,
        lastUpdateTime: DateTime.now().subtract(const Duration(minutes: 2)),
        connectionStatus: ConnectionStatus.online,
      ),
      Device(
        id: '2',
        name: 'iPad Air',
        type: DeviceType.tablet,
        currentLocation: DeviceLocation(
          latitude: 37.7949,
          longitude: -122.3994,
          address: 'Embarcadero',
          timestamp: DateTime.now().subtract(const Duration(hours: 1)),
          accuracy: 20.0,
        ),
        batteryLevel: 23,
        lastUpdateTime: DateTime.now().subtract(const Duration(hours: 1)),
        connectionStatus: ConnectionStatus.offline,
      ),
    ];
  }
}
