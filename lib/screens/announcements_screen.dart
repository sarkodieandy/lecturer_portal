import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:provider/provider.dart';
import '../theme/app_theme.dart';
import '../services/auth_service.dart';
import '../models/announcement.dart';
import '../animations/micro_interactions.dart';

class AnnouncementsScreen extends StatefulWidget {
  const AnnouncementsScreen({super.key});

  @override
  State<AnnouncementsScreen> createState() => _AnnouncementsScreenState();
}

class _AnnouncementsScreenState extends State<AnnouncementsScreen> {
  final _titleController = TextEditingController();
  final _contentController = TextEditingController();
  final _searchController = TextEditingController();

  String _selectedPriority = 'medium';
  String _selectedType = 'general';
  List<String> _selectedAudience = ['all'];
  bool _isCreatingAnnouncement = false;

  final List<Announcement> _announcements = [
    Announcement(
      id: '1',
      title: 'Course Assignment Update',
      content:
          'New courses have been assigned to your training modules. Please check your dashboard for updates.',
      instructorId: 'instructor_1',
      instructorName: 'Dr. Sarah Johnson',
      type: AnnouncementType.general,
      priority: AnnouncementPriority.medium,
      targetAudience: ['all'],
      createdAt: DateTime.now().subtract(const Duration(hours: 2)),
      isActive: true,
    ),
    Announcement(
      id: '2',
      title: 'System Maintenance Notice',
      content:
          'The system will undergo maintenance on Sunday from 2:00 AM to 4:00 AM. Please save your work.',
      instructorId: 'instructor_1',
      instructorName: 'Dr. Sarah Johnson',
      type: AnnouncementType.maintenance,
      priority: AnnouncementPriority.high,
      targetAudience: ['all'],
      createdAt: DateTime.now().subtract(const Duration(days: 1)),
      isActive: true,
    ),
    Announcement(
      id: '3',
      title: 'Quiz Results Available',
      content:
          'Results for the Field Tactics Basics quiz are now available. Check your progress dashboard.',
      instructorId: 'instructor_1',
      instructorName: 'Dr. Sarah Johnson',
      type: AnnouncementType.course,
      priority: AnnouncementPriority.low,
      targetAudience: ['all'],
      createdAt: DateTime.now().subtract(const Duration(days: 2)),
      isActive: true,
    ),
  ];

  @override
  void dispose() {
    _titleController.dispose();
    _contentController.dispose();
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isMobile = MediaQuery.of(context).size.width < 768;
    final isTablet = MediaQuery.of(context).size.width < 1024;

    return Scaffold(
      backgroundColor: ArmyTheme.armyWhite,
      body: SingleChildScrollView(
        padding: EdgeInsets.all(isMobile ? 16 : 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header
            _buildHeader(isMobile),
            SizedBox(height: isMobile ? 16 : 24),

            if (isMobile)
              _buildMobileLayout()
            else
              _buildDesktopLayout(isTablet),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader(bool isMobile) {
    return Row(
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Announcements',
                style: TextStyle(
                  fontSize: isMobile ? 20 : 24,
                  fontWeight: FontWeight.bold,
                  color: ArmyTheme.armyBlack,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                'Communicate with your students and manage announcements',
                style: TextStyle(
                  fontSize: isMobile ? 14 : 16,
                  color: ArmyTheme.armyGrey,
                ),
              ),
            ],
          ),
        ),
        if (!isMobile)
          ElevatedButton.icon(
            onPressed: () {
              setState(() {
                _isCreatingAnnouncement = true;
              });
            },
            icon: const FaIcon(FontAwesomeIcons.plus, size: 14),
            label: const Text('New Announcement'),
            style: ElevatedButton.styleFrom(
              backgroundColor: ArmyTheme.armyGreen,
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
            ),
          ),
      ],
    );
  }

