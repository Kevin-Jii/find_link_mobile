import 'package:freezed_annotation/freezed_annotation.dart';

part 'friend_location.freezed.dart';
part 'friend_location.g.dart';

/// Location data for a friend
///
/// Contains geographic coordinates and additional location metadata.
@freezed
class FriendLocation with _$FriendLocation {
  const factory FriendLocation({
    /// Latitude coordinate
    required double latitude,

    /// Longitude coordinate
    required double longitude,

    /// Human-readable address
    String? address,

    /// Additional address details
    String? addressDetail,

    /// Timestamp when this location was recorded
    required DateTime timestamp,

    /// Location accuracy in meters
    double? accuracy,

    /// Movement speed in m/s
    double? speed,

    /// Battery level percentage (0-100)
    int? batteryLevel,
  }) = _FriendLocation;

  factory FriendLocation.fromJson(Map<String, dynamic> json) =>
      _$FriendLocationFromJson(json);
}
