import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:cherish_flutter_riverpod_template/features/auth/domain/user_model.dart';

part 'auth_state.freezed.dart';

@freezed
class AuthState with _$AuthState {
  const factory AuthState.initial() = _Initial;
  const factory AuthState.authenticated(UserModel user) = _Authenticated;
  const factory AuthState.unauthenticated() = _Unauthenticated;
}
