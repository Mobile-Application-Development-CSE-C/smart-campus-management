import 'package:material_ui/material_ui.dart';

import '../../models/demo_user.dart';
import '../../theme/app_colors.dart';
import '../../widgets/dashboard_components.dart';

/// Role-specific demonstration dashboard for authenticated Faculty members.
class FacultyDashboard extends StatelessWidget {
  const FacultyDashboard({
    super.key,
    required this.user,
  });

  final DemoUser user;

  @override
  Widget build(BuildContext context) {
    return DashboardScaffold(
      title: 'Faculty Dashboard',
      user: user,
      children: [
        DashboardWelcomeCard(
          user: user,
          subtitle:
              'Manage assigned classes, review attendance progress, and check today’s schedule.',
        ),
        const SizedBox(height: 16),

        CampusExplorerCard(user: user),
        const SizedBox(height: 16),

        DashboardSectionCard(
          title: 'Faculty Profile',
          icon: Icons.badge_outlined,
          children: [
            DashboardInfoRow(label: 'Faculty ID', value: user.userId),
            DashboardInfoRow(label: 'Full Name', value: user.fullName),
            DashboardInfoRow(label: 'Department', value: user.department),
            DashboardInfoRow(label: 'Designation', value: user.designation),
          ],
        ),
        const SizedBox(height: 16),

        const DashboardSectionCard(
          title: 'My Classes',
          icon: Icons.class_outlined,
          children: [
            DashboardItemTile(
              title: 'CS305 – Mobile Application Development',
              subtitle: 'B.Tech CSE • Semester 5 • 62 Students',
              trailingText: 'Section A',
              accentColor: AppColors.teal,
            ),
            DashboardItemTile(
              title: 'CS309 – MAD Laboratory',
              subtitle: 'B.Tech CSE • Semester 5 • Batch 1 & 2',
              trailingText: 'Lab 204',
              accentColor: AppColors.primaryNavy,
            ),
          ],
        ),
        const SizedBox(height: 16),

        const DashboardSectionCard(
          title: 'Attendance Overview',
          icon: Icons.fact_check_outlined,
          children: [
            DashboardItemTile(
              title: 'CS305 Average Attendance',
              subtitle: '56 of 62 students above 75% threshold',
              trailingText: '90%',
              accentColor: AppColors.teal,
            ),
            DashboardItemTile(
              title: 'Pending Attendance Logs',
              subtitle: 'All morning sessions synced for today',
              trailingText: '0 Pending',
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
              title: '09:00 AM – MAD Laboratory',
              subtitle: 'Lab 204 • B.Tech Sem 5',
              trailingText: '2 hrs',
            ),
            DashboardItemTile(
              title: '01:30 PM – Mobile App Development',
              subtitle: 'Room 305 • B.Tech Sem 5',
              trailingText: '1 hr',
              accentColor: AppColors.primaryNavy,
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
              subtitle: 'Question paper submission deadline: Friday 4:00 PM.',
              trailingText: 'Faculty',
            ),
            DashboardItemTile(
              title: 'College Cultural Event',
              subtitle: 'Department coordinators meeting at 3:30 PM.',
              trailingText: 'Event',
              accentColor: AppColors.softGold,
            ),
          ],
        ),
      ],
    );
  }
}
