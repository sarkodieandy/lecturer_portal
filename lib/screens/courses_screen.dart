import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:provider/provider.dart';
import '../theme/app_theme.dart';
import '../animations/micro_interactions.dart';
import '../providers/course_provider.dart';

class CoursesScreen extends StatefulWidget {
  const CoursesScreen({super.key});

  @override
  State<CoursesScreen> createState() => _CoursesScreenState();
}

class _CoursesScreenState extends State<CoursesScreen> {
  String _selectedTab = 'All';
  String _selectedSort = 'Most Enrolled';
  String _selectedCategory = 'All';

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
            // Page Title
            Text(
              'Courses',
              style: TextStyle(
                fontSize: isMobile ? 20 : 24,
                fontWeight: FontWeight.bold,
                color: ArmyTheme.armyBlack,
              ),
            ),
            SizedBox(height: isMobile ? 16 : 24),

            // Filter Tabs
            _buildFilterTabs(),
            SizedBox(height: isMobile ? 16 : 24),

            // Sort and Category Filters
            _buildSortAndCategoryFilters(isMobile),
            SizedBox(height: isMobile ? 16 : 24),

            // Main Courses Table
            Consumer<CourseProvider>(
              builder: (context, courseProvider, child) {
                return _buildCoursesTable(isMobile, isTablet, courseProvider);
              },
            ),

            SizedBox(height: isMobile ? 16 : 24),

            // Drafts Section
            _buildDraftsSection(isMobile, isTablet),
            SizedBox(height: isMobile ? 16 : 24),

