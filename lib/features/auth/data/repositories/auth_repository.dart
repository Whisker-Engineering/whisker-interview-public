import 'package:whisker_interview/core/models/result.codegen.dart';
import 'package:whisker_interview/features/auth/data/models/user.codegen.dart';

abstract class AuthRepository {
  Future<Result<User>> login({
    required String email,
    required String password,
  });

  Future<void> logout();
}
