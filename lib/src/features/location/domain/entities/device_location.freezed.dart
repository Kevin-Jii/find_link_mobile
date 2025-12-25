// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'device_location.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

DeviceLocation _$DeviceLocationFromJson(Map<String, dynamic> json) {
  return _DeviceLocation.fromJson(json);
}

/// @nodoc
mixin _$DeviceLocation {
  /// Latitude coordinate
  double get latitude => throw _privateConstructorUsedError;

  /// Longitude coordinate
  double get longitude => throw _privateConstructorUsedError;

  /// Human-readable address
  String? get address => throw _privateConstructorUsedError;

  /// Timestamp when this location was recorded
  DateTime get timestamp => throw _privateConstructorUsedError;

  /// Location accuracy in meters
  double? get accuracy => throw _privateConstructorUsedError;

  /// Serializes this DeviceLocation to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of DeviceLocation
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $DeviceLocationCopyWith<DeviceLocation> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $DeviceLocationCopyWith<$Res> {
  factory $DeviceLocationCopyWith(
          DeviceLocation value, $Res Function(DeviceLocation) then) =
      _$DeviceLocationCopyWithImpl<$Res, DeviceLocation>;
  @useResult
  $Res call(
      {double latitude,
      double longitude,
      String? address,
      DateTime timestamp,
      double? accuracy});
}

/// @nodoc
class _$DeviceLocationCopyWithImpl<$Res, $Val extends DeviceLocation>
    implements $DeviceLocationCopyWith<$Res> {
  _$DeviceLocationCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of DeviceLocation
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? latitude = null,
    Object? longitude = null,
    Object? address = freezed,
    Object? timestamp = null,
    Object? accuracy = freezed,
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
      timestamp: null == timestamp
          ? _value.timestamp
          : timestamp // ignore: cast_nullable_to_non_nullable
              as DateTime,
      accuracy: freezed == accuracy
          ? _value.accuracy
          : accuracy // ignore: cast_nullable_to_non_nullable
              as double?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$DeviceLocationImplCopyWith<$Res>
    implements $DeviceLocationCopyWith<$Res> {
  factory _$$DeviceLocationImplCopyWith(_$DeviceLocationImpl value,
          $Res Function(_$DeviceLocationImpl) then) =
      __$$DeviceLocationImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {double latitude,
      double longitude,
      String? address,
      DateTime timestamp,
      double? accuracy});
}

/// @nodoc
class __$$DeviceLocationImplCopyWithImpl<$Res>
    extends _$DeviceLocationCopyWithImpl<$Res, _$DeviceLocationImpl>
    implements _$$DeviceLocationImplCopyWith<$Res> {
  __$$DeviceLocationImplCopyWithImpl(
      _$DeviceLocationImpl _value, $Res Function(_$DeviceLocationImpl) _then)
      : super(_value, _then);

  /// Create a copy of DeviceLocation
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? latitude = null,
    Object? longitude = null,
    Object? address = freezed,
    Object? timestamp = null,
    Object? accuracy = freezed,
  }) {
    return _then(_$DeviceLocationImpl(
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
      timestamp: null == timestamp
          ? _value.timestamp
          : timestamp // ignore: cast_nullable_to_non_nullable
              as DateTime,
      accuracy: freezed == accuracy
          ? _value.accuracy
          : accuracy // ignore: cast_nullable_to_non_nullable
              as double?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$DeviceLocationImpl implements _DeviceLocation {
  const _$DeviceLocationImpl(
      {required this.latitude,
      required this.longitude,
      this.address,
      required this.timestamp,
      this.accuracy});

  factory _$DeviceLocationImpl.fromJson(Map<String, dynamic> json) =>
      _$$DeviceLocationImplFromJson(json);

  /// Latitude coordinate
  @override
  final double latitude;

  /// Longitude coordinate
  @override
  final double longitude;

  /// Human-readable address
  @override
  final String? address;

  /// Timestamp when this location was recorded
  @override
  final DateTime timestamp;

  /// Location accuracy in meters
  @override
  final double? accuracy;

  @override
  String toString() {
    return 'DeviceLocation(latitude: $latitude, longitude: $longitude, address: $address, timestamp: $timestamp, accuracy: $accuracy)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$DeviceLocationImpl &&
            (identical(other.latitude, latitude) ||
                other.latitude == latitude) &&
            (identical(other.longitude, longitude) ||
                other.longitude == longitude) &&
            (identical(other.address, address) || other.address == address) &&
            (identical(other.timestamp, timestamp) ||
                other.timestamp == timestamp) &&
            (identical(other.accuracy, accuracy) ||
                other.accuracy == accuracy));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType, latitude, longitude, address, timestamp, accuracy);

  /// Create a copy of DeviceLocation
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$DeviceLocationImplCopyWith<_$DeviceLocationImpl> get copyWith =>
      __$$DeviceLocationImplCopyWithImpl<_$DeviceLocationImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$DeviceLocationImplToJson(
      this,
    );
  }
}

abstract class _DeviceLocation implements DeviceLocation {
  const factory _DeviceLocation(
      {required final double latitude,
      required final double longitude,
      final String? address,
      required final DateTime timestamp,
      final double? accuracy}) = _$DeviceLocationImpl;

  factory _DeviceLocation.fromJson(Map<String, dynamic> json) =
      _$DeviceLocationImpl.fromJson;

  /// Latitude coordinate
  @override
  double get latitude;

  /// Longitude coordinate
  @override
  double get longitude;

  /// Human-readable address
  @override
  String? get address;

  /// Timestamp when this location was recorded
  @override
  DateTime get timestamp;

  /// Location accuracy in meters
  @override
  double? get accuracy;

  /// Create a copy of DeviceLocation
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$DeviceLocationImplCopyWith<_$DeviceLocationImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
