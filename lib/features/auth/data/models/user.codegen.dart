import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:whisker_interview/features/auth/data/models/user_role.dart';

part 'user.codegen.freezed.dart';
part 'user.codegen.g.dart';

@freezed
abstract class User with _$User {
  const factory User({
    required String id,
    required String email,
    required String name,
    required UserRole role,
  }) = _User;

  factory User.fromJson(Map<String, dynamic> json) => _$UserFromJson(json);
}
