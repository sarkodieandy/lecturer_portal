import 'package:flutter/foundation.dart';
import '../models/student.dart';

class StudentProvider with ChangeNotifier {
  List<Student> _students = [];
  bool _isLoading = false;

  List<Student> get students => _students;
  bool get isLoading => _isLoading;

  // Initialize with sample data
  void initializeSampleData() {
    _students = [
      Student(
        id: '1',
        name: 'Ama Owusu',
        email: 'ama.owusu@example.com',
        createdAt: DateTime.now().subtract(const Duration(days: 60)),
        enrollments: [
          Enrollment(
            id: '1',
            courseId: '3',
            courseTitle: 'Logistics 101',
            progress: 0.85,
            status: EnrollmentStatus.active,
            enrolledAt: DateTime.now().subtract(const Duration(days: 30)),
          ),
        ],
      ),
      Student(
        id: '2',
        name: 'Kofi Mensah',
        email: 'kofi.mensah@example.com',
        createdAt: DateTime.now().subtract(const Duration(days: 45)),
        enrollments: [
          Enrollment(
            id: '2',
            courseId: '1',
            courseTitle: 'Field Tactics',
            progress: 0.72,
            status: EnrollmentStatus.active,
            enrolledAt: DateTime.now().subtract(const Duration(days: 25)),
          ),
        ],
      ),
      Student(
        id: '3',
        name: 'Efua Boateng',
        email: 'efua.boateng@example.com',
        createdAt: DateTime.now().subtract(const Duration(days: 30)),
        enrollments: [
          Enrollment(
            id: '3',
            courseId: '2',
            courseTitle: 'Peacekeeping Ops',
            progress: 0.95,
            status: EnrollmentStatus.active,
            enrolledAt: DateTime.now().subtract(const Duration(days: 20)),
          ),
        ],
      ),
    ];
    notifyListeners();
  }

  void addStudent(Student student) {
    _students.add(student);
    notifyListeners();
  }

  void updateStudent(Student updatedStudent) {
    final index = _students.indexWhere(
      (student) => student.id == updatedStudent.id,
    );
    if (index != -1) {
      _students[index] = updatedStudent;
      notifyListeners();
    }
  }

  void deleteStudent(String studentId) {
    _students.removeWhere((student) => student.id == studentId);
    notifyListeners();
  }

  Student? getStudentById(String id) {
    try {
      return _students.firstWhere((student) => student.id == id);
    } catch (e) {
      return null;
    }
  }

  List<Student> getStudentsByCourse(String courseId) {
    return _students
        .where(
          (student) => student.enrollments.any(
            (enrollment) => enrollment.courseId == courseId,
          ),
        )
        .toList();
  }

  void setLoading(bool loading) {
    _isLoading = loading;
    notifyListeners();
  }
}
