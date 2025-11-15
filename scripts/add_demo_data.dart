import 'dart:io';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_core/firebase_core.dart';
import '../lib/utils/demo_data.dart';
import '../lib/utils/constants.dart';

void main() async {
  print('Firebase başlatılıyor...');
  await Firebase.initializeApp();
  
  final firestore = FirebaseFirestore.instance;
  
  print('Demo kategoriler ekleniyor...');
  final categories = DemoData.getDemoCategories();
  for (var category in categories) {
    try {
      await firestore
          .collection(AppConstants.categoriesCollection)
          .doc(category.id)
          .set(category.toMap());
      print('✓ Kategori eklendi: ${category.name}');
    } catch (e) {
      print('✗ Kategori eklenemedi: ${category.name} - $e');
    }
  }
  
  print('\nDemo eğitimler ekleniyor...');
  final courses = DemoData.getDemoCourses();
  for (var course in courses) {
    try {
      await firestore
          .collection(AppConstants.coursesCollection)
          .doc(course.id)
          .set(course.toMap());
      print('✓ Eğitim eklendi: ${course.title}');
      
      // Dersleri ekle
      final lessons = DemoData.getDemoLessonsForCourse(course.id);
      for (var lesson in lessons) {
        try {
          await firestore
              .collection(AppConstants.coursesCollection)
              .doc(course.id)
              .collection(AppConstants.lessonsCollection)
              .doc(lesson.id)
              .set(lesson.toMap());
          print('  ✓ Ders eklendi: ${lesson.title}');
        } catch (e) {
          print('  ✗ Ders eklenemedi: ${lesson.title} - $e');
        }
      }
    } catch (e) {
      print('✗ Eğitim eklenemedi: ${course.title} - $e');
    }
  }
  
  print('\n✓ Demo veriler başarıyla eklendi!');
  exit(0);
}

