class Activity {
  final String id;
  final String title;
  final String description;
  final ActivityType type;
  final DateTime timestamp;
  final String? courseId;
  final String? studentId;
  final bool isUrgent;

  Activity({
    required this.id,
    required this.title,
    required this.description,
    required this.type,
    required this.timestamp,
    this.courseId,
    this.studentId,
    this.isUrgent = false,
  });
}

enum ActivityType {
  quizSubmission,
  courseCompletion,
  forumPost,
  certificateRequest,
  announcement,
}
