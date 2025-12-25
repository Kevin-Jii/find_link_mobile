import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:geo_link/src/features/location/domain/entities/friend_location.dart';

// Re-export FriendLocation for convenience
export 'package:geo_link/src/features/location/domain/entities/friend_location.dart';

part 'friend.freezed.dart';
part 'friend.g.dart';

/// Sharing status for a friend's location
enum SharingStatus {
  /// Friend is actively sharing their location
  active,

  /// Friend has paused location sharing
  paused,

  /// Friend request is pending
  pending,
}

/// Friend entity representing a user who shares their location
///
/// Contains information about a friend including their profile data,
/// current location, and sharing status.
@Freezed(toJson: true, fromJson: true)
class Friend with _$Friend {
  const factory Friend({
    /// Unique identifier for the friend
    required String id,

    /// Display name of the friend
    required String name,

    /// URL to the friend's avatar image
    String? avatarUrl,

    /// Current location of the friend (null if not available)
    required FriendLocation? currentLocation,

    /// Last time the friend's location was updated
    required DateTime? lastUpdateTime,

    /// Current sharing status of the friend
    required SharingStatus sharingStatus,
  }) = _Friend;

  factory Friend.fromJson(Map<String, dynamic> json) => _$FriendFromJson(json);
}
