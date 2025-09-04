import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import '../theme/app_theme.dart';

class QuizBuilderScreen extends StatefulWidget {
  const QuizBuilderScreen({super.key});

  @override
  State<QuizBuilderScreen> createState() => _QuizBuilderScreenState();
}

class _QuizBuilderScreenState extends State<QuizBuilderScreen> {
  String _quizTitle = 'Field Tactics Basics';
  String _associatedCourse = 'Field Tactics Training';
  String _passingScore = '70%';
  bool _shuffleQuestions = true;
  String _timeLimit = '15 min';
  String _attempts = '1';
  String _openSchedule = 'Immediate';
  bool _proctoring = false;
  String _questionPool = '20 of 50';
  String _selectedQuestionType = 'Single Choice';

  final List<Map<String, dynamic>> _quizzes = [
    {
      'title': 'Field Tactics Basics',
      'questions': '10 questions',
      'status': 'Draft',
    },
    {
      'title': 'Rules of Engagement Assessment',
      'questions': '12 questions',
      'status': 'Published',
    },
    {
      'title': 'Map Reading Check',
      'questions': '8 questions',
      'status': 'Scheduled',
    },
  ];

  final List<Map<String, dynamic>> _questions = [
    {
      'id': 1,
      'text': 'Describe the correct formation for patrol in open terrain.',
      'type': 'Single Choice',
      'options': [
        {'text': 'Option A', 'isCorrect': true},
        {'text': 'Option B', 'isCorrect': false},
        {'text': 'Option C', 'isCorrect': false},
      ],
    },
    {
      'id': 2,
      'text':
          'Which of the following is NOT part of the standard engagement protocol?',
      'type': 'Single Choice',
      'options': [
        {'text': 'Choice 1', 'isCorrect': false},
        {'text': 'Choice 2', 'isCorrect': true},
        {'text': 'Choice 3', 'isCorrect': false},
      ],
    },
  ];

