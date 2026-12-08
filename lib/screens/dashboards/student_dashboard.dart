import 'package:material_ui/material_ui.dart';

import '../../models/demo_user.dart';
import '../../theme/app_colors.dart';
import '../../widgets/dashboard_components.dart';

/// Role-specific demonstration dashboard for authenticated Students.
class StudentDashboard extends StatelessWidget {
  const StudentDashboard({
    super.key,
    required this.user,
  });

  final DemoUser user;

  @override
  Widget build(BuildContext context) {
    return DashboardScaffold(
      title: 'Student Dashboard',
      user: user,
      children: [
        DashboardWelcomeCard(
          user: user,
          subtitle:
              'Track your attendance, daily class timetable, and campus circulars.',
        ),
        const SizedBox(height: 16),

        CampusExplorerCard(user: user),
        const SizedBox(height: 16),

        DashboardSectionCard(
          title: 'Student Profile',
          icon: Icons.person_outline_rounded,
          children: [
            DashboardInfoRow(label: 'Student ID', value: user.userId),
            DashboardInfoRow(label: 'Full Name', value: user.fullName),
            DashboardInfoRow(label: 'Department', value: user.department),
            DashboardInfoRow(label: 'Program', value: user.designation),
          ],
        ),
        const SizedBox(height: 16),

        const DashboardSectionCard(
          title: 'Attendance Overview',
          icon: Icons.fact_check_outlined,
          children: [
            DashboardItemTile(
              title: 'Overall Attendance',
              subtitle: 'Minimum required: 75% across all courses',
              trailingText: '88%',
              accentColor: AppColors.teal,
            ),
            DashboardItemTile(
              title: 'Mobile Application Development',
              subtitle: '22 of 24 classes attended',
              trailingText: '92%',
              accentColor: AppColors.primaryNavy,
            ),
            DashboardItemTile(
              title: 'Database Management Systems',
              subtitle: '21 of 25 classes attended',
              trailingText: '84%',
              accentColor: AppColors.softGold,
            ),
          ],
        ),
        const SizedBox(height: 16),

        const DashboardSectionCard(
          title: 'Timetable',
          icon: Icons.calendar_today_outlined,
          children: [
            DashboardItemTile(
              title: '09:00 AM – Mobile App Development',
              subtitle: 'Lab 204 • Dr. Meera Nair',
              trailingText: 'Lab',
            ),
            DashboardItemTile(
              title: '11:00 AM – Operating Systems',
              subtitle: 'Room 302 • Prof. R. Karthik',
              trailingText: 'Theory',
              accentColor: AppColors.primaryNavy,
            ),
            DashboardItemTile(
              title: '02:00 PM – Software Engineering',
              subtitle: 'Room 108 • Prof. S. Ananya',
              trailingText: 'Theory',
              accentColor: AppColors.softGold,
            ),
          ],
        ),
        const SizedBox(height: 16),

        const DashboardSectionCard(
          title: 'Announcements',
          icon: Icons.campaign_outlined,
          children: [
            DashboardItemTile(
              title: 'Internal Assessment Schedule',
              subtitle: 'CIA-II begins Monday at 9:30 AM across all blocks.',
              trailingText: 'Academic',
            ),
            DashboardItemTile(
              title: 'Library Working Hours',
              subtitle: 'Open until 8:30 PM on weekdays during exams.',
              trailingText: 'Notice',
              accentColor: AppColors.softGold,
            ),
          ],
        ),
      ],
    );
  }
}
