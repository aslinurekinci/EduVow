import 'package:firebase_core/firebase_core.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_storage/firebase_storage.dart';
import '../utils/constants.dart';

class FirebaseService {
  static FirebaseFirestore get firestore => FirebaseFirestore.instance;
  static FirebaseAuth get auth => FirebaseAuth.instance;
  static FirebaseStorage get storage => FirebaseStorage.instance;
  
  // Initialize Firebase (should be called in main.dart)
  static Future<void> initialize() async {
    try {
      // Check if Firebase is already initialized
      if (Firebase.apps.isEmpty) {
        await Firebase.initializeApp();
      }
    } catch (e) {
      throw Exception('Firebase initialization failed: $e');
    }
  }
  
  // Collections
  static CollectionReference get usersCollection => 
      firestore.collection(AppConstants.usersCollection);
  
  static CollectionReference get categoriesCollection => 
      firestore.collection(AppConstants.categoriesCollection);
  
  static CollectionReference get coursesCollection => 
      firestore.collection(AppConstants.coursesCollection);
  
  static CollectionReference get userProgressCollection => 
      firestore.collection(AppConstants.userProgressCollection);
  
  // Sub-collections
  static CollectionReference lessonsCollection(String courseId) => 
      coursesCollection.doc(courseId).collection(AppConstants.lessonsCollection);
  
  static CollectionReference quizzesCollection(String lessonId) => 
      firestore.collection(AppConstants.quizzesCollection);
  
  // Helper methods
  static String generateId() {
    return firestore.collection('temp').doc().id;
  }
  
  static Timestamp timestampFromDateTime(DateTime dateTime) {
    return Timestamp.fromDate(dateTime);
  }
  
  static DateTime dateTimeFromTimestamp(Timestamp timestamp) {
    return timestamp.toDate();
  }
}

