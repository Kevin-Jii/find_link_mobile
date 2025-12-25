// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'device.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$DeviceImpl _$$DeviceImplFromJson(Map<String, dynamic> json) => _$DeviceImpl(
      id: json['id'] as String,
      name: json['name'] as String,
      type: $enumDecode(_$DeviceTypeEnumMap, json['type']),
      currentLocation: json['currentLocation'] == null
          ? null
          : DeviceLocation.fromJson(
              json['currentLocation'] as Map<String, dynamic>),
      batteryLevel: (json['batteryLevel'] as num?)?.toInt(),
      lastUpdateTime: json['lastUpdateTime'] == null
          ? null
          : DateTime.parse(json['lastUpdateTime'] as String),
      connectionStatus:
          $enumDecode(_$ConnectionStatusEnumMap, json['connectionStatus']),
    );

Map<String, dynamic> _$$DeviceImplToJson(_$DeviceImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'type': _$DeviceTypeEnumMap[instance.type]!,
      'currentLocation': instance.currentLocation?.toJson(),
      'batteryLevel': instance.batteryLevel,
      'lastUpdateTime': instance.lastUpdateTime?.toIso8601String(),
      'connectionStatus': _$ConnectionStatusEnumMap[instance.connectionStatus]!,
    };

const _$DeviceTypeEnumMap = {
  DeviceType.phone: 'phone',
  DeviceType.tablet: 'tablet',
  DeviceType.laptop: 'laptop',
  DeviceType.watch: 'watch',
  DeviceType.tracker: 'tracker',
};

const _$ConnectionStatusEnumMap = {
  ConnectionStatus.online: 'online',
  ConnectionStatus.offline: 'offline',
  ConnectionStatus.unknown: 'unknown',
};
