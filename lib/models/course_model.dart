import '../utils/constants.dart';

class CourseModel {
  final String id;
  final String title;
  final String description;
  final String categoryId;
  final String categoryName;
  final String? imageUrl;
  final String level; // Başlangıç, Orta, İleri
  final int totalLessons;
  final int totalDuration; // minutes
  final double rating;
  final int ratingCount;
  final bool isFeatured;
  final DateTime createdAt;
  final DateTime? updatedAt;
  final List<String> tags;
  
  CourseModel({
    required this.id,
    required this.title,
    required this.description,
    required this.categoryId,
    required this.categoryName,
    this.imageUrl,
    required this.level,
    this.totalLessons = 0,
    this.totalDuration = 0,
    this.rating = 0.0,
    this.ratingCount = 0,
    this.isFeatured = false,
    required this.createdAt,
    this.updatedAt,
    this.tags = const [],
  });
  
  // Convert to Map for Firestore
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'categoryId': categoryId,
      'categoryName': categoryName,
      'imageUrl': imageUrl,
      'level': level,
      'totalLessons': totalLessons,
      'totalDuration': totalDuration,
      'rating': rating,
      'ratingCount': ratingCount,
      'isFeatured': isFeatured,
      'createdAt': createdAt.toIso8601String(),
      'updatedAt': updatedAt?.toIso8601String(),
      'tags': tags,
    };
  }
  
  // Create from Firestore Map
  factory CourseModel.fromMap(Map<String, dynamic> map) {
    return CourseModel(
      id: map['id'] ?? '',
      title: map['title'] ?? '',
      description: map['description'] ?? '',
      categoryId: map['categoryId'] ?? '',
      categoryName: map['categoryName'] ?? '',
      imageUrl: map['imageUrl'],
      level: map['level'] ?? AppConstants.levelBeginner,
      totalLessons: map['totalLessons'] ?? 0,
      totalDuration: map['totalDuration'] ?? 0,
      rating: (map['rating'] ?? 0.0).toDouble(),
      ratingCount: map['ratingCount'] ?? 0,
      isFeatured: map['isFeatured'] ?? false,
      createdAt: map['createdAt'] != null 
          ? DateTime.parse(map['createdAt']) 
          : DateTime.now(),
      updatedAt: map['updatedAt'] != null 
          ? DateTime.parse(map['updatedAt']) 
          : null,
      tags: List<String>.from(map['tags'] ?? []),
    );
  }
  
  CourseModel copyWith({
    String? id,
    String? title,
    String? description,
    String? categoryId,
    String? categoryName,
    String? imageUrl,
    String? level,
    int? totalLessons,
    int? totalDuration,
    double? rating,
    int? ratingCount,
    bool? isFeatured,
    DateTime? createdAt,
    DateTime? updatedAt,
    List<String>? tags,
  }) {
    return CourseModel(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      categoryId: categoryId ?? this.categoryId,
      categoryName: categoryName ?? this.categoryName,
      imageUrl: imageUrl ?? this.imageUrl,
      level: level ?? this.level,
      totalLessons: totalLessons ?? this.totalLessons,
      totalDuration: totalDuration ?? this.totalDuration,
      rating: rating ?? this.rating,
      ratingCount: ratingCount ?? this.ratingCount,
      isFeatured: isFeatured ?? this.isFeatured,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      tags: tags ?? this.tags,
    );
  }
}

