import 'package:freezed_annotation/freezed_annotation.dart';

part 'user_settings.freezed.dart';
part 'user_settings.g.dart';

/// Who the user shares their location with
enum ShareWith {
  /// Share with everyone
  everyone,

  /// Share only with friends
  friendsOnly,

  /// Don't share with anyone
  nobody,
}

/// Map display style
enum MapStyle {
  /// Standard map view
  standard,

  /// Satellite imagery
  satellite,

  /// Terrain view
  terrain,
}

/// Distance measurement unit
enum DistanceUnit {
  /// Kilometers
  kilometers,

  /// Miles
  miles,
}

/// User settings entity
///
/// Contains all user preferences for location sharing,
/// notifications, and map display.
@freezed
class UserSettings with _$UserSettings {
  const factory UserSettings({
    /// Whether the user is sharing their location
    required bool shareMyLocation,

    /// Who the user shares their location with
    required ShareWith shareWith,

    /// Whether ghost mode is enabled (hides/blurs location)
    required bool ghostMode,

    /// Whether smart alerts are enabled
    required bool smartAlerts,

    /// Whether SOS alerts are enabled
    required bool sosAlerts,

    /// Preferred map display style
    required MapStyle mapStyle,

    /// Preferred distance measurement unit
    required DistanceUnit distanceUnit,
  }) = _UserSettings;

  factory UserSettings.fromJson(Map<String, dynamic> json) =>
      _$UserSettingsFromJson(json);

  /// Default settings for a new user
  static const UserSettings defaultSettings = UserSettings(
    shareMyLocation: true,
    shareWith: ShareWith.friendsOnly,
    ghostMode: false,
    smartAlerts: true,
    sosAlerts: true,
    mapStyle: MapStyle.standard,
    distanceUnit: DistanceUnit.kilometers,
  );
}