  final List<Map<String, dynamic>> _recentResults = [
    {
      'student': 'Amankwah, J.',
      'score': '85%',
      'status': 'Pass',
      'date': '2025-03-14',
    },
    {
      'student': 'Mensah, R.',
      'score': '62%',
      'status': 'Fail',
      'date': '2025-03-13',
    },
    {
      'student': 'Owusu, A.',
      'score': '74%',
      'status': 'Pass',
      'date': '2025-03-12',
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
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Quiz Builder',
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    color: ArmyTheme.armyBlack,
                  ),
                ),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    _buildActionButton('New Quiz', FontAwesomeIcons.plus, true),
                    _buildActionButton(
                      'Import',
                      FontAwesomeIcons.upload,
                      false,
                    ),
                    _buildActionButton(
                      'Export',
                      FontAwesomeIcons.download,
                      false,
                    ),
                    _buildActionButton(
                      'Preview Quiz',
                      FontAwesomeIcons.eye,
                      false,
                    ),
                  ],
                ),
              ],
            ),

            const SizedBox(height: 24),

            // Main content area
            LayoutBuilder(
              builder: (context, constraints) {
                final isMobile = constraints.maxWidth < 768;
                if (isMobile) {
                  return Column(
                    children: [
                      _buildQuizLibrary(),
                      const SizedBox(height: 20),
                      _buildQuizEditor(),
                      const SizedBox(height: 20),
                      _buildRecentResults(),
                    ],
                  );
                }
                return SizedBox(
                  height: MediaQuery.of(context).size.height - 200,
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Quiz Library (Left Panel)
                      Expanded(flex: 1, child: _buildQuizLibrary()),

                      const SizedBox(width: 24),

                      // Quiz Editor (Right Panel)
                      Expanded(
                        flex: 2,
                        child: Column(
                          children: [
                            Expanded(child: _buildQuizEditor()),
                            const SizedBox(height: 16),
                            _buildRecentResults(),
                          ],
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),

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
                  Expanded(
                    child: Text(
                      'Tip: Use Import to bring questions from a CSV or past quizzes.',
                      style: TextStyle(
                        fontSize: 14,
                        color: ArmyTheme.armyBlack,
                        fontStyle: FontStyle.italic,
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

  Widget _buildQuizLibrary() {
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
            'Quiz Library',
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
                    hintText: 'Search or filter by course',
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

          // Quiz list
          Expanded(
            child: ListView.builder(
              itemCount: _quizzes.length,
              itemBuilder: (context, index) {
                final quiz = _quizzes[index];
                return _buildQuizCard(quiz);
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildQuizCard(Map<String, dynamic> quiz) {
    final statusColor = _getStatusColor(quiz['status']);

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
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: ArmyTheme.armyGreen.withOpacity(0.1),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(
              FontAwesomeIcons.listCheck,
              color: ArmyTheme.armyGreen,
              size: 18,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  quiz['title'],
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                    color: ArmyTheme.armyBlack,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  quiz['questions'],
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
              quiz['status'],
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

  Widget _buildQuizEditor() {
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
              'Quiz Editor',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w600,
                color: ArmyTheme.armyBlack,
              ),
            ),
            const SizedBox(height: 20),

            // Quiz Settings
            _buildSection('Quiz Settings', [
              _buildInputField(
                'Quiz Title: e.g., Field Tactics Basics',
                _quizTitle,
                (value) {
                  setState(() {
                    _quizTitle = value;
                  });
                },
              ),
              _buildInputField(
                'Associated Course: Select course',
                _associatedCourse,
                (value) {
                  setState(() {
                    _associatedCourse = value;
                  });
                },
              ),
              Row(
                children: [
                  Expanded(
                    child: _buildInputField(
                      'Passing Score: e.g., 70%',
                      _passingScore,
                      (value) {
                        setState(() {
                          _passingScore = value;
                        });
                      },
                    ),
                  ),
                  const SizedBox(width: 8),
                  Switch(
                    value: true,
                    onChanged: (value) {},
                    activeColor: ArmyTheme.armyGreen,
                  ),
                ],
              ),
            ]),

            const SizedBox(height: 20),

            // Question Settings
            _buildSection('Question Settings', [
              Row(
                children: [
                  Expanded(
                    child: _buildInputField(
                      'Shuffle Questions: On/Off',
                      _shuffleQuestions ? 'On' : 'Off',
                      (value) {
                        setState(() {
                          _shuffleQuestions = !_shuffleQuestions;
                        });
                      },
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: _buildInputField('Time Limit: 15 min', _timeLimit, (
                      value,
                    ) {
                      setState(() {
                        _timeLimit = value;
                      });
                    }),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: _buildInputField('Attempts: 1', _attempts, (value) {
                      setState(() {
                        _attempts = value;
                      });
                    }),
                  ),
                ],
              ),
            ]),

            const SizedBox(height: 20),

            // Questions
            _buildSection('Questions', [
              ..._questions.map((question) => _buildQuestionCard(question)),
              const SizedBox(height: 16),
              const Text(
                'Drag and drop to reorder questions',
                style: TextStyle(
                  fontSize: 12,
                  color: ArmyTheme.armyGrey,
                  fontStyle: FontStyle.italic,
                ),
              ),
              const SizedBox(height: 16),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  _buildQuestionTypeButton(
                    'Short Answer',
                    FontAwesomeIcons.penToSquare,
                  ),
                  _buildQuestionTypeButton(
                    'Single Choice',
                    FontAwesomeIcons.circleDot,
                  ),
                  _buildQuestionTypeButton(
                    'Multiple Choice',
                    FontAwesomeIcons.squareCheck,
                  ),
                  _buildQuestionTypeButton('Numeric', FontAwesomeIcons.hashtag),
                ],
              ),
            ]),

            const SizedBox(height: 20),

            // Availability & Security
            _buildSection('Availability & Security', [
              Row(
                children: [
                  Expanded(
                    child: _buildInputField(
                      'Open: Immediate / Scheduled',
                      _openSchedule,
                      (value) {
                        setState(() {
                          _openSchedule = value;
                        });
                      },
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: _buildInputField(
                      'Proctoring: On/Off',
                      _proctoring ? 'On' : 'Off',
                      (value) {
                        setState(() {
                          _proctoring = !_proctoring;
                        });
                      },
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: _buildInputField(
                      'Question Pool: 20 of 50',
                      _questionPool,
                      (value) {
                        setState(() {
                          _questionPool = value;
                        });
                      },
                    ),
                  ),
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
                    label: const Text('Back to Modules'),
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
                    label: const Text('Save Quiz'),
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
                    label: const Text('Publish Quiz'),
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

  Widget _buildQuestionCard(Map<String, dynamic> question) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.grey[50],
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: Colors.grey[200]!),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Q${question['id']}: ${question['text']}',
            style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w500,
              color: ArmyTheme.armyBlack,
            ),
          ),
          const SizedBox(height: 12),
          ...question['options'].map<Widget>(
            (option) => _buildOptionRow(option),
          ),
          const SizedBox(height: 12),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              _buildSmallButton('Add Image', FontAwesomeIcons.image),
              _buildSmallButton('Add Video', FontAwesomeIcons.video),
              _buildSmallButton('Duplicate', FontAwesomeIcons.copy),
              _buildSmallButton('Delete', FontAwesomeIcons.trash),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildOptionRow(Map<String, dynamic> option) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      child: Row(
        children: [
          Expanded(
            child: Text(
              option['text'],
              style: const TextStyle(fontSize: 14, color: ArmyTheme.armyBlack),
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            decoration: BoxDecoration(
              color: option['isCorrect']
                  ? ArmyTheme.armyGreen
                  : Colors.grey[300],
              borderRadius: BorderRadius.circular(4),
            ),
            child: Text(
              option['isCorrect'] ? 'Correct' : '-',
              style: TextStyle(
                fontSize: 12,
                color: option['isCorrect'] ? Colors.white : Colors.grey[600],
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ],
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

  Widget _buildQuestionTypeButton(String label, IconData icon) {
    final isSelected = _selectedQuestionType == label;

    return GestureDetector(
      onTap: () {
        setState(() {
          _selectedQuestionType = label;
        });
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        decoration: BoxDecoration(
          color: isSelected ? ArmyTheme.armyGreen : Colors.grey[100],
          borderRadius: BorderRadius.circular(6),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            FaIcon(
              icon,
              size: 12,
              color: isSelected ? Colors.white : ArmyTheme.armyBlack,
            ),
            const SizedBox(width: 6),
            Text(
              label,
              style: TextStyle(
                fontSize: 12,
                color: isSelected ? Colors.white : ArmyTheme.armyBlack,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildRecentResults() {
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
            'Recent Results Snapshot',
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
              0: FlexColumnWidth(2),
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
                  _buildTableCell('Student', true),
                  _buildTableCell('Score', true),
                  _buildTableCell('Status', true),
                  _buildTableCell('Date', true),
                ],
              ),

              // Data rows
              ..._recentResults.map(
                (result) => TableRow(
                  children: [
                    _buildTableCell(result['student'], false),
                    _buildTableCell(result['score'], false),
                    _buildTableCell(result['status'], false),
                    _buildTableCell(result['date'], false),
                  ],
                ),
              ),
            ],
          ),

          const SizedBox(height: 12),

          Text(
            'Full analytics available in Students or Course pages.',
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
