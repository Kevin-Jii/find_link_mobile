import 'package:freezed_annotation/freezed_annotation.dart';

part 'device_location.freezed.dart';
part 'device_location.g.dart';

/// Location data for a device
///
/// Contains geographic coordinates and additional location metadata.
@freezed
class DeviceLocation with _$DeviceLocation {
  const factory DeviceLocation({
    /// Latitude coordinate
    required double latitude,

    /// Longitude coordinate
    required double longitude,

    /// Human-readable address
    String? address,

    /// Timestamp when this location was recorded
    required DateTime timestamp,

    /// Location accuracy in meters
    double? accuracy,
  }) = _DeviceLocation;

  factory DeviceLocation.fromJson(Map<String, dynamic> json) =>
      _$DeviceLocationFromJson(json);
}
