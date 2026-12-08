import 'package:material_ui/material_ui.dart';

import '../../models/campus_explorer_models.dart';
import '../../models/demo_user.dart';
import '../../theme/app_colors.dart';

/// Experiment 2 screen demonstrating Flutter Layout Managers and Event Listeners
/// in a Smart Campus Explorer interface.
class CampusLayoutEventsScreen extends StatefulWidget {
  const CampusLayoutEventsScreen({
    super.key,
    required this.user,
  });

  final DemoUser user;

  @override
  State<CampusLayoutEventsScreen> createState() =>
      _CampusLayoutEventsScreenState();
}

class _CampusLayoutEventsScreenState extends State<CampusLayoutEventsScreen> {
  final TextEditingController _searchController = TextEditingController();

  String _searchQuery = '';
  bool _showFavouritesOnly = false;
  int _unreadNotifications = 3;

  final Set<String> _favouriteServiceIds = <String>{};
  final Set<String> _importantAnnouncementIds = <String>{};

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  List<CampusService> get _filteredServices {
    final normalizedQuery = _searchQuery.trim().toLowerCase();
    return CampusExplorerData.services.where((service) {
      final matchesFavourite =
          !_showFavouritesOnly || _favouriteServiceIds.contains(service.id);
      final matchesQuery = normalizedQuery.isEmpty ||
          service.name.toLowerCase().contains(normalizedQuery) ||
          service.category.toLowerCase().contains(normalizedQuery);
      return matchesFavourite && matchesQuery;
    }).toList();
  }

