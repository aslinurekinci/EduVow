import '../utils/constants.dart';

class UserProgress {
  final String id;
  final String userId;
  final String courseId;
  final String courseTitle;
  final String status; // not_started, in_progress, completed
  final int completedLessons;
  final int totalLessons;
  final DateTime? startedAt;
  final DateTime? completedAt;
  final DateTime lastAccessedAt;
  final Map<String, LessonProgress> lessonProgress; // lessonId -> progress
  
  UserProgress({
    required this.id,
    required this.userId,
    required this.courseId,
    required this.courseTitle,
    required this.status,
    this.completedLessons = 0,
    this.totalLessons = 0,
    this.startedAt,
    this.completedAt,
    required this.lastAccessedAt,
    this.lessonProgress = const {},
  });
  
  double get progressPercentage {
    if (totalLessons == 0) return 0.0;
    return (completedLessons / totalLessons).clamp(0.0, 1.0);
  }
  
  bool get isCompleted => status == AppConstants.statusCompleted;
  bool get isInProgress => status == AppConstants.statusInProgress;
  bool get isNotStarted => status == AppConstants.statusNotStarted;
  
  // Convert to Map for Firestore
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'userId': userId,
      'courseId': courseId,
      'courseTitle': courseTitle,
      'status': status,
      'completedLessons': completedLessons,
      'totalLessons': totalLessons,
      'startedAt': startedAt?.toIso8601String(),
      'completedAt': completedAt?.toIso8601String(),
      'lastAccessedAt': lastAccessedAt.toIso8601String(),
      'lessonProgress': lessonProgress.map(
        (key, value) => MapEntry(key, value.toMap()),
      ),
    };
  }
  
  // Create from Firestore Map
  factory UserProgress.fromMap(Map<String, dynamic> map) {
    final lessonProgressMap = map['lessonProgress'] as Map<String, dynamic>? ?? {};
    return UserProgress(
      id: map['id'] ?? '',
      userId: map['userId'] ?? '',
      courseId: map['courseId'] ?? '',
      courseTitle: map['courseTitle'] ?? '',
      status: map['status'] ?? AppConstants.statusNotStarted,
      completedLessons: map['completedLessons'] ?? 0,
      totalLessons: map['totalLessons'] ?? 0,
      startedAt: map['startedAt'] != null 
          ? DateTime.parse(map['startedAt']) 
          : null,
      completedAt: map['completedAt'] != null 
          ? DateTime.parse(map['completedAt']) 
          : null,
      lastAccessedAt: map['lastAccessedAt'] != null 
          ? DateTime.parse(map['lastAccessedAt']) 
          : DateTime.now(),
      lessonProgress: lessonProgressMap.map(
        (key, value) => MapEntry(
          key, 
          LessonProgress.fromMap(value as Map<String, dynamic>),
        ),
      ),
    );
  }
  
  UserProgress copyWith({
    String? id,
    String? userId,
    String? courseId,
    String? courseTitle,
    String? status,
    int? completedLessons,
    int? totalLessons,
    DateTime? startedAt,
    DateTime? completedAt,
    DateTime? lastAccessedAt,
    Map<String, LessonProgress>? lessonProgress,
  }) {
    return UserProgress(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      courseId: courseId ?? this.courseId,
      courseTitle: courseTitle ?? this.courseTitle,
      status: status ?? this.status,
      completedLessons: completedLessons ?? this.completedLessons,
      totalLessons: totalLessons ?? this.totalLessons,
      startedAt: startedAt ?? this.startedAt,
      completedAt: completedAt ?? this.completedAt,
      lastAccessedAt: lastAccessedAt ?? this.lastAccessedAt,
      lessonProgress: lessonProgress ?? this.lessonProgress,
    );
  }
}

class LessonProgress {
  final String lessonId;
  final bool isCompleted;
  final int watchTime; // seconds
  final DateTime? completedAt;
  final DateTime? lastAccessedAt;
  
  LessonProgress({
    required this.lessonId,
    this.isCompleted = false,
    this.watchTime = 0,
    this.completedAt,
    this.lastAccessedAt,
  });
  
  Map<String, dynamic> toMap() {
    return {
      'lessonId': lessonId,
      'isCompleted': isCompleted,
      'watchTime': watchTime,
      'completedAt': completedAt?.toIso8601String(),
      'lastAccessedAt': lastAccessedAt?.toIso8601String(),
    };
  }
  
  factory LessonProgress.fromMap(Map<String, dynamic> map) {
    return LessonProgress(
      lessonId: map['lessonId'] ?? '',
      isCompleted: map['isCompleted'] ?? false,
      watchTime: map['watchTime'] ?? 0,
      completedAt: map['completedAt'] != null 
          ? DateTime.parse(map['completedAt']) 
          : null,
      lastAccessedAt: map['lastAccessedAt'] != null 
          ? DateTime.parse(map['lastAccessedAt']) 
          : null,
    );
  }
  
  LessonProgress copyWith({
    String? lessonId,
    bool? isCompleted,
    int? watchTime,
    DateTime? completedAt,
    DateTime? lastAccessedAt,
  }) {
    return LessonProgress(
      lessonId: lessonId ?? this.lessonId,
      isCompleted: isCompleted ?? this.isCompleted,
      watchTime: watchTime ?? this.watchTime,
      completedAt: completedAt ?? this.completedAt,
      lastAccessedAt: lastAccessedAt ?? this.lastAccessedAt,
    );
  }
}

