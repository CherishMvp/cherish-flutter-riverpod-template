import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:cherish_flutter_riverpod_template/features/auth/domain/permission_model.dart';

part 'role_model.freezed.dart';
part 'role_model.g.dart';

@freezed
class RoleModel with _$RoleModel {
  const factory RoleModel({
    required int id,
    required String name,
    String? description,
    @Default(<PermissionModel>[]) List<PermissionModel> permissions,
  }) = _RoleModel;

  factory RoleModel.fromJson(Map<String, dynamic> json) =>
      _$RoleModelFromJson(json);
}