  void _showSnackBar(String message) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(message),
          duration: const Duration(seconds: 2),
        ),
      );
  }

  /// Triggered when the header notification icon is pressed (`onPressed`).
  void _handleNotificationPressed() {
    final count = _unreadNotifications;
    setState(() {
      _unreadNotifications = 0;
    });
    _showSnackBar(
      count > 0
          ? 'You have $count new campus notifications. Marked as viewed.'
          : 'All campus notifications are up to date.',
    );
  }

  /// Triggered when a campus service tile is tapped (`onTap`).
  void _showServiceDetailsDialog(CampusService service) {
    showDialog<void>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        backgroundColor: AppColors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
        title: Row(
          children: [
            Icon(service.icon, color: AppColors.teal, size: 24),
            const SizedBox(width: 10),
            Expanded(
              child: Text(
                service.name,
                style: const TextStyle(
                  color: AppColors.primaryNavy,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ],
        ),
        content: Text(
          service.description,
          style: const TextStyle(
            color: AppColors.mainText,
            height: 1.5,
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(),
            child: const Text(
              'Close',
              style: TextStyle(
                color: AppColors.primaryNavy,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }

  /// Triggered when a campus service tile is long-pressed (`onLongPress`).
  void _toggleFavouriteService(CampusService service) {
    final isNowFavourite = !_favouriteServiceIds.contains(service.id);
    setState(() {
      if (isNowFavourite) {
        _favouriteServiceIds.add(service.id);
      } else {
        _favouriteServiceIds.remove(service.id);
      }
    });
    _showSnackBar(
      isNowFavourite
          ? 'Added "${service.name}" to favourites.'
          : 'Removed "${service.name}" from favourites.',
    );
  }

  /// Triggered when a campus announcement is tapped (`onTap`).
  void _showAnnouncementDialog(CampusAnnouncement announcement) {
    showDialog<void>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        backgroundColor: AppColors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
        title: Text(
          announcement.title,
          style: const TextStyle(
            color: AppColors.primaryNavy,
            fontWeight: FontWeight.w700,
          ),
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              announcement.dateLabel,
              style: const TextStyle(
                color: AppColors.teal,
                fontSize: 12.5,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 10),
            Text(
              announcement.details,
              style: const TextStyle(
                color: AppColors.mainText,
                height: 1.5,
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(),
            child: const Text(
              'Close',
              style: TextStyle(
                color: AppColors.primaryNavy,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }

  /// Triggered when a campus announcement is long-pressed (`onLongPress`).
  void _toggleImportantAnnouncement(CampusAnnouncement announcement) {
    final isNowImportant = !_importantAnnouncementIds.contains(announcement.id);
    setState(() {
      if (isNowImportant) {
        _importantAnnouncementIds.add(announcement.id);
      } else {
        _importantAnnouncementIds.remove(announcement.id);
      }
    });
    _showSnackBar(
      isNowImportant
          ? 'Marked "${announcement.title}" as important.'
          : 'Removed important mark from "${announcement.title}".',
    );
  }

  /// Builds the Welcome Header using Container, Padding, Row, Expanded, Stack,
  /// and Positioned for the notification badge.
  Widget _buildWelcomeHeader() {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.primaryNavy,
        borderRadius: BorderRadius.circular(18),
        boxShadow: const [
          BoxShadow(
            color: AppColors.shadow,
            blurRadius: 12,
            offset: Offset(0, 4),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
        child: Row(
          children: [
            // Expanded ensures the greeting text uses remaining horizontal space
            // without pushing the notification badge off-screen.
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Campus Explorer',
                    style: TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.w700,
                      color: AppColors.white,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    'Welcome, ${widget.user.fullName} (${widget.user.role.displayName})',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 12.5,
                      fontWeight: FontWeight.w500,
                      color: AppColors.softGold,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 8),
            // Stack + Positioned layers the numeric badge over the bell icon.
            Stack(
              clipBehavior: Clip.none,
              children: [
                IconButton(
                  tooltip: 'Notifications',
                  onPressed: _handleNotificationPressed,
                  icon: const Icon(
                    Icons.notifications_outlined,
                    color: AppColors.white,
                    size: 24,
                  ),
                ),
                if (_unreadNotifications > 0)
                  Positioned(
                    right: 6,
                    top: 6,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 5,
                        vertical: 1,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.teal,
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(
                          color: AppColors.primaryNavy,
                          width: 1.2,
                        ),
                      ),
                      child: Text(
                        '$_unreadNotifications',
                        style: const TextStyle(
                          fontSize: 10,
                          fontWeight: FontWeight.w700,
                          color: AppColors.white,
                        ),
                      ),
                    ),
                  ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  /// Builds the dynamic search TextField (`onChanged`) and FilterChips (`onSelected`).
  Widget _buildSearchAndFilters() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        TextField(
          controller: _searchController,
          // onChanged updates _searchQuery dynamically on every keystroke.
          onChanged: (value) {
            setState(() {
              _searchQuery = value;
            });
          },
          textInputAction: TextInputAction.search,
          decoration: InputDecoration(
            isDense: true,
            hintText: 'Search campus services...',
            prefixIcon: const Icon(
              Icons.search_rounded,
              color: AppColors.secondaryText,
              size: 20,
            ),
            suffixIcon: _searchQuery.isNotEmpty
                ? IconButton(
                    tooltip: 'Clear search',
                    onPressed: () {
                      _searchController.clear();
                      setState(() {
                        _searchQuery = '';
                      });
                    },
                    icon: const Icon(
                      Icons.close_rounded,
                      color: AppColors.secondaryText,
                      size: 18,
                    ),
                  )
                : null,
          ),
        ),
        const SizedBox(height: 6),
        Wrap(
          spacing: 8,
          runSpacing: 4,
          children: [
            FilterChip(
              visualDensity: VisualDensity.compact,
              materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
              label: const Text('All Services'),
              selected: !_showFavouritesOnly,
              // onSelected switches back to showing all matching services.
              onSelected: (_) {
                setState(() {
                  _showFavouritesOnly = false;
                });
              },
              selectedColor: AppColors.primaryNavy,
              labelStyle: TextStyle(
                fontSize: 12.5,
                fontWeight: FontWeight.w600,
                color: !_showFavouritesOnly
                    ? AppColors.white
                    : AppColors.primaryNavy,
              ),
              checkmarkColor: AppColors.white,
              backgroundColor: AppColors.white,
              side: const BorderSide(color: AppColors.border),
            ),
            FilterChip(
              visualDensity: VisualDensity.compact,
              materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
              label: Text('Favourites (${_favouriteServiceIds.length})'),
              selected: _showFavouritesOnly,
              // onSelected toggles the favourites-only filter view.
              onSelected: (selected) {
                setState(() {
                  _showFavouritesOnly = selected;
                });
              },
              selectedColor: AppColors.teal,
              labelStyle: TextStyle(
                fontSize: 12.5,
                fontWeight: FontWeight.w600,
                color: _showFavouritesOnly
                    ? AppColors.white
                    : AppColors.primaryNavy,
              ),
              checkmarkColor: AppColors.white,
              backgroundColor: AppColors.white,
              side: const BorderSide(color: AppColors.border),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildSectionHeader(String title, String hint) {
    return Wrap(
      alignment: WrapAlignment.spaceBetween,
      crossAxisAlignment: WrapCrossAlignment.center,
      spacing: 8,
      runSpacing: 2,
      children: [
        Text(
          title,
          style: const TextStyle(
            fontSize: 15.5,
            fontWeight: FontWeight.w700,
            color: AppColors.primaryNavy,
          ),
        ),
        Text(
          hint,
          style: const TextStyle(
            fontSize: 11.5,
            fontWeight: FontWeight.w500,
            color: AppColors.secondaryText,
          ),
        ),
      ],
    );
  }

  Widget _buildServicesGrid(List<CampusService> services) {
    if (services.isEmpty) {
      return Center(
        child: Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: AppColors.white,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: AppColors.border),
          ),
          child: const Text(
            'No matching campus services found. Try a different search or filter.',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 13.5,
              color: AppColors.secondaryText,
            ),
          ),
        ),
      );
    }

    return LayoutBuilder(
      builder: (context, constraints) {
        final isWide = constraints.maxWidth >= 640;
        final crossAxisCount = isWide ? 3 : 2;
        final mainAxisExtent = isWide ? 76.0 : 80.0;

        return GridView.builder(
          itemCount: services.length,
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: crossAxisCount,
            crossAxisSpacing: 8,
            mainAxisSpacing: 8,
            mainAxisExtent: mainAxisExtent,
          ),
          itemBuilder: (context, index) {
            final service = services[index];
            final isFavourite = _favouriteServiceIds.contains(service.id);

            return Card(
              color: AppColors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(14),
                side: BorderSide(
                  color: isFavourite ? AppColors.softGold : AppColors.border,
                  width: isFavourite ? 1.5 : 1,
                ),
              ),
              child: InkWell(
                borderRadius: BorderRadius.circular(14),
                // onTap opens a detailed AlertDialog for the selected service.
                onTap: () => _showServiceDetailsDialog(service),
                // onLongPress toggles favourite status and updates the UI icon.
                onLongPress: () => _toggleFavouriteService(service),
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 7,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Icon(
                            service.icon,
                            color: AppColors.teal,
                            size: 20,
                          ),
                          Icon(
                            isFavourite
                                ? Icons.star_rounded
                                : Icons.star_border_rounded,
                            color: isFavourite
                                ? AppColors.softGold
                                : AppColors.secondaryText,
                            size: 18,
                          ),
                        ],
                      ),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            service.name,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.w700,
                              color: AppColors.mainText,
                            ),
                          ),
                          Text(
                            service.category,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              fontSize: 11,
                              color: AppColors.secondaryText,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        );
      },
    );
  }

  Widget _buildAnnouncementsList() {
    const announcements = CampusExplorerData.announcements;

    return ListView.builder(
      itemCount: announcements.length,
      itemBuilder: (context, index) {
        final announcement = announcements[index];
        final isImportant = _importantAnnouncementIds.contains(announcement.id);

        return Padding(
          padding: const EdgeInsets.only(bottom: 6),
          child: Material(
            color: isImportant
                ? const Color(0xFFFFFBEB)
                : AppColors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(14),
              side: BorderSide(
                color: isImportant ? AppColors.softGold : AppColors.border,
                width: isImportant ? 1.5 : 1,
              ),
            ),
            child: ListTile(
              dense: true,
              visualDensity: VisualDensity.compact,
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 12,
                vertical: 2,
              ),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(14),
              ),
              leading: Icon(
                isImportant
                    ? Icons.bookmark_rounded
                    : Icons.campaign_outlined,
                color: isImportant ? AppColors.primaryNavy : AppColors.teal,
              ),
              title: Row(
                children: [
                  Expanded(
                    child: Text(
                      announcement.title,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w700,
                        color: AppColors.mainText,
                      ),
                    ),
                  ),
                  if (isImportant)
                    Container(
                      margin: const EdgeInsets.only(left: 6),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 7,
                        vertical: 2,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.softGold,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: const Text(
                        'Important',
                        style: TextStyle(
                          fontSize: 10.5,
                          fontWeight: FontWeight.w700,
                          color: AppColors.primaryNavy,
                        ),
                      ),
                    ),
                ],
              ),
              subtitle: Text(
                announcement.summary,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  fontSize: 12.5,
                  color: AppColors.secondaryText,
                ),
              ),
              // onTap displays the full announcement details in an AlertDialog.
              onTap: () => _showAnnouncementDialog(announcement),
              // onLongPress marks or unmarks the announcement as important.
              onLongPress: () => _toggleImportantAnnouncement(announcement),
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final services = _filteredServices;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Campus Explorer'),
      ),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 960),
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 6, 16, 12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  _buildWelcomeHeader(),
                  const SizedBox(height: 8),
                  _buildSearchAndFilters(),
                  const SizedBox(height: 8),
                  _buildSectionHeader(
                    'Campus Services',
                    'Tap: Details • Long press: Favourite',
                  ),
                  const SizedBox(height: 6),
                  Expanded(
                    flex: 6,
                    child: _buildServicesGrid(services),
                  ),
                  const SizedBox(height: 8),
                  _buildSectionHeader(
                    'Campus Announcements',
                    'Tap: Read • Long press: Important',
                  ),
                  const SizedBox(height: 6),
                  // Expanded gives ListView.builder bounded vertical height inside Column.
                  Expanded(
                    flex: 4,
                    child: _buildAnnouncementsList(),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
