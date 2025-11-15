class CategoryModel {
  final String id;
  final String name;
  final String description;
  final String? imageUrl;
  final String iconName; // Icon identifier
  final int courseCount;
  final DateTime createdAt;
  
  CategoryModel({
    required this.id,
    required this.name,
    required this.description,
    this.imageUrl,
    required this.iconName,
    this.courseCount = 0,
    required this.createdAt,
  });
  
  // Convert to Map for Firestore
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'description': description,
      'imageUrl': imageUrl,
      'iconName': iconName,
      'courseCount': courseCount,
      'createdAt': createdAt.toIso8601String(),
    };
  }
  
  // Create from Firestore Map
  factory CategoryModel.fromMap(Map<String, dynamic> map) {
    return CategoryModel(
      id: map['id'] ?? '',
      name: map['name'] ?? '',
      description: map['description'] ?? '',
      imageUrl: map['imageUrl'],
      iconName: map['iconName'] ?? 'category',
      courseCount: map['courseCount'] ?? 0,
      createdAt: map['createdAt'] != null 
          ? DateTime.parse(map['createdAt']) 
          : DateTime.now(),
    );
  }
  
  CategoryModel copyWith({
    String? id,
    String? name,
    String? description,
    String? imageUrl,
    String? iconName,
    int? courseCount,
    DateTime? createdAt,
  }) {
    return CategoryModel(
      id: id ?? this.id,
      name: name ?? this.name,
      description: description ?? this.description,
      imageUrl: imageUrl ?? this.imageUrl,
      iconName: iconName ?? this.iconName,
      courseCount: courseCount ?? this.courseCount,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}

