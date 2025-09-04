import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import '../widgets/sidebar.dart';
import '../widgets/header.dart';
import '../theme/app_theme.dart';
import 'dashboard_screen.dart';
import 'courses_screen.dart';
import 'course_upload_screen.dart';
import 'lesson_modules_screen.dart';
import 'quiz_builder_screen.dart';
import 'students_screen.dart';
import 'certificates_screen.dart';
import 'profile_screen.dart';
import 'announcements_screen.dart';
import 'login_screen.dart';

class MainLayout extends StatefulWidget {
  const MainLayout({super.key});

  @override
  State<MainLayout> createState() => _MainLayoutState();
}

class _MainLayoutState extends State<MainLayout> with TickerProviderStateMixin {
  int _selectedIndex = 0;
  late AnimationController _transitionController;
  late Animation<double> _fadeAnimation;

  final List<Widget> _screens = [
    const DashboardScreen(),
    const CoursesScreen(),
    const CourseUploadScreen(),
    const LessonModulesScreen(),
    const QuizBuilderScreen(),
    const StudentsScreen(),
    const CertificatesScreen(),
    const ProfileScreen(),
    const AnnouncementsScreen(),
  ];

  @override
  void initState() {
    super.initState();
    _transitionController = AnimationController(
      duration: const Duration(milliseconds: 300),
      vsync: this,
    );
    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _transitionController, curve: Curves.easeInOut),
    );
    _transitionController.forward();
  }

  @override
  void dispose() {
    _transitionController.dispose();
    super.dispose();
  }

  void _onItemSelected(int index) {
    if (index == 9) {
      // Handle logout - just navigate back to login for UI demo
      Navigator.of(context).pushReplacement(
        MaterialPageRoute(builder: (context) => const LoginScreen()),
      );
      return;
    }

    if (index != _selectedIndex) {
      _transitionController.reverse().then((_) {
        setState(() {
          _selectedIndex = index;
        });
        _transitionController.forward();
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final isMobile = constraints.maxWidth < 768;

        if (isMobile) {
          return Scaffold(
            body: Column(
              children: [
                // Header
                Header(
                  onCreateCourse: () {
                    setState(() {
                      _selectedIndex = 2; // Course Upload
                    });
                  },
                  onNewAnnouncement: () {
                    // Handle assign to class
                  },
                ),

                // Content
                Expanded(
                  child: FadeTransition(
                    opacity: _fadeAnimation,
                    child: IndexedStack(
                      index: _selectedIndex,
                      children: _screens,
                    ),
                  ),
                ),

                // Bottom Navigation
                Container(
                  decoration: const BoxDecoration(
                    color: ArmyTheme.armyWhite,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black12,
                        blurRadius: 4,
                        offset: Offset(0, -2),
                      ),
                    ],
                  ),
                  child: SafeArea(
                    child: Container(
                      height: 60,
                      padding: const EdgeInsets.symmetric(horizontal: 8),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: [
                          _buildMobileNavItem(
                            0,
                            FontAwesomeIcons.house,
                            'Dashboard',
                          ),
                          _buildMobileNavItem(
                            1,
                            FontAwesomeIcons.book,
                            'Courses',
                          ),
                          _buildMobileNavItem(
                            2,
                            FontAwesomeIcons.upload,
                            'Upload',
                          ),
                          _buildMobileNavItem(
                            3,
                            FontAwesomeIcons.folderOpen,
                            'Modules',
                          ),
                          _buildMobileNavItem(
                            4,
                            FontAwesomeIcons.questionCircle,
                            'Quiz',
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          );
        }

        return Scaffold(
          body: Row(
            children: [
              // Sidebar
              Sidebar(
                selectedIndex: _selectedIndex,
                onItemSelected: _onItemSelected,
              ),

              // Main Content Area
              Expanded(
                child: Column(
                  children: [
                    // Header
                    Header(
                      onCreateCourse: () {
                        setState(() {
                          _selectedIndex = 2; // Course Upload
                        });
                      },
                      onNewAnnouncement: () {
                        // Handle assign to class
                      },
                    ),

                    // Content
                    Expanded(
                      child: FadeTransition(
                        opacity: _fadeAnimation,
                        child: IndexedStack(
                          index: _selectedIndex,
                          children: _screens,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildMobileNavItem(int index, IconData icon, String label) {
    final isSelected = _selectedIndex == index;

    return GestureDetector(
      onTap: () => _onItemSelected(index),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
        decoration: BoxDecoration(
          color: isSelected
              ? ArmyTheme.armyGreen.withOpacity(0.1)
              : Colors.transparent,
          borderRadius: BorderRadius.circular(8),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              icon,
              color: isSelected ? ArmyTheme.armyGreen : Colors.grey[600],
              size: 20,
            ),
            const SizedBox(height: 2),
            Text(
              label,
              style: TextStyle(
                color: isSelected ? ArmyTheme.armyGreen : Colors.grey[600],
                fontSize: 10,
                fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