  Widget _buildMobileLayout() {
    return Column(
      children: [
        _buildSearchAndFilter(true),
        const SizedBox(height: 16),
        if (_isCreatingAnnouncement) ...[
          _buildCreateAnnouncementForm(true),
          const SizedBox(height: 16),
        ],
        _buildAnnouncementsList(true),
      ],
    );
  }

  Widget _buildDesktopLayout(bool isTablet) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Left Column - Announcements List
        Expanded(
          flex: 2,
          child: Column(
            children: [
              _buildSearchAndFilter(false),
              const SizedBox(height: 16),
              _buildAnnouncementsList(false),
            ],
          ),
        ),
        const SizedBox(width: 24),
        // Right Column - Create Form or Stats
        Expanded(
          flex: 1,
          child: _isCreatingAnnouncement
              ? _buildCreateAnnouncementForm(false)
              : _buildQuickStatsCard(),
        ),
      ],
    );
  }

  Widget _buildSearchAndFilter(bool isMobile) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        children: [
          // Search Bar
          TextField(
            controller: _searchController,
            decoration: InputDecoration(
              hintText: 'Search announcements...',
              prefixIcon: const FaIcon(
                FontAwesomeIcons.magnifyingGlass,
                size: 16,
              ),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
                borderSide: BorderSide(color: Colors.grey[300]!),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
                borderSide: BorderSide(color: Colors.grey[300]!),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
                borderSide: const BorderSide(
                  color: ArmyTheme.armyGreen,
                  width: 2,
                ),
              ),
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 16,
                vertical: 12,
              ),
            ),
          ),
          const SizedBox(height: 16),
          // Filter Buttons
          if (isMobile)
            Wrap(spacing: 8, runSpacing: 8, children: _buildFilterButtons())
          else
            Row(children: _buildFilterButtons()),
        ],
      ),
    );
  }

  List<Widget> _buildFilterButtons() {
    final filters = [
      {'label': 'All', 'value': 'all'},
      {'label': 'General', 'value': 'general'},
      {'label': 'Course', 'value': 'course'},
      {'label': 'Urgent', 'value': 'urgent'},
    ];

    return filters.map((filter) {
      final isSelected = _selectedType == filter['value'];
      return AnimatedButton(
        onPressed: () {
          setState(() {
            _selectedType = filter['value'] as String;
          });
        },
        duration: const Duration(milliseconds: 200),
        scaleOnPress: 0.95,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          decoration: BoxDecoration(
            color: isSelected ? ArmyTheme.armyGreen : Colors.grey[100],
            borderRadius: BorderRadius.circular(20),
            border: Border.all(
              color: isSelected ? ArmyTheme.armyGreen : Colors.grey[300]!,
            ),
          ),
          child: Text(
            filter['label'] as String,
            style: TextStyle(
              color: isSelected ? Colors.white : ArmyTheme.armyBlack,
              fontSize: 14,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
      );
    }).toList();
  }

  Widget _buildCreateAnnouncementForm(bool isMobile) {
    return Container(
      padding: EdgeInsets.all(isMobile ? 20 : 24),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text(
                'Create Announcement',
                style: TextStyle(
                  fontSize: isMobile ? 18 : 20,
                  fontWeight: FontWeight.bold,
                  color: ArmyTheme.armyBlack,
                ),
              ),
              const Spacer(),
              IconButton(
                onPressed: () {
                  setState(() {
                    _isCreatingAnnouncement = false;
                    _titleController.clear();
                    _contentController.clear();
                  });
                },
                icon: const FaIcon(FontAwesomeIcons.xmark, size: 16),
                style: IconButton.styleFrom(
                  backgroundColor: Colors.grey[100],
                  foregroundColor: ArmyTheme.armyGrey,
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),

          // Title Field
          TextField(
            controller: _titleController,
            decoration: InputDecoration(
              labelText: 'Title',
              hintText: 'Enter announcement title',
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
                borderSide: BorderSide(color: Colors.grey[300]!),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
                borderSide: BorderSide(color: Colors.grey[300]!),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
                borderSide: const BorderSide(
                  color: ArmyTheme.armyGreen,
                  width: 2,
                ),
              ),
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 16,
                vertical: 12,
              ),
            ),
          ),
          const SizedBox(height: 16),

          // Content Field
          TextField(
            controller: _contentController,
            maxLines: 4,
            decoration: InputDecoration(
              labelText: 'Content',
              hintText: 'Enter announcement content',
              alignLabelWithHint: true,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
                borderSide: BorderSide(color: Colors.grey[300]!),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
                borderSide: BorderSide(color: Colors.grey[300]!),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
                borderSide: const BorderSide(
                  color: ArmyTheme.armyGreen,
                  width: 2,
                ),
              ),
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 16,
                vertical: 12,
              ),
            ),
          ),
          const SizedBox(height: 16),

          // Priority and Type
          Row(
            children: [
              Expanded(
                child: DropdownButtonFormField<String>(
                  value: _selectedPriority,
                  decoration: InputDecoration(
                    labelText: 'Priority',
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8),
                      borderSide: BorderSide(color: Colors.grey[300]!),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8),
                      borderSide: BorderSide(color: Colors.grey[300]!),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8),
                      borderSide: const BorderSide(
                        color: ArmyTheme.armyGreen,
                        width: 2,
                      ),
                    ),
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 12,
                    ),
                  ),
                  items: [
                    DropdownMenuItem(value: 'low', child: Text('Low')),
                    DropdownMenuItem(value: 'medium', child: Text('Medium')),
                    DropdownMenuItem(value: 'high', child: Text('High')),
                    DropdownMenuItem(
                      value: 'critical',
                      child: Text('Critical'),
                    ),
                  ],
                  onChanged: (value) {
                    setState(() {
                      _selectedPriority = value!;
                    });
                  },
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: DropdownButtonFormField<String>(
                  value: _selectedType,
                  decoration: InputDecoration(
                    labelText: 'Type',
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8),
                      borderSide: BorderSide(color: Colors.grey[300]!),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8),
                      borderSide: BorderSide(color: Colors.grey[300]!),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8),
                      borderSide: const BorderSide(
                        color: ArmyTheme.armyGreen,
                        width: 2,
                      ),
                    ),
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 12,
                    ),
                  ),
                  items: [
                    DropdownMenuItem(value: 'general', child: Text('General')),
                    DropdownMenuItem(value: 'course', child: Text('Course')),
                    DropdownMenuItem(value: 'urgent', child: Text('Urgent')),
                    DropdownMenuItem(
                      value: 'maintenance',
                      child: Text('Maintenance'),
                    ),
                  ],
                  onChanged: (value) {
                    setState(() {
                      _selectedType = value!;
                    });
                  },
                ),
              ),
            ],
          ),
          const SizedBox(height: 24),

          // Action Buttons
          Row(
            children: [
              Expanded(
                child: OutlinedButton(
                  onPressed: () {
                    setState(() {
                      _isCreatingAnnouncement = false;
                      _titleController.clear();
                      _contentController.clear();
                    });
                  },
                  style: OutlinedButton.styleFrom(
                    foregroundColor: ArmyTheme.armyGrey,
                    side: BorderSide(color: Colors.grey[300]!),
                    padding: const EdgeInsets.symmetric(vertical: 12),
                  ),
                  child: const Text('Cancel'),
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: ElevatedButton(
                  onPressed: _createAnnouncement,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: ArmyTheme.armyGreen,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 12),
                  ),
                  child: const Text('Publish'),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildAnnouncementsList(bool isMobile) {
    final filteredAnnouncements = _announcements.where((announcement) {
      final matchesSearch =
          _searchController.text.isEmpty ||
          announcement.title.toLowerCase().contains(
            _searchController.text.toLowerCase(),
          ) ||
          announcement.content.toLowerCase().contains(
            _searchController.text.toLowerCase(),
          );

      final matchesFilter =
          _selectedType == 'all' ||
          announcement.type.toString().split('.').last == _selectedType;

      return matchesSearch && matchesFilter;
    }).toList();

    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        children: [
          // Header
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Colors.grey[50],
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(12),
                topRight: Radius.circular(12),
              ),
            ),
            child: Row(
              children: [
                Text(
                  'Recent Announcements',
                  style: TextStyle(
                    fontSize: isMobile ? 16 : 18,
                    fontWeight: FontWeight.bold,
                    color: ArmyTheme.armyBlack,
                  ),
                ),
                const Spacer(),
                if (isMobile)
                  ElevatedButton.icon(
                    onPressed: () {
                      setState(() {
                        _isCreatingAnnouncement = true;
                      });
                    },
                    icon: const FaIcon(FontAwesomeIcons.plus, size: 12),
                    label: const Text('New'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: ArmyTheme.armyGreen,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 8,
                      ),
                    ),
                  ),
              ],
            ),
          ),

          // Announcements List
          if (filteredAnnouncements.isEmpty)
            Container(
              padding: const EdgeInsets.all(40),
              child: Column(
                children: [
                  FaIcon(
                    FontAwesomeIcons.bullhorn,
                    size: 48,
                    color: Colors.grey[400],
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'No announcements found',
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.grey[600],
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Create your first announcement to communicate with students',
                    style: TextStyle(fontSize: 14, color: Colors.grey[500]),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            )
          else
            ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: filteredAnnouncements.length,
              itemBuilder: (context, index) {
                final announcement = filteredAnnouncements[index];
                return _buildAnnouncementCard(announcement, isMobile);
              },
            ),
        ],
      ),
    );
  }

  Widget _buildAnnouncementCard(Announcement announcement, bool isMobile) {
    final priorityColor = _getPriorityColor(announcement.priority);
    final typeColor = _getTypeColor(announcement.type);

    return Container(
      margin: const EdgeInsets.all(16),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey[200]!),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.03),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header
          Row(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: priorityColor.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  announcement.priority
                      .toString()
                      .split('.')
                      .last
                      .toUpperCase(),
                  style: TextStyle(
                    color: priorityColor,
                    fontSize: 10,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              const SizedBox(width: 8),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: typeColor.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  announcement.type.toString().split('.').last.toUpperCase(),
                  style: TextStyle(
                    color: typeColor,
                    fontSize: 10,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
              const Spacer(),
              Text(
                _formatDateTime(announcement.createdAt),
                style: TextStyle(fontSize: 12, color: Colors.grey[600]),
              ),
            ],
          ),
          const SizedBox(height: 12),

          // Title
          Text(
            announcement.title,
            style: TextStyle(
              fontSize: isMobile ? 16 : 18,
              fontWeight: FontWeight.bold,
              color: ArmyTheme.armyBlack,
            ),
          ),
          const SizedBox(height: 8),

          // Content
          Text(
            announcement.content,
            style: TextStyle(
              fontSize: isMobile ? 14 : 16,
              color: ArmyTheme.armyGrey,
              height: 1.5,
            ),
          ),
          const SizedBox(height: 16),

          // Footer
          Row(
            children: [
              CircleAvatar(
                radius: 12,
                backgroundColor: ArmyTheme.armyGreen.withOpacity(0.1),
                child: Text(
                  announcement.instructorName
                      .split(' ')
                      .map((n) => n[0])
                      .join(''),
                  style: const TextStyle(
                    color: ArmyTheme.armyGreen,
                    fontSize: 10,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              const SizedBox(width: 8),
              Text(
                announcement.instructorName,
                style: TextStyle(fontSize: 12, color: Colors.grey[600]),
              ),
              const Spacer(),
              Row(
                children: [
                  IconButton(
                    onPressed: () {
                      // Edit announcement
                    },
                    icon: const FaIcon(FontAwesomeIcons.pen, size: 14),
                    style: IconButton.styleFrom(
                      backgroundColor: Colors.grey[100],
                      foregroundColor: ArmyTheme.armyGrey,
                    ),
                  ),
                  const SizedBox(width: 8),
                  IconButton(
                    onPressed: () {
                      // Delete announcement
                    },
                    icon: const FaIcon(FontAwesomeIcons.trash, size: 14),
                    style: IconButton.styleFrom(
                      backgroundColor: ArmyTheme.armyRed.withOpacity(0.1),
                      foregroundColor: ArmyTheme.armyRed,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildQuickStatsCard() {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Quick Stats',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: ArmyTheme.armyBlack,
            ),
          ),
          const SizedBox(height: 20),

          _buildStatItem(
            'Total Announcements',
            '${_announcements.length}',
            ArmyTheme.armyGreen,
          ),
          const SizedBox(height: 16),
          _buildStatItem(
            'Active Announcements',
            '${_announcements.where((a) => a.isActive).length}',
            ArmyTheme.armyGold,
          ),
          const SizedBox(height: 16),
          _buildStatItem('This Week', '3', ArmyTheme.armyRed),
          const SizedBox(height: 16),
          _buildStatItem('High Priority', '1', ArmyTheme.armyBrown),
        ],
      ),
    );
  }

  Widget _buildStatItem(String label, String value, Color color) {
    return Row(
      children: [
        Container(
          width: 8,
          height: 8,
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(4),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Text(
            label,
            style: const TextStyle(fontSize: 14, color: ArmyTheme.armyBlack),
          ),
        ),
        Text(
          value,
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
            color: color,
          ),
        ),
      ],
    );
  }

  Color _getPriorityColor(AnnouncementPriority priority) {
    switch (priority) {
      case AnnouncementPriority.low:
        return Colors.grey;
      case AnnouncementPriority.medium:
        return ArmyTheme.armyGold;
      case AnnouncementPriority.high:
        return ArmyTheme.armyRed;
      case AnnouncementPriority.critical:
        return Colors.red[800]!;
    }
  }

  Color _getTypeColor(AnnouncementType type) {
    switch (type) {
      case AnnouncementType.general:
        return ArmyTheme.armyGreen;
      case AnnouncementType.course:
        return ArmyTheme.armyGold;
      case AnnouncementType.urgent:
        return ArmyTheme.armyRed;
      case AnnouncementType.maintenance:
        return Colors.blue;
    }
  }

  String _formatDateTime(DateTime dateTime) {
    final now = DateTime.now();
    final difference = now.difference(dateTime);

    if (difference.inDays > 0) {
      return '${difference.inDays}d ago';
    } else if (difference.inHours > 0) {
      return '${difference.inHours}h ago';
    } else if (difference.inMinutes > 0) {
      return '${difference.inMinutes}m ago';
    } else {
      return 'Just now';
    }
  }

  void _createAnnouncement() {
    if (_titleController.text.isEmpty || _contentController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please fill in all fields'),
          backgroundColor: ArmyTheme.armyRed,
        ),
      );
      return;
    }

    final authService = Provider.of<AuthService>(context, listen: false);
    final user = authService.currentUser;

    final newAnnouncement = Announcement(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      title: _titleController.text,
      content: _contentController.text,
      instructorId: user?.id ?? 'instructor_1',
      instructorName: user?.email?.split('@')[0] ?? 'Instructor',
      type: AnnouncementType.values.firstWhere(
        (e) => e.toString().split('.').last == _selectedType,
      ),
      priority: AnnouncementPriority.values.firstWhere(
        (e) => e.toString().split('.').last == _selectedPriority,
      ),
      targetAudience: _selectedAudience,
      createdAt: DateTime.now(),
      isActive: true,
    );

    setState(() {
      _announcements.insert(0, newAnnouncement);
      _isCreatingAnnouncement = false;
      _titleController.clear();
      _contentController.clear();
    });

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Announcement published successfully!'),
        backgroundColor: ArmyTheme.armyGreen,
      ),
    );
  }
}
