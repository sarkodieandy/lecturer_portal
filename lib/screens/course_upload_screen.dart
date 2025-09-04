import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import '../theme/app_theme.dart';

class CourseUploadScreen extends StatefulWidget {
  const CourseUploadScreen({super.key});

  @override
  State<CourseUploadScreen> createState() => _CourseUploadScreenState();
}

class _CourseUploadScreenState extends State<CourseUploadScreen> {
  final _titleController = TextEditingController();
  final _descriptionController = TextEditingController();
  final _courseCodeController = TextEditingController();
  String? _coverImage;
  String _selectedCategory = 'Peacekeeping';
  String _selectedLevel = 'Intermediate';
  String _selectedLanguage = 'English';

  @override
  void initState() {
    super.initState();
    _titleController.text = 'Peacekeeping Operations';
    _descriptionController.text =
        'Advanced course on peacekeeping and conflict resolution';
    _courseCodeController.text = 'PKO-204';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ArmyTheme.armyWhite,
      body: LayoutBuilder(
        builder: (context, constraints) {
          final isMobile = constraints.maxWidth < 768;
          final isTablet = constraints.maxWidth < 1024;

          return SingleChildScrollView(
            padding: EdgeInsets.all(isMobile ? 16 : 24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Header with steps
                _buildHeader(isMobile),
                const SizedBox(height: 24),

                // Main content
                isMobile ? _buildMobileLayout() : _buildDesktopLayout(isTablet),

                const SizedBox(height: 24),

                // Bottom action buttons
                _buildBottomActions(isMobile),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildMobileLayout() {
    return Column(
      children: [
        _buildLeftColumn(),
        const SizedBox(height: 24),
        _buildRightColumn(),
      ],
    );
  }

  Widget _buildDesktopLayout(bool isTablet) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Left Column - Form Fields
        Expanded(flex: isTablet ? 3 : 2, child: _buildLeftColumn()),
        const SizedBox(width: 24),
        // Right Column - Metadata & Settings
        Expanded(flex: isTablet ? 2 : 1, child: _buildRightColumn()),
      ],
    );
  }

  Widget _buildHeader(bool isMobile) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Course Upload',
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: ArmyTheme.armyBlack,
          ),
        ),
        const SizedBox(height: 16),
        isMobile ? _buildMobileSteps() : _buildDesktopSteps(),
      ],
    );
  }

  Widget _buildMobileSteps() {
    return Column(
      children: [
        Row(
          children: [
            Expanded(child: _buildStepIndicator('1. Details', 0, true)),
            const SizedBox(width: 8),
            Expanded(child: _buildStepIndicator('2. Content', 1, false)),
          ],
        ),
        const SizedBox(height: 8),
        Row(
          children: [
            Expanded(child: _buildStepIndicator('3. Settings', 2, false)),
            const SizedBox(width: 8),
            Expanded(child: _buildStepIndicator('4. Review', 3, false)),
          ],
        ),
      ],
    );
  }

  Widget _buildDesktopSteps() {
    return Row(
      children: [
        _buildStepIndicator('1. Details', 0, true),
        const SizedBox(width: 24),
        _buildStepIndicator('2. Content', 1, false),
        const SizedBox(width: 24),
        _buildStepIndicator('3. Settings', 2, false),
        const SizedBox(width: 24),
        _buildStepIndicator('4. Review', 3, false),
      ],
    );
  }

  Widget _buildStepIndicator(String title, int step, bool isActive) {
    return GestureDetector(
      onTap: () {
        // Handle step navigation
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        decoration: BoxDecoration(
          color: isActive ? ArmyTheme.armyGreen : Colors.grey[200],
          borderRadius: BorderRadius.circular(20),
        ),
        child: Text(
          title,
          style: TextStyle(
            color: isActive ? Colors.white : ArmyTheme.armyGrey,
            fontSize: 12,
            fontWeight: FontWeight.w500,
          ),
          textAlign: TextAlign.center,
          overflow: TextOverflow.ellipsis,
        ),
      ),
    );
  }

  Widget _buildLeftColumn() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Course Title
        TextField(
          controller: _titleController,
          decoration: const InputDecoration(
            labelText: 'Course Title',
            hintText: 'e.g., Peacekeeping Operations',
          ),
        ),

        const SizedBox(height: 16),

        // Course Description
        TextField(
          controller: _descriptionController,
          maxLines: 4,
          decoration: const InputDecoration(
            labelText: 'Course Description',
            hintText: 'Outline objectives, prerequisites, outcomes...',
            helperText: 'Keep it concise and mission-focused.',
          ),
        ),

        const SizedBox(height: 24),

        // Cover Image Upload
        _buildCoverImageUpload(),

        const SizedBox(height: 24),

        // Modules Section
        _buildModulesSection(),
      ],
    );
  }

  Widget _buildCoverImageUpload() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Cover Image',
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
            color: ArmyTheme.armyBlack,
          ),
        ),
        const SizedBox(height: 8),
        Container(
          width: double.infinity,
          height: 200,
          decoration: BoxDecoration(
            color: Colors.grey[100],
            borderRadius: BorderRadius.circular(8),
            border: Border.all(
              color: Colors.grey[300]!,
              style: BorderStyle.solid,
            ),
          ),
          child: _coverImage != null
              ? ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: Image.network(_coverImage!, fit: BoxFit.cover),
                )
              : Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const FaIcon(
                      FontAwesomeIcons.image,
                      size: 48,
                      color: ArmyTheme.armyGrey,
                    ),
                    const SizedBox(height: 16),
                    const Text(
                      'Drag & drop image here or choose file',
                      style: TextStyle(color: ArmyTheme.armyGrey, fontSize: 16),
                    ),
                  ],
                ),
        ),
        const SizedBox(height: 12),
        LayoutBuilder(
          builder: (context, constraints) {
            final isSmallScreen = constraints.maxWidth < 600;

            if (isSmallScreen) {
              return Column(
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: ElevatedButton.icon(
                          onPressed: _pickCoverImage,
                          icon: const FaIcon(FontAwesomeIcons.image, size: 14),
                          label: const Text('Choose'),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: ElevatedButton.icon(
                          onPressed: () {
                            // Auto-generate
                          },
                          icon: const FaIcon(
                            FontAwesomeIcons.wandMagicSparkles,
                            size: 14,
                          ),
                          label: const Text('Auto-generate'),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  SizedBox(
                    width: double.infinity,
                    child: OutlinedButton.icon(
                      onPressed: () {
                        setState(() {
                          _coverImage = null;
                        });
                      },
                      icon: const FaIcon(FontAwesomeIcons.trash, size: 14),
                      label: const Text('Remove'),
                    ),
                  ),
                ],
              );
            }

            return Row(
              children: [
                ElevatedButton.icon(
                  onPressed: _pickCoverImage,
                  icon: const FaIcon(FontAwesomeIcons.image, size: 14),
                  label: const Text('Choose'),
                ),
                const SizedBox(width: 12),
                ElevatedButton.icon(
                  onPressed: () {
                    // Auto-generate
                  },
                  icon: const FaIcon(
                    FontAwesomeIcons.wandMagicSparkles,
                    size: 14,
                  ),
                  label: const Text('Auto-generate'),
                ),
                const SizedBox(width: 12),
                OutlinedButton.icon(
                  onPressed: () {
                    setState(() {
                      _coverImage = null;
                    });
                  },
                  icon: const FaIcon(FontAwesomeIcons.trash, size: 14),
                  label: const Text('Remove'),
                ),
              ],
            );
          },
        ),
      ],
    );
  }

  Widget _buildModulesSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Modules',
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
            color: ArmyTheme.armyBlack,
          ),
        ),
        const SizedBox(height: 12),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                // Module table header
                Row(
                  children: const [
                    Expanded(
                      flex: 3,
                      child: Text(
                        'Module Title',
                        style: TextStyle(fontWeight: FontWeight.w600),
                      ),
                    ),
                    Expanded(
                      flex: 1,
                      child: Text(
                        'Type',
                        style: TextStyle(fontWeight: FontWeight.w600),
                      ),
                    ),
                    Expanded(
                      flex: 1,
                      child: Text(
                        'Duration',
                        style: TextStyle(fontWeight: FontWeight.w600),
                      ),
                    ),
                    Expanded(
                      flex: 1,
                      child: Text(
                        'Actions',
                        style: TextStyle(fontWeight: FontWeight.w600),
                      ),
                    ),
                  ],
                ),
                const Divider(),
                // Sample modules
                _buildModuleRow(
                  'Introduction to Mission Brief',
                  'Video',
                  '12m',
                ),
                _buildModuleRow('Field Tactics Basics Quiz', 'Quiz', '10 Qs'),
              ],
            ),
          ),
        ),
        const SizedBox(height: 16),
        LayoutBuilder(
          builder: (context, constraints) {
            final isSmallScreen = constraints.maxWidth < 600;

            if (isSmallScreen) {
              return Column(
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: ElevatedButton.icon(
                          onPressed: () {},
                          icon: const FaIcon(FontAwesomeIcons.video, size: 14),
                          label: const Text('Add Video'),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: ElevatedButton.icon(
                          onPressed: () {},
                          icon: const FaIcon(
                            FontAwesomeIcons.fileLines,
                            size: 14,
                          ),
                          label: const Text('Add Lesson'),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton.icon(
                      onPressed: () {},
                      icon: const FaIcon(FontAwesomeIcons.listCheck, size: 14),
                      label: const Text('Add Quiz'),
                    ),
                  ),
                ],
              );
            }

            return Row(
              children: [
                ElevatedButton.icon(
                  onPressed: () {},
                  icon: const FaIcon(FontAwesomeIcons.video, size: 14),
                  label: const Text('Add Video'),
                ),
                const SizedBox(width: 12),
                ElevatedButton.icon(
                  onPressed: () {},
                  icon: const FaIcon(FontAwesomeIcons.fileLines, size: 14),
                  label: const Text('Add Lesson'),
                ),
                const SizedBox(width: 12),
                ElevatedButton.icon(
                  onPressed: () {},
                  icon: const FaIcon(FontAwesomeIcons.listCheck, size: 14),
                  label: const Text('Add Quiz'),
                ),
              ],
            );
          },
        ),
        const SizedBox(height: 8),
        const Text(
          'Tip: You can upload content now and assign to units later from Course Management.',
          style: TextStyle(
            fontSize: 12,
            color: ArmyTheme.armyGrey,
            fontStyle: FontStyle.italic,
          ),
        ),
      ],
    );
  }

  Widget _buildModuleRow(String title, String type, String duration) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          Expanded(flex: 3, child: Text(title)),
          Expanded(flex: 1, child: Text(type)),
          Expanded(flex: 1, child: Text(duration)),
          Expanded(
            flex: 1,
            child: Row(
              children: [
                IconButton(
                  onPressed: () {},
                  icon: const FaIcon(FontAwesomeIcons.pen, size: 14),
                ),
                IconButton(
                  onPressed: () {},
                  icon: const FaIcon(FontAwesomeIcons.gripVertical, size: 14),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildRightColumn() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Metadata Section
        _buildMetadataSection(),
        const SizedBox(height: 24),

        // Enrollment Section
        _buildEnrollmentSection(),
        const SizedBox(height: 24),

        // Grading & Certificate Section
        _buildGradingSection(),
      ],
    );
  }

  Widget _buildMetadataSection() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Metadata',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: ArmyTheme.armyBlack,
              ),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _courseCodeController,
              decoration: const InputDecoration(
                labelText: 'Course Code',
                hintText: 'e.g., PKO-204',
              ),
            ),
            const SizedBox(height: 16),
            _buildTagField('Category', _selectedCategory, [
              'Peacekeeping',
              'Tactics',
              'Logistics',
            ]),
            const SizedBox(height: 12),
            _buildTagField('Level', _selectedLevel, [
              'Beginner',
              'Intermediate',
              'Advanced',
            ]),
            const SizedBox(height: 12),
            _buildTagField('Language', _selectedLanguage, [
              'English',
              'French',
              'Arabic',
            ]),
          ],
        ),
      ),
    );
  }

  Widget _buildTagField(String label, String value, List<String> options) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          '$label:',
          style: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w500,
            color: ArmyTheme.armyBlack,
          ),
        ),
        const SizedBox(height: 4),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          decoration: BoxDecoration(
            color: ArmyTheme.armyGreen.withOpacity(0.1),
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: ArmyTheme.armyGreen),
          ),
          child: Text(
            value,
            style: const TextStyle(
              color: ArmyTheme.armyGreen,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildEnrollmentSection() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Enrollment',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: ArmyTheme.armyBlack,
              ),
            ),
            const SizedBox(height: 16),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                _buildEnrollmentTag('GAF Academy', true),
                _buildEnrollmentTag('Infantry', false),
                _buildEnrollmentTag('Logistics', false),
              ],
            ),
            const SizedBox(height: 16),
            LayoutBuilder(
              builder: (context, constraints) {
                final isSmallScreen = constraints.maxWidth < 400;

                if (isSmallScreen) {
                  return Column(
                    children: [
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton.icon(
                          onPressed: () {},
                          icon: const FaIcon(FontAwesomeIcons.users, size: 14),
                          label: const Text('Assign Units'),
                        ),
                      ),
                      const SizedBox(height: 8),
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton.icon(
                          onPressed: () {},
                          icon: const FaIcon(
                            FontAwesomeIcons.calendar,
                            size: 14,
                          ),
                          label: const Text('Set Schedule'),
                        ),
                      ),
                    ],
                  );
                }

                return Row(
                  children: [
                    Expanded(
                      child: ElevatedButton.icon(
                        onPressed: () {},
                        icon: const FaIcon(FontAwesomeIcons.users, size: 14),
                        label: const Text('Assign Units'),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: ElevatedButton.icon(
                        onPressed: () {},
                        icon: const FaIcon(FontAwesomeIcons.calendar, size: 14),
                        label: const Text('Set Schedule'),
                      ),
                    ),
                  ],
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildEnrollmentTag(String label, bool isSelected) {
    return GestureDetector(
      onTap: () {
        // Handle enrollment selection
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        decoration: BoxDecoration(
          color: isSelected ? ArmyTheme.armyGreen : Colors.grey[200],
          borderRadius: BorderRadius.circular(16),
        ),
        child: Text(
          label,
          style: TextStyle(
            color: isSelected ? Colors.white : ArmyTheme.armyBlack,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
    );
  }

  Widget _buildGradingSection() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Grading & Certificate',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: ArmyTheme.armyBlack,
              ),
            ),
            const SizedBox(height: 16),
            _buildGradingItem('Passing Score', '70%'),
            _buildGradingItem('Certificate', 'Enabled'),
            _buildGradingItem('Review Required', 'Yes'),
            const SizedBox(height: 16),
            ElevatedButton.icon(
              onPressed: () {},
              icon: const FaIcon(FontAwesomeIcons.sliders, size: 14),
              label: const Text('Adjust Rules'),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildGradingItem(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: const TextStyle(fontSize: 14, color: ArmyTheme.armyBlack),
          ),
          Text(
            value,
            style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w500,
              color: ArmyTheme.armyBlack,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBottomActions(bool isMobile) {
    return Padding(
      padding: const EdgeInsets.only(top: 24),
      child: isMobile
          ? Column(
              children: [
                SizedBox(
                  width: double.infinity,
                  child: OutlinedButton.icon(
                    onPressed: () {},
                    icon: const FaIcon(FontAwesomeIcons.arrowLeft, size: 14),
                    label: const Text('Back to Courses'),
                  ),
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(
                      child: ElevatedButton.icon(
                        onPressed: () {},
                        icon: const FaIcon(
                          FontAwesomeIcons.floppyDisk,
                          size: 14,
                        ),
                        label: const Text('Save'),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: ElevatedButton.icon(
                        onPressed: () {},
                        icon: const FaIcon(FontAwesomeIcons.rocket, size: 14),
                        label: const Text('Publish'),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: ArmyTheme.armyGreen,
                          foregroundColor: Colors.white,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            )
          : Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                OutlinedButton.icon(
                  onPressed: () {},
                  icon: const FaIcon(FontAwesomeIcons.arrowLeft, size: 14),
                  label: const Text('Back to Courses'),
                ),
                const SizedBox(width: 12),
                ElevatedButton.icon(
                  onPressed: () {},
                  icon: const FaIcon(FontAwesomeIcons.floppyDisk, size: 14),
                  label: const Text('Save'),
                ),
                const SizedBox(width: 12),
                ElevatedButton.icon(
                  onPressed: () {},
                  icon: const FaIcon(FontAwesomeIcons.rocket, size: 14),
                  label: const Text('Publish'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: ArmyTheme.armyGreen,
                    foregroundColor: Colors.white,
                  ),
                ),
              ],
            ),
    );
  }

  void _pickCoverImage() {
    setState(() {
      _coverImage =
          'https://via.placeholder.com/400x200/3B82F6/FFFFFF?text=Course+Cover';
    });
  }
}
