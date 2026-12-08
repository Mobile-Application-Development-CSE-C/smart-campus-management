import '../models/demo_user.dart';

/// Centralized route names for Smart Campus Management System.
abstract final class AppRoutes {
  static const String login = '/';
  static const String studentDashboard = '/student-dashboard';
  static const String facultyDashboard = '/faculty-dashboard';
  static const String adminDashboard = '/admin-dashboard';
  static const String campusExplorer = '/campus-explorer';

  /// Returns the dashboard route assigned to [role].
  static String routeForRole(UserRole role) => switch (role) {
    UserRole.student => studentDashboard,
    UserRole.faculty => facultyDashboard,
    UserRole.admin => adminDashboard,
  };
}
