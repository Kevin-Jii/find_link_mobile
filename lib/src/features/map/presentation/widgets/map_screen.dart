import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

import '../../../../constants/app_colors.dart';
import '../../../../constants/app_sizes.dart';
import '../controllers/map_controller.dart';
import '../utils/map_marker_builder.dart';
import 'location_card.dart';
import 'map_search_bar.dart';

/// Map screen showing real-time locations of friends and devices
/// Requirements: 2.1
class MapScreen extends ConsumerStatefulWidget {
  const MapScreen({super.key});

  @override
  ConsumerState<MapScreen> createState() => _MapScreenState();
}

class _MapScreenState extends ConsumerState<MapScreen> {
  GoogleMapController? _mapController;
  bool _isMapReady = false;

  // Default camera position (can be updated to user's location)
  static const _defaultPosition = LatLng(37.7749, -122.4194);
  static const _defaultZoom = 12.0;

  // Dark map style JSON
  static const _darkMapStyle = '''
  [
    {"elementType": "geometry", "stylers": [{"color": "#1d2c4d"}]},
    {"elementType": "labels.text.fill", "stylers": [{"color": "#8ec3b9"}]},
    {"elementType": "labels.text.stroke", "stylers": [{"color": "#1a3646"}]},
    {"featureType": "water", "elementType": "geometry.fill", "stylers": [{"color": "#0e1626"}]},
    {"featureType": "road", "elementType": "geometry", "stylers": [{"color": "#304a7d"}]},
    {"featureType": "road", "elementType": "geometry.stroke", "stylers": [{"color": "#255c79"}]}
  ]
  ''';

  @override
  void dispose() {
    if (_isMapReady) {
      _mapController?.dispose();
    }
    _mapController = null;
    super.dispose();
  }

  void _onMapCreated(GoogleMapController controller) {
    if (!mounted) return;
    _mapController = controller;
    _isMapReady = true;
  }

  void _onMarkerTapped(String id, bool isFriend) {
    ref.read(mapControllerProvider.notifier).selectMarker(id, isFriend);
  }

  void _onMapTapped(LatLng position) {
    ref.read(mapControllerProvider.notifier).clearSelection();
  }

  Future<void> _onLocateMe() async {
    final position =
        await ref.read(mapControllerProvider.notifier).getCurrentLocation();
    if (!mounted) return;
    if (position != null && _mapController != null && _isMapReady) {
      await _mapController!.animateCamera(
        CameraUpdate.newLatLngZoom(
          LatLng(position.latitude, position.longitude),
          15.0,
        ),
      );
    }
  }

  void _onNavigate() {
    final state = ref.read(mapControllerProvider);
    if (state.selectedFriend != null) {
      final location = state.selectedFriend!.currentLocation;
      if (location != null) {
        ref.read(mapControllerProvider.notifier).navigateToLocation(
              location.latitude,
              location.longitude,
            );
      }
    } else if (state.selectedDevice != null) {
      final location = state.selectedDevice!.currentLocation;
      if (location != null) {
        ref.read(mapControllerProvider.notifier).navigateToLocation(
              location.latitude,
              location.longitude,
            );
      }
    }
  }

  void _onHistory() {
    // TODO: Navigate to history screen
  }

  void _onSettings() {
    // TODO: Navigate to settings screen
  }

  @override
  Widget build(BuildContext context) {
    final mapState = ref.watch(mapControllerProvider);
    final markers = MapMarkerBuilder.buildMarkers(
      friends: mapState.friends,
      devices: mapState.devices,
      onMarkerTapped: _onMarkerTapped,
    );

    return Scaffold(
      backgroundColor: AppColors.backgroundDark,
      body: Stack(
        children: [
          // Google Map with dark style
          GoogleMap(
            onMapCreated: _onMapCreated,
            initialCameraPosition: const CameraPosition(
              target: _defaultPosition,
              zoom: _defaultZoom,
            ),
            style: _darkMapStyle,
            markers: markers,
            onTap: _onMapTapped,
            myLocationEnabled: true,
            myLocationButtonEnabled: false,
            zoomControlsEnabled: false,
            mapToolbarEnabled: false,
          ),

          // Search bar at top
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(AppSizes.p16),
              child: MapSearchBar(
                onSearch: (query) {
                  ref.read(mapControllerProvider.notifier).search(query);
                },
                onSettingsTap: _onSettings,
              ),
            ),
          ),

          // Locate me button
          Positioned(
            right: AppSizes.p16,
            bottom: mapState.selectedFriend != null ||
                    mapState.selectedDevice != null
                ? 200
                : AppSizes.p24,
            child: FloatingActionButton(
              mini: true,
              backgroundColor: AppColors.surfaceDark,
              onPressed: _onLocateMe,
              child: const Icon(
                Icons.my_location,
                color: AppColors.primary,
              ),
            ),
          ),

          // Location card at bottom (when marker selected)
          if (mapState.selectedFriend != null)
            Positioned(
              left: 0,
              right: 0,
              bottom: 0,
              child: LocationCard(
                friend: mapState.selectedFriend,
                onNavigate: _onNavigate,
                onHistory: _onHistory,
                onClose: () {
                  ref.read(mapControllerProvider.notifier).clearSelection();
                },
              ),
            ),
          if (mapState.selectedDevice != null)
            Positioned(
              left: 0,
              right: 0,
              bottom: 0,
              child: LocationCard(
                device: mapState.selectedDevice,
                onNavigate: _onNavigate,
                onHistory: _onHistory,
                onClose: () {
                  ref.read(mapControllerProvider.notifier).clearSelection();
                },
              ),
            ),
        ],
      ),
    );
  }
}
