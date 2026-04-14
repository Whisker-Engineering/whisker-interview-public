import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:whisker_interview/features/auth/data/models/user.codegen.dart';

part 'auth_state.codegen.freezed.dart';

@freezed
sealed class AuthState with _$AuthState {
  const factory AuthState.unauthenticated() = AuthStateUnauthenticated;
  const factory AuthState.authenticated({required User user}) =
      AuthStateAuthenticated;
}
