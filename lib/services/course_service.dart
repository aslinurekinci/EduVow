import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/category_model.dart';
import '../models/course_model.dart';
import '../models/lesson_model.dart';
import 'firebase_service.dart';

class CourseService {
  // Get all categories
  Future<List<CategoryModel>> getCategories() async {
    try {
      final snapshot = await FirebaseService.categoriesCollection
          .orderBy('createdAt', descending: false)
          .get();
      
      return snapshot.docs
          .map((doc) => CategoryModel.fromMap({
                'id': doc.id,
                ...doc.data() as Map<String, dynamic>,
              }))
          .toList();
    } catch (e) {
      throw Exception('Kategoriler alınamadı: $e');
    }
  }
  
  // Get category by ID
  Future<CategoryModel?> getCategoryById(String categoryId) async {
    try {
      final doc = await FirebaseService.categoriesCollection
          .doc(categoryId)
          .get();
      
      if (doc.exists) {
        return CategoryModel.fromMap({
          'id': doc.id,
          ...doc.data() as Map<String, dynamic>,
        });
      }
      return null;
    } catch (e) {
      throw Exception('Kategori alınamadı: $e');
    }
  }
  
  // Get all courses
  Future<List<CourseModel>> getCourses({
    String? categoryId,
    bool? featured,
    String? level,
  }) async {
    try {
      Query query = FirebaseService.coursesCollection;
      
      if (categoryId != null) {
        query = query.where('categoryId', isEqualTo: categoryId);
      }
      
      if (featured != null) {
        query = query.where('isFeatured', isEqualTo: featured);
      }
      
      if (level != null) {
        query = query.where('level', isEqualTo: level);
      }
      
      final snapshot = await query
          .orderBy('createdAt', descending: true)
          .get();
      
      return snapshot.docs
          .map((doc) => CourseModel.fromMap({
                'id': doc.id,
                ...doc.data() as Map<String, dynamic>,
              }))
          .toList();
    } catch (e) {
      throw Exception('Eğitimler alınamadı: $e');
    }
  }
  
  // Get course by ID
  Future<CourseModel?> getCourseById(String courseId) async {
    try {
      final doc = await FirebaseService.coursesCollection.doc(courseId).get();
      
      if (doc.exists) {
        return CourseModel.fromMap({
          'id': doc.id,
          ...doc.data() as Map<String, dynamic>,
        });
      }
      return null;
    } catch (e) {
      throw Exception('Eğitim alınamadı: $e');
    }
  }
  
  // Get lessons for a course
  Future<List<LessonModel>> getLessons(String courseId) async {
    try {
      final snapshot = await FirebaseService.lessonsCollection(courseId)
          .orderBy('order', descending: false)
          .get();
      
      return snapshot.docs
          .map((doc) => LessonModel.fromMap({
                'id': doc.id,
                ...doc.data() as Map<String, dynamic>,
              }))
          .toList();
    } catch (e) {
      throw Exception('Dersler alınamadı: $e');
    }
  }
  
  // Get lesson by ID
  Future<LessonModel?> getLessonById(String courseId, String lessonId) async {
    try {
      final doc = await FirebaseService.lessonsCollection(courseId)
          .doc(lessonId)
          .get();
      
      if (doc.exists) {
        return LessonModel.fromMap({
          'id': doc.id,
          ...doc.data() as Map<String, dynamic>,
        });
      }
      return null;
    } catch (e) {
      throw Exception('Ders alınamadı: $e');
    }
  }
  
  // Search courses
  Future<List<CourseModel>> searchCourses(String query) async {
    try {
      final snapshot = await FirebaseService.coursesCollection.get();
      
      final allCourses = snapshot.docs
          .map((doc) => CourseModel.fromMap({
                'id': doc.id,
                ...doc.data() as Map<String, dynamic>,
              }))
          .toList();
      
      final lowerQuery = query.toLowerCase();
      return allCourses.where((course) {
        return course.title.toLowerCase().contains(lowerQuery) ||
            course.description.toLowerCase().contains(lowerQuery) ||
            course.tags.any((tag) => tag.toLowerCase().contains(lowerQuery));
      }).toList();
    } catch (e) {
      throw Exception('Arama yapılamadı: $e');
    }
  }
}

