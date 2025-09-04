class Course {
  final String id;
  final String title;
  final String description;
  final String category;
  final String coverImage;
  final CourseStatus status;
  final int enrolledStudents;
  final String instructorId;
  final DateTime createdAt;
  final DateTime? updatedAt;
  final List<String> lessonMaterials;
  final List<LessonModule> modules;
  final List<Quiz> quizzes;

  Course({
    required this.id,
    required this.title,
    required this.description,
    required this.category,
    required this.coverImage,
    required this.status,
    required this.enrolledStudents,
    required this.instructorId,
    required this.createdAt,
    this.updatedAt,
    this.lessonMaterials = const [],
    this.modules = const [],
    this.quizzes = const [],
  });

  Course copyWith({
    String? id,
    String? title,
    String? description,
    String? category,
    String? coverImage,
    CourseStatus? status,
    int? enrolledStudents,
    String? instructorId,
    DateTime? createdAt,
    DateTime? updatedAt,
    List<String>? lessonMaterials,
    List<LessonModule>? modules,
    List<Quiz>? quizzes,
  }) {
    return Course(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      category: category ?? this.category,
      coverImage: coverImage ?? this.coverImage,
      status: status ?? this.status,
      enrolledStudents: enrolledStudents ?? this.enrolledStudents,
      instructorId: instructorId ?? this.instructorId,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      lessonMaterials: lessonMaterials ?? this.lessonMaterials,
      modules: modules ?? this.modules,
      quizzes: quizzes ?? this.quizzes,
    );
  }
}

enum CourseStatus { draft, active, archived }

class LessonModule {
  final String id;
  final String title;
  final List<LessonContent> contents;

  LessonModule({required this.id, required this.title, required this.contents});
}

class LessonContent {
  final String id;
  final String title;
  final ContentType type;
  final String filePath;
  final Duration? duration;

  LessonContent({
    required this.id,
    required this.title,
    required this.type,
    required this.filePath,
    this.duration,
  });
}

enum ContentType { video, pdf, document, image }

class Quiz {
  final String id;
  final String title;
  final String description;
  final String courseId;
  final String lessonId;
  final List<QuizQuestion> questions;
  final int timeLimit; // in minutes
  final int passingScore; // percentage
  final DateTime createdAt;
  final DateTime? updatedAt;

  Quiz({
    required this.id,
    required this.title,
    required this.description,
    required this.courseId,
    required this.lessonId,
    required this.questions,
    required this.timeLimit,
    required this.passingScore,
    required this.createdAt,
    this.updatedAt,
  });

  factory Quiz.fromJson(Map<String, dynamic> json) {
    return Quiz(
      id: json['id'] as String,
      title: json['title'] as String,
      description: json['description'] as String,
      courseId: json['course_id'] as String,
      lessonId: json['lesson_id'] as String,
      questions: (json['questions'] as List)
          .map((q) => QuizQuestion.fromJson(q))
          .toList(),
      timeLimit: json['time_limit'] as int,
      passingScore: json['passing_score'] as int,
      createdAt: DateTime.parse(json['created_at'] as String),
      updatedAt: json['updated_at'] != null
          ? DateTime.parse(json['updated_at'] as String)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'course_id': courseId,
      'lesson_id': lessonId,
      'questions': questions.map((q) => q.toJson()).toList(),
      'time_limit': timeLimit,
      'passing_score': passingScore,
      'created_at': createdAt.toIso8601String(),
      'updated_at': updatedAt?.toIso8601String(),
    };
  }
}

class QuizQuestion {
  final String id;
  final String question;
  final QuestionType type;
  final List<String> options;
  final List<String> correctAnswers;
  final int points;

  QuizQuestion({
    required this.id,
    required this.question,
    required this.type,
    required this.options,
    required this.correctAnswers,
    required this.points,
  });

  factory QuizQuestion.fromJson(Map<String, dynamic> json) {
    return QuizQuestion(
      id: json['id'] as String,
      question: json['question'] as String,
      type: QuestionType.values.firstWhere(
        (e) => e.toString() == 'QuestionType.${json['type']}',
      ),
      options: List<String>.from(json['options']),
      correctAnswers: List<String>.from(json['correct_answers']),
      points: json['points'] as int,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'question': question,
      'type': type.toString().split('.').last,
      'options': options,
      'correct_answers': correctAnswers,
      'points': points,
    };
  }
}

enum QuestionType { multipleChoice, trueFalse, shortAnswer }
