import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/category_model.dart';
import '../models/course_model.dart';
import '../models/lesson_model.dart';
import '../utils/demo_data.dart';
import '../utils/constants.dart';
import 'firebase_service.dart';

class DemoDataService {
  // Check if demo data exists
  static Future<bool> hasDemoData() async {
    try {
      final categoriesSnapshot = await FirebaseService.categoriesCollection
          .limit(1)
          .get();
      return categoriesSnapshot.docs.isNotEmpty;
    } catch (e) {
      return false;
    }
  }

  // Add demo data to Firestore
  static Future<void> addDemoData({bool force = false}) async {
    try {
      // Check if data already exists (unless force is true)
      if (!force && await hasDemoData()) {
        print('Demo data already exists, skipping...');
        return;
      }

      print('Adding demo categories...');
      final categories = DemoData.getDemoCategories();
      for (var category in categories) {
        try {
          await FirebaseService.categoriesCollection
              .doc(category.id)
              .set(category.toMap());
          print('✓ Category added: ${category.name}');
        } catch (e) {
          print('✗ Failed to add category: ${category.name} - $e');
        }
      }

      print('Adding demo courses...');
      final courses = DemoData.getDemoCourses();
      for (var course in courses) {
        try {
          await FirebaseService.coursesCollection
              .doc(course.id)
              .set(course.toMap());
          print('✓ Course added: ${course.title}');

          // Add lessons for this course
          final lessons = DemoData.getDemoLessonsForCourse(course.id);
          for (var lesson in lessons) {
            try {
              await FirebaseService.lessonsCollection(course.id)
                  .doc(lesson.id)
                  .set(lesson.toMap());
              print('  ✓ Lesson added: ${lesson.title}');
            } catch (e) {
              print('  ✗ Failed to add lesson: ${lesson.title} - $e');
            }
          }
        } catch (e) {
          print('✗ Failed to add course: ${course.title} - $e');
        }
      }

      print('✓ Demo data added successfully!');
    } catch (e) {
      print('Error adding demo data: $e');
      rethrow;
    }
  }
}

