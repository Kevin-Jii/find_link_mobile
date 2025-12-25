// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'friend_location.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$FriendLocationImpl _$$FriendLocationImplFromJson(Map<String, dynamic> json) =>
    _$FriendLocationImpl(
      latitude: (json['latitude'] as num).toDouble(),
      longitude: (json['longitude'] as num).toDouble(),
      address: json['address'] as String?,
      addressDetail: json['addressDetail'] as String?,
      timestamp: DateTime.parse(json['timestamp'] as String),
      accuracy: (json['accuracy'] as num?)?.toDouble(),
      speed: (json['speed'] as num?)?.toDouble(),
      batteryLevel: (json['batteryLevel'] as num?)?.toInt(),
    );

Map<String, dynamic> _$$FriendLocationImplToJson(
        _$FriendLocationImpl instance) =>
    <String, dynamic>{
      'latitude': instance.latitude,
      'longitude': instance.longitude,
      'address': instance.address,
      'addressDetail': instance.addressDetail,
      'timestamp': instance.timestamp.toIso8601String(),
      'accuracy': instance.accuracy,
      'speed': instance.speed,
      'batteryLevel': instance.batteryLevel,
    };
