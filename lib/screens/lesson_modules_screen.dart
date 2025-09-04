import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import '../theme/app_theme.dart';

class LessonModulesScreen extends StatefulWidget {
  const LessonModulesScreen({super.key});

  @override
  State<LessonModulesScreen> createState() => _LessonModulesScreenState();
}

class _LessonModulesScreenState extends State<LessonModulesScreen> {
  int _selectedTab = 1; // Builder tab selected by default
  String _moduleTitle = '';
  String _selectedType = 'Video';
  String _selectedRelease = 'Immediate';
  String _selectedAccess = 'All Enrolled';

  final List<Map<String, dynamic>> _modules = [
    {
      'title': 'Introduction to Mission Brief',
      'type': 'Video',
      'duration': '12m',
      'status': 'Published',
      'icon': FontAwesomeIcons.play,
      'videoUrl':
          'https://sample-videos.com/zip/10/mp4/SampleVideo_1280x720_1mb.mp4',
      'thumbnail': 'https://picsum.photos/300/200?random=1',
    },
    {
      'title': 'Rules of Engagement',
      'type': 'Lesson',
      'duration': '8 min read',
      'status': 'Draft',
      'icon': FontAwesomeIcons.fileText,
    },
    {
      'title': 'Field Tactics Basics Quiz',
      'type': 'Quiz',
      'duration': '10 questions',
      'status': 'Published',
      'icon': FontAwesomeIcons.listCheck,
    },
    {
      'title': 'Map Reading Essentials',
      'type': 'Video',
      'duration': '16m',
      'status': 'Scheduled',
      'icon': FontAwesomeIcons.map,
      'videoUrl':
          'https://sample-videos.com/zip/10/mp4/SampleVideo_1280x720_2mb.mp4',
      'thumbnail': 'https://picsum.photos/300/200?random=2',
    },
    {
      'title': 'Military Communication Protocols',
      'type': 'Video',
      'duration': '14m',
      'status': 'Published',
      'icon': FontAwesomeIcons.radio,
      'videoUrl':
          'https://sample-videos.com/zip/10/mp4/SampleVideo_1280x720_5mb.mp4',
      'thumbnail': 'https://picsum.photos/300/200?random=3',
    },
    {
      'title': 'Combat First Aid Training',
      'type': 'Video',
      'duration': '20m',
      'status': 'Published',
      'icon': FontAwesomeIcons.heartPulse,
      'videoUrl':
          'https://sample-videos.com/zip/10/mp4/SampleVideo_1280x720_10mb.mp4',
      'thumbnail': 'https://picsum.photos/300/200?random=4',
    },
    {
      'title': 'Weapon Safety Procedures',
      'type': 'Video',
      'duration': '18m',
      'status': 'Draft',
      'icon': FontAwesomeIcons.shield,
      'videoUrl':
          'https://sample-videos.com/zip/10/mp4/SampleVideo_1280x720_30mb.mp4',
      'thumbnail': 'https://picsum.photos/300/200?random=5',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ArmyTheme.armyWhite,
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header with title and action buttons
            LayoutBuilder(
              builder: (context, constraints) {
                final isMobile = constraints.maxWidth < 768;

                if (isMobile) {
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Lesson Modules',
                        style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                          color: ArmyTheme.armyBlack,
                        ),
                      ),
                      const SizedBox(height: 16),
                      Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: [
                          _buildActionButton(
                            '+ New Module',
                            FontAwesomeIcons.plus,
                            true,
                          ),
                          _buildActionButton(
                            'Bulk Import',
                            FontAwesomeIcons.upload,
                            false,
                          ),
                          _buildActionButton(
                            'Export',
                            FontAwesomeIcons.download,
                            false,
                          ),
                          _buildActionButton(
                            'Preview Course',
                            FontAwesomeIcons.eye,
                            false,
                          ),
                        ],
                      ),
                    ],
                  );
                } else {
                  return Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        'Lesson Modules',
                        style: TextStyle(
                          fontSize: 28,
                          fontWeight: FontWeight.bold,
                          color: ArmyTheme.armyBlack,
                        ),
                      ),
                      Row(
                        children: [
                          _buildActionButton(
                            '+ New Module',
                            FontAwesomeIcons.plus,
                            true,
                          ),
                          const SizedBox(width: 8),
                          _buildActionButton(
                            'Bulk Import',
                            FontAwesomeIcons.upload,
                            false,
                          ),
                          const SizedBox(width: 8),
                          _buildActionButton(
                            'Export',
                            FontAwesomeIcons.download,
                            false,
                          ),
                          const SizedBox(width: 8),
                          _buildActionButton(
                            'Preview Course',
                            FontAwesomeIcons.eye,
                            false,
                          ),
                        ],
                      ),
                    ],
                  );
                }
              },
            ),

            const SizedBox(height: 24),

            // Tabs
            _buildTabs(),

            const SizedBox(height: 24),

            // Main content area
            LayoutBuilder(
              builder: (context, constraints) {
                final isMobile = constraints.maxWidth < 768;

                if (isMobile) {
                  // Mobile: Stack vertically
                  return Column(
                    children: [
                      SizedBox(height: 300, child: _buildModuleLibrary()),
                      const SizedBox(height: 16),
                      _buildModuleBuilder(),
                    ],
                  );
                } else {
                  // Desktop: Side by side
                  return SizedBox(
                    height: MediaQuery.of(context).size.height - 200,
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Module Library (Left Panel)
                        Expanded(flex: 1, child: _buildModuleLibrary()),

                        const SizedBox(width: 24),

                        // Module Builder (Right Panel)
                        Expanded(flex: 1, child: _buildModuleBuilder()),
                      ],
                    ),
                  );
                }
              },
            ),

            const SizedBox(height: 24),

            // Course Sequence (Bottom Panel)
            _buildCourseSequence(),

            const SizedBox(height: 16),

            // Tip
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: ArmyTheme.armyGreen.withOpacity(0.1),
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: ArmyTheme.armyGreen.withOpacity(0.3)),
              ),
              child: Row(
                children: [
                  FaIcon(
                    FontAwesomeIcons.lightbulb,
                    color: ArmyTheme.armyGreen,
                    size: 16,
                  ),
                  const SizedBox(width: 8),
                  const Text(
                    'Tip: Use Bulk Import to quickly add multiple video lessons or PDFs.',
                    style: TextStyle(
                      fontSize: 14,
                      color: ArmyTheme.armyBlack,
                      fontStyle: FontStyle.italic,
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

  Widget _buildActionButton(String label, IconData icon, bool isPrimary) {
    return ElevatedButton.icon(
      onPressed: () {},
      icon: FaIcon(icon, size: 14),
      label: Text(label),
      style: ElevatedButton.styleFrom(
        backgroundColor: isPrimary ? ArmyTheme.armyGreen : Colors.grey[100],
        foregroundColor: isPrimary ? Colors.white : ArmyTheme.armyBlack,
        elevation: 0,
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      ),
    );
  }

  Widget _buildTabs() {
    final tabs = ['Overview', 'Builder', 'Scheduling'];

    return Row(
      children: tabs.asMap().entries.map((entry) {
        final index = entry.key;
        final tab = entry.value;
        final isSelected = index == _selectedTab;

        return GestureDetector(
          onTap: () {
            setState(() {
              _selectedTab = index;
            });
          },
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
            margin: const EdgeInsets.only(right: 8),
            decoration: BoxDecoration(
              color: isSelected ? ArmyTheme.armyGreen : Colors.transparent,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Text(
              tab,
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w500,
                color: isSelected ? Colors.white : ArmyTheme.armyGrey,
              ),
            ),
          ),
        );
      }).toList(),
    );
  }

  Widget _buildModuleLibrary() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey[200]!),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Module Library',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w600,
              color: ArmyTheme.armyBlack,
            ),
          ),
          const SizedBox(height: 16),

          // Search and filter
          Row(
            children: [
              Expanded(
                child: TextField(
                  decoration: InputDecoration(
                    hintText: 'Search or filter by type',
                    hintStyle: TextStyle(color: Colors.grey[500]),
                    prefixIcon: Icon(
                      FontAwesomeIcons.magnifyingGlass,
                      size: 16,
                      color: Colors.grey[500],
                    ),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8),
                      borderSide: BorderSide(color: Colors.grey[300]!),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8),
                      borderSide: BorderSide(color: Colors.grey[300]!),
                    ),
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 8,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 8),
              IconButton(
                onPressed: () {},
                icon: FaIcon(
                  FontAwesomeIcons.sliders,
                  size: 16,
                  color: Colors.grey[600],
                ),
                style: IconButton.styleFrom(
                  backgroundColor: Colors.grey[100],
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 20),

          // Module list
          Expanded(
            child: ListView.builder(
              itemCount: _modules.length,
              itemBuilder: (context, index) {
                final module = _modules[index];
                return _buildModuleCard(module);
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildModuleCard(Map<String, dynamic> module) {
    final statusColor = _getStatusColor(module['status']);
    final isVideo = module['type'] == 'Video';

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: Colors.grey[200]!),
      ),
      child: Row(
        children: [
          // Video thumbnail or icon
          if (isVideo && module['thumbnail'] != null)
            Container(
              width: 60,
              height: 40,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(6),
                image: DecorationImage(
                  image: NetworkImage(module['thumbnail']),
                  fit: BoxFit.cover,
                ),
              ),
              child: Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(6),
                  color: Colors.black.withOpacity(0.3),
                ),
                child: const Center(
                  child: Icon(
                    FontAwesomeIcons.play,
                    color: Colors.white,
                    size: 16,
                  ),
                ),
              ),
            )
          else
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: ArmyTheme.armyGreen.withOpacity(0.1),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Icon(module['icon'], color: ArmyTheme.armyGreen, size: 18),
            ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  module['title'],
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                    color: ArmyTheme.armyBlack,
                  ),
                ),
                const SizedBox(height: 4),
                Row(
                  children: [
                    Text(
                      '${module['type']} • ${module['duration']}',
                      style: TextStyle(fontSize: 12, color: Colors.grey[600]),
                    ),
                    if (isVideo && module['videoUrl'] != null) ...[
                      const SizedBox(width: 8),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 6,
                          vertical: 2,
                        ),
                        decoration: BoxDecoration(
                          color: ArmyTheme.armyGreen.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(4),
                        ),
                        child: Text(
                          'HD',
                          style: TextStyle(
                            fontSize: 10,
                            color: ArmyTheme.armyGreen,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                    ],
                  ],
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
              module['status'],
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w500,
                color: statusColor,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildModuleBuilder() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey[200]!),
      ),
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Module Builder',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w600,
                color: ArmyTheme.armyBlack,
              ),
            ),
            const SizedBox(height: 20),

            // Module Title
            _buildInputField(
              'Module Title: e.g., Mission Brief',
              _moduleTitle,
              (value) {
                setState(() {
                  _moduleTitle = value;
                });
              },
            ),

            const SizedBox(height: 16),

            // Type Selector
            Row(
              children: [
                Expanded(
                  child: _buildInputField(
                    'Type: Video / Lesson / Quiz',
                    _selectedType,
                    (value) {
                      setState(() {
                        _selectedType = value;
                      });
                    },
                  ),
                ),
                const SizedBox(width: 8),
                IconButton(
                  onPressed: () {},
                  icon: FaIcon(
                    FontAwesomeIcons.filter,
                    size: 16,
                    color: Colors.grey[600],
                  ),
                  style: IconButton.styleFrom(
                    backgroundColor: Colors.grey[100],
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 20),

            // Content Section
            _buildSection('Content', [
              _buildInputField(
                'Upload file or paste content link',
                '',
                (value) {},
              ),
              const SizedBox(height: 8),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  _buildSmallButton('Upload', FontAwesomeIcons.upload),
                  _buildSmallButton('Add Link', FontAwesomeIcons.link),
                  _buildSmallButton(
                    'Auto-generate',
                    FontAwesomeIcons.wandMagicSparkles,
                  ),
                ],
              ),
            ]),

            const SizedBox(height: 20),

            // Prerequisites Section
            _buildSection('Prerequisites', [
              _buildInputField('Select required modules', '', (value) {}),
              const SizedBox(height: 8),
              _buildPrerequisiteItem('Intro to Mission Brief', true),
              _buildPrerequisiteItem('Rules of Engagement', false),
            ]),

            const SizedBox(height: 20),

            // Release & Access Section
            _buildSection('Release & Access', [
              LayoutBuilder(
                builder: (context, constraints) {
                  final isMobile = constraints.maxWidth < 400;
                  if (isMobile) {
                    return Column(
                      children: [
                        _buildInputField(
                          'Release: Immediate / Scheduled',
                          _selectedRelease,
                          (value) {
                            setState(() {
                              _selectedRelease = value;
                            });
                          },
                        ),
                        const SizedBox(height: 8),
                        _buildInputField(
                          'Access: All Enrolled / Specific Units',
                          _selectedAccess,
                          (value) {
                            setState(() {
                              _selectedAccess = value;
                            });
                          },
                        ),
                      ],
                    );
                  }
                  return Row(
                    children: [
                      Expanded(
                        child: _buildInputField(
                          'Release: Immediate / Scheduled',
                          _selectedRelease,
                          (value) {
                            setState(() {
                              _selectedRelease = value;
                            });
                          },
                        ),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: _buildInputField(
                          'Access: All Enrolled / Specific Units',
                          _selectedAccess,
                          (value) {
                            setState(() {
                              _selectedAccess = value;
                            });
                          },
                        ),
                      ),
                    ],
                  );
                },
              ),
            ]),

            const SizedBox(height: 20),

            // Assessment Section
            _buildSection('Assessment (optional)', [
              _buildInputField(
                'Attach existing quiz or create new',
                '',
                (value) {},
              ),
              const SizedBox(height: 8),
              Row(
                children: [
                  _buildSmallButton('Attach Quiz', FontAwesomeIcons.link),
                  const SizedBox(width: 8),
                  _buildSmallButton('New Quiz', FontAwesomeIcons.listCheck),
                ],
              ),
            ]),

            const SizedBox(height: 20),

            // Action buttons
            Row(
              children: [
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: () {},
                    icon: FaIcon(FontAwesomeIcons.arrowLeft, size: 14),
                    label: const Text('← Back to Courses'),
                    style: OutlinedButton.styleFrom(
                      foregroundColor: ArmyTheme.armyGreen,
                      side: BorderSide(color: ArmyTheme.armyGreen),
                      padding: const EdgeInsets.symmetric(vertical: 12),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: () {},
                    icon: FaIcon(FontAwesomeIcons.floppyDisk, size: 14),
                    label: const Text('Save Module'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.grey[600],
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 12),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: () {},
                    icon: FaIcon(FontAwesomeIcons.rocket, size: 14),
                    label: const Text('Publish Module'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: ArmyTheme.armyGreen,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 12),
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

  Widget _buildSection(String title, List<Widget> children) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w600,
            color: ArmyTheme.armyBlack,
          ),
        ),
        const SizedBox(height: 8),
        ...children,
      ],
    );
  }

  Widget _buildInputField(
    String hint,
    String value,
    Function(String) onChanged,
  ) {
    return TextField(
      onChanged: onChanged,
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: TextStyle(color: Colors.grey[500]),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: BorderSide(color: Colors.grey[300]!),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: BorderSide(color: Colors.grey[300]!),
        ),
        contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      ),
    );
  }

  Widget _buildSmallButton(String label, IconData icon) {
    return ElevatedButton.icon(
      onPressed: () {},
      icon: FaIcon(icon, size: 12),
      label: Text(label),
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.grey[100],
        foregroundColor: ArmyTheme.armyBlack,
        elevation: 0,
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(6)),
      ),
    );
  }

  Widget _buildPrerequisiteItem(String title, bool isRequired) {
    return Container(
      padding: const EdgeInsets.all(8),
      margin: const EdgeInsets.only(bottom: 4),
      decoration: BoxDecoration(
        color: Colors.grey[50],
        borderRadius: BorderRadius.circular(6),
        border: Border.all(color: Colors.grey[200]!),
      ),
      child: Row(
        children: [
          Icon(
            isRequired ? FontAwesomeIcons.squareCheck : FontAwesomeIcons.circle,
            size: 14,
            color: isRequired ? ArmyTheme.armyGreen : Colors.grey[400],
          ),
          const SizedBox(width: 8),
          Text(
            title,
            style: const TextStyle(fontSize: 12, color: ArmyTheme.armyBlack),
          ),
          const Spacer(),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
            decoration: BoxDecoration(
              color: isRequired
                  ? ArmyTheme.armyGreen.withOpacity(0.1)
                  : Colors.grey[100],
              borderRadius: BorderRadius.circular(4),
            ),
            child: Text(
              isRequired ? 'Required' : 'Optional',
              style: TextStyle(
                fontSize: 10,
                color: isRequired ? ArmyTheme.armyGreen : Colors.grey[600],
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCourseSequence() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey[200]!),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Course Sequence',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w600,
              color: ArmyTheme.armyBlack,
            ),
          ),
          const SizedBox(height: 16),

          // Table
          Table(
            columnWidths: const {
              0: FlexColumnWidth(3),
              1: FlexColumnWidth(1),
              2: FlexColumnWidth(1),
              3: FlexColumnWidth(1),
            },
            children: [
              // Header
              TableRow(
                decoration: BoxDecoration(
                  color: Colors.grey[50],
                  borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(8),
                    topRight: Radius.circular(8),
                  ),
                ),
                children: [
                  _buildTableCell('Module', true),
                  _buildTableCell('Type', true),
                  _buildTableCell('Duration', true),
                  _buildTableCell('Status', true),
                ],
              ),

              // Data rows
              ..._modules
                  .take(3)
                  .map(
                    (module) => TableRow(
                      children: [
                        _buildTableCellWithThumbnail(module),
                        _buildTableCell(module['type'], false),
                        _buildTableCell(module['duration'], false),
                        _buildTableCell(module['status'], false),
                      ],
                    ),
                  ),
            ],
          ),

          const SizedBox(height: 12),

          Text(
            'Drag-and-drop order in builder; statuses update after publishing.',
            style: TextStyle(
              fontSize: 12,
              color: Colors.grey[600],
              fontStyle: FontStyle.italic,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTableCell(String text, bool isHeader) {
    return Container(
      padding: const EdgeInsets.all(12),
      child: Text(
        text,
        style: TextStyle(
          fontSize: 14,
          fontWeight: isHeader ? FontWeight.w600 : FontWeight.normal,
          color: isHeader ? ArmyTheme.armyBlack : ArmyTheme.armyBlack,
        ),
      ),
    );
  }

  Widget _buildTableCellWithThumbnail(Map<String, dynamic> module) {
    final isVideo = module['type'] == 'Video';

    return Container(
      padding: const EdgeInsets.all(12),
      child: Row(
        children: [
          if (isVideo && module['thumbnail'] != null)
            Container(
              width: 30,
              height: 20,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(4),
                image: DecorationImage(
                  image: NetworkImage(module['thumbnail']),
                  fit: BoxFit.cover,
                ),
              ),
              child: Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(4),
                  color: Colors.black.withOpacity(0.3),
                ),
                child: const Center(
                  child: Icon(
                    FontAwesomeIcons.play,
                    color: Colors.white,
                    size: 8,
                  ),
                ),
              ),
            )
          else
            Container(
              width: 20,
              height: 20,
              decoration: BoxDecoration(
                color: ArmyTheme.armyGreen.withOpacity(0.1),
                borderRadius: BorderRadius.circular(4),
              ),
              child: Icon(module['icon'], color: ArmyTheme.armyGreen, size: 10),
            ),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              module['title'],
              style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.normal,
                color: ArmyTheme.armyBlack,
              ),
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );
  }

  Color _getStatusColor(String status) {
    switch (status) {
      case 'Published':
        return ArmyTheme.armyGreen;
      case 'Draft':
        return Colors.grey[600]!;
      case 'Scheduled':
        return ArmyTheme.armyGold;
      default:
        return Colors.grey[600]!;
    }
  }
}
