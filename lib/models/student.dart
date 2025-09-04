class Student {
  final String id;
  final String name;
  final String email;
  final String? profileImage;
  final List<Enrollment> enrollments;
  final DateTime createdAt;

  Student({
    required this.id,
    required this.name,
    required this.email,
    this.profileImage,
    this.enrollments = const [],
    required this.createdAt,
  });
}

class Enrollment {
  final String id;
  final String courseId;
  final String courseTitle;
  final double progress;
  final EnrollmentStatus status;
  final DateTime enrolledAt;
  final DateTime? completedAt;

  Enrollment({
    required this.id,
    required this.courseId,
    required this.courseTitle,
    required this.progress,
    required this.status,
    required this.enrolledAt,
    this.completedAt,
  });
}

enum EnrollmentStatus { active, completed, dropped }
