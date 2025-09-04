import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import '../theme/app_theme.dart';

class Sidebar extends StatefulWidget {
  final int selectedIndex;
  final Function(int) onItemSelected;

  const Sidebar({
    super.key,
    required this.selectedIndex,
    required this.onItemSelected,
  });

  @override
  State<Sidebar> createState() => _SidebarState();
}

class _SidebarState extends State<Sidebar> {
  int _hoveredIndex = -1;

  @override
  Widget build(BuildContext context) {
    final isMobile = MediaQuery.of(context).size.width < 768;

    return LayoutBuilder(
      builder: (context, constraints) {
        final isCollapsed = constraints.maxWidth < 200 || isMobile;
        final sidebarWidth = isCollapsed ? (isMobile ? 0.0 : 80.0) : 280.0;

        if (isMobile) {
          return const SizedBox.shrink();
        }

        return AnimatedContainer(
          duration: const Duration(milliseconds: 300),
          width: sidebarWidth,
          decoration: BoxDecoration(
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.15),
                blurRadius: 8,
                offset: const Offset(2, 0),
              ),
            ],
          ),
          child: Stack(
            children: [
              // Background Image
              Positioned.fill(
                child: ClipRRect(
                  borderRadius: const BorderRadius.only(
                    topRight: Radius.circular(12),
                    bottomRight: Radius.circular(12),
                  ),
                  child: Image.network(
                    'https://i0.wp.com/www.kaiptc.org/wp-content/uploads/2022/11/WhatsApp-Image-2022-11-09-at-08.40.25.jpeg?resize=1024%2C766&ssl=1',
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) {
                      return Container(
                        decoration: const BoxDecoration(
                          color: ArmyTheme.armyGreen,
                        ),
                      );
                    },
                    loadingBuilder: (context, child, loadingProgress) {
                      if (loadingProgress == null) return child;
                      return Container(
                        decoration: const BoxDecoration(
                          color: ArmyTheme.armyGreen,
                        ),
                        child: const Center(
                          child: CircularProgressIndicator(
                            valueColor: AlwaysStoppedAnimation<Color>(
                              Colors.white,
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ),
              // Dark Overlay for better text readability
              Positioned.fill(
                child: Container(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [
                        ArmyTheme.armyGreen.withOpacity(0.85),
                        ArmyTheme.armyDarkGreen.withOpacity(0.90),
                        ArmyTheme.armyGreen.withOpacity(0.80),
                      ],
                      stops: const [0.0, 0.5, 1.0],
                    ),
                    borderRadius: const BorderRadius.only(
                      topRight: Radius.circular(12),
                      bottomRight: Radius.circular(12),
                    ),
                  ),
                ),
              ),
              // Content
              Positioned.fill(
                child: Column(
                  children: [
                    // Header
                    Container(
                      padding: EdgeInsets.all(isCollapsed ? 16 : 24),
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors: [
                            Colors.black.withOpacity(0.1),
                            Colors.transparent,
                          ],
                        ),
                      ),
                      child: isCollapsed
                          ? Container(
                              width: 40,
                              height: 40,
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(8),
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.black.withOpacity(0.2),
                                    blurRadius: 4,
                                    offset: const Offset(0, 2),
                                  ),
                                ],
                              ),
                              child: ClipRRect(
                                borderRadius: BorderRadius.circular(8),
                                child: Image.network(
                                  'https://tse4.mm.bing.net/th/id/OIP.mEePE7iiQXkGgvwPHdPgKQHaHa?rs=1&pid=ImgDetMain&o=7&rm=3',
                                  width: 40,
                                  height: 40,
                                  fit: BoxFit.cover,
                                  errorBuilder: (context, error, stackTrace) {
                                    return const Center(
                                      child: Text(
                                        'GAF',
                                        style: TextStyle(
                                          color: ArmyTheme.armyGreen,
                                          fontSize: 12,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                    );
                                  },
                                ),
                              ),
                            )
                          : Row(
                              children: [
                                Container(
                                  width: 40,
                                  height: 40,
                                  decoration: BoxDecoration(
                                    color: Colors.white,
                                    borderRadius: BorderRadius.circular(8),
                                    boxShadow: [
                                      BoxShadow(
                                        color: Colors.black.withOpacity(0.2),
                                        blurRadius: 4,
                                        offset: const Offset(0, 2),
                                      ),
                                    ],
                                  ),
                                  child: ClipRRect(
                                    borderRadius: BorderRadius.circular(8),
                                    child: Image.network(
                                      'https://tse4.mm.bing.net/th/id/OIP.mEePE7iiQXkGgvwPHdPgKQHaHa?rs=1&pid=ImgDetMain&o=7&rm=3',
                                      width: 40,
                                      height: 40,
                                      fit: BoxFit.cover,
                                      errorBuilder:
                                          (context, error, stackTrace) {
                                            return const Center(
                                              child: Text(
                                                'GAF',
                                                style: TextStyle(
                                                  color: ArmyTheme.armyGreen,
                                                  fontSize: 14,
                                                  fontWeight: FontWeight.bold,
                                                ),
                                              ),
                                            );
                                          },
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: Container(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 8,
                                      vertical: 4,
                                    ),
                                    decoration: BoxDecoration(
                                      color: Colors.black.withOpacity(0.2),
                                      borderRadius: BorderRadius.circular(6),
                                    ),
                                    child: const Text(
                                      'GAF LMS\nLecturer',
                                      style: TextStyle(
                                        color: Colors.white,
                                        fontSize: 16,
                                        fontWeight: FontWeight.bold,
                                        height: 1.2,
                                        shadows: [
                                          Shadow(
                                            color: Colors.black54,
                                            offset: Offset(1, 1),
                                            blurRadius: 2,
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                    ),

                    // Navigation Items
                    Expanded(
                      child: ListView(
                        padding: const EdgeInsets.symmetric(vertical: 8),
                        children: [
                          _buildNavItem(
                            icon: FontAwesomeIcons.house,
                            title: 'Dashboard',
                            index: 0,
                            isCollapsed: isCollapsed,
                          ),
                          _buildNavItem(
                            icon: FontAwesomeIcons.book,
                            title: 'Courses',
                            index: 1,
                            isCollapsed: isCollapsed,
                          ),
                          _buildNavItem(
                            icon: FontAwesomeIcons.upload,
                            title: 'Course Upload',
                            index: 2,
                            isCollapsed: isCollapsed,
                          ),
                          _buildNavItem(
                            icon: FontAwesomeIcons.folderOpen,
                            title: 'Lesson Modules',
                            index: 3,
                            isCollapsed: isCollapsed,
                          ),
                          _buildNavItem(
                            icon: FontAwesomeIcons.questionCircle,
                            title: 'Quiz Builder',
                            index: 4,
                            isCollapsed: isCollapsed,
                          ),
                          _buildNavItem(
                            icon: FontAwesomeIcons.users,
                            title: 'Students',
                            index: 5,
                            isCollapsed: isCollapsed,
                          ),
                          _buildNavItem(
                            icon: FontAwesomeIcons.certificate,
                            title: 'Certificates',
                            index: 6,
                            isCollapsed: isCollapsed,
                          ),
                          _buildNavItem(
                            icon: FontAwesomeIcons.user,
                            title: 'Profile',
                            index: 7,
                            isCollapsed: isCollapsed,
                          ),
                        ],
                      ),
                    ),

                    // Account Section
                    Container(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        children: [
                          const Divider(color: Colors.white30),
                          _buildNavItem(
                            icon: FontAwesomeIcons.bell,
                            title: 'Announcements',
                            index: 8,
                            isCollapsed: isCollapsed,
                          ),
                          _buildNavItem(
                            icon: FontAwesomeIcons.rightFromBracket,
                            title: 'Logout',
                            index: 9,
                            isCollapsed: isCollapsed,
                          ),
                        ],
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

  Widget _buildNavItem({
    required IconData icon,
    required String title,
    required int index,
    required bool isCollapsed,
  }) {
    final isSelected = widget.selectedIndex == index;
    final isHovered = _hoveredIndex == index;

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 2),
      child: MouseRegion(
        onEnter: (_) => setState(() => _hoveredIndex = index),
        onExit: (_) => setState(() => _hoveredIndex = -1),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          curve: Curves.easeInOut,
          padding: EdgeInsets.symmetric(
            horizontal: isCollapsed ? 8 : 16,
            vertical: 12,
          ),
          decoration: BoxDecoration(
            color: isSelected
                ? Colors.white.withOpacity(0.25)
                : isHovered
                ? Colors.white.withOpacity(0.15)
                : Colors.transparent,
            borderRadius: BorderRadius.circular(8),
            border: isHovered && !isSelected
                ? Border.all(color: Colors.white.withOpacity(0.4), width: 1)
                : isSelected
                ? Border.all(color: Colors.white.withOpacity(0.3), width: 1)
                : null,
            boxShadow: isSelected
                ? [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.1),
                      blurRadius: 4,
                      offset: const Offset(0, 2),
                    ),
                  ]
                : null,
          ),
          child: Material(
            color: Colors.transparent,
            child: InkWell(
              onTap: () => widget.onItemSelected(index),
              borderRadius: BorderRadius.circular(8),
              splashColor: Colors.white.withOpacity(0.1),
              highlightColor: Colors.white.withOpacity(0.05),
              child: Row(
                children: [
                  AnimatedContainer(
                    duration: const Duration(milliseconds: 200),
                    child: Icon(icon, color: Colors.white, size: 18),
                  ),
                  if (!isCollapsed) ...[
                    const SizedBox(width: 12),
                    Expanded(
                      child: AnimatedOpacity(
                        duration: const Duration(milliseconds: 200),
                        opacity: isCollapsed ? 0.0 : 1.0,
                        child: Text(
                          title,
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 14,
                            fontWeight: isSelected
                                ? FontWeight.w600
                                : FontWeight.w400,
                            shadows: [
                              Shadow(
                                color: Colors.black.withOpacity(0.5),
                                offset: const Offset(1, 1),
                                blurRadius: 2,
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
