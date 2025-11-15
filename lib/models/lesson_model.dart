class LessonModel {
  final String id;
  final String courseId;
  final String title;
  final String description;
  final String type; // 'video', 'text', 'quiz'
  final int order;
  final String? videoUrl;
  final String? content; // Text content for text lessons
  final int duration; // minutes
  final bool isFree;
  final DateTime createdAt;
  
  LessonModel({
    required this.id,
    required this.courseId,
    required this.title,
    required this.description,
    required this.type,
    required this.order,
    this.videoUrl,
    this.content,
    this.duration = 0,
    this.isFree = true,
    required this.createdAt,
  });
  
  bool get isVideo => type == 'video';
  bool get isText => type == 'text';
  bool get isQuiz => type == 'quiz';
  
  // Convert to Map for Firestore
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'courseId': courseId,
      'title': title,
      'description': description,
      'type': type,
      'order': order,
      'videoUrl': videoUrl,
      'content': content,
      'duration': duration,
      'isFree': isFree,
      'createdAt': createdAt.toIso8601String(),
    };
  }
  
  // Create from Firestore Map
  factory LessonModel.fromMap(Map<String, dynamic> map) {
    return LessonModel(
      id: map['id'] ?? '',
      courseId: map['courseId'] ?? '',
      title: map['title'] ?? '',
      description: map['description'] ?? '',
      type: map['type'] ?? 'text',
      order: map['order'] ?? 0,
      videoUrl: map['videoUrl'],
      content: map['content'],
      duration: map['duration'] ?? 0,
      isFree: map['isFree'] ?? true,
      createdAt: map['createdAt'] != null 
          ? DateTime.parse(map['createdAt']) 
          : DateTime.now(),
    );
  }
  
  LessonModel copyWith({
    String? id,
    String? courseId,
    String? title,
    String? description,
    String? type,
    int? order,
    String? videoUrl,
    String? content,
    int? duration,
    bool? isFree,
    DateTime? createdAt,
  }) {
    return LessonModel(
      id: id ?? this.id,
      courseId: courseId ?? this.courseId,
      title: title ?? this.title,
      description: description ?? this.description,
      type: type ?? this.type,
      order: order ?? this.order,
      videoUrl: videoUrl ?? this.videoUrl,
      content: content ?? this.content,
      duration: duration ?? this.duration,
      isFree: isFree ?? this.isFree,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}

