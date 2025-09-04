import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import '../theme/app_theme.dart';
import 'student_assignment_screen.dart';

class StudentsScreen extends StatefulWidget {
  const StudentsScreen({super.key});

  @override
  State<StudentsScreen> createState() => _StudentsScreenState();
}

class _StudentsScreenState extends State<StudentsScreen>
    with TickerProviderStateMixin {
  String _selectedTab = 'All';
  String _selectedSort = 'Most Active';
  String _selectedClass = 'All';
  late AnimationController _fadeController;
  late AnimationController _slideController;
  late Animation<double> _fadeAnimation;
  late Animation<Offset> _slideAnimation;

  final List<Map<String, dynamic>> _students = [
    {
      'name': 'Kwame Boateng',
      'id': 'ST-001',
      'class': 'Field Tactics Basics',
      'status': 'Active',
      'progress': 85,
      'lastActive': '2h ago',
      'profileImage':
          'https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?w=150&h=150&fit=crop&crop=face',
    },
    {
      'name': 'Akosua Mensah',
      'id': 'ST-002',
      'class': 'Peacekeeping Operations',
      'status': 'Active',
      'progress': 92,
      'lastActive': '1h ago',
      'profileImage':
          'https://images.unsplash.com/photo-1494790108755-2616b612b786?w=150&h=150&fit=crop&crop=face',
    },
    {
      'name': 'Kofi Asante',
      'id': 'ST-003',
      'class': 'Military Logistics 101',
      'status': 'Inactive',
      'progress': 45,
      'lastActive': '3d ago',
      'profileImage':
          'https://images.unsplash.com/photo-1472099645785-5658abf4ff4e?w=150&h=150&fit=crop&crop=face',
    },
    {
      'name': 'Ama Serwaa',
      'id': 'ST-004',
      'class': 'Advanced Field Tactics',
      'status': 'Active',
      'progress': 78,
      'lastActive': '30m ago',
      'profileImage':
          'https://images.unsplash.com/photo-1438761681033-6461ffad8d80?w=150&h=150&fit=crop&crop=face',
    },
  ];

  final List<Map<String, dynamic>> _pendingStudents = [
    {
      'name': 'Yaw Osei',
      'id': 'ST-005',
      'class': 'Urban Operations Intro',
      'status': 'Pending',
      'appliedDate': '2d ago',
      'profileImage':
          'https://images.unsplash.com/photo-1500648767791-00dcc994a43e?w=150&h=150&fit=crop&crop=face',
    },
    {
      'name': 'Efua Adjei',
      'id': 'ST-006',
      'class': 'Map Reading Essentials',
      'status': 'Pending',
      'appliedDate': '1w ago',
      'profileImage':
          'https://images.unsplash.com/photo-1544005313-94ddf0286df2?w=150&h=150&fit=crop&crop=face',
    },
    {
      'name': 'Nana Kwame',
      'id': 'ST-007',
      'class': 'Radio Communications',
      'status': 'Pending',
      'appliedDate': '2w ago',
      'profileImage':
          'https://images.unsplash.com/photo-1507591064344-4c6ce005b128?w=150&h=150&fit=crop&crop=face',
    },
  ];

  @override
  void initState() {
    super.initState();
    _fadeController = AnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: this,
    );
    _slideController = AnimationController(
      duration: const Duration(milliseconds: 600),
      vsync: this,
    );

    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _fadeController, curve: Curves.easeInOut),
    );

    _slideAnimation =
        Tween<Offset>(begin: const Offset(0, 0.3), end: Offset.zero).animate(
          CurvedAnimation(parent: _slideController, curve: Curves.easeOutCubic),
        );

    _fadeController.forward();
    _slideController.forward();
  }

  @override
  void dispose() {
    _fadeController.dispose();
    _slideController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isMobile = MediaQuery.of(context).size.width < 768;
    final isTablet = MediaQuery.of(context).size.width < 1024;
    return Scaffold(
      backgroundColor: ArmyTheme.armyWhite,
      body: FadeTransition(
        opacity: _fadeAnimation,
        child: SlideTransition(
          position: _slideAnimation,
          child: Padding(
            padding: EdgeInsets.all(isMobile ? 16 : 24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Header Section
                _buildHeader(isMobile),
                SizedBox(height: isMobile ? 16 : 24),

                // Filter Tabs
                _buildFilterTabs(isMobile),
                SizedBox(height: isMobile ? 16 : 24),

                // Search and Filters
                _buildSearchAndFilters(isMobile, isTablet),
                SizedBox(height: isMobile ? 16 : 24),

                // Main Content
                Expanded(
                  child: isMobile
                      ? _buildMobileLayout()
                      : _buildDesktopLayout(),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildHeader(bool isMobile) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Students',
              style: TextStyle(
                fontSize: isMobile ? 20 : 28,
                fontWeight: FontWeight.bold,
                color: ArmyTheme.armyBlack,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              'Manage and track student progress',
              style: TextStyle(
                fontSize: isMobile ? 12 : 14,
                color: Colors.grey[600],
              ),
            ),
          ],
        ),
        if (!isMobile)
          Row(
            children: [
              _buildAnimatedButton(
                'Export Data',
                FontAwesomeIcons.download,
                Colors.grey[600]!,
                () {},
              ),
              const SizedBox(width: 12),
              _buildAnimatedButton(
                'Assign Course',
                FontAwesomeIcons.userPlus,
                ArmyTheme.armyGreen,
                () {
                  Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (context) => const StudentAssignmentScreen(),
                    ),
                  );
                },
              ),
            ],
          ),
      ],
    );
  }

  Widget _buildAnimatedButton(
    String label,
    IconData icon,
    Color color,
    VoidCallback onPressed,
  ) {
    return MouseRegion(
      cursor: MaterialStateMouseCursor.clickable,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        child: ElevatedButton.icon(
          onPressed: onPressed,
          icon: FaIcon(icon, size: 14),
          label: Text(label),
          style: ElevatedButton.styleFrom(
            backgroundColor: color,
            foregroundColor: Colors.white,
            elevation: 0,
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildFilterTabs(bool isMobile) {
    final tabs = ['All', 'Active', 'Inactive', 'Pending'];

    return isMobile
        ? Wrap(
            spacing: 8,
            runSpacing: 8,
            children: tabs
                .map((tab) => _buildTabButton(tab, isMobile))
                .toList(),
          )
        : Row(
            children: tabs
                .map((tab) => _buildTabButton(tab, isMobile))
                .toList(),
          );
  }

  Widget _buildTabButton(String tab, bool isMobile) {
    final isSelected = _selectedTab == tab;

    return MouseRegion(
      cursor: MaterialStateMouseCursor.clickable,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        margin: EdgeInsets.only(right: isMobile ? 0 : 16),
        padding: EdgeInsets.symmetric(
          horizontal: isMobile ? 16 : 20,
          vertical: isMobile ? 6 : 8,
        ),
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
              fontSize: isMobile ? 12 : 14,
              fontWeight: FontWeight.w500,
              color: isSelected ? Colors.white : ArmyTheme.armyBlack,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildSearchAndFilters(bool isMobile, bool isTablet) {
    if (isMobile) {
      return Column(
        children: [
          // Search Bar
          _buildSearchBar(isMobile),
          const SizedBox(height: 12),
          // Filters Row
          Row(
            children: [
              Expanded(child: _buildSortDropdown(isMobile)),
              const SizedBox(width: 12),
              Expanded(child: _buildClassDropdown(isMobile)),
            ],
          ),
        ],
      );
    }

    return Row(
      children: [
        // Search Bar
        Expanded(flex: 2, child: _buildSearchBar(isMobile)),
        const SizedBox(width: 16),
        // Sort Dropdown
        Expanded(child: _buildSortDropdown(isMobile)),
        const SizedBox(width: 16),
        // Class Dropdown
        Expanded(child: _buildClassDropdown(isMobile)),
      ],
    );
  }

  Widget _buildSearchBar(bool isMobile) {
    return Container(
      height: isMobile ? 36 : 40,
      decoration: BoxDecoration(
        color: Colors.grey[50],
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: Colors.grey[300]!),
      ),
      child: TextField(
        decoration: InputDecoration(
          hintText: 'Search students...',
          hintStyle: TextStyle(
            color: Colors.grey[500],
            fontSize: isMobile ? 12 : 14,
          ),
          prefixIcon: Icon(
            FontAwesomeIcons.magnifyingGlass,
            size: isMobile ? 14 : 16,
            color: Colors.grey[500],
          ),
          border: InputBorder.none,
          contentPadding: EdgeInsets.symmetric(
            horizontal: isMobile ? 10 : 12,
            vertical: isMobile ? 6 : 8,
          ),
        ),
      ),
    );
  }

  Widget _buildSortDropdown(bool isMobile) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: isMobile ? 10 : 12,
        vertical: isMobile ? 6 : 8,
      ),
      decoration: BoxDecoration(
        color: Colors.grey[50],
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: Colors.grey[300]!),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          value: _selectedSort,
          isExpanded: true,
          onChanged: (value) {
            setState(() {
              _selectedSort = value!;
            });
          },
          items: ['Most Active', 'Recently Joined', 'Alphabetical', 'Progress']
              .map((item) {
                return DropdownMenuItem(
                  value: item,
                  child: Text(
                    isMobile ? item : 'Sort: $item',
                    style: TextStyle(
                      fontSize: isMobile ? 12 : 14,
                      color: ArmyTheme.armyBlack,
                    ),
                  ),
                );
              })
              .toList(),
        ),
      ),
    );
  }

  Widget _buildClassDropdown(bool isMobile) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: isMobile ? 10 : 12,
        vertical: isMobile ? 6 : 8,
      ),
      decoration: BoxDecoration(
        color: Colors.grey[50],
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: Colors.grey[300]!),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          value: _selectedClass,
          isExpanded: true,
          onChanged: (value) {
            setState(() {
              _selectedClass = value!;
            });
          },
          items:
              [
                'All',
                'Field Tactics',
                'Peacekeeping',
                'Logistics',
                'Advanced Tactics',
              ].map((item) {
                return DropdownMenuItem(
                  value: item,
                  child: Text(
                    isMobile ? item : 'Class: $item',
                    style: TextStyle(
                      fontSize: isMobile ? 12 : 14,
                      color: ArmyTheme.armyBlack,
                    ),
                  ),
                );
              }).toList(),
        ),
      ),
    );
  }

  Widget _buildMobileLayout() {
    return SingleChildScrollView(
      child: Column(
        children: [
          // Students List
          _buildMobileStudentsList(),
          const SizedBox(height: 24),
          // Pending Applications
          _buildMobilePendingSection(),
        ],
      ),
    );
  }

  Widget _buildDesktopLayout() {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Main Students Table
        Expanded(flex: 2, child: _buildStudentsTable()),
        const SizedBox(width: 24),
        // Pending Students Section
        Expanded(flex: 1, child: _buildPendingStudentsSection()),
      ],
    );
  }

  Widget _buildMobileStudentsList() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Active Students',
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
            color: ArmyTheme.armyBlack,
          ),
        ),
        const SizedBox(height: 12),
        ..._students.map((student) => _buildMobileStudentCard(student)),
      ],
    );
  }

  Widget _buildMobileStudentCard(Map<String, dynamic> student) {
    final statusColor = _getStatusColor(student['status']);

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey[200]!),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        children: [
          Row(
            children: [
              Container(
                width: 50,
                height: 50,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(25),
                  border: Border.all(color: ArmyTheme.armyGreen, width: 2),
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(23),
                  child: Image.network(
                    student['profileImage'],
                    width: 46,
                    height: 46,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) {
                      return Container(
                        width: 46,
                        height: 46,
                        decoration: BoxDecoration(
                          color: ArmyTheme.armyGreen,
                          borderRadius: BorderRadius.circular(23),
                        ),
                        child: const Icon(
                          FontAwesomeIcons.user,
                          color: Colors.white,
                          size: 20,
                        ),
                      );
                    },
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      student['name'],
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: ArmyTheme.armyBlack,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'ID: ${student['id']}',
                      style: TextStyle(fontSize: 12, color: Colors.grey[600]),
                    ),
                    Text(
                      student['class'],
                      style: TextStyle(fontSize: 12, color: Colors.grey[600]),
                    ),
                  ],
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: statusColor.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  student['status'],
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                    color: statusColor,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          // Progress Section
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Progress: ${student['progress']}%',
                      style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                        color: ArmyTheme.armyBlack,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Container(
                      height: 6,
                      decoration: BoxDecoration(
                        color: Colors.grey[200],
                        borderRadius: BorderRadius.circular(3),
                      ),
                      child: FractionallySizedBox(
                        alignment: Alignment.centerLeft,
                        widthFactor: student['progress'] / 100,
                        child: Container(
                          decoration: BoxDecoration(
                            color: ArmyTheme.armyGreen,
                            borderRadius: BorderRadius.circular(3),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 16),
              Text(
                'Last active: ${student['lastActive']}',
                style: TextStyle(fontSize: 12, color: Colors.grey[600]),
              ),
            ],
          ),
          const SizedBox(height: 16),
          // Action Buttons
          Row(
            children: [
              Expanded(
                child: _buildActionButton(
                  'View Profile',
                  ArmyTheme.armyGreen,
                  () {},
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _buildActionButton('Message', Colors.grey[600]!, () {}),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildMobilePendingSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'Pending Applications',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: ArmyTheme.armyBlack,
              ),
            ),
            ElevatedButton.icon(
              onPressed: () {},
              icon: FaIcon(FontAwesomeIcons.userPlus, size: 12),
              label: const Text('Add'),
              style: ElevatedButton.styleFrom(
                backgroundColor: ArmyTheme.armyGreen,
                foregroundColor: Colors.white,
                elevation: 0,
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 6,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(6),
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        ..._pendingStudents.map((student) => _buildMobilePendingCard(student)),
      ],
    );
  }

  Widget _buildMobilePendingCard(Map<String, dynamic> student) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: ArmyTheme.armyGold.withOpacity(0.3)),
        boxShadow: [
          BoxShadow(
            color: ArmyTheme.armyGold.withOpacity(0.1),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        children: [
          Row(
            children: [
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: ArmyTheme.armyGold, width: 2),
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(18),
                  child: Image.network(
                    student['profileImage'],
                    width: 36,
                    height: 36,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) {
                      return Container(
                        width: 36,
                        height: 36,
                        decoration: BoxDecoration(
                          color: ArmyTheme.armyGold,
                          borderRadius: BorderRadius.circular(18),
                        ),
                        child: const Icon(
                          FontAwesomeIcons.user,
                          color: Colors.white,
                          size: 16,
                        ),
                      );
                    },
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      student['name'],
                      style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: ArmyTheme.armyBlack,
                      ),
                    ),
                    Text(
                      'ID: ${student['id']}',
                      style: TextStyle(fontSize: 12, color: Colors.grey[600]),
                    ),
                    Text(
                      'Applied ${student['appliedDate']}',
                      style: TextStyle(fontSize: 12, color: Colors.grey[600]),
                    ),
                  ],
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: ArmyTheme.armyGold.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  student['status'],
                  style: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                    color: ArmyTheme.armyGold,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: _buildActionButton('Review', Colors.grey[600]!, () {}),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _buildActionButton(
                  'Approve',
                  ArmyTheme.armyGreen,
                  () {},
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildStudentsTable() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey[200]!),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        children: [
          // Table Header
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
                const Expanded(
                  flex: 2,
                  child: Text(
                    'Student',
                    style: TextStyle(
                      fontWeight: FontWeight.w600,
                      color: ArmyTheme.armyBlack,
                      fontSize: 14,
                    ),
                  ),
                ),
                const Expanded(
                  flex: 1,
                  child: Text(
                    'Status',
                    style: TextStyle(
                      fontWeight: FontWeight.w600,
                      color: ArmyTheme.armyBlack,
                      fontSize: 14,
                    ),
                  ),
                ),
                const Expanded(
                  flex: 1,
                  child: Text(
                    'Progress',
                    style: TextStyle(
                      fontWeight: FontWeight.w600,
                      color: ArmyTheme.armyBlack,
                      fontSize: 14,
                    ),
                  ),
                ),
                const Expanded(
                  flex: 1,
                  child: Text(
                    'Last Active',
                    style: TextStyle(
                      fontWeight: FontWeight.w600,
                      color: ArmyTheme.armyBlack,
                      fontSize: 14,
                    ),
                  ),
                ),
                const Expanded(
                  flex: 1,
                  child: Text(
                    'Actions',
                    style: TextStyle(
                      fontWeight: FontWeight.w600,
                      color: ArmyTheme.armyBlack,
                      fontSize: 14,
                    ),
                  ),
                ),
              ],
            ),
          ),

          // Table Rows
          Expanded(
            child: ListView.builder(
              itemCount: _students.length,
              itemBuilder: (context, index) {
                final student = _students[index];
                return AnimatedContainer(
                  duration: Duration(milliseconds: 300 + (index * 100)),
                  curve: Curves.easeOutCubic,
                  child: _buildStudentRow(student, index),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStudentRow(Map<String, dynamic> student, int index) {
    final statusColor = _getStatusColor(student['status']);

    return MouseRegion(
      cursor: MaterialStateMouseCursor.clickable,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          border: Border(
            bottom: BorderSide(color: Colors.grey[100]!, width: 1),
          ),
        ),
        child: Row(
          children: [
            // Student Info
            Expanded(
              flex: 2,
              child: Row(
                children: [
                  Container(
                    width: 48,
                    height: 48,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(24),
                      border: Border.all(color: ArmyTheme.armyGreen, width: 2),
                      boxShadow: [
                        BoxShadow(
                          color: ArmyTheme.armyGreen.withOpacity(0.2),
                          blurRadius: 8,
                          offset: const Offset(0, 2),
                        ),
                      ],
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(22),
                      child: Image.network(
                        student['profileImage'],
                        width: 44,
                        height: 44,
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) {
                          return Container(
                            width: 44,
                            height: 44,
                            decoration: BoxDecoration(
                              color: ArmyTheme.armyGreen,
                              borderRadius: BorderRadius.circular(22),
                            ),
                            child: const Icon(
                              FontAwesomeIcons.user,
                              color: Colors.white,
                              size: 20,
                            ),
                          );
                        },
                      ),
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          student['name'],
                          style: const TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w600,
                            color: ArmyTheme.armyBlack,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'ID: ${student['id']}',
                          style: TextStyle(
                            fontSize: 12,
                            color: Colors.grey[600],
                          ),
                        ),
                        Text(
                          student['class'],
                          style: TextStyle(
                            fontSize: 12,
                            color: Colors.grey[600],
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
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 6,
                ),
                decoration: BoxDecoration(
                  color: statusColor.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: statusColor.withOpacity(0.3)),
                ),
                child: Text(
                  student['status'],
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: statusColor,
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
            ),

            // Progress
            Expanded(
              flex: 1,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '${student['progress']}%',
                    style: const TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                      color: ArmyTheme.armyBlack,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Container(
                    height: 6,
                    decoration: BoxDecoration(
                      color: Colors.grey[200],
                      borderRadius: BorderRadius.circular(3),
                    ),
                    child: FractionallySizedBox(
                      alignment: Alignment.centerLeft,
                      widthFactor: student['progress'] / 100,
                      child: Container(
                        decoration: BoxDecoration(
                          color: ArmyTheme.armyGreen,
                          borderRadius: BorderRadius.circular(3),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            // Last Active
            Expanded(
              flex: 1,
              child: Text(
                student['lastActive'],
                style: TextStyle(fontSize: 13, color: Colors.grey[600]),
              ),
            ),

            // Actions
            Expanded(
              flex: 1,
              child: Row(
                children: [
                  _buildActionButton('View', ArmyTheme.armyGreen, () {}),
                  const SizedBox(width: 8),
                  _buildActionButton('Message', Colors.grey[600]!, () {}),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildActionButton(String label, Color color, VoidCallback onPressed) {
    return MouseRegion(
      cursor: MaterialStateMouseCursor.clickable,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        child: ElevatedButton(
          onPressed: onPressed,
          style: ElevatedButton.styleFrom(
            backgroundColor: color,
            foregroundColor: Colors.white,
            elevation: 0,
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(6),
            ),
          ),
          child: Text(
            label,
            style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w500),
          ),
        ),
      ),
    );
  }

  Widget _buildPendingStudentsSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text(
              'Pending Applications',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w600,
                color: ArmyTheme.armyBlack,
              ),
            ),
            ElevatedButton.icon(
              onPressed: () {},
              icon: FaIcon(FontAwesomeIcons.userPlus, size: 14),
              label: const Text('Add Student'),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.grey[600],
                foregroundColor: Colors.white,
                elevation: 0,
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 8,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),

        // Pending Students Grid
        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 3,
            crossAxisSpacing: 16,
            mainAxisSpacing: 16,
            childAspectRatio: 1.2,
          ),
          itemCount: _pendingStudents.length,
          itemBuilder: (context, index) {
            final student = _pendingStudents[index];
            return _buildPendingStudentCard(student);
          },
        ),

        const SizedBox(height: 16),

        // Pagination Info
        Text(
          'Showing 1-10 of 24 students',
          style: TextStyle(fontSize: 14, color: Colors.grey[600]),
        ),
      ],
    );
  }

  Widget _buildPendingStudentCard(Map<String, dynamic> student) {
    return Container(
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: Colors.grey[200]!),
      ),
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            // Student Image and Status
            Row(
              children: [
                Container(
                  width: 32,
                  height: 32,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: ArmyTheme.armyGold, width: 1.5),
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(14.5),
                    child: Image.network(
                      student['profileImage'],
                      width: 29,
                      height: 29,
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) {
                        return Container(
                          width: 29,
                          height: 29,
                          decoration: BoxDecoration(
                            color: ArmyTheme.armyGold,
                            borderRadius: BorderRadius.circular(14.5),
                          ),
                          child: const Icon(
                            FontAwesomeIcons.user,
                            color: Colors.white,
                            size: 12,
                          ),
                        );
                      },
                    ),
                  ),
                ),
                const SizedBox(width: 6),
                Expanded(
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 4,
                      vertical: 1,
                    ),
                    decoration: BoxDecoration(
                      color: ArmyTheme.armyGold.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: Text(
                      student['status'],
                      style: const TextStyle(
                        fontSize: 8,
                        fontWeight: FontWeight.w500,
                        color: ArmyTheme.armyGold,
                      ),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 6),

            // Student Info
            Text(
              student['name'],
              style: const TextStyle(
                fontSize: 10,
                fontWeight: FontWeight.w600,
                color: ArmyTheme.armyBlack,
              ),
              overflow: TextOverflow.ellipsis,
            ),
            Text(
              'ID: ${student['id']}',
              style: TextStyle(fontSize: 8, color: Colors.grey[600]),
              overflow: TextOverflow.ellipsis,
            ),
            Text(
              student['class'],
              style: TextStyle(fontSize: 8, color: Colors.grey[600]),
              overflow: TextOverflow.ellipsis,
              maxLines: 2,
            ),
            Text(
              'Applied ${student['appliedDate']}',
              style: TextStyle(fontSize: 8, color: Colors.grey[600]),
              overflow: TextOverflow.ellipsis,
            ),

            const SizedBox(height: 6),

            // Action Buttons
            Row(
              children: [
                Expanded(
                  child: ElevatedButton(
                    onPressed: () {},
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.grey[600],
                      foregroundColor: Colors.white,
                      elevation: 0,
                      padding: const EdgeInsets.symmetric(vertical: 4),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(3),
                      ),
                    ),
                    child: const Text(
                      'Review',
                      style: TextStyle(
                        fontSize: 8,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 3),
                Expanded(
                  child: ElevatedButton(
                    onPressed: () {},
                    style: ElevatedButton.styleFrom(
                      backgroundColor: ArmyTheme.armyGreen,
                      foregroundColor: Colors.white,
                      elevation: 0,
                      padding: const EdgeInsets.symmetric(vertical: 4),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(3),
                      ),
                    ),
                    child: const Text(
                      'Approve',
                      style: TextStyle(
                        fontSize: 8,
                        fontWeight: FontWeight.w500,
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

  Color _getStatusColor(String status) {
    switch (status) {
      case 'Active':
        return ArmyTheme.armyGreen;
      case 'Inactive':
        return Colors.grey[600]!;
      case 'Pending':
        return ArmyTheme.armyGold;
      default:
        return Colors.grey[600]!;
    }
  }
}
