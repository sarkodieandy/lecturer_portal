import 'package:flutter/foundation.dart';
import '../models/activity.dart';

class ActivityProvider with ChangeNotifier {
  List<Activity> _activities = [];
  bool _isLoading = false;

  List<Activity> get activities => _activities;
  bool get isLoading => _isLoading;

  // Initialize with sample data
  void initializeSampleData() {
    _activities = [
      Activity(
        id: '1',
        title: 'New submission: Field Tactics Quiz',
        description: 'A student has submitted their quiz for review',
        type: ActivityType.quizSubmission,
        timestamp: DateTime.now().subtract(const Duration(minutes: 2)),
        courseId: '1',
        studentId: '1',
      ),
      Activity(
        id: '2',
        title: 'Cadet Ama Owusu completed Logistics 101',
        description: 'Student has successfully completed the course',
        type: ActivityType.courseCompletion,
        timestamp: DateTime.now().subtract(const Duration(hours: 1)),
        courseId: '3',
        studentId: '1',
      ),
      Activity(
        id: '3',
        title: 'New forum post in Peacekeeping Operations',
        description: 'Discussion about recent peacekeeping missions',
        type: ActivityType.forumPost,
        timestamp: DateTime.now().subtract(const Duration(hours: 3)),
        courseId: '2',
      ),
      Activity(
        id: '4',
        title: 'Certificate approval requested: K. Mensah',
        description: 'Student has requested certificate approval',
        type: ActivityType.certificateRequest,
        timestamp: DateTime.now(),
        courseId: '1',
        studentId: '2',
        isUrgent: true,
      ),
    ];
    notifyListeners();
  }

  void addActivity(Activity activity) {
    _activities.insert(0, activity); // Add to beginning for recent first
    notifyListeners();
  }

  void removeActivity(String activityId) {
    _activities.removeWhere((activity) => activity.id == activityId);
    notifyListeners();
  }

  List<Activity> getRecentActivities({int limit = 10}) {
    final sortedActivities = List<Activity>.from(_activities);
    sortedActivities.sort((a, b) => b.timestamp.compareTo(a.timestamp));
    return sortedActivities.take(limit).toList();
  }

  List<Activity> getUrgentActivities() {
    return _activities.where((activity) => activity.isUrgent).toList();
  }

  int getUnreadCount() {
    return _activities.length; // In a real app, you'd track read status
  }

  void setLoading(bool loading) {
    _isLoading = loading;
    notifyListeners();
  }
}
