import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:geo_link/src/features/location/domain/entities/device_location.dart';

// Re-export DeviceLocation for convenience
export 'package:geo_link/src/features/location/domain/entities/device_location.dart';

part 'device.freezed.dart';
part 'device.g.dart';

/// Type of device that can be tracked
enum DeviceType {
  /// Mobile phone
  phone,

  /// Tablet device
  tablet,

  /// Laptop computer
  laptop,

  /// Smartwatch
  watch,

  /// GPS tracker device
  tracker,
}

/// Connection status of a device
enum ConnectionStatus {
  /// Device is online and connected
  online,

  /// Device is offline
  offline,

  /// Connection status is unknown
  unknown,
}

/// Device entity representing a trackable device
///
/// Contains information about a device including its type,
/// current location, battery level, and connection status.
@Freezed(toJson: true, fromJson: true)
class Device with _$Device {
  const factory Device({
    /// Unique identifier for the device
    required String id,

    /// Display name of the device
    required String name,

    /// Type of the device
    required DeviceType type,

    /// Current location of the device (null if not available)
    required DeviceLocation? currentLocation,

    /// Battery level percentage (0-100, null if not available)
    int? batteryLevel,

    /// Last time the device's location was updated
    required DateTime? lastUpdateTime,

    /// Current connection status of the device
    required ConnectionStatus connectionStatus,
  }) = _Device;

  factory Device.fromJson(Map<String, dynamic> json) => _$DeviceFromJson(json);
}
