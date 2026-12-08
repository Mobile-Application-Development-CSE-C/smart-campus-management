import 'package:material_ui/material_ui.dart';

import '../../models/demo_user.dart';
import '../../theme/app_colors.dart';
import '../../widgets/dashboard_components.dart';

/// Role-specific demonstration dashboard for authenticated Administrators.
class AdminDashboard extends StatelessWidget {
  const AdminDashboard({
    super.key,
    required this.user,
  });

  final DemoUser user;

  @override
  Widget build(BuildContext context) {
    return DashboardScaffold(
      title: 'Admin Dashboard',
      user: user,
      children: [
        DashboardWelcomeCard(
          user: user,
          subtitle:
              'Monitor institutional enrollment, faculty coverage, departments, and campus notices.',
        ),
        const SizedBox(height: 16),

        CampusExplorerCard(user: user),
        const SizedBox(height: 16),

        const DashboardSectionCard(
          title: 'Student Overview',
          icon: Icons.groups_outlined,
          children: [
            DashboardInfoRow(label: 'Total Students', value: '1,480 Enrolled'),
            DashboardInfoRow(label: 'Active Status', value: '1,452 Active Accounts'),
            DashboardInfoRow(label: 'Avg Attendance', value: '86.4% Campus-Wide'),
          ],
        ),
        const SizedBox(height: 16),

        const DashboardSectionCard(
          title: 'Faculty Overview',
          icon: Icons.school_outlined,
          children: [
            DashboardInfoRow(label: 'Total Faculty', value: '96 Teaching Staff'),
            DashboardInfoRow(label: 'On Duty Today', value: '91 Present • 5 On Leave'),
            DashboardInfoRow(label: 'Active Courses', value: '142 Scheduled Sections'),
          ],
        ),
        const SizedBox(height: 16),

        const DashboardSectionCard(
          title: 'Department Overview',
          icon: Icons.account_balance_outlined,
          children: [
            DashboardItemTile(
              title: 'Computer Science & Engineering',
              subtitle: '480 Students • 32 Faculty Members',
              trailingText: 'Active',
              accentColor: AppColors.teal,
            ),
            DashboardItemTile(
              title: 'Electronics & Communication',
              subtitle: '360 Students • 24 Faculty Members',
              trailingText: 'Active',
              accentColor: AppColors.primaryNavy,
            ),
            DashboardItemTile(
              title: 'Mechanical Engineering',
              subtitle: '320 Students • 22 Faculty Members',
              trailingText: 'Active',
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
              subtitle: 'Exam cell invigilation roster published for all blocks.',
              trailingText: 'Circular',
            ),
            DashboardItemTile(
              title: 'College Cultural Event',
              subtitle: 'Auditorium booking & campus security approved.',
              trailingText: 'Admin',
              accentColor: AppColors.softGold,
            ),
          ],
        ),
      ],
    );
  }
}
