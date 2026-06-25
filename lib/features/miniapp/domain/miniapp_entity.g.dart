// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'miniapp_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$MiniAppEntityImpl _$$MiniAppEntityImplFromJson(Map<String, dynamic> json) =>
    _$MiniAppEntityImpl(
      appId: json['appId'] as String,
      name: json['name'] as String,
      description: json['description'] as String?,
      iconUrl: json['iconUrl'] as String?,
      activeVersion: json['active_version'] as String,
      status: (json['status'] as num?)?.toInt() ?? 1,
      installTime: (json['install_time'] as num).toInt(),
      lastUsedTime: (json['last_used_time'] as num?)?.toInt(),
      extraConfig: json['extra_config'] as String?,
    );

Map<String, dynamic> _$$MiniAppEntityImplToJson(_$MiniAppEntityImpl instance) =>
    <String, dynamic>{
      'appId': instance.appId,
      'name': instance.name,
      'description': instance.description,
      'iconUrl': instance.iconUrl,
      'active_version': instance.activeVersion,
      'status': instance.status,
      'install_time': instance.installTime,
      'last_used_time': instance.lastUsedTime,
      'extra_config': instance.extraConfig,
    };
