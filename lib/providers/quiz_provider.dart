import 'package:flutter/foundation.dart';
import '../models/quiz.dart';

class QuizProvider with ChangeNotifier {
  List<Quiz> _quizzes = [];
  List<QuizSubmission> _submissions = [];
  bool _isLoading = false;

  List<Quiz> get quizzes => _quizzes;
  List<QuizSubmission> get submissions => _submissions;
  bool get isLoading => _isLoading;

  // Initialize with sample data
  void initializeSampleData() {
    _quizzes = [
      Quiz(
        id: '1',
        title: 'Field Tactics Quiz',
        courseId: '1',
        createdAt: DateTime.now().subtract(const Duration(days: 10)),
        questions: [
          Question(
            id: '1',
            text: 'What is the primary purpose of a wedge formation?',
            options: [
              Option(id: 'A', text: 'To maximize frontal firepower'),
              Option(id: 'B', text: 'To minimize detection from air'),
              Option(id: 'C', text: 'To provide all-around security'),
              Option(id: 'D', text: 'To move silently at night'),
            ],
            correctAnswerId: 'C',
          ),
        ],
      ),
    ];

    _submissions = [
      QuizSubmission(
        id: '1',
        quizId: '1',
        studentId: '1',
        studentName: 'John Doe',
        submittedAt: DateTime.now().subtract(const Duration(minutes: 2)),
        score: 0.0,
        status: SubmissionStatus.pending,
        answers: [Answer(questionId: '1', selectedOptionId: 'C')],
      ),
    ];
    notifyListeners();
  }

  void addQuiz(Quiz quiz) {
    _quizzes.add(quiz);
    notifyListeners();
  }

  void updateQuiz(Quiz updatedQuiz) {
    final index = _quizzes.indexWhere((quiz) => quiz.id == updatedQuiz.id);
    if (index != -1) {
      _quizzes[index] = updatedQuiz;
      notifyListeners();
    }
  }

  void deleteQuiz(String quizId) {
    _quizzes.removeWhere((quiz) => quiz.id == quizId);
    notifyListeners();
  }

  Quiz? getQuizById(String id) {
    try {
      return _quizzes.firstWhere((quiz) => quiz.id == id);
    } catch (e) {
      return null;
    }
  }

  List<Quiz> getQuizzesByCourse(String courseId) {
    return _quizzes.where((quiz) => quiz.courseId == courseId).toList();
  }

  void addSubmission(QuizSubmission submission) {
    _submissions.add(submission);
    notifyListeners();
  }

  void updateSubmission(QuizSubmission updatedSubmission) {
    final index = _submissions.indexWhere(
      (submission) => submission.id == updatedSubmission.id,
    );
    if (index != -1) {
      _submissions[index] = updatedSubmission;
      notifyListeners();
    }
  }

  List<QuizSubmission> getPendingSubmissions() {
    return _submissions
        .where((submission) => submission.status == SubmissionStatus.pending)
        .toList();
  }

  void setLoading(bool loading) {
    _isLoading = loading;
    notifyListeners();
  }
}
