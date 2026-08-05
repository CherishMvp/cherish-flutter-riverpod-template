import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:cherish_flutter_riverpod_template/features/auth/domain/role_model.dart';

part 'user_model.freezed.dart';
part 'user_model.g.dart';

@freezed
class UserModel with _$UserModel {
  const factory UserModel({
    required int id,
    String? email,
    String? name,
    String? avatar,
    RoleModel? role,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) = _UserModel;

  factory UserModel.fromJson(Map<String, dynamic> json) =>
      _$UserModelFromJson(json);
}
