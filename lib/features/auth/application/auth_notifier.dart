import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:whisker_interview/core/models/failure.dart';
import 'package:whisker_interview/core/models/result.codegen.dart';
import 'package:whisker_interview/features/auth/application/auth_state.codegen.dart';
import 'package:whisker_interview/features/auth/data/models/user.codegen.dart';
import 'package:whisker_interview/features/auth/data/models/user_role.dart';

part 'auth_notifier.g.dart';

@Riverpod(keepAlive: true)
class AuthNotifier extends _$AuthNotifier {
  @override
  AuthState build() => const AuthState.unauthenticated();

  Future<Result<User>> login({
    required String email,
    required String password,
  }) async {
    await Future<void>.delayed(const Duration(milliseconds: 500));

    if (password != 'password') {
      return const Result.failure(
        ServerFailure(message: 'Invalid credentials'),
      );
    }

    final User? user = switch (email.toLowerCase()) {
      'customer@vet.com' => const User(
          id: 'u1',
          email: 'customer@vet.com',
          name: 'John Doe',
          role: UserRole.customer,
        ),
      'vet@vet.com' => const User(
          id: 'u2',
          email: 'vet@vet.com',
          name: 'Dr. Smith',
          role: UserRole.vet,
        ),
      _ => null,
    };

    if (user == null) {
      return const Result.failure(
        ServerFailure(message: 'User not found'),
      );
    }

    state = AuthState.authenticated(user: user);
    return Result.data(user);
  }

  void logout() {
    state = const AuthState.unauthenticated();
  }
}
