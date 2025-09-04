import 'package:flutter/foundation.dart';
import '../models/course.dart';

class CourseProvider with ChangeNotifier {
  List<Course> _courses = [];
  List<Course> _filteredCourses = [];
  CourseStatus _currentFilter = CourseStatus.active;
  bool _isLoading = false;

  List<Course> get courses => _courses;
  List<Course> get filteredCourses => _filteredCourses;
  CourseStatus get currentFilter => _currentFilter;
  bool get isLoading => _isLoading;

  // Initialize with sample data
  void initializeSampleData() {
    _courses = [
      Course(
        id: '1',
        title: 'Field Tactics Basics',
        description:
            'Introduction to basic field tactics and military operations',
        category: 'Military Training',
        coverImage: '',
        status: CourseStatus.active,
        enrolledStudents: 64,
        instructorId: 'instructor_1',
        createdAt: DateTime.now().subtract(const Duration(days: 30)),
        modules: [
          LessonModule(
            id: '1',
            title: 'Orientation',
            contents: [
              LessonContent(
                id: '1',
                title: 'Welcome',
                type: ContentType.video,
                filePath: 'welcome.mp4',
                duration: const Duration(minutes: 5),
              ),
              LessonContent(
                id: '2',
                title: 'Course Overview',
                type: ContentType.pdf,
                filePath: 'overview.pdf',
              ),
              LessonContent(
                id: '3',
                title: 'Safety Protocols',
                type: ContentType.pdf,
                filePath: 'safety.pdf',
              ),
            ],
          ),
          LessonModule(
            id: '2',
            title: 'Field Tactics',
            contents: [
              LessonContent(
                id: '4',
                title: 'Movement Formations',
                type: ContentType.video,
                filePath: 'formations.mp4',
                duration: const Duration(minutes: 15),
              ),
              LessonContent(
                id: '5',
                title: 'Camouflage & Concealment',
                type: ContentType.pdf,
                filePath: 'camouflage.pdf',
              ),
              LessonContent(
                id: '6',
                title: 'Communication Signals',
                type: ContentType.pdf,
                filePath: 'signals.pdf',
              ),
            ],
          ),
        ],
      ),
      Course(
        id: '2',
        title: 'Peacekeeping Operations',
        description: 'Advanced course on peacekeeping and conflict resolution',
        category: 'Peacekeeping',
        coverImage: '',
        status: CourseStatus.active,
        enrolledStudents: 81,
        instructorId: 'instructor_1',
        createdAt: DateTime.now().subtract(const Duration(days: 20)),
      ),
      Course(
        id: '3',
        title: 'Military Logistics 101',
        description:
            'Fundamentals of military logistics and supply chain management',
        category: 'Logistics',
        coverImage: '',
        status: CourseStatus.draft,
        enrolledStudents: 0,
        instructorId: 'instructor_1',
        createdAt: DateTime.now().subtract(const Duration(days: 5)),
      ),
    ];
    _applyFilter();
    notifyListeners();
  }

  void setFilter(CourseStatus filter) {
    _currentFilter = filter;
    _applyFilter();
    notifyListeners();
  }

  void _applyFilter() {
    if (_currentFilter == CourseStatus.active) {
      _filteredCourses = _courses
          .where((course) => course.status == CourseStatus.active)
          .toList();
    } else if (_currentFilter == CourseStatus.draft) {
      _filteredCourses = _courses
          .where((course) => course.status == CourseStatus.draft)
          .toList();
    } else {
      _filteredCourses = List.from(_courses);
    }
  }

  void addCourse(Course course) {
    _courses.add(course);
    _applyFilter();
    notifyListeners();
  }

  void updateCourse(Course updatedCourse) {
    final index = _courses.indexWhere(
      (course) => course.id == updatedCourse.id,
    );
    if (index != -1) {
      _courses[index] = updatedCourse;
      _applyFilter();
      notifyListeners();
    }
  }

  void deleteCourse(String courseId) {
    _courses.removeWhere((course) => course.id == courseId);
    _applyFilter();
    notifyListeners();
  }

  Course? getCourseById(String id) {
    try {
      return _courses.firstWhere((course) => course.id == id);
    } catch (e) {
      return null;
    }
  }

  void setLoading(bool loading) {
    _isLoading = loading;
    notifyListeners();
  }
}
