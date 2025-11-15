import 'package:flutter/foundation.dart';
import '../models/category_model.dart';
import '../models/course_model.dart';
import '../services/course_service.dart';

class CourseProvider with ChangeNotifier {
  final CourseService _courseService = CourseService();
  
  List<CategoryModel> _categories = [];
  List<CourseModel> _courses = [];
  List<CourseModel> _featuredCourses = [];
  
  bool _isLoadingCategories = false;
  bool _isLoadingCourses = false;
  bool _isLoadingFeaturedCourses = false;
  String? _errorMessage;
  
  // Getters
  List<CategoryModel> get categories => _categories;
  List<CourseModel> get courses => _courses;
  List<CourseModel> get featuredCourses => _featuredCourses;
  
  bool get isLoadingCategories => _isLoadingCategories;
  bool get isLoadingCourses => _isLoadingCourses;
  bool get isLoadingFeaturedCourses => _isLoadingFeaturedCourses;
  String? get errorMessage => _errorMessage;
  
  // Load categories
  Future<void> loadCategories() async {
    try {
      _isLoadingCategories = true;
      _errorMessage = null;
      notifyListeners();
      
      _categories = await _courseService.getCategories();
      
      _isLoadingCategories = false;
      notifyListeners();
    } catch (e) {
      _isLoadingCategories = false;
      _errorMessage = e.toString();
      notifyListeners();
    }
  }
  
  // Load courses
  Future<void> loadCourses({
    String? categoryId,
    bool? featured,
    String? level,
  }) async {
    try {
      _isLoadingCourses = true;
      _errorMessage = null;
      notifyListeners();
      
      _courses = await _courseService.getCourses(
        categoryId: categoryId,
        featured: featured,
        level: level,
      );
      
      _isLoadingCourses = false;
      notifyListeners();
    } catch (e) {
      _isLoadingCourses = false;
      _errorMessage = e.toString();
      notifyListeners();
    }
  }
  
  // Load featured courses
  Future<void> loadFeaturedCourses() async {
    try {
      _isLoadingFeaturedCourses = true;
      _errorMessage = null;
      notifyListeners();
      
      _featuredCourses = await _courseService.getCourses(featured: true);
      
      _isLoadingFeaturedCourses = false;
      notifyListeners();
    } catch (e) {
      _isLoadingFeaturedCourses = false;
      _errorMessage = e.toString();
      notifyListeners();
    }
  }
  
  // Get course by ID
  Future<CourseModel?> getCourseById(String courseId) async {
    try {
      return await _courseService.getCourseById(courseId);
    } catch (e) {
      _errorMessage = e.toString();
      notifyListeners();
      return null;
    }
  }
  
  void clearError() {
    _errorMessage = null;
    notifyListeners();
  }
}

