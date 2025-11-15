import 'package:flutter/foundation.dart';
import '../models/progress_model.dart';
import '../services/progress_service.dart';

class ProgressProvider with ChangeNotifier {
  final ProgressService _progressService = ProgressService();
  
  List<UserProgress> _allProgress = [];
  bool _isLoading = false;
  String? _errorMessage;
  
  List<UserProgress> get allProgress => _allProgress;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;
  
  // Get completed courses
  List<UserProgress> get completedCourses =>
      _allProgress.where((p) => p.isCompleted).toList();
  
  // Get in-progress courses
  List<UserProgress> get inProgressCourses =>
      _allProgress.where((p) => p.isInProgress).toList();
  
  // Calculate overall progress
  double get overallProgress {
    if (_allProgress.isEmpty) return 0.0;
    
    double totalProgress = 0.0;
    for (var progress in _allProgress) {
      totalProgress += progress.progressPercentage;
    }
    
    return totalProgress / _allProgress.length;
  }
  
  // Load all user progress
  Future<void> loadAllProgress(String userId) async {
    try {
      _isLoading = true;
      _errorMessage = null;
      notifyListeners();
      
      _allProgress = await _progressService.getAllUserProgress(userId);
      
      _isLoading = false;
      notifyListeners();
    } catch (e) {
      _isLoading = false;
      _errorMessage = e.toString();
      notifyListeners();
    }
  }
  
  // Get progress for a specific course
  Future<UserProgress?> getCourseProgress(
    String userId,
    String courseId,
  ) async {
    try {
      return await _progressService.getUserProgress(userId, courseId);
    } catch (e) {
      _errorMessage = e.toString();
      notifyListeners();
      return null;
    }
  }
  
  // Initialize course progress
  Future<UserProgress> initializeCourseProgress({
    required String userId,
    required String courseId,
    required String courseTitle,
    required int totalLessons,
  }) async {
    try {
      final progress = await _progressService.initializeCourseProgress(
        userId: userId,
        courseId: courseId,
        courseTitle: courseTitle,
        totalLessons: totalLessons,
      );
      
      // Refresh all progress
      await loadAllProgress(userId);
      
      return progress;
    } catch (e) {
      _errorMessage = e.toString();
      notifyListeners();
      rethrow;
    }
  }
  
  // Update lesson progress
  Future<void> updateLessonProgress({
    required String userId,
    required String courseId,
    required String lessonId,
    required bool isCompleted,
    int? watchTime,
  }) async {
    try {
      await _progressService.updateLessonProgress(
        userId: userId,
        courseId: courseId,
        lessonId: lessonId,
        isCompleted: isCompleted,
        watchTime: watchTime,
      );
      
      // Refresh all progress
      await loadAllProgress(userId);
    } catch (e) {
      _errorMessage = e.toString();
      notifyListeners();
    }
  }
  
  void clearError() {
    _errorMessage = null;
    notifyListeners();
  }
}

