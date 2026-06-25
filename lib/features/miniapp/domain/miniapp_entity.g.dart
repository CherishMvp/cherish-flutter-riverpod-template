// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'miniapp_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$MiniAppEntityImpl _$$MiniAppEntityImplFromJson(Map<String, dynamic> json) =>
    _$MiniAppEntityImpl(
      appId: json['appId'] as String,
      name: json['name'] as String,
      version: json['version'] as String,
      localPath: json['localPath'] as String,
    );

Map<String, dynamic> _$$MiniAppEntityImplToJson(_$MiniAppEntityImpl instance) =>
    <String, dynamic>{
      'appId': instance.appId,
      'name': instance.name,
      'version': instance.version,
      'localPath': instance.localPath,
    };