            // Pagination
            _buildPagination(),
          ],
        ),
      ),
    );
  }

  Widget _buildFilterTabs() {
    final tabs = ['All', 'Assigned', 'Drafts', 'Archived'];

    return LayoutBuilder(
      builder: (context, constraints) {
        final isSmallScreen = constraints.maxWidth < 600;

        if (isSmallScreen) {
          return Wrap(
            spacing: 8,
            runSpacing: 8,
            children: tabs.map((tab) => _buildTabButton(tab)).toList(),
          );
        }

        return Row(children: tabs.map((tab) => _buildTabButton(tab)).toList());
      },
    );
  }

  Widget _buildTabButton(String tab) {
    final isSelected = _selectedTab == tab;

    return MouseRegion(
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        margin: const EdgeInsets.only(right: 8),
        decoration: BoxDecoration(
          color: isSelected ? ArmyTheme.armyGreen : Colors.transparent,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: isSelected ? ArmyTheme.armyGreen : Colors.grey[300]!,
          ),
          boxShadow: isSelected
              ? [
                  BoxShadow(
                    color: ArmyTheme.armyGreen.withOpacity(0.3),
                    blurRadius: 8,
                    offset: const Offset(0, 2),
                  ),
                ]
              : null,
        ),
        child: GestureDetector(
          onTap: () {
            setState(() {
              _selectedTab = tab;
            });
          },
          child: Text(
            tab,
            style: TextStyle(
              color: isSelected ? Colors.white : ArmyTheme.armyGrey,
              fontWeight: FontWeight.w500,
              fontSize: 14,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildSortAndCategoryFilters(bool isMobile) {
    if (isMobile) {
      return Column(
        children: [
          // Sort Filter
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            decoration: BoxDecoration(
              color: Colors.grey[100],
              borderRadius: BorderRadius.circular(16),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Sort: ',
                  style: TextStyle(fontSize: 12, color: ArmyTheme.armyGrey),
                ),
                Row(
                  children: [
                    Text(
                      _selectedSort,
                      style: const TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w500,
                        color: ArmyTheme.armyBlack,
                      ),
                    ),
                    const SizedBox(width: 4),
                    const FaIcon(
                      FontAwesomeIcons.chevronDown,
                      size: 10,
                      color: ArmyTheme.armyGrey,
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 8),
          // Category Filter
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            decoration: BoxDecoration(
              color: Colors.grey[100],
              borderRadius: BorderRadius.circular(16),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Category: ',
                  style: TextStyle(fontSize: 12, color: ArmyTheme.armyGrey),
                ),
                Row(
                  children: [
                    Text(
                      _selectedCategory,
                      style: const TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w500,
                        color: ArmyTheme.armyBlack,
                      ),
                    ),
                    const SizedBox(width: 4),
                    const FaIcon(
                      FontAwesomeIcons.chevronDown,
                      size: 10,
                      color: ArmyTheme.armyGrey,
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      );
    }

    return Row(
      children: [
        // Sort Filter
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          decoration: BoxDecoration(
            color: Colors.grey[100],
            borderRadius: BorderRadius.circular(16),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text(
                'Sort: ',
                style: TextStyle(fontSize: 12, color: ArmyTheme.armyGrey),
              ),
              Text(
                _selectedSort,
                style: const TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                  color: ArmyTheme.armyBlack,
                ),
              ),
              const SizedBox(width: 4),
              const FaIcon(
                FontAwesomeIcons.chevronDown,
                size: 10,
                color: ArmyTheme.armyGrey,
              ),
            ],
          ),
        ),
        const SizedBox(width: 12),

        // Category Filter
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          decoration: BoxDecoration(
            color: Colors.grey[100],
            borderRadius: BorderRadius.circular(16),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text(
                'Category: ',
                style: TextStyle(fontSize: 12, color: ArmyTheme.armyGrey),
              ),
              Text(
                _selectedCategory,
                style: const TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                  color: ArmyTheme.armyBlack,
                ),
              ),
              const SizedBox(width: 4),
              const FaIcon(
                FontAwesomeIcons.chevronDown,
                size: 10,
                color: ArmyTheme.armyGrey,
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildCoursesTable(
    bool isMobile,
    bool isTablet,
    CourseProvider courseProvider,
  ) {
    if (isMobile) {
      return _buildMobileCoursesList();
    }

    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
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
          // Table Header
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.grey[50],
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(8),
                topRight: Radius.circular(8),
              ),
            ),
            child: Row(
              children: [
                Expanded(
                  flex: 3,
                  child: Text(
                    'Course',
                    style: TextStyle(
                      fontWeight: FontWeight.w600,
                      fontSize: isTablet ? 12 : 14,
                    ),
                  ),
                ),
                Expanded(
                  flex: 1,
                  child: Text(
                    'Status',
                    style: TextStyle(
                      fontWeight: FontWeight.w600,
                      fontSize: isTablet ? 12 : 14,
                    ),
                  ),
                ),
                Expanded(
                  flex: 1,
                  child: Text(
                    'Enrolled',
                    style: TextStyle(
                      fontWeight: FontWeight.w600,
                      fontSize: isTablet ? 12 : 14,
                    ),
                  ),
                ),
                Expanded(
                  flex: 1,
                  child: Text(
                    'Updated',
                    style: TextStyle(
                      fontWeight: FontWeight.w600,
                      fontSize: isTablet ? 12 : 14,
                    ),
                  ),
                ),
                Expanded(
                  flex: 2,
                  child: Text(
                    'Actions',
                    style: TextStyle(
                      fontWeight: FontWeight.w600,
                      fontSize: isTablet ? 12 : 14,
                    ),
                  ),
                ),
              ],
            ),
          ),

          // Table Rows
          Column(
            children: [
              _buildCourseRow(
                'Field Tactics Basics',
                'FTB-101',
                'Active',
                '64',
                '2d ago',
                'https://via.placeholder.com/60x60/2D5016/FFFFFF?text=FTB',
                isMobile,
                isTablet,
              ),
              _buildCourseRow(
                'Peacekeeping Operations',
                'PKO-204',
                'Active',
                '81',
                '5d ago',
                'https://via.placeholder.com/60x60/4A6741/FFFFFF?text=PKO',
                isMobile,
                isTablet,
              ),
              _buildCourseRow(
                'Military Logistics 101',
                'LOG-110',
                'Draft',
                '-',
                '1h ago',
                'https://via.placeholder.com/60x60/8B4513/FFFFFF?text=LOG',
                isMobile,
                isTablet,
              ),
              _buildCourseRow(
                'Advanced Field Tactics',
                'AFT-302',
                'Assigned',
                '42',
                'Today',
                'https://via.placeholder.com/60x60/1B365D/FFFFFF?text=AFT',
                isMobile,
                isTablet,
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildMobileCoursesList() {
    final courses = [
      {
        'title': 'Field Tactics Basics',
        'code': 'FTB-101',
        'status': 'Active',
        'enrolled': '64',
        'updated': '2d ago',
        'imageUrl': 'https://via.placeholder.com/60x60/2D5016/FFFFFF?text=FTB',
      },
      {
        'title': 'Peacekeeping Operations',
        'code': 'PKO-204',
        'status': 'Active',
        'enrolled': '81',
        'updated': '5d ago',
        'imageUrl': 'https://via.placeholder.com/60x60/4A6741/FFFFFF?text=PKO',
      },
      {
        'title': 'Military Logistics 101',
        'code': 'LOG-110',
        'status': 'Draft',
        'enrolled': '-',
        'updated': '1h ago',
        'imageUrl': 'https://via.placeholder.com/60x60/8B4513/FFFFFF?text=LOG',
      },
      {
        'title': 'Advanced Field Tactics',
        'code': 'AFT-302',
        'status': 'Assigned',
        'enrolled': '42',
        'updated': 'Today',
        'imageUrl': 'https://via.placeholder.com/60x60/1B365D/FFFFFF?text=AFT',
      },
    ];

    return Column(
      children: courses
          .map(
            (course) => _buildMobileCourseCard(
              course['title'] as String,
              course['code'] as String,
              course['status'] as String,
              course['enrolled'] as String,
              course['updated'] as String,
              course['imageUrl'] as String,
            ),
          )
          .toList(),
    );
  }

  Widget _buildMobileCourseCard(
    String title,
    String code,
    String status,
    String enrolled,
    String updated,
    String imageUrl,
  ) {
    Color statusColor;
    switch (status) {
      case 'Active':
        statusColor = ArmyTheme.armyGreen;
        break;
      case 'Draft':
        statusColor = ArmyTheme.armyBrown;
        break;
      case 'Assigned':
        statusColor = ArmyTheme.armyGold;
        break;
      default:
        statusColor = ArmyTheme.armyGrey;
    }

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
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
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: Image.network(
                    imageUrl,
                    width: 50,
                    height: 50,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) {
                      return Container(
                        width: 50,
                        height: 50,
                        decoration: BoxDecoration(
                          color: Colors.grey[200],
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: const Icon(
                          Icons.image,
                          color: Colors.grey,
                          size: 20,
                        ),
                      );
                    },
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        style: const TextStyle(
                          fontWeight: FontWeight.w600,
                          fontSize: 14,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        code,
                        style: TextStyle(color: Colors.grey[600], fontSize: 12),
                      ),
                    ],
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: statusColor.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    status,
                    style: TextStyle(
                      color: statusColor,
                      fontSize: 10,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Enrolled: $enrolled',
                      style: TextStyle(fontSize: 12, color: Colors.grey[600]),
                    ),
                    Text(
                      'Updated: $updated',
                      style: TextStyle(fontSize: 12, color: Colors.grey[600]),
                    ),
                  ],
                ),
                Row(
                  children: [
                    OutlinedButton(
                      onPressed: () {},
                      style: OutlinedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 6,
                        ),
                        side: BorderSide(color: Colors.blue[300]!),
                        minimumSize: Size.zero,
                      ),
                      child: Text(
                        status == 'Draft' ? 'Continue' : 'Edit',
                        style: TextStyle(color: Colors.blue[600], fontSize: 10),
                      ),
                    ),
                    const SizedBox(width: 8),
                    ElevatedButton(
                      onPressed: () {},
                      style: ElevatedButton.styleFrom(
                        backgroundColor: ArmyTheme.armyGreen,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 6,
                        ),
                        minimumSize: Size.zero,
                      ),
                      child: Text(
                        status == 'Draft' ? 'Assign' : 'View',
                        style: const TextStyle(fontSize: 10),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCourseRow(
    String title,
    String code,
    String status,
    String enrolled,
    String updated,
    String imageUrl,
    bool isMobile,
    bool isTablet,
  ) {
    Color statusColor;
    switch (status) {
      case 'Active':
        statusColor = ArmyTheme.armyGreen;
        break;
      case 'Draft':
        statusColor = ArmyTheme.armyBrown;
        break;
      case 'Assigned':
        statusColor = ArmyTheme.armyGold;
        break;
      default:
        statusColor = ArmyTheme.armyGrey;
    }

    return AnimatedCard(
      hoverScale: 1.01,
      pressScale: 0.99,
      duration: const Duration(milliseconds: 200),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: const BoxDecoration(
          border: Border(bottom: BorderSide(color: Colors.grey, width: 0.5)),
        ),
        child: Row(
          children: [
            // Course Image and Info
            Expanded(
              flex: 3,
              child: Row(
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(8),
                    child: Image.network(
                      imageUrl,
                      width: isTablet ? 50 : 60,
                      height: isTablet ? 50 : 60,
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) {
                        return Container(
                          width: isTablet ? 50 : 60,
                          height: isTablet ? 50 : 60,
                          decoration: BoxDecoration(
                            color: Colors.grey[200],
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Icon(
                            Icons.image,
                            color: Colors.grey,
                            size: isTablet ? 20 : 24,
                          ),
                        );
                      },
                    ),
                  ),
                  SizedBox(width: isTablet ? 8 : 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          title,
                          style: TextStyle(
                            fontWeight: FontWeight.w600,
                            fontSize: isTablet ? 12 : 14,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          code,
                          style: TextStyle(
                            color: Colors.grey[600],
                            fontSize: isTablet ? 10 : 12,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            // Status
            Expanded(
              flex: 1,
              child: Container(
                padding: EdgeInsets.symmetric(
                  horizontal: isTablet ? 6 : 8,
                  vertical: isTablet ? 3 : 4,
                ),
                decoration: BoxDecoration(
                  color: statusColor.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  status,
                  style: TextStyle(
                    color: statusColor,
                    fontSize: isTablet ? 10 : 12,
                    fontWeight: FontWeight.w500,
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
            ),

            // Enrolled
            Expanded(
              flex: 1,
              child: Text(
                enrolled,
                style: TextStyle(fontSize: isTablet ? 12 : 14),
                textAlign: TextAlign.center,
              ),
            ),

            // Updated
            Expanded(
              flex: 1,
              child: Text(
                updated,
                style: TextStyle(
                  fontSize: isTablet ? 10 : 12,
                  color: Colors.grey[600],
                ),
                textAlign: TextAlign.center,
              ),
            ),

            // Actions
            Expanded(
              flex: 2,
              child: Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () {},
                      style: OutlinedButton.styleFrom(
                        padding: EdgeInsets.symmetric(
                          vertical: isTablet ? 4 : 6,
                          horizontal: isTablet ? 4 : 8,
                        ),
                        side: BorderSide(color: Colors.blue[300]!),
                        minimumSize: Size.zero,
                      ),
                      child: Text(
                        status == 'Draft' ? 'Continue' : 'Edit',
                        style: TextStyle(
                          color: Colors.blue[600],
                          fontSize: isTablet ? 10 : 12,
                        ),
                      ),
                    ),
                  ),
                  SizedBox(width: isTablet ? 4 : 8),
                  Expanded(
                    child: ElevatedButton(
                      onPressed: () {},
                      style: ElevatedButton.styleFrom(
                        backgroundColor: ArmyTheme.armyGreen,
                        foregroundColor: Colors.white,
                        padding: EdgeInsets.symmetric(
                          vertical: isTablet ? 4 : 6,
                          horizontal: isTablet ? 4 : 8,
                        ),
                        minimumSize: Size.zero,
                      ),
                      child: Text(
                        status == 'Draft' ? 'Assign' : 'View',
                        style: TextStyle(fontSize: isTablet ? 10 : 12),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDraftsSection(bool isMobile, bool isTablet) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'Drafts',
              style: TextStyle(
                fontSize: isMobile ? 16 : 18,
                fontWeight: FontWeight.bold,
                color: ArmyTheme.armyBlack,
              ),
            ),
            if (!isMobile)
              ElevatedButton.icon(
                onPressed: () {},
                icon: FaIcon(FontAwesomeIcons.upload, size: isTablet ? 10 : 12),
                label: Text(
                  'Import Course',
                  style: TextStyle(fontSize: isTablet ? 10 : 12),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.grey[100],
                  foregroundColor: ArmyTheme.armyBlack,
                  padding: EdgeInsets.symmetric(
                    horizontal: isTablet ? 8 : 12,
                    vertical: isTablet ? 4 : 6,
                  ),
                ),
              ),
          ],
        ),
        if (isMobile) ...[
          const SizedBox(height: 8),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton.icon(
              onPressed: () {},
              icon: const FaIcon(FontAwesomeIcons.upload, size: 12),
              label: const Text('Import Course'),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.grey[100],
                foregroundColor: ArmyTheme.armyBlack,
                padding: const EdgeInsets.symmetric(vertical: 8),
              ),
            ),
          ),
        ],
        SizedBox(height: isMobile ? 12 : 16),

        // Draft Cards Grid
        if (isMobile)
          Column(
            children: [
              _buildDraftCard(
                'Urban Operations Intro',
                '3d ago',
                'https://via.placeholder.com/200x120/4A5568/FFFFFF?text=Urban',
                isMobile,
                isTablet,
              ),
              const SizedBox(height: 12),
              _buildDraftCard(
                'Map Reading Essentials',
                '1w ago',
                'https://via.placeholder.com/200x120/2D5016/FFFFFF?text=Map',
                isMobile,
                isTablet,
              ),
              const SizedBox(height: 12),
              _buildDraftCard(
                'Radio Communications',
                '2w ago',
                'https://via.placeholder.com/200x120/8B4513/FFFFFF?text=Radio',
                isMobile,
                isTablet,
              ),
            ],
          )
        else if (isTablet)
          Row(
            children: [
              Expanded(
                child: _buildDraftCard(
                  'Urban Operations Intro',
                  '3d ago',
                  'https://via.placeholder.com/200x120/4A5568/FFFFFF?text=Urban',
                  isMobile,
                  isTablet,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _buildDraftCard(
                  'Map Reading Essentials',
                  '1w ago',
                  'https://via.placeholder.com/200x120/2D5016/FFFFFF?text=Map',
                  isMobile,
                  isTablet,
                ),
              ),
            ],
          )
        else
          Row(
            children: [
              Expanded(
                child: _buildDraftCard(
                  'Urban Operations Intro',
                  '3d ago',
                  'https://via.placeholder.com/200x120/4A5568/FFFFFF?text=Urban',
                  isMobile,
                  isTablet,
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: _buildDraftCard(
                  'Map Reading Essentials',
                  '1w ago',
                  'https://via.placeholder.com/200x120/2D5016/FFFFFF?text=Map',
                  isMobile,
                  isTablet,
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: _buildDraftCard(
                  'Radio Communications',
                  '2w ago',
                  'https://via.placeholder.com/200x120/8B4513/FFFFFF?text=Radio',
                  isMobile,
                  isTablet,
                ),
              ),
            ],
          ),
      ],
    );
  }

  Widget _buildDraftCard(
    String title,
    String lastEdited,
    String imageUrl,
    bool isMobile,
    bool isTablet,
  ) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Image
          ClipRRect(
            borderRadius: const BorderRadius.only(
              topLeft: Radius.circular(8),
              topRight: Radius.circular(8),
            ),
            child: Image.network(
              imageUrl,
              width: double.infinity,
              height: isMobile ? 100 : (isTablet ? 110 : 120),
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) {
                return Container(
                  width: double.infinity,
                  height: isMobile ? 100 : (isTablet ? 110 : 120),
                  color: Colors.grey[200],
                  child: Icon(
                    Icons.image,
                    color: Colors.grey,
                    size: isMobile ? 20 : 24,
                  ),
                );
              },
            ),
          ),

          // Content
          Padding(
            padding: EdgeInsets.all(isMobile ? 10 : 12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        title,
                        style: TextStyle(
                          fontWeight: FontWeight.w600,
                          fontSize: isMobile ? 12 : (isTablet ? 13 : 14),
                        ),
                      ),
                    ),
                    Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: isMobile ? 4 : 6,
                        vertical: isMobile ? 1 : 2,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.orange.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(
                        'Draft',
                        style: TextStyle(
                          color: Colors.orange,
                          fontSize: isMobile ? 8 : 10,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: isMobile ? 6 : 8),
                Row(
                  children: [
                    FaIcon(
                      FontAwesomeIcons.clock,
                      size: isMobile ? 8 : 10,
                      color: Colors.grey,
                    ),
                    SizedBox(width: isMobile ? 3 : 4),
                    Text(
                      'Last edited: $lastEdited',
                      style: TextStyle(
                        color: Colors.grey[600],
                        fontSize: isMobile ? 10 : 12,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: isMobile ? 8 : 12),
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton(
                        onPressed: () {},
                        style: OutlinedButton.styleFrom(
                          padding: EdgeInsets.symmetric(
                            vertical: isMobile ? 4 : 6,
                            horizontal: isMobile ? 4 : 8,
                          ),
                          side: BorderSide(color: Colors.blue[300]!),
                          minimumSize: Size.zero,
                        ),
                        child: Text(
                          'Continue',
                          style: TextStyle(
                            color: Colors.blue[600],
                            fontSize: isMobile ? 10 : 12,
                          ),
                        ),
                      ),
                    ),
                    SizedBox(width: isMobile ? 6 : 8),
                    Expanded(
                      child: ElevatedButton(
                        onPressed: () {},
                        style: ElevatedButton.styleFrom(
                          backgroundColor: ArmyTheme.armyGreen,
                          foregroundColor: Colors.white,
                          padding: EdgeInsets.symmetric(
                            vertical: isMobile ? 4 : 6,
                            horizontal: isMobile ? 4 : 8,
                          ),
                          minimumSize: Size.zero,
                        ),
                        child: Text(
                          'Assign',
                          style: TextStyle(fontSize: isMobile ? 10 : 12),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPagination() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          'Showing 1-10 of 24 courses',
          style: TextStyle(color: Colors.grey[600], fontSize: 14),
        ),
      ],
    );
  }
}
