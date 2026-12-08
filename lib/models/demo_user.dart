/// Roles supported by the Smart Campus Management System.
enum UserRole {
  student,
  faculty,
  admin;

  String get displayName => switch (this) {
    UserRole.student => 'Student',
    UserRole.faculty => 'Faculty',
    UserRole.admin => 'Administrator',
  };
}

/// Represents an authenticated demo user for the local development phase.
class DemoUser {
  const DemoUser({
    required this.userId,
    required this.fullName,
    required this.role,
    required this.department,
    required this.designation,
  });

  final String userId;
  final String fullName;
  final UserRole role;
  final String department;
  final String designation;
}

class _DemoAccountRecord {
  const _DemoAccountRecord({
    required this.user,
    required this.password,
  });

  final DemoUser user;
  final String password;
}

/// Result returned by [DemoAuthService.authenticate].
class DemoAuthResult {
  const DemoAuthResult.success(this.user) : errorMessage = null;

  const DemoAuthResult.failure(this.errorMessage) : user = null;

  final DemoUser? user;
  final String? errorMessage;

  bool get isSuccess => user != null;
}

/// Local demo authentication service using fixed credentials.
///
/// Keeps credential verification and active session tracking separate from UI
/// widgets until backend authentication is integrated.
abstract final class DemoAuthService {
  static DemoUser? _currentUser;

  /// Currently signed-in demo user, or `null` when logged out.
  static DemoUser? get currentUser => _currentUser;

  static const List<_DemoAccountRecord> _demoAccounts = [
    _DemoAccountRecord(
      user: DemoUser(
        userId: 'STU001',
        fullName: 'Aarav Sharma',
        role: UserRole.student,
        department: 'Computer Science & Engineering',
        designation: 'B.Tech • Semester 5',
      ),
      password: 'student123',
    ),
    _DemoAccountRecord(
      user: DemoUser(
        userId: 'FAC001',
        fullName: 'Dr. Meera Nair',
        role: UserRole.faculty,
        department: 'Computer Science & Engineering',
        designation: 'Associate Professor',
      ),
      password: 'faculty123',
    ),
    _DemoAccountRecord(
      user: DemoUser(
        userId: 'ADM001',
        fullName: 'Vikram Menon',
        role: UserRole.admin,
        department: 'Campus Administration',
        designation: 'System Administrator',
      ),
      password: 'admin123',
    ),
  ];

  /// Verifies [userId] and [password] against the fixed demo accounts.
  static DemoAuthResult authenticate({
    required String userId,
    required String password,
  }) {
    final normalizedId = userId.trim().toUpperCase();
    final trimmedPassword = password.trim();

    if (normalizedId.isEmpty || trimmedPassword.isEmpty) {
      return const DemoAuthResult.failure(
        'Please enter both your User ID and password.',
      );
    }

    for (final account in _demoAccounts) {
      if (account.user.userId == normalizedId &&
          account.password == trimmedPassword) {
        _currentUser = account.user;
        return DemoAuthResult.success(account.user);
      }
    }

    return const DemoAuthResult.failure(
      'Invalid User ID or password. Please check your demo credentials.',
    );
  }

  /// Clears the active demo session on logout.
  static void logout() {
    _currentUser = null;
  }
}
