import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import '../providers/course_provider.dart';
import '../providers/student_provider.dart';
import '../providers/quiz_provider.dart';
import '../providers/activity_provider.dart';
import '../models/course.dart';
import '../theme/app_theme.dart';
import '../widgets/activity_list.dart';
import '../widgets/progress_chart.dart';
import '../animations/micro_interactions.dart';
import 'course_upload_screen.dart';
import 'students_screen.dart';
import 'quiz_builder_screen.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen>
    with TickerProviderStateMixin {
  late AnimationController _fadeController;
  late AnimationController _slideController;
  late Animation<double> _fadeAnimation;
  late Animation<Offset> _slideAnimation;

  @override
  void initState() {
    super.initState();
    _fadeController = AnimationController(
      duration: const Duration(milliseconds: 1000),
      vsync: this,
    );
    _slideController = AnimationController(
      duration: const Duration(milliseconds: 800),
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
          child: SingleChildScrollView(
            padding: EdgeInsets.all(isMobile ? 16 : 24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Welcome Header
                _buildWelcomeHeader(isMobile),

                const SizedBox(height: 32),

                // Summary Cards
                _buildSummaryCards(context, isMobile, isTablet),

                const SizedBox(height: 32),

                // Main Content
                isMobile
                    ? _buildMobileLayout(context)
                    : _buildDesktopLayout(context, isTablet),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildWelcomeHeader(bool isMobile) {
    return Container(
      padding: EdgeInsets.all(isMobile ? 20 : 32),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [ArmyTheme.armyGreen, ArmyTheme.armyGreen.withOpacity(0.8)],
        ),
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: ArmyTheme.armyGreen.withOpacity(0.3),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Welcome back,',
                  style: TextStyle(
                    fontSize: isMobile ? 16 : 20,
                    color: Colors.white.withOpacity(0.9),
                    fontWeight: FontWeight.w400,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'Instructor',
                  style: TextStyle(
                    fontSize: isMobile ? 24 : 32,
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  'Here\'s what\'s happening with your courses today',
                  style: TextStyle(
                    fontSize: isMobile ? 14 : 16,
                    color: Colors.white.withOpacity(0.8),
                  ),
                ),
              ],
            ),
          ),
          if (!isMobile)
            Container(
              width: 80,
              height: 80,
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.2),
                borderRadius: BorderRadius.circular(40),
                border: Border.all(
                  color: Colors.white.withOpacity(0.3),
                  width: 2,
                ),
              ),
              child: const Icon(
                FontAwesomeIcons.chalkboardUser,
                color: Colors.white,
                size: 40,
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildSummaryCards(
    BuildContext context,
    bool isMobile,
    bool isTablet,
  ) {
    return Consumer4<
      CourseProvider,
      StudentProvider,
      QuizProvider,
      ActivityProvider
    >(
      builder:
          (
            context,
            courseProvider,
            studentProvider,
            quizProvider,
            activityProvider,
            child,
          ) {
            final assignedCourses = courseProvider.courses
                .where((c) => c.status == CourseStatus.active)
                .length;
            final newCoursesThisWeek = courseProvider.courses
                .where(
                  (c) => c.createdAt.isAfter(
                    DateTime.now().subtract(const Duration(days: 7)),
                  ),
                )
                .length;

            final activeStudents = studentProvider.students.length;
            final studentsGrowth = 12; // Mock data

            final pendingQuizzes = quizProvider.getPendingSubmissions().length;

            final notifications = activityProvider.getUnreadCount();
            final urgentNotifications = activityProvider
                .getUrgentActivities()
                .length;

            final cards = [
              {
                'title': 'Assigned Courses',
                'value': assignedCourses.toString(),
                'subtitle': '$newCoursesThisWeek new this week',
                'icon': FontAwesomeIcons.book,
                'color': ArmyTheme.armyGreen,
                'gradient': [ArmyTheme.armyGreen, ArmyTheme.armyLightGreen],
              },
              {
                'title': 'Active Students',
                'value': activeStudents.toString(),
                'subtitle': '+$studentsGrowth% vs last month',
                'icon': FontAwesomeIcons.users,
                'color': ArmyTheme.armyGreen,
                'gradient': [ArmyTheme.armyGreen, ArmyTheme.armyLightGreen],
                'showProgress': true,
                'progress': 0.75,
              },
              {
                'title': 'Quiz Results Pending',
                'value': pendingQuizzes.toString(),
                'subtitle': 'Awaiting review',
                'icon': FontAwesomeIcons.questionCircle,
                'color': ArmyTheme.armyGold,
                'gradient': [
                  ArmyTheme.armyGold,
                  ArmyTheme.armyGold.withOpacity(0.7),
                ],
              },
              {
                'title': 'Notifications',
                'value': notifications.toString(),
                'subtitle': '$urgentNotifications urgent',
                'icon': FontAwesomeIcons.bell,
                'color': urgentNotifications > 0
                    ? ArmyTheme.armyRed
                    : ArmyTheme.armyGrey,
                'gradient': urgentNotifications > 0
                    ? [ArmyTheme.armyRed, ArmyTheme.armyRed.withOpacity(0.7)]
                    : [ArmyTheme.armyGrey, ArmyTheme.armyGrey.withOpacity(0.7)],
              },
            ];

            if (isMobile) {
              return Column(
                children: cards
                    .map((card) => _buildModernSummaryCard(card, isMobile))
                    .toList(),
              );
            } else if (isTablet) {
              return Column(
                children: [
                  Row(
                    children: cards
                        .take(2)
                        .map(
                          (card) => Expanded(
                            child: _buildModernSummaryCard(card, isMobile),
                          ),
                        )
                        .toList(),
                  ),
                  const SizedBox(height: 16),
                  Row(
                    children: cards
                        .skip(2)
                        .map(
                          (card) => Expanded(
                            child: _buildModernSummaryCard(card, isMobile),
                          ),
                        )
                        .toList(),
                  ),
                ],
              );
            } else {
              return Row(
                children: cards
                    .map(
                      (card) => Expanded(
                        child: _buildModernSummaryCard(card, isMobile),
                      ),
                    )
                    .toList(),
              );
            }
          },
    );
  }

  Widget _buildModernSummaryCard(Map<String, dynamic> cardData, bool isMobile) {
    return Container(
      margin: EdgeInsets.only(
        bottom: isMobile ? 16 : 0,
        right: isMobile ? 0 : 16,
      ),
      child: AnimatedCard(
        hoverScale: 1.02,
        pressScale: 0.98,
        duration: const Duration(milliseconds: 200),
        child: Container(
          padding: EdgeInsets.all(isMobile ? 20 : 24),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: cardData['gradient'] as List<Color>,
            ),
            borderRadius: BorderRadius.circular(16),
            boxShadow: [
              BoxShadow(
                color: (cardData['color'] as Color).withOpacity(0.2),
                blurRadius: 15,
                offset: const Offset(0, 8),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.2),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: FaIcon(
                      cardData['icon'] as IconData,
                      color: Colors.white,
                      size: isMobile ? 20 : 24,
                    ),
                  ),
                  if (cardData['showProgress'] == true)
                    Container(
                      width: 50,
                      height: 50,
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.2),
                        borderRadius: BorderRadius.circular(25),
                      ),
                      child: Center(
                        child: Text(
                          '${((cardData['progress'] as double) * 100).toInt()}%',
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                ],
              ),
              const SizedBox(height: 20),
              Text(
                cardData['value'] as String,
                style: TextStyle(
                  fontSize: isMobile ? 28 : 36,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                cardData['title'] as String,
                style: TextStyle(
                  fontSize: isMobile ? 14 : 16,
                  fontWeight: FontWeight.w600,
                  color: Colors.white.withOpacity(0.9),
                ),
              ),
              const SizedBox(height: 4),
              Text(
                cardData['subtitle'] as String,
                style: TextStyle(
                  fontSize: isMobile ? 12 : 14,
                  color: Colors.white.withOpacity(0.8),
                ),
              ),
              if (cardData['showProgress'] == true) ...[
                const SizedBox(height: 16),
                Container(
                  height: 6,
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.3),
                    borderRadius: BorderRadius.circular(3),
                  ),
                  child: FractionallySizedBox(
                    alignment: Alignment.centerLeft,
                    widthFactor: cardData['progress'] as double,
                    child: Container(
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(3),
                      ),
                    ),
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildMobileLayout(BuildContext context) {
    return Column(
      children: [
        _buildRecentActivity(context, true),
        const SizedBox(height: 24),
        _buildProgressOverview(context, true),
        const SizedBox(height: 24),
        _buildQuickActions(context, true),
      ],
    );
  }

  Widget _buildDesktopLayout(BuildContext context, bool isTablet) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Recent Activity
        Expanded(
          flex: isTablet ? 3 : 2,
          child: _buildRecentActivity(context, false),
        ),
        const SizedBox(width: 24),
        // Right Column
        Expanded(
          flex: isTablet ? 2 : 1,
          child: Column(
            children: [
              _buildProgressOverview(context, false),
              const SizedBox(height: 24),
              _buildQuickActions(context, false),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildRecentActivity(BuildContext context, bool isMobile) {
    return Container(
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
      child: Padding(
        padding: EdgeInsets.all(isMobile ? 20 : 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Recent Activity',
                  style: TextStyle(
                    fontSize: isMobile ? 18 : 20,
                    fontWeight: FontWeight.bold,
                    color: ArmyTheme.armyBlack,
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: ArmyTheme.armyGreen.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    'Live',
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      color: ArmyTheme.armyGreen,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),
            const ActivityList(),
          ],
        ),
      ),
    );
  }

  Widget _buildProgressOverview(BuildContext context, bool isMobile) {
    return Container(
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
      child: Padding(
        padding: EdgeInsets.all(isMobile ? 20 : 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Progress Overview',
                  style: TextStyle(
                    fontSize: isMobile ? 18 : 20,
                    fontWeight: FontWeight.bold,
                    color: ArmyTheme.armyBlack,
                  ),
                ),
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: ArmyTheme.armyGreen.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: FaIcon(
                    FontAwesomeIcons.chartLine,
                    color: ArmyTheme.armyGreen,
                    size: 16,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Text(
              'Weekly completion by course',
              style: TextStyle(
                fontSize: isMobile ? 12 : 14,
                color: ArmyTheme.armyGrey,
              ),
            ),
            const SizedBox(height: 20),
            const ProgressChart(),
          ],
        ),
      ),
    );
  }

  Widget _buildQuickActions(BuildContext context, bool isMobile) {
    return Container(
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
      child: Padding(
        padding: EdgeInsets.all(isMobile ? 20 : 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Quick Actions',
              style: TextStyle(
                fontSize: isMobile ? 18 : 20,
                fontWeight: FontWeight.bold,
                color: ArmyTheme.armyBlack,
              ),
            ),
            const SizedBox(height: 20),
            if (isMobile)
              Column(children: _buildQuickActionButtons(isMobile))
            else
              Column(children: _buildQuickActionButtons(isMobile)),
          ],
        ),
      ),
    );
  }

  List<Widget> _buildQuickActionButtons(bool isMobile) {
    final actions = [
      {
        'title': 'Create Course',
        'subtitle': 'Start building a new course',
        'icon': FontAwesomeIcons.plus,
        'color': ArmyTheme.armyGreen,
        'onTap': () {
          Navigator.of(context).push(
            MaterialPageRoute(builder: (context) => const CourseUploadScreen()),
          );
        },
      },
      {
        'title': 'Assign Course',
        'subtitle': 'Assign courses to students',
        'icon': FontAwesomeIcons.userPlus,
        'color': ArmyTheme.armyGold,
        'onTap': () {
          Navigator.of(context).push(
            MaterialPageRoute(builder: (context) => const StudentsScreen()),
          );
        },
      },
      {
        'title': 'Create Quiz',
        'subtitle': 'Build assessment questions',
        'icon': FontAwesomeIcons.questionCircle,
        'color': ArmyTheme.armyRed,
        'onTap': () {
          Navigator.of(context).push(
            MaterialPageRoute(builder: (context) => const QuizBuilderScreen()),
          );
        },
      },
    ];

    return actions.map((action) {
      return Container(
        margin: const EdgeInsets.only(bottom: 12),
        child: MouseRegion(
          cursor: MaterialStateMouseCursor.clickable,
          child: Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.grey[50],
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: Colors.grey[200]!),
            ),
            child: InkWell(
              onTap: action['onTap'] as VoidCallback,
              borderRadius: BorderRadius.circular(12),
              child: Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: (action['color'] as Color).withOpacity(0.1),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: FaIcon(
                      action['icon'] as IconData,
                      color: action['color'] as Color,
                      size: 20,
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          action['title'] as String,
                          style: const TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                            color: ArmyTheme.armyBlack,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          action['subtitle'] as String,
                          style: TextStyle(
                            fontSize: 12,
                            color: Colors.grey[600],
                          ),
                        ),
                      ],
                    ),
                  ),
                  FaIcon(
                    FontAwesomeIcons.chevronRight,
                    color: Colors.grey[400],
                    size: 14,
                  ),
                ],
              ),
            ),
          ),
        ),
      );
    }).toList();
  }
}
