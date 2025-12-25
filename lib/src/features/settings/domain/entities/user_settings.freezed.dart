// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'user_settings.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

UserSettings _$UserSettingsFromJson(Map<String, dynamic> json) {
  return _UserSettings.fromJson(json);
}

/// @nodoc
mixin _$UserSettings {
  /// Whether the user is sharing their location
  bool get shareMyLocation => throw _privateConstructorUsedError;

  /// Who the user shares their location with
  ShareWith get shareWith => throw _privateConstructorUsedError;

  /// Whether ghost mode is enabled (hides/blurs location)
  bool get ghostMode => throw _privateConstructorUsedError;

  /// Whether smart alerts are enabled
  bool get smartAlerts => throw _privateConstructorUsedError;

  /// Whether SOS alerts are enabled
  bool get sosAlerts => throw _privateConstructorUsedError;

  /// Preferred map display style
  MapStyle get mapStyle => throw _privateConstructorUsedError;

  /// Preferred distance measurement unit
  DistanceUnit get distanceUnit => throw _privateConstructorUsedError;

  /// Serializes this UserSettings to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of UserSettings
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $UserSettingsCopyWith<UserSettings> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $UserSettingsCopyWith<$Res> {
  factory $UserSettingsCopyWith(
          UserSettings value, $Res Function(UserSettings) then) =
      _$UserSettingsCopyWithImpl<$Res, UserSettings>;
  @useResult
  $Res call(
      {bool shareMyLocation,
      ShareWith shareWith,
      bool ghostMode,
      bool smartAlerts,
      bool sosAlerts,
      MapStyle mapStyle,
      DistanceUnit distanceUnit});
}

/// @nodoc
class _$UserSettingsCopyWithImpl<$Res, $Val extends UserSettings>
    implements $UserSettingsCopyWith<$Res> {
  _$UserSettingsCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of UserSettings
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? shareMyLocation = null,
    Object? shareWith = null,
    Object? ghostMode = null,
    Object? smartAlerts = null,
    Object? sosAlerts = null,
    Object? mapStyle = null,
    Object? distanceUnit = null,
  }) {
    return _then(_value.copyWith(
      shareMyLocation: null == shareMyLocation
          ? _value.shareMyLocation
          : shareMyLocation // ignore: cast_nullable_to_non_nullable
              as bool,
      shareWith: null == shareWith
          ? _value.shareWith
          : shareWith // ignore: cast_nullable_to_non_nullable
              as ShareWith,
      ghostMode: null == ghostMode
          ? _value.ghostMode
          : ghostMode // ignore: cast_nullable_to_non_nullable
              as bool,
      smartAlerts: null == smartAlerts
          ? _value.smartAlerts
          : smartAlerts // ignore: cast_nullable_to_non_nullable
              as bool,
      sosAlerts: null == sosAlerts
          ? _value.sosAlerts
          : sosAlerts // ignore: cast_nullable_to_non_nullable
              as bool,
      mapStyle: null == mapStyle
          ? _value.mapStyle
          : mapStyle // ignore: cast_nullable_to_non_nullable
              as MapStyle,
      distanceUnit: null == distanceUnit
          ? _value.distanceUnit
          : distanceUnit // ignore: cast_nullable_to_non_nullable
              as DistanceUnit,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$UserSettingsImplCopyWith<$Res>
    implements $UserSettingsCopyWith<$Res> {
  factory _$$UserSettingsImplCopyWith(
          _$UserSettingsImpl value, $Res Function(_$UserSettingsImpl) then) =
      __$$UserSettingsImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {bool shareMyLocation,
      ShareWith shareWith,
      bool ghostMode,
      bool smartAlerts,
      bool sosAlerts,
      MapStyle mapStyle,
      DistanceUnit distanceUnit});
}

/// @nodoc
class __$$UserSettingsImplCopyWithImpl<$Res>
    extends _$UserSettingsCopyWithImpl<$Res, _$UserSettingsImpl>
    implements _$$UserSettingsImplCopyWith<$Res> {
  __$$UserSettingsImplCopyWithImpl(
      _$UserSettingsImpl _value, $Res Function(_$UserSettingsImpl) _then)
      : super(_value, _then);

  /// Create a copy of UserSettings
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? shareMyLocation = null,
    Object? shareWith = null,
    Object? ghostMode = null,
    Object? smartAlerts = null,
    Object? sosAlerts = null,
    Object? mapStyle = null,
    Object? distanceUnit = null,
  }) {
    return _then(_$UserSettingsImpl(
      shareMyLocation: null == shareMyLocation
          ? _value.shareMyLocation
          : shareMyLocation // ignore: cast_nullable_to_non_nullable
              as bool,
      shareWith: null == shareWith
          ? _value.shareWith
          : shareWith // ignore: cast_nullable_to_non_nullable
              as ShareWith,
      ghostMode: null == ghostMode
          ? _value.ghostMode
          : ghostMode // ignore: cast_nullable_to_non_nullable
              as bool,
      smartAlerts: null == smartAlerts
          ? _value.smartAlerts
          : smartAlerts // ignore: cast_nullable_to_non_nullable
              as bool,
      sosAlerts: null == sosAlerts
          ? _value.sosAlerts
          : sosAlerts // ignore: cast_nullable_to_non_nullable
              as bool,
      mapStyle: null == mapStyle
          ? _value.mapStyle
          : mapStyle // ignore: cast_nullable_to_non_nullable
              as MapStyle,
      distanceUnit: null == distanceUnit
          ? _value.distanceUnit
          : distanceUnit // ignore: cast_nullable_to_non_nullable
              as DistanceUnit,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$UserSettingsImpl implements _UserSettings {
  const _$UserSettingsImpl(
      {required this.shareMyLocation,
      required this.shareWith,
      required this.ghostMode,
      required this.smartAlerts,
      required this.sosAlerts,
      required this.mapStyle,
      required this.distanceUnit});

  factory _$UserSettingsImpl.fromJson(Map<String, dynamic> json) =>
      _$$UserSettingsImplFromJson(json);

  /// Whether the user is sharing their location
  @override
  final bool shareMyLocation;

  /// Who the user shares their location with
  @override
  final ShareWith shareWith;

  /// Whether ghost mode is enabled (hides/blurs location)
  @override
  final bool ghostMode;

  /// Whether smart alerts are enabled
  @override
  final bool smartAlerts;

  /// Whether SOS alerts are enabled
  @override
  final bool sosAlerts;

  /// Preferred map display style
  @override
  final MapStyle mapStyle;

  /// Preferred distance measurement unit
  @override
  final DistanceUnit distanceUnit;

  @override
  String toString() {
    return 'UserSettings(shareMyLocation: $shareMyLocation, shareWith: $shareWith, ghostMode: $ghostMode, smartAlerts: $smartAlerts, sosAlerts: $sosAlerts, mapStyle: $mapStyle, distanceUnit: $distanceUnit)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$UserSettingsImpl &&
            (identical(other.shareMyLocation, shareMyLocation) ||
                other.shareMyLocation == shareMyLocation) &&
            (identical(other.shareWith, shareWith) ||
                other.shareWith == shareWith) &&
            (identical(other.ghostMode, ghostMode) ||
                other.ghostMode == ghostMode) &&
            (identical(other.smartAlerts, smartAlerts) ||
                other.smartAlerts == smartAlerts) &&
            (identical(other.sosAlerts, sosAlerts) ||
                other.sosAlerts == sosAlerts) &&
            (identical(other.mapStyle, mapStyle) ||
                other.mapStyle == mapStyle) &&
            (identical(other.distanceUnit, distanceUnit) ||
                other.distanceUnit == distanceUnit));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, shareMyLocation, shareWith,
      ghostMode, smartAlerts, sosAlerts, mapStyle, distanceUnit);

  /// Create a copy of UserSettings
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$UserSettingsImplCopyWith<_$UserSettingsImpl> get copyWith =>
      __$$UserSettingsImplCopyWithImpl<_$UserSettingsImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$UserSettingsImplToJson(
      this,
    );
  }
}

abstract class _UserSettings implements UserSettings {
  const factory _UserSettings(
      {required final bool shareMyLocation,
      required final ShareWith shareWith,
      required final bool ghostMode,
      required final bool smartAlerts,
      required final bool sosAlerts,
      required final MapStyle mapStyle,
      required final DistanceUnit distanceUnit}) = _$UserSettingsImpl;

  factory _UserSettings.fromJson(Map<String, dynamic> json) =
      _$UserSettingsImpl.fromJson;

  /// Whether the user is sharing their location
  @override
  bool get shareMyLocation;

  /// Who the user shares their location with
  @override
  ShareWith get shareWith;

  /// Whether ghost mode is enabled (hides/blurs location)
  @override
  bool get ghostMode;

  /// Whether smart alerts are enabled
  @override
  bool get smartAlerts;

  /// Whether SOS alerts are enabled
  @override
  bool get sosAlerts;

  /// Preferred map display style
  @override
  MapStyle get mapStyle;

  /// Preferred distance measurement unit
  @override
  DistanceUnit get distanceUnit;

  /// Create a copy of UserSettings
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$UserSettingsImplCopyWith<_$UserSettingsImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
