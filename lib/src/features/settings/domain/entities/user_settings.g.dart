// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_settings.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$UserSettingsImpl _$$UserSettingsImplFromJson(Map<String, dynamic> json) =>
    _$UserSettingsImpl(
      shareMyLocation: json['shareMyLocation'] as bool,
      shareWith: $enumDecode(_$ShareWithEnumMap, json['shareWith']),
      ghostMode: json['ghostMode'] as bool,
      smartAlerts: json['smartAlerts'] as bool,
      sosAlerts: json['sosAlerts'] as bool,
      mapStyle: $enumDecode(_$MapStyleEnumMap, json['mapStyle']),
      distanceUnit: $enumDecode(_$DistanceUnitEnumMap, json['distanceUnit']),
    );

Map<String, dynamic> _$$UserSettingsImplToJson(_$UserSettingsImpl instance) =>
    <String, dynamic>{
      'shareMyLocation': instance.shareMyLocation,
      'shareWith': _$ShareWithEnumMap[instance.shareWith]!,
      'ghostMode': instance.ghostMode,
      'smartAlerts': instance.smartAlerts,
      'sosAlerts': instance.sosAlerts,
      'mapStyle': _$MapStyleEnumMap[instance.mapStyle]!,
      'distanceUnit': _$DistanceUnitEnumMap[instance.distanceUnit]!,
    };

const _$ShareWithEnumMap = {
  ShareWith.everyone: 'everyone',
  ShareWith.friendsOnly: 'friendsOnly',
  ShareWith.nobody: 'nobody',
};

const _$MapStyleEnumMap = {
  MapStyle.standard: 'standard',
  MapStyle.satellite: 'satellite',
  MapStyle.terrain: 'terrain',
};

const _$DistanceUnitEnumMap = {
  DistanceUnit.kilometers: 'kilometers',
  DistanceUnit.miles: 'miles',
};
