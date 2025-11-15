class QuizQuestion {
  final String id;
  final String question;
  final List<String> options;
  final int correctAnswerIndex;
  final String? explanation;
  
  QuizQuestion({
    required this.id,
    required this.question,
    required this.options,
    required this.correctAnswerIndex,
    this.explanation,
  });
  
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'question': question,
      'options': options,
      'correctAnswerIndex': correctAnswerIndex,
      'explanation': explanation,
    };
  }
  
  factory QuizQuestion.fromMap(Map<String, dynamic> map) {
    return QuizQuestion(
      id: map['id'] ?? '',
      question: map['question'] ?? '',
      options: List<String>.from(map['options'] ?? []),
      correctAnswerIndex: map['correctAnswerIndex'] ?? 0,
      explanation: map['explanation'],
    );
  }
}

class QuizModel {
  final String id;
  final String lessonId;
  final String courseId;
  final String title;
  final String description;
  final List<QuizQuestion> questions;
  final int passingScore; // Percentage
  final DateTime createdAt;
  
  QuizModel({
    required this.id,
    required this.lessonId,
    required this.courseId,
    required this.title,
    required this.description,
    required this.questions,
    this.passingScore = 70,
    required this.createdAt,
  });
  
  int get totalQuestions => questions.length;
  int get totalPoints => questions.length;
  
  // Convert to Map for Firestore
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'lessonId': lessonId,
      'courseId': courseId,
      'title': title,
      'description': description,
      'questions': questions.map((q) => q.toMap()).toList(),
      'passingScore': passingScore,
      'createdAt': createdAt.toIso8601String(),
    };
  }
  
  // Create from Firestore Map
  factory QuizModel.fromMap(Map<String, dynamic> map) {
    return QuizModel(
      id: map['id'] ?? '',
      lessonId: map['lessonId'] ?? '',
      courseId: map['courseId'] ?? '',
      title: map['title'] ?? '',
      description: map['description'] ?? '',
      questions: (map['questions'] as List<dynamic>?)
          ?.map((q) => QuizQuestion.fromMap(q as Map<String, dynamic>))
          .toList() ?? [],
      passingScore: map['passingScore'] ?? 70,
      createdAt: map['createdAt'] != null 
          ? DateTime.parse(map['createdAt']) 
          : DateTime.now(),
    );
  }
  
  QuizModel copyWith({
    String? id,
    String? lessonId,
    String? courseId,
    String? title,
    String? description,
    List<QuizQuestion>? questions,
    int? passingScore,
    DateTime? createdAt,
  }) {
    return QuizModel(
      id: id ?? this.id,
      lessonId: lessonId ?? this.lessonId,
      courseId: courseId ?? this.courseId,
      title: title ?? this.title,
      description: description ?? this.description,
      questions: questions ?? this.questions,
      passingScore: passingScore ?? this.passingScore,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}

