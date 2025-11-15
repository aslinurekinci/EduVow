import '../models/progress_model.dart';
import 'firebase_service.dart';

class ProgressService {
  // Get user progress for a course
  Future<UserProgress?> getUserProgress(String userId, String courseId) async {
    try {
      final snapshot = await FirebaseService.userProgressCollection
          .where('userId', isEqualTo: userId)
          .where('courseId', isEqualTo: courseId)
          .limit(1)
          .get();
      
      if (snapshot.docs.isNotEmpty) {
        final doc = snapshot.docs.first;
        return UserProgress.fromMap({
          'id': doc.id,
          ...doc.data() as Map<String, dynamic>,
        });
      }
      return null;
    } catch (e) {
      throw Exception('İlerleme alınamadı: $e');
    }
  }
  
  // Get all user progress
  Future<List<UserProgress>> getAllUserProgress(String userId) async {
    try {
      final snapshot = await FirebaseService.userProgressCollection
          .where('userId', isEqualTo: userId)
          .orderBy('lastAccessedAt', descending: true)
          .get();
      
      return snapshot.docs
          .map((doc) => UserProgress.fromMap({
                'id': doc.id,
                ...doc.data() as Map<String, dynamic>,
              }))
          .toList();
    } catch (e) {
      throw Exception('İlerlemeler alınamadı: $e');
    }
  }
  
  // Initialize or update course progress
  Future<UserProgress> initializeCourseProgress({
    required String userId,
    required String courseId,
    required String courseTitle,
    required int totalLessons,
  }) async {
    try {
      final existing = await getUserProgress(userId, courseId);
      
      if (existing != null) {
        return existing;
      }
      
      final progress = UserProgress(
        id: FirebaseService.generateId(),
        userId: userId,
        courseId: courseId,
        courseTitle: courseTitle,
        status: 'in_progress',
        totalLessons: totalLessons,
        startedAt: DateTime.now(),
        lastAccessedAt: DateTime.now(),
      );
      
      await FirebaseService.userProgressCollection
          .doc(progress.id)
          .set(progress.toMap());
      
      return progress;
    } catch (e) {
      throw Exception('İlerleme başlatılamadı: $e');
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
      final progress = await getUserProgress(userId, courseId);
      
      if (progress == null) {
        throw Exception('İlerleme bulunamadı');
      }
      
      final lessonProgress = progress.lessonProgress[lessonId] ?? 
          LessonProgress(lessonId: lessonId);
      
      final updatedLessonProgress = lessonProgress.copyWith(
        isCompleted: isCompleted,
        watchTime: watchTime ?? lessonProgress.watchTime,
        completedAt: isCompleted ? DateTime.now() : lessonProgress.completedAt,
        lastAccessedAt: DateTime.now(),
      );
      
      final updatedLessonProgressMap = Map<String, LessonProgress>.from(
        progress.lessonProgress,
      );
      updatedLessonProgressMap[lessonId] = updatedLessonProgress;
      
      final completedLessons = updatedLessonProgressMap.values
          .where((lp) => lp.isCompleted)
          .length;
      
      final newStatus = completedLessons == progress.totalLessons
          ? 'completed'
          : (completedLessons > 0 ? 'in_progress' : 'not_started');
      
      final updatedProgress = progress.copyWith(
        completedLessons: completedLessons,
        status: newStatus,
        completedAt: newStatus == 'completed' ? DateTime.now() : progress.completedAt,
        lastAccessedAt: DateTime.now(),
        lessonProgress: updatedLessonProgressMap,
      );
      
      await FirebaseService.userProgressCollection
          .doc(progress.id)
          .update(updatedProgress.toMap());
    } catch (e) {
      throw Exception('Ders ilerlemesi güncellenemedi: $e');
    }
  }
  
  // Update last accessed
  Future<void> updateLastAccessed(String userId, String courseId) async {
    try {
      final progress = await getUserProgress(userId, courseId);
      
      if (progress != null) {
        await FirebaseService.userProgressCollection
            .doc(progress.id)
            .update({
          'lastAccessedAt': DateTime.now().toIso8601String(),
        });
      }
    } catch (e) {
      // Silently fail
    }
  }
}

