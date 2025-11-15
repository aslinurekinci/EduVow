import '../models/course_model.dart';
import 'course_service.dart';

class SearchService {
  final CourseService _courseService = CourseService();
  
  // Search courses
  Future<List<CourseModel>> searchCourses(String query) async {
    if (query.isEmpty) {
      return await _courseService.getCourses();
    }
    return await _courseService.searchCourses(query);
  }
  
  // Filter courses by category
  Future<List<CourseModel>> filterByCategory(String categoryId) async {
    return await _courseService.getCourses(categoryId: categoryId);
  }
  
  // Filter courses by level
  Future<List<CourseModel>> filterByLevel(String level) async {
    return await _courseService.getCourses(level: level);
  }
  
  // Filter courses by category and level
  Future<List<CourseModel>> filterCourses({
    String? categoryId,
    String? level,
  }) async {
    return await _courseService.getCourses(
      categoryId: categoryId,
      level: level,
    );
  }
}

