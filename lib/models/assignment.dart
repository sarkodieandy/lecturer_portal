class CourseAssignment {
  final String id;
  final String courseId;
  final String studentId;
  final String instructorId;
  final AssignmentStatus status;
  final DateTime assignedAt;
  final DateTime? completedAt;
  final double progress; // 0.0 to 1.0
  final Map<String, dynamic>? metadata;

  CourseAssignment({
    required this.id,
    required this.courseId,
    required this.studentId,
    required this.instructorId,
    required this.status,
    required this.assignedAt,
    this.completedAt,
    required this.progress,
    this.metadata,
  });

  factory CourseAssignment.fromJson(Map<String, dynamic> json) {
    return CourseAssignment(
      id: json['id'] as String,
      courseId: json['course_id'] as String,
      studentId: json['student_id'] as String,
      instructorId: json['instructor_id'] as String,
      status: AssignmentStatus.values.firstWhere(
        (e) => e.toString() == 'AssignmentStatus.${json['status']}',
      ),
      assignedAt: DateTime.parse(json['assigned_at'] as String),
      completedAt: json['completed_at'] != null
          ? DateTime.parse(json['completed_at'] as String)
          : null,
      progress: (json['progress'] as num).toDouble(),
      metadata: json['metadata'] as Map<String, dynamic>?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'course_id': courseId,
      'student_id': studentId,
      'instructor_id': instructorId,
      'status': status.toString().split('.').last,
      'assigned_at': assignedAt.toIso8601String(),
      'completed_at': completedAt?.toIso8601String(),
      'progress': progress,
      'metadata': metadata,
    };
  }

  CourseAssignment copyWith({
    String? id,
    String? courseId,
    String? studentId,
    String? instructorId,
    AssignmentStatus? status,
    DateTime? assignedAt,
    DateTime? completedAt,
    double? progress,
    Map<String, dynamic>? metadata,
  }) {
    return CourseAssignment(
      id: id ?? this.id,
      courseId: courseId ?? this.courseId,
      studentId: studentId ?? this.studentId,
      instructorId: instructorId ?? this.instructorId,
      status: status ?? this.status,
      assignedAt: assignedAt ?? this.assignedAt,
      completedAt: completedAt ?? this.completedAt,
      progress: progress ?? this.progress,
      metadata: metadata ?? this.metadata,
    );
  }
}

enum AssignmentStatus { assigned, inProgress, completed, overdue }

class QuizSubmission {
  final String id;
  final String quizId;
  final String studentId;
  final String courseId;
  final List<QuizAnswer> answers;
  final int score;
  final int totalPoints;
  final DateTime submittedAt;
  final int timeSpent; // in seconds

  QuizSubmission({
    required this.id,
    required this.quizId,
    required this.studentId,
    required this.courseId,
    required this.answers,
    required this.score,
    required this.totalPoints,
    required this.submittedAt,
    required this.timeSpent,
  });

  factory QuizSubmission.fromJson(Map<String, dynamic> json) {
    return QuizSubmission(
      id: json['id'] as String,
      quizId: json['quiz_id'] as String,
      studentId: json['student_id'] as String,
      courseId: json['course_id'] as String,
      answers: (json['answers'] as List)
          .map((a) => QuizAnswer.fromJson(a))
          .toList(),
      score: json['score'] as int,
      totalPoints: json['total_points'] as int,
      submittedAt: DateTime.parse(json['submitted_at'] as String),
      timeSpent: json['time_spent'] as int,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'quiz_id': quizId,
      'student_id': studentId,
      'course_id': courseId,
      'answers': answers.map((a) => a.toJson()).toList(),
      'score': score,
      'total_points': totalPoints,
      'submitted_at': submittedAt.toIso8601String(),
      'time_spent': timeSpent,
    };
  }
}

class QuizAnswer {
  final String questionId;
  final List<String> selectedAnswers;
  final bool isCorrect;
  final int pointsEarned;

  QuizAnswer({
    required this.questionId,
    required this.selectedAnswers,
    required this.isCorrect,
    required this.pointsEarned,
  });

  factory QuizAnswer.fromJson(Map<String, dynamic> json) {
    return QuizAnswer(
      questionId: json['question_id'] as String,
      selectedAnswers: List<String>.from(json['selected_answers']),
      isCorrect: json['is_correct'] as bool,
      pointsEarned: json['points_earned'] as int,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'question_id': questionId,
      'selected_answers': selectedAnswers,
      'is_correct': isCorrect,
      'points_earned': pointsEarned,
    };
  }
}
