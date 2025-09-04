import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import '../theme/app_theme.dart';

class Header extends StatelessWidget {
  final VoidCallback? onCreateCourse;
  final VoidCallback? onNewAnnouncement;

  const Header({super.key, this.onCreateCourse, this.onNewAnnouncement});

  @override
  Widget build(BuildContext context) {
    final isMobile = MediaQuery.of(context).size.width < 768;
    final isTablet = MediaQuery.of(context).size.width < 1024;
    
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: isMobile ? 16 : 24, 
        vertical: isMobile ? 12 : 16,
      ),
      decoration: const BoxDecoration(
        color: ArmyTheme.armyWhite,
        boxShadow: [
          BoxShadow(color: Colors.black12, blurRadius: 4, offset: Offset(0, 2)),
        ],
      ),
      child: Column(
        children: [
          // Top row with search and profile
          Row(
            children: [
              // Mobile Menu Button
              if (isMobile) ...[
                IconButton(
                  onPressed: () {
                    Scaffold.of(context).openDrawer();
                  },
                  icon: const Icon(
                    FontAwesomeIcons.bars,
                    color: ArmyTheme.armyBlack,
                    size: 20,
                  ),
                ),
                const SizedBox(width: 8),
              ],

              // Search Bar
              Expanded(
                child: Container(
                  height: isMobile ? 36 : 40,
                  decoration: BoxDecoration(
                    color: Colors.grey[100],
                    borderRadius: BorderRadius.circular(isMobile ? 18 : 20),
                  ),
                  child: TextField(
                    style: TextStyle(fontSize: isMobile ? 14 : 16),
                    decoration: InputDecoration(
                      hintText: isMobile ? 'Search...' : 'Search courses',
                      hintStyle: TextStyle(
                        color: Colors.grey[500],
                        fontSize: isMobile ? 14 : 16,
                      ),
                      prefixIcon: Icon(
                        FontAwesomeIcons.magnifyingGlass,
                        size: isMobile ? 14 : 16,
                        color: Colors.grey[500],
                      ),
                      border: InputBorder.none,
                      contentPadding: EdgeInsets.symmetric(
                        horizontal: isMobile ? 12 : 16,
                        vertical: isMobile ? 6 : 8,
                      ),
                    ),
                  ),
                ),
              ),

              SizedBox(width: isMobile ? 8 : 24),

              // User Profile
              _buildProfileSection(isMobile, isTablet),
            ],
          ),

          SizedBox(height: isMobile ? 8 : 12),

          // Action buttons row
          isMobile
              ? _buildMobileActionButtons()
              : _buildDesktopActionButtons(),
        ],
      ),
    );
  }

  Widget _buildProfileSection(bool isMobile, bool isTablet) {
    return Row(
      children: [
        if (!isMobile)
          Text(
            'Lecturer',
            style: TextStyle(
              fontSize: isTablet ? 12 : 14,
              fontWeight: FontWeight.w500,
              color: ArmyTheme.armyBlack,
            ),
          ),
        if (!isMobile) SizedBox(width: isTablet ? 6 : 8),
        Container(
          width: isMobile ? 32 : (isTablet ? 36 : 40),
          height: isMobile ? 32 : (isTablet ? 36 : 40),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(isMobile ? 16 : 20),
            border: Border.all(
              color: ArmyTheme.armyGreen,
              width: 2,
            ),
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(isMobile ? 14 : 18),
            child: Image.network(
              'https://th.bing.com/th/id/OIP.CYXulmBuanrrOL05TRjI4gHaEa?w=285&h=180&c=7&r=0&o=7&pid=1.7&rm=3',
              width: isMobile ? 28 : (isTablet ? 32 : 36),
              height: isMobile ? 28 : (isTablet ? 32 : 36),
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) {
                return Container(
                  width: isMobile ? 28 : (isTablet ? 32 : 36),
                  height: isMobile ? 28 : (isTablet ? 32 : 36),
                  decoration: BoxDecoration(
                    color: ArmyTheme.armyGreen,
                    borderRadius: BorderRadius.circular(isMobile ? 14 : 18),
                  ),
                  child: Icon(
                    FontAwesomeIcons.user,
                    color: Colors.white,
                    size: isMobile ? 14 : 18,
                  ),
                );
              },
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildMobileActionButtons() {
    return Column(
      children: [
        Row(
          children: [
            Expanded(
              child: ElevatedButton.icon(
                onPressed: () {
                  // Save draft
                },
                icon: const FaIcon(FontAwesomeIcons.floppyDisk, size: 14),
                label: const Text('Save Draft'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.grey[600],
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 8),
                ),
              ),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: ElevatedButton.icon(
                onPressed: () {
                  // Publish
                },
                icon: const FaIcon(FontAwesomeIcons.rocket, size: 14),
                label: const Text('Publish'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: ArmyTheme.armyGreen,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 8),
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        Row(
          children: [
            Expanded(
              child: ElevatedButton.icon(
                onPressed: () {
                  // Preview
                },
                icon: const FaIcon(FontAwesomeIcons.eye, size: 14),
                label: const Text('Preview'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.grey[400],
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 8),
                ),
              ),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: ElevatedButton.icon(
                onPressed: () {
                  // Discard
                },
                icon: const FaIcon(FontAwesomeIcons.trash, size: 14),
                label: const Text('Discard'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: ArmyTheme.armyRed,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 8),
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildDesktopActionButtons() {
    return Row(
      children: [
        _buildAnimatedButton(
          onPressed: onCreateCourse,
          icon: FontAwesomeIcons.plus,
          label: 'Create Course',
          isPrimary: true,
        ),
        const SizedBox(width: 12),
        _buildAnimatedButton(
          onPressed: onNewAnnouncement,
          icon: FontAwesomeIcons.users,
          label: 'Assign to Class',
          isPrimary: false,
        ),
      ],
    );
  }

  Widget _buildAnimatedButton({
    required VoidCallback? onPressed,
    required IconData icon,
    required String label,
    required bool isPrimary,
  }) {
    return MouseRegion(
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        child: ElevatedButton.icon(
          onPressed: onPressed,
          icon: FaIcon(icon, size: 14),
          label: Text(label),
          style: ElevatedButton.styleFrom(
            backgroundColor: isPrimary
                ? ArmyTheme.armyGreen
                : ArmyTheme.armyTan,
            foregroundColor: isPrimary ? Colors.white : ArmyTheme.armyGreen,
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            elevation: 0,
            shadowColor: Colors.transparent,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8),
            ),
          ),
        ),
      ),
    );
  }
}
