import 'package:freezed_annotation/freezed_annotation.dart';

part 'miniapp_entity.freezed.dart';
part 'miniapp_entity.g.dart';

@freezed
class MiniAppEntity with _$MiniAppEntity {
  const factory MiniAppEntity({
    required String appId,
    required String name,
    String? description,
    String? iconUrl,
    @JsonKey(name: 'active_version') required String activeVersion,
    @Default(1) int status,
    @JsonKey(name: 'install_time') required int installTime,
    @JsonKey(name: 'last_used_time') int? lastUsedTime,
    @JsonKey(name: 'extra_config') String? extraConfig,
  }) = _MiniAppEntity;

  factory MiniAppEntity.fromJson(Map<String, dynamic> json) =>
      _$MiniAppEntityFromJson(json);
}
