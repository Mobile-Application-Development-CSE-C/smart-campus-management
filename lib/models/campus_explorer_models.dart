import 'package:material_ui/material_ui.dart';

/// Represents an interactive campus service tile shown in Campus Explorer.
class CampusService {
  const CampusService({
    required this.id,
    required this.name,
    required this.category,
    required this.description,
    required this.icon,
  });

  final String id;
  final String name;
  final String category;
  final String description;
  final IconData icon;
}

/// Represents a sample campus announcement shown in Campus Explorer.
class CampusAnnouncement {
  const CampusAnnouncement({
    required this.id,
    required this.title,
    required this.dateLabel,
    required this.summary,
    required this.details,
  });

  final String id;
  final String title;
  final String dateLabel;
  final String summary;
  final String details;
}

/// Local sample data for the Experiment 2 Campus Explorer screen.
abstract final class CampusExplorerData {
  static const List<CampusService> services = [
    CampusService(
      id: 'attendance',
      name: 'Attendance',
      category: 'Academic',
      description:
          'View subject-wise attendance percentage, recent session logs, and minimum eligibility alerts.',
      icon: Icons.fact_check_outlined,
    ),
    CampusService(
      id: 'timetable',
      name: 'Timetable',
      category: 'Academic',
      description:
          'Check daily lecture schedules, lab timings, faculty assignments, and classroom locations.',
      icon: Icons.calendar_today_outlined,
    ),
    CampusService(
      id: 'announcements',
      name: 'Announcements',
      category: 'Updates',
      description:
          'Read official campus circulars, examination notices, and student activity updates.',
      icon: Icons.campaign_outlined,
    ),
    CampusService(
      id: 'library',
      name: 'Library',
      category: 'Facilities',
      description:
          'Search book availability, track borrowed books, check due dates, and view reading room hours.',
      icon: Icons.local_library_outlined,
    ),
    CampusService(
      id: 'results',
      name: 'Academic Results',
      category: 'Academic',
      description:
          'Access internal assessment scores, semester grade reports, and cumulative GPA summaries.',
      icon: Icons.school_outlined,
    ),
    CampusService(
      id: 'campus_map',
      name: 'Campus Map',
      category: 'Facilities',
      description:
          'Locate academic blocks, seminar halls, laboratories, library wings, and administrative offices.',
      icon: Icons.map_outlined,
    ),
  ];

  static const List<CampusAnnouncement> announcements = [
    CampusAnnouncement(
      id: 'internal_assessment',
      title: 'Internal Assessment Schedule',
      dateLabel: 'Academic • Next Monday',
      summary: 'CIA-II examinations begin on Monday at 9:30 AM across all blocks.',
      details:
          'Internal Assessment II for all undergraduate and postgraduate courses will be conducted from Monday to Friday between 9:30 AM and 11:00 AM. Students must carry their institutional ID card to the examination hall.',
    ),
    CampusAnnouncement(
      id: 'cultural_event',
      title: 'College Cultural Event',
      dateLabel: 'Events • This Friday',
      summary: 'Annual Tech & Cultural Fest registrations close on Wednesday.',
      details:
          'The Annual Smart Campus Cultural and Innovation Fest takes place this Friday at the Main Auditorium starting at 10:00 AM. Department teams can confirm event entries at the Student Affairs desk.',
    ),
    CampusAnnouncement(
      id: 'library_hours',
      title: 'Library Working Hours',
      dateLabel: 'Facility • Updated',
      summary: 'Central Library remains open until 8:30 PM during exam weeks.',
      details:
          'Effective immediately, the Central Library and Digital Reading Hall will operate from 8:00 AM to 8:30 PM on weekdays and 9:00 AM to 5:00 PM on Saturdays to support assessment preparation.',
    ),
  ];
}
