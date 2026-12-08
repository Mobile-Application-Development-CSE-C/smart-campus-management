import 'package:material_ui/material_ui.dart';

import 'models/demo_user.dart';
import 'routes/app_routes.dart';
import 'screens/authentication/login_screen.dart';
import 'screens/dashboards/admin_dashboard.dart';
import 'screens/dashboards/faculty_dashboard.dart';
import 'screens/dashboards/student_dashboard.dart';
import 'screens/demo/campus_layout_events_screen.dart';
import 'theme/app_theme.dart';

/// Root application widget configuring theme and role-guarded route generation.
class SmartCampusApp extends StatelessWidget {
  const SmartCampusApp({super.key});

  Route<dynamic> _onGenerateRoute(RouteSettings settings) {
    final currentUser = DemoAuthService.currentUser;

    switch (settings.name) {
      case AppRoutes.login:
        return MaterialPageRoute<void>(
          settings: settings,
          builder: (_) => const LoginScreen(),
        );
      case AppRoutes.studentDashboard:
        if (currentUser != null && currentUser.role == UserRole.student) {
          return MaterialPageRoute<void>(
            settings: settings,
            builder: (_) => StudentDashboard(user: currentUser),
          );
        }
        return MaterialPageRoute<void>(
          settings: const RouteSettings(name: AppRoutes.login),
          builder: (_) => const LoginScreen(),
        );
      case AppRoutes.facultyDashboard:
        if (currentUser != null && currentUser.role == UserRole.faculty) {
          return MaterialPageRoute<void>(
            settings: settings,
            builder: (_) => FacultyDashboard(user: currentUser),
          );
        }
        return MaterialPageRoute<void>(
          settings: const RouteSettings(name: AppRoutes.login),
          builder: (_) => const LoginScreen(),
        );
      case AppRoutes.adminDashboard:
        if (currentUser != null && currentUser.role == UserRole.admin) {
          return MaterialPageRoute<void>(
            settings: settings,
            builder: (_) => AdminDashboard(user: currentUser),
          );
        }
        return MaterialPageRoute<void>(
          settings: const RouteSettings(name: AppRoutes.login),
          builder: (_) => const LoginScreen(),
        );
      case AppRoutes.campusExplorer:
        if (currentUser != null) {
          return MaterialPageRoute<void>(
            settings: settings,
            builder: (_) => CampusLayoutEventsScreen(user: currentUser),
          );
        }
        return MaterialPageRoute<void>(
          settings: const RouteSettings(name: AppRoutes.login),
          builder: (_) => const LoginScreen(),
        );
      default:
        return MaterialPageRoute<void>(
          settings: const RouteSettings(name: AppRoutes.login),
          builder: (_) => const LoginScreen(),
        );
    }
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Smart Campus',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      initialRoute: AppRoutes.login,
      onGenerateRoute: _onGenerateRoute,
    );
  }
}
