import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:provider/provider.dart';
import '../theme/app_theme.dart';
import '../providers/course_provider.dart';
import '../providers/student_provider.dart';
import '../models/course.dart';
import '../models/student.dart';
import '../animations/micro_interactions.dart';

class StudentAssignmentScreen extends StatefulWidget {
  const StudentAssignmentScreen({super.key});

  @override
  State<StudentAssignmentScreen> createState() =>
      _StudentAssignmentScreenState();
}

class _StudentAssignmentScreenState extends State<StudentAssignmentScreen> {
  String _selectedCourse = '';
  List<String> _selectedStudents = [];
  String _searchQuery = '';
  String _filterBy = 'All';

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

            // Course Selection
            _buildCourseSelection(isMobile),
            SizedBox(height: isMobile ? 16 : 24),

            // Student Search and Filter
            _buildStudentSearchAndFilter(isMobile),
            SizedBox(height: isMobile ? 16 : 24),

            // Students List
            _buildStudentsList(isMobile, isTablet),
            SizedBox(height: isMobile ? 16 : 24),

            // Assignment Summary
            if (_selectedStudents.isNotEmpty) _buildAssignmentSummary(isMobile),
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
                'Assign Course',
                style: TextStyle(
                  fontSize: isMobile ? 20 : 24,
                  fontWeight: FontWeight.bold,
                  color: ArmyTheme.armyBlack,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                'Select a course and assign it to students',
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
            onPressed: _selectedStudents.isNotEmpty ? _assignCourse : null,
            icon: const FaIcon(FontAwesomeIcons.userPlus, size: 14),
            label: const Text('Assign Course'),
            style: ElevatedButton.styleFrom(
              backgroundColor: ArmyTheme.armyGreen,
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
            ),
          ),
      ],
    );
  }

  Widget _buildCourseSelection(bool isMobile) {
    return Consumer<CourseProvider>(
      builder: (context, courseProvider, child) {
        final availableCourses = courseProvider.courses
            .where((course) => course.status == CourseStatus.active)
            .toList();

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
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Select Course',
                style: TextStyle(
                  fontSize: isMobile ? 16 : 18,
                  fontWeight: FontWeight.w600,
                  color: ArmyTheme.armyBlack,
                ),
              ),
              const SizedBox(height: 16),
              if (isMobile)
                _buildMobileCourseDropdown(availableCourses)
              else
                _buildDesktopCourseGrid(availableCourses),
            ],
          ),
        );
      },
    );
  }

  Widget _buildMobileCourseDropdown(List<Course> courses) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey[300]!),
        borderRadius: BorderRadius.circular(8),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          value: _selectedCourse.isEmpty ? null : _selectedCourse,
          hint: const Text('Choose a course'),
          isExpanded: true,
          items: courses.map((course) {
            return DropdownMenuItem<String>(
              value: course.id,
              child: Text(course.title),
            );
          }).toList(),
          onChanged: (value) {
            setState(() {
              _selectedCourse = value ?? '';
              _selectedStudents.clear();
            });
          },
        ),
      ),
    );
  }

  Widget _buildDesktopCourseGrid(List<Course> courses) {
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3,
        crossAxisSpacing: 16,
        mainAxisSpacing: 16,
        childAspectRatio: 2.5,
      ),
      itemCount: courses.length,
      itemBuilder: (context, index) {
        final course = courses[index];
        final isSelected = _selectedCourse == course.id;

        return AnimatedCard(
          hoverScale: 1.02,
          pressScale: 0.98,
          duration: const Duration(milliseconds: 200),
          child: InkWell(
            onTap: () {
              setState(() {
                _selectedCourse = course.id;
                _selectedStudents.clear();
              });
            },
            borderRadius: BorderRadius.circular(8),
            child: Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: isSelected
                    ? ArmyTheme.armyGreen.withOpacity(0.1)
                    : Colors.grey[50],
                borderRadius: BorderRadius.circular(8),
                border: Border.all(
                  color: isSelected ? ArmyTheme.armyGreen : Colors.grey[300]!,
                  width: isSelected ? 2 : 1,
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    course.title,
                    style: TextStyle(
                      fontWeight: FontWeight.w600,
                      fontSize: 14,
                      color: isSelected
                          ? ArmyTheme.armyGreen
                          : ArmyTheme.armyBlack,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    '${course.enrolledStudents} enrolled',
                    style: TextStyle(
                      fontSize: 12,
                      color: isSelected
                          ? ArmyTheme.armyGreen
                          : ArmyTheme.armyGrey,
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildStudentSearchAndFilter(bool isMobile) {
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
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Select Students',
            style: TextStyle(
              fontSize: isMobile ? 16 : 18,
              fontWeight: FontWeight.w600,
              color: ArmyTheme.armyBlack,
            ),
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: TextField(
                  onChanged: (value) {
                    setState(() {
                      _searchQuery = value;
                    });
                  },
                  decoration: InputDecoration(
                    hintText: 'Search students by name, rank, or unit...',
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
              ),
              const SizedBox(width: 16),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 8,
                ),
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.grey[300]!),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: DropdownButtonHideUnderline(
                  child: DropdownButton<String>(
                    value: _filterBy,
                    items: ['All', 'Rank', 'Unit', 'Active', 'Inactive']
                        .map(
                          (filter) => DropdownMenuItem(
                            value: filter,
                            child: Text(filter),
                          ),
                        )
                        .toList(),
                    onChanged: (value) {
                      setState(() {
                        _filterBy = value ?? 'All';
                      });
                    },
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildStudentsList(bool isMobile, bool isTablet) {
    return Consumer<StudentProvider>(
      builder: (context, studentProvider, child) {
        final filteredStudents = studentProvider.students.where((student) {
          final matchesSearch =
              _searchQuery.isEmpty ||
              student.name.toLowerCase().contains(_searchQuery.toLowerCase()) ||
              student.email.toLowerCase().contains(_searchQuery.toLowerCase());

          // Add more filtering logic based on _filterBy
          return matchesSearch;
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
                    Expanded(
                      flex: 2,
                      child: Text(
                        'Student',
                        style: TextStyle(
                          fontWeight: FontWeight.w600,
                          fontSize: isTablet ? 12 : 14,
                        ),
                      ),
                    ),
                    Expanded(
                      flex: 1,
                      child: Text(
                        'Rank',
                        style: TextStyle(
                          fontWeight: FontWeight.w600,
                          fontSize: isTablet ? 12 : 14,
                        ),
                      ),
                    ),
                    Expanded(
                      flex: 1,
                      child: Text(
                        'Unit',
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
                    if (!isMobile)
                      Expanded(
                        flex: 1,
                        child: Text(
                          'Select',
                          style: TextStyle(
                            fontWeight: FontWeight.w600,
                            fontSize: isTablet ? 12 : 14,
                          ),
                        ),
                      ),
                  ],
                ),
              ),

              // Students List
              if (isMobile)
                _buildMobileStudentsList(filteredStudents)
              else
                _buildDesktopStudentsList(filteredStudents, isTablet),
            ],
          ),
        );
      },
    );
  }

  Widget _buildMobileStudentsList(List<Student> students) {
    return Column(
      children: students.map((student) {
        final isSelected = _selectedStudents.contains(student.id);

        return Container(
          margin: const EdgeInsets.all(8),
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: isSelected
                ? ArmyTheme.armyGreen.withOpacity(0.1)
                : Colors.white,
            borderRadius: BorderRadius.circular(8),
            border: Border.all(
              color: isSelected ? ArmyTheme.armyGreen : Colors.grey[200]!,
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  CircleAvatar(
                    radius: 20,
                    backgroundColor: ArmyTheme.armyGreen.withOpacity(0.1),
                    child: Text(
                      student.name.split(' ').map((n) => n[0]).join(''),
                      style: const TextStyle(
                        color: ArmyTheme.armyGreen,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          student.name,
                          style: const TextStyle(
                            fontWeight: FontWeight.w600,
                            fontSize: 14,
                          ),
                        ),
                        Text(
                          student.email,
                          style: TextStyle(
                            color: Colors.grey[600],
                            fontSize: 12,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Checkbox(
                    value: isSelected,
                    onChanged: (value) {
                      setState(() {
                        if (value == true) {
                          _selectedStudents.add(student.id);
                        } else {
                          _selectedStudents.remove(student.id);
                        }
                      });
                    },
                    activeColor: ArmyTheme.armyGreen,
                  ),
                ],
              ),
            ],
          ),
        );
      }).toList(),
    );
  }

  Widget _buildDesktopStudentsList(List<Student> students, bool isTablet) {
    return Column(
      children: students.map((student) {
        final isSelected = _selectedStudents.contains(student.id);

        return AnimatedCard(
          hoverScale: 1.01,
          pressScale: 0.99,
          duration: const Duration(milliseconds: 200),
          child: Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: isSelected
                  ? ArmyTheme.armyGreen.withOpacity(0.05)
                  : Colors.white,
              border: const Border(
                bottom: BorderSide(color: Colors.grey, width: 0.5),
              ),
            ),
            child: Row(
              children: [
                // Student Info
                Expanded(
                  flex: 2,
                  child: Row(
                    children: [
                      CircleAvatar(
                        radius: isTablet ? 16 : 20,
                        backgroundColor: ArmyTheme.armyGreen.withOpacity(0.1),
                        child: Text(
                          student.name.split(' ').map((n) => n[0]).join(''),
                          style: TextStyle(
                            color: ArmyTheme.armyGreen,
                            fontWeight: FontWeight.bold,
                            fontSize: isTablet ? 12 : 14,
                          ),
                        ),
                      ),
                      SizedBox(width: isTablet ? 8 : 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              student.name,
                              style: TextStyle(
                                fontWeight: FontWeight.w600,
                                fontSize: isTablet ? 12 : 14,
                              ),
                            ),
                            Text(
                              student.email,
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

                // Rank
                Expanded(
                  flex: 1,
                  child: Text(
                    'Sgt', // Mock data
                    style: TextStyle(fontSize: isTablet ? 12 : 14),
                    textAlign: TextAlign.center,
                  ),
                ),

                // Unit
                Expanded(
                  flex: 1,
                  child: Text(
                    '1st Bn', // Mock data
                    style: TextStyle(fontSize: isTablet ? 12 : 14),
                    textAlign: TextAlign.center,
                  ),
                ),

                // Status
                Expanded(
                  flex: 1,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: ArmyTheme.armyGreen.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      'Active',
                      style: TextStyle(
                        color: ArmyTheme.armyGreen,
                        fontSize: isTablet ? 10 : 12,
                        fontWeight: FontWeight.w500,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),
                ),

                // Select Checkbox
                Expanded(
                  flex: 1,
                  child: Center(
                    child: Checkbox(
                      value: isSelected,
                      onChanged: (value) {
                        setState(() {
                          if (value == true) {
                            _selectedStudents.add(student.id);
                          } else {
                            _selectedStudents.remove(student.id);
                          }
                        });
                      },
                      activeColor: ArmyTheme.armyGreen,
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      }).toList(),
    );
  }

  Widget _buildAssignmentSummary(bool isMobile) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: ArmyTheme.armyGreen.withOpacity(0.1),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: ArmyTheme.armyGreen.withOpacity(0.3)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const FaIcon(
                FontAwesomeIcons.userCheck,
                color: ArmyTheme.armyGreen,
                size: 20,
              ),
              const SizedBox(width: 12),
              Text(
                'Assignment Summary',
                style: TextStyle(
                  fontSize: isMobile ? 16 : 18,
                  fontWeight: FontWeight.w600,
                  color: ArmyTheme.armyGreen,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Text(
            '${_selectedStudents.length} student(s) selected for assignment',
            style: const TextStyle(fontSize: 14, color: ArmyTheme.armyBlack),
          ),
          const SizedBox(height: 16),
          if (isMobile)
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: _assignCourse,
                icon: const FaIcon(FontAwesomeIcons.userPlus, size: 14),
                label: const Text('Assign Course'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: ArmyTheme.armyGreen,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 12),
                ),
              ),
            ),
        ],
      ),
    );
  }

  void _assignCourse() {
    if (_selectedCourse.isEmpty || _selectedStudents.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please select a course and at least one student'),
          backgroundColor: ArmyTheme.armyRed,
        ),
      );
      return;
    }

    // Show confirmation dialog
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Confirm Assignment'),
        content: Text(
          'Assign this course to ${_selectedStudents.length} student(s)?',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.of(context).pop();
              _performAssignment();
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: ArmyTheme.armyGreen,
              foregroundColor: Colors.white,
            ),
            child: const Text('Assign'),
          ),
        ],
      ),
    );
  }

  void _performAssignment() {
    // Here you would typically call an API to assign the course
    // For now, we'll just show a success message

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          'Course assigned to ${_selectedStudents.length} student(s) successfully!',
        ),
        backgroundColor: ArmyTheme.armyGreen,
      ),
    );

    // Reset selection
    setState(() {
      _selectedStudents.clear();
    });
  }
}
