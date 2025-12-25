// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'friend_location.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

FriendLocation _$FriendLocationFromJson(Map<String, dynamic> json) {
  return _FriendLocation.fromJson(json);
}

/// @nodoc
mixin _$FriendLocation {
  /// Latitude coordinate
  double get latitude => throw _privateConstructorUsedError;

  /// Longitude coordinate
  double get longitude => throw _privateConstructorUsedError;

  /// Human-readable address
  String? get address => throw _privateConstructorUsedError;

  /// Additional address details
  String? get addressDetail => throw _privateConstructorUsedError;

  /// Timestamp when this location was recorded
  DateTime get timestamp => throw _privateConstructorUsedError;

  /// Location accuracy in meters
  double? get accuracy => throw _privateConstructorUsedError;

  /// Movement speed in m/s
  double? get speed => throw _privateConstructorUsedError;

  /// Battery level percentage (0-100)
  int? get batteryLevel => throw _privateConstructorUsedError;

  /// Serializes this FriendLocation to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of FriendLocation
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $FriendLocationCopyWith<FriendLocation> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $FriendLocationCopyWith<$Res> {
  factory $FriendLocationCopyWith(
          FriendLocation value, $Res Function(FriendLocation) then) =
      _$FriendLocationCopyWithImpl<$Res, FriendLocation>;
  @useResult
  $Res call(
      {double latitude,
      double longitude,
      String? address,
      String? addressDetail,
      DateTime timestamp,
      double? accuracy,
      double? speed,
      int? batteryLevel});
}

/// @nodoc
class _$FriendLocationCopyWithImpl<$Res, $Val extends FriendLocation>
    implements $FriendLocationCopyWith<$Res> {
  _$FriendLocationCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of FriendLocation
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? latitude = null,
    Object? longitude = null,
    Object? address = freezed,
    Object? addressDetail = freezed,
    Object? timestamp = null,
    Object? accuracy = freezed,
    Object? speed = freezed,
    Object? batteryLevel = freezed,
  }) {
    return _then(_value.copyWith(
      latitude: null == latitude
          ? _value.latitude
          : latitude // ignore: cast_nullable_to_non_nullable
              as double,
      longitude: null == longitude
          ? _value.longitude
          : longitude // ignore: cast_nullable_to_non_nullable
              as double,
      address: freezed == address
          ? _value.address
          : address // ignore: cast_nullable_to_non_nullable
              as String?,
      addressDetail: freezed == addressDetail
          ? _value.addressDetail
          : addressDetail // ignore: cast_nullable_to_non_nullable
              as String?,
      timestamp: null == timestamp
          ? _value.timestamp
          : timestamp // ignore: cast_nullable_to_non_nullable
              as DateTime,
      accuracy: freezed == accuracy
          ? _value.accuracy
          : accuracy // ignore: cast_nullable_to_non_nullable
              as double?,
      speed: freezed == speed
          ? _value.speed
          : speed // ignore: cast_nullable_to_non_nullable
              as double?,
      batteryLevel: freezed == batteryLevel
          ? _value.batteryLevel
          : batteryLevel // ignore: cast_nullable_to_non_nullable
              as int?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$FriendLocationImplCopyWith<$Res>
    implements $FriendLocationCopyWith<$Res> {
  factory _$$FriendLocationImplCopyWith(_$FriendLocationImpl value,
          $Res Function(_$FriendLocationImpl) then) =
      __$$FriendLocationImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {double latitude,
      double longitude,
      String? address,
      String? addressDetail,
      DateTime timestamp,
      double? accuracy,
      double? speed,
      int? batteryLevel});
}

/// @nodoc
class __$$FriendLocationImplCopyWithImpl<$Res>
    extends _$FriendLocationCopyWithImpl<$Res, _$FriendLocationImpl>
    implements _$$FriendLocationImplCopyWith<$Res> {
  __$$FriendLocationImplCopyWithImpl(
      _$FriendLocationImpl _value, $Res Function(_$FriendLocationImpl) _then)
      : super(_value, _then);

  /// Create a copy of FriendLocation
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? latitude = null,
    Object? longitude = null,
    Object? address = freezed,
    Object? addressDetail = freezed,
    Object? timestamp = null,
    Object? accuracy = freezed,
    Object? speed = freezed,
    Object? batteryLevel = freezed,
  }) {
    return _then(_$FriendLocationImpl(
      latitude: null == latitude
          ? _value.latitude
          : latitude // ignore: cast_nullable_to_non_nullable
              as double,
      longitude: null == longitude
          ? _value.longitude
          : longitude // ignore: cast_nullable_to_non_nullable
              as double,
      address: freezed == address
          ? _value.address
          : address // ignore: cast_nullable_to_non_nullable
              as String?,
      addressDetail: freezed == addressDetail
          ? _value.addressDetail
          : addressDetail // ignore: cast_nullable_to_non_nullable
              as String?,
      timestamp: null == timestamp
          ? _value.timestamp
          : timestamp // ignore: cast_nullable_to_non_nullable
              as DateTime,
      accuracy: freezed == accuracy
          ? _value.accuracy
          : accuracy // ignore: cast_nullable_to_non_nullable
              as double?,
      speed: freezed == speed
          ? _value.speed
          : speed // ignore: cast_nullable_to_non_nullable
              as double?,
      batteryLevel: freezed == batteryLevel
          ? _value.batteryLevel
          : batteryLevel // ignore: cast_nullable_to_non_nullable
              as int?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$FriendLocationImpl implements _FriendLocation {
  const _$FriendLocationImpl(
      {required this.latitude,
      required this.longitude,
      this.address,
      this.addressDetail,
      required this.timestamp,
      this.accuracy,
      this.speed,
      this.batteryLevel});

  factory _$FriendLocationImpl.fromJson(Map<String, dynamic> json) =>
      _$$FriendLocationImplFromJson(json);

  /// Latitude coordinate
  @override
  final double latitude;

  /// Longitude coordinate
  @override
  final double longitude;

  /// Human-readable address
  @override
  final String? address;

  /// Additional address details
  @override
  final String? addressDetail;

  /// Timestamp when this location was recorded
  @override
  final DateTime timestamp;

  /// Location accuracy in meters
  @override
  final double? accuracy;

  /// Movement speed in m/s
  @override
  final double? speed;

  /// Battery level percentage (0-100)
  @override
  final int? batteryLevel;

  @override
  String toString() {
    return 'FriendLocation(latitude: $latitude, longitude: $longitude, address: $address, addressDetail: $addressDetail, timestamp: $timestamp, accuracy: $accuracy, speed: $speed, batteryLevel: $batteryLevel)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$FriendLocationImpl &&
            (identical(other.latitude, latitude) ||
                other.latitude == latitude) &&
            (identical(other.longitude, longitude) ||
                other.longitude == longitude) &&
            (identical(other.address, address) || other.address == address) &&
            (identical(other.addressDetail, addressDetail) ||
                other.addressDetail == addressDetail) &&
            (identical(other.timestamp, timestamp) ||
                other.timestamp == timestamp) &&
            (identical(other.accuracy, accuracy) ||
                other.accuracy == accuracy) &&
            (identical(other.speed, speed) || other.speed == speed) &&
            (identical(other.batteryLevel, batteryLevel) ||
                other.batteryLevel == batteryLevel));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, latitude, longitude, address,
      addressDetail, timestamp, accuracy, speed, batteryLevel);

  /// Create a copy of FriendLocation
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$FriendLocationImplCopyWith<_$FriendLocationImpl> get copyWith =>
      __$$FriendLocationImplCopyWithImpl<_$FriendLocationImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$FriendLocationImplToJson(
      this,
    );
  }
}

abstract class _FriendLocation implements FriendLocation {
  const factory _FriendLocation(
      {required final double latitude,
      required final double longitude,
      final String? address,
      final String? addressDetail,
      required final DateTime timestamp,
      final double? accuracy,
      final double? speed,
      final int? batteryLevel}) = _$FriendLocationImpl;

  factory _FriendLocation.fromJson(Map<String, dynamic> json) =
      _$FriendLocationImpl.fromJson;

  /// Latitude coordinate
  @override
  double get latitude;

  /// Longitude coordinate
  @override
  double get longitude;

  /// Human-readable address
  @override
  String? get address;

  /// Additional address details
  @override
  String? get addressDetail;

  /// Timestamp when this location was recorded
  @override
  DateTime get timestamp;

  /// Location accuracy in meters
  @override
  double? get accuracy;

  /// Movement speed in m/s
  @override
  double? get speed;

  /// Battery level percentage (0-100)
  @override
  int? get batteryLevel;

  /// Create a copy of FriendLocation
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$FriendLocationImplCopyWith<_$FriendLocationImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
