import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:smart_campus/app.dart';
import 'package:smart_campus/routes/app_routes.dart';

Future<void> _signInAs(
  WidgetTester tester, {
  required String userId,
  required String password,
}) async {
  final fields = find.byType(TextFormField);
  await tester.enterText(fields.at(0), userId);
  await tester.enterText(fields.at(1), password);
  await tester.ensureVisible(find.text('Sign In'));
  await tester.tap(find.text('Sign In'));
  await tester.pumpAndSettle();
}

void main() {
  group('Smart Campus Authentication & Role Navigation', () {
    testWidgets('Opens on unified login screen cleanly on compact mobile viewport', (
      tester,
    ) async {
      tester.view.physicalSize = const Size(320, 568);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.reset);

      await tester.pumpWidget(const SmartCampusApp());

      expect(find.text('Smart Campus'), findsOneWidget);
      expect(find.text('Campus Management System'), findsOneWidget);
      expect(find.text('Welcome Back!'), findsOneWidget);
      expect(find.text('Institutional ID / Email'), findsOneWidget);
      expect(find.text('Password'), findsOneWidget);
      expect(find.text('Forgot Password?'), findsOneWidget);
      expect(find.text('Sign In'), findsOneWidget);
    });

    testWidgets('Renders cleanly on wider tablet viewport without overflow', (
      tester,
    ) async {
      tester.view.physicalSize = const Size(1024, 768);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.reset);

      await tester.pumpWidget(const SmartCampusApp());
      expect(find.text('Welcome Back!'), findsOneWidget);
      expect(find.text('Sign In'), findsOneWidget);
    });

    testWidgets(
      'Validates empty fields, toggles password visibility, and rejects invalid credentials',
      (tester) async {
        await tester.pumpWidget(const SmartCampusApp());

        final fields = find.byType(TextFormField);

        // 1. Empty fields rejected.
        await tester.ensureVisible(find.text('Sign In'));
        await tester.tap(find.text('Sign In'));
        await tester.pumpAndSettle();

        expect(
          find.text('Please enter your institutional ID or email.'),
          findsOneWidget,
        );
        expect(find.text('Please enter your password.'), findsOneWidget);

        // 2. Toggle password visibility.
        expect(find.byTooltip('Show password'), findsOneWidget);
        await tester.tap(find.byTooltip('Show password'));
        await tester.pumpAndSettle();
        expect(find.byTooltip('Hide password'), findsOneWidget);

        // 3. Forgot Password dialog opens and closes cleanly.
        await tester.tap(find.text('Forgot Password?'));
        await tester.pumpAndSettle();
        expect(find.text('Forgot Password'), findsOneWidget);
        await tester.tap(find.text('Close'));
        await tester.pumpAndSettle();
        expect(find.text('Forgot Password'), findsNothing);

        // 4. Incorrect User ID rejected.
        await _signInAs(tester, userId: 'UNKNOWN01', password: 'student123');
        expect(
          find.text(
            'Invalid User ID or password. Please check your demo credentials.',
          ),
          findsOneWidget,
        );
        expect(find.text('Sign In'), findsOneWidget);

        // 5. Incorrect password rejected.
        await _signInAs(tester, userId: 'STU001', password: 'wrongpassword');
        expect(
          find.text(
            'Invalid User ID or password. Please check your demo credentials.',
          ),
          findsOneWidget,
        );
        expect(find.text('Student Dashboard'), findsNothing);

        // Ensure typing clears previous auth error.
        await tester.enterText(fields.at(1), 'student123');
        await tester.pump();
        expect(
          find.text(
            'Invalid User ID or password. Please check your demo credentials.',
          ),
          findsNothing,
        );
      },
    );

    testWidgets('Student login, dashboard sections, Campus Explorer, and logout work', (
      tester,
    ) async {
      await tester.pumpWidget(const SmartCampusApp());

      await _signInAs(tester, userId: 'STU001', password: 'student123');

      expect(find.text('Student Dashboard'), findsOneWidget);
      expect(find.textContaining('STU001'), findsWidgets);
      expect(find.text('Student Profile'), findsOneWidget);
      expect(find.text('Attendance Overview'), findsOneWidget);
      expect(find.text('Timetable'), findsOneWidget);
      expect(find.text('Announcements'), findsOneWidget);
      expect(find.text('Campus Explorer'), findsOneWidget);

      // Open Campus Explorer from Student Dashboard.
      await tester.tap(find.text('Open Campus Explorer'));
      await tester.pumpAndSettle();
      expect(find.text('Campus Services'), findsOneWidget);

      // Return to Student Dashboard and logout.
      await tester.pageBack();
      await tester.pumpAndSettle();
      await tester.tap(find.text('Logout'));
      await tester.pumpAndSettle();

      expect(find.text('Welcome Back!'), findsOneWidget);
      expect(find.text('Student Dashboard'), findsNothing);
    });

    testWidgets('Faculty login, dashboard sections, Campus Explorer, and logout work', (
      tester,
    ) async {
      await tester.pumpWidget(const SmartCampusApp());

      await _signInAs(tester, userId: 'FAC001', password: 'faculty123');

      expect(find.text('Faculty Dashboard'), findsOneWidget);
      expect(find.textContaining('FAC001'), findsWidgets);
      expect(find.text('Faculty Profile'), findsOneWidget);
      expect(find.text('My Classes'), findsOneWidget);
      expect(find.text('Attendance Overview'), findsOneWidget);
      expect(find.text('Timetable'), findsOneWidget);
      expect(find.text('Announcements'), findsOneWidget);

      // Open Campus Explorer from Faculty Dashboard.
      await tester.tap(find.text('Open Campus Explorer'));
      await tester.pumpAndSettle();
      expect(find.text('Campus Services'), findsOneWidget);

      await tester.pageBack();
      await tester.pumpAndSettle();
      await tester.tap(find.text('Logout'));
      await tester.pumpAndSettle();

      expect(find.text('Welcome Back!'), findsOneWidget);
    });

    testWidgets('Admin login, dashboard sections, Campus Explorer, and logout work', (
      tester,
    ) async {
      await tester.pumpWidget(const SmartCampusApp());

      await _signInAs(tester, userId: 'ADM001', password: 'admin123');

      expect(find.text('Admin Dashboard'), findsOneWidget);
      expect(find.textContaining('ADM001'), findsWidgets);
      expect(find.text('Student Overview'), findsOneWidget);
      expect(find.text('Faculty Overview'), findsOneWidget);
      expect(find.text('Department Overview'), findsOneWidget);
      expect(find.text('Announcements'), findsOneWidget);

      // Open Campus Explorer from Admin Dashboard.
      await tester.tap(find.text('Open Campus Explorer'));
      await tester.pumpAndSettle();
      expect(find.text('Campus Services'), findsOneWidget);

      await tester.pageBack();
      await tester.pumpAndSettle();
      await tester.tap(find.text('Logout'));
      await tester.pumpAndSettle();

      expect(find.text('Welcome Back!'), findsOneWidget);
    });

    testWidgets('Prevents student from accessing Admin Dashboard via route navigation', (
      tester,
    ) async {
      await tester.pumpWidget(const SmartCampusApp());
      await _signInAs(tester, userId: 'STU001', password: 'student123');
      expect(find.text('Student Dashboard'), findsOneWidget);

      final navigator = tester.state<NavigatorState>(find.byType(Navigator));
      navigator.pushNamed(AppRoutes.adminDashboard);
      await tester.pumpAndSettle();

      expect(find.text('Admin Dashboard'), findsNothing);
      expect(find.text('Welcome Back!'), findsOneWidget);
    });
  });

  group('Experiment 2 – Campus Explorer Layout Managers & Event Listeners', () {
    testWidgets('Renders cleanly on compact 320x568 viewport without overflow', (
      tester,
    ) async {
      tester.view.physicalSize = const Size(320, 568);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.reset);

      await tester.pumpWidget(const SmartCampusApp());
      await _signInAs(tester, userId: 'STU001', password: 'student123');
      await tester.ensureVisible(find.text('Open Campus Explorer'));
      await tester.tap(find.text('Open Campus Explorer'));
      await tester.pumpAndSettle();

      expect(find.text('Campus Explorer'), findsWidgets);
      expect(find.text('Campus Services'), findsOneWidget);
      expect(find.text('Campus Announcements'), findsOneWidget);
    });

    testWidgets(
      'Demonstrates notification press, search filtering, empty state, service tap/longPress, filter chips, and announcement tap/longPress',
      (tester) async {
        await tester.pumpWidget(const SmartCampusApp());
        await _signInAs(tester, userId: 'STU001', password: 'student123');
        await tester.tap(find.text('Open Campus Explorer'));
        await tester.pumpAndSettle();

        // 1. Notification icon onPressed updates badge and shows SnackBar.
        expect(find.text('3'), findsOneWidget);
        await tester.tap(find.byTooltip('Notifications'));
        await tester.pumpAndSettle();
        expect(
          find.text('You have 3 new campus notifications. Marked as viewed.'),
          findsOneWidget,
        );
        expect(find.text('3'), findsNothing);

        // 2. Service onTap opens AlertDialog with details.
        await tester.tap(find.text('Attendance'));
        await tester.pumpAndSettle();
        expect(
          find.textContaining('View subject-wise attendance percentage'),
          findsOneWidget,
        );
        await tester.tap(find.text('Close'));
        await tester.pumpAndSettle();

        // 3. Service onLongPress toggles favourites & updates FilterChip count.
        await tester.ensureVisible(find.text('Library'));
        await tester.longPress(find.text('Library'));
        await tester.pumpAndSettle();
        expect(find.text('Added "Library" to favourites.'), findsOneWidget);
        expect(find.text('Favourites (1)'), findsOneWidget);

        // 4. FilterChip onSelected shows only favourite services.
        await tester.tap(find.text('Favourites (1)'));
        await tester.pumpAndSettle();
        expect(find.text('Library'), findsOneWidget);
        expect(find.text('Attendance'), findsNothing);

        // Switch back to All Services.
        await tester.tap(find.text('All Services'));
        await tester.pumpAndSettle();
        expect(find.text('Attendance'), findsOneWidget);

        // 5. Search onChanged filters services dynamically and handles empty results.
        await tester.enterText(find.byType(TextField), 'Map');
        await tester.pumpAndSettle();
        expect(find.text('Campus Map'), findsOneWidget);
        expect(find.text('Attendance'), findsNothing);

        await tester.enterText(find.byType(TextField), 'NonExistentService');
        await tester.pumpAndSettle();
        expect(
          find.text(
            'No matching campus services found. Try a different search or filter.',
          ),
          findsOneWidget,
        );

        // Clear search.
        await tester.tap(find.byTooltip('Clear search'));
        await tester.pumpAndSettle();

        // 6. Announcement onTap opens AlertDialog with full announcement.
        await tester.tap(find.text('Internal Assessment Schedule'));
        await tester.pumpAndSettle();
        expect(
          find.textContaining('Internal Assessment II for all undergraduate'),
          findsOneWidget,
        );
        await tester.tap(find.text('Close'));
        await tester.pumpAndSettle();

        // 7. Announcement onLongPress marks it as Important.
        await tester.drag(find.byType(ListView), const Offset(0, -100));
        await tester.pumpAndSettle();
        await tester.longPress(find.text('College Cultural Event'));
        await tester.pumpAndSettle();
        expect(find.text('Important'), findsOneWidget);
        expect(
          find.text('Marked "College Cultural Event" as important.'),
          findsOneWidget,
        );
      },
    );
  });
}
