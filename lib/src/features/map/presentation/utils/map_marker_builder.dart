import 'package:flutter/foundation.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

import '../../../devices/domain/entities/device.dart';
import '../../../friends/domain/entities/friend.dart';

/// Utility class for building map markers from friends and devices
/// Requirements: 2.1
class MapMarkerBuilder {
  /// Build markers for a list of friends and devices
  /// Returns a set of markers where each entity with a valid location
  /// has exactly one corresponding marker
  static Set<Marker> buildMarkers({
    required List<Friend> friends,
    required List<Device> devices,
    required void Function(String id, bool isFriend) onMarkerTapped,
  }) {
    final markers = <Marker>{};

    // Add friend markers
    for (final friend in friends) {
      final marker = buildFriendMarker(
        friend: friend,
        onTap: () => onMarkerTapped(friend.id, true),
      );
      if (marker != null) {
        markers.add(marker);
      }
    }

    // Add device markers
    for (final device in devices) {
      final marker = buildDeviceMarker(
        device: device,
        onTap: () => onMarkerTapped(device.id, false),
      );
      if (marker != null) {
        markers.add(marker);
      }
    }

    return markers;
  }

  /// Build a marker for a single friend
  /// Returns null if the friend has no location data
  static Marker? buildFriendMarker({
    required Friend friend,
    required VoidCallback onTap,
  }) {
    if (friend.currentLocation == null) {
      return null;
    }

    return Marker(
      markerId: MarkerId('friend_${friend.id}'),
      position: LatLng(
        friend.currentLocation!.latitude,
        friend.currentLocation!.longitude,
      ),
      icon: BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueAzure),
      onTap: onTap,
      infoWindow: InfoWindow(
        title: friend.name,
        snippet: friend.currentLocation?.address,
      ),
    );
  }

  /// Build a marker for a single device
  /// Returns null if the device has no location data
  static Marker? buildDeviceMarker({
    required Device device,
    required VoidCallback onTap,
  }) {
    if (device.currentLocation == null) {
      return null;
    }

    // Use different hue based on connection status
    final hue = device.connectionStatus == ConnectionStatus.online
        ? BitmapDescriptor.hueGreen
        : BitmapDescriptor.hueOrange;

    return Marker(
      markerId: MarkerId('device_${device.id}'),
      position: LatLng(
        device.currentLocation!.latitude,
        device.currentLocation!.longitude,
      ),
      icon: BitmapDescriptor.defaultMarkerWithHue(hue),
      onTap: onTap,
      infoWindow: InfoWindow(
        title: device.name,
        snippet: device.currentLocation?.address,
      ),
    );
  }

  /// Count the number of markers that would be created for the given data
  /// This is useful for testing Property 3: Map Markers Correspond to Data
  static int countMarkersForData({
    required List<Friend> friends,
    required List<Device> devices,
  }) {
    int count = 0;

    for (final friend in friends) {
      if (friend.currentLocation != null) {
        count++;
      }
    }

    for (final device in devices) {
      if (device.currentLocation != null) {
        count++;
      }
    }

    return count;
  }
}
