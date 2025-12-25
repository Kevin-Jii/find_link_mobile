// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'friend.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$FriendImpl _$$FriendImplFromJson(Map<String, dynamic> json) => _$FriendImpl(
      id: json['id'] as String,
      name: json['name'] as String,
      avatarUrl: json['avatarUrl'] as String?,
      currentLocation: json['currentLocation'] == null
          ? null
          : FriendLocation.fromJson(
              json['currentLocation'] as Map<String, dynamic>),
      lastUpdateTime: json['lastUpdateTime'] == null
          ? null
          : DateTime.parse(json['lastUpdateTime'] as String),
      sharingStatus: $enumDecode(_$SharingStatusEnumMap, json['sharingStatus']),
    );

Map<String, dynamic> _$$FriendImplToJson(_$FriendImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'avatarUrl': instance.avatarUrl,
      'currentLocation': instance.currentLocation?.toJson(),
      'lastUpdateTime': instance.lastUpdateTime?.toIso8601String(),
      'sharingStatus': _$SharingStatusEnumMap[instance.sharingStatus]!,
    };

const _$SharingStatusEnumMap = {
  SharingStatus.active: 'active',
  SharingStatus.paused: 'paused',
  SharingStatus.pending: 'pending',
};
