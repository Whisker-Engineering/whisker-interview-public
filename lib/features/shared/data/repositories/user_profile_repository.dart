/// Repository for user profile operations.
///
/// NOTE: This was added quickly to support the profile edit feature.
abstract class UserProfileRepository {
  /// Fetches the current user's display name.
  Future<String> getDisplayName(String userId);

  /// Updates the user's display name.
  /// Returns the updated name on success, throws on failure.
  Future<String> updateDisplayName({
    required String userId,
    required String newName,
  });
}

class MockUserProfileRepository implements UserProfileRepository {
  final Map<String, String> _names = {
    'u1': 'John Doe',
    'u2': 'Dr. Smith',
  };

  @override
  Future<String> getDisplayName(String userId) async {
    await Future<void>.delayed(const Duration(milliseconds: 300));
    final name = _names[userId];
    if (name == null) {
      throw Exception('User not found');
    }
    return name;
  }

  @override
  Future<String> updateDisplayName({
    required String userId,
    required String newName,
  }) async {
    await Future<void>.delayed(const Duration(milliseconds: 500));

    if (newName.trim().isEmpty) {
      throw Exception('Display name cannot be empty');
    }

    if (newName.length > 50) {
      throw Exception('Display name too long (max 50 characters)');
    }

    // Simulate occasional network failure
    if (newName.toLowerCase().contains('error')) {
      throw Exception('Server error: connection timed out');
    }

    _names[userId] = newName.trim();
    return newName.trim();
  }
}
