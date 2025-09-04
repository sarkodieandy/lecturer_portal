class Quiz {
  final String id;
  final String title;
  final String courseId;
  final List<Question> questions;
  final DateTime createdAt;
  final DateTime? dueDate;
  final int timeLimit; // in minutes
  final bool isPublished;

  Quiz({
    required this.id,
    required this.title,
    required this.courseId,
    required this.questions,
    required this.createdAt,
    this.dueDate,
    this.timeLimit = 60,
    this.isPublished = false,
  });
}

class Question {
  final String id;
  final String text;
  final List<Option> options;
  final String correctAnswerId;
  final QuestionType type;

  Question({
    required this.id,
    required this.text,
    required this.options,
    required this.correctAnswerId,
    this.type = QuestionType.multipleChoice,
  });
}

class Option {
  final String id;
  final String text;

  Option({required this.id, required this.text});
}

enum QuestionType { multipleChoice, trueFalse, shortAnswer }

class QuizSubmission {
  final String id;
  final String quizId;
  final String studentId;
  final String studentName;
  final List<Answer> answers;
  final double score;
  final DateTime submittedAt;
  final SubmissionStatus status;

  QuizSubmission({
    required this.id,
    required this.quizId,
    required this.studentId,
    required this.studentName,
    required this.answers,
    required this.score,
    required this.submittedAt,
    required this.status,
  });
}

class Answer {
  final String questionId;
  final String selectedOptionId;
  final String? textAnswer;

  Answer({
    required this.questionId,
    required this.selectedOptionId,
    this.textAnswer,
  });
}

enum SubmissionStatus { pending, graded, returned }
