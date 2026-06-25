import 'package:freezed_annotation/freezed_annotation.dart';

part 'miniapp_entity.freezed.dart';
part 'miniapp_entity.g.dart';

@freezed
class MiniAppEntity with _$MiniAppEntity {
  const factory MiniAppEntity({
    required String appId,
    required String name,
    required String version,
    required String localPath,
  }) = _MiniAppEntity;

  factory MiniAppEntity.fromJson(Map<String, dynamic> json) =>
      _$MiniAppEntityFromJson(json);
}
