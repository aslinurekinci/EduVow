import 'package:flutter/foundation.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../models/user_model.dart';
import '../services/auth_service.dart';

class AuthProvider with ChangeNotifier {
  final AuthService _authService = AuthService();
  
  UserModel? _user;
  bool _isLoading = false;
  String? _errorMessage;
  
  UserModel? get user => _user;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;
  bool get isAuthenticated {
    // User is authenticated if Firebase Auth has a current user
    // OR if we have user data loaded
    return _authService.currentUser != null || _user != null;
  }
  
  AuthProvider() {
    _init();
  }
  
  Future<void> _init() async {
    final currentUser = _authService.currentUser;
    if (currentUser != null) {
      await loadUserData(currentUser.uid);
    }
    
    // Listen to auth state changes
    _authService.authStateChanges.listen((User? firebaseUser) {
      if (firebaseUser != null) {
        loadUserData(firebaseUser.uid);
      } else {
        _user = null;
        notifyListeners();
      }
    });
  }
  
  Future<void> loadUserData(String userId) async {
    try {
      _isLoading = true;
      _errorMessage = null;
      notifyListeners();
      
      final userData = await _authService.getUserData(userId);
      if (userData != null) {
        _user = userData;
        debugPrint('User data loaded successfully: ${userData.email}');
      } else {
        debugPrint('User data not found in Firestore for userId: $userId');
      }
      
      _isLoading = false;
      notifyListeners();
    } catch (e) {
      _isLoading = false;
      debugPrint('Error loading user data: $e');
      // Don't set error message here - it's not critical
      // User is still authenticated via Firebase Auth
      notifyListeners();
    }
  }
  
  Future<bool> signIn(String email, String password) async {
    try {
      _isLoading = true;
      _errorMessage = null;
      notifyListeners();
      
      // Sign in with Firebase Auth
      await _authService.signInWithEmailAndPassword(
        email: email,
        password: password,
      );
      
      final currentUser = _authService.currentUser;
      if (currentUser == null) {
        _isLoading = false;
        _errorMessage = 'Giriş başarısız. Lütfen tekrar deneyin.';
        notifyListeners();
        return false;
      }
      
      // Try to load user data from Firestore
      try {
        await loadUserData(currentUser.uid);
      } catch (e) {
        debugPrint('Error loading user data: $e');
        // Continue - user is authenticated even if Firestore fails
      }
      
      // If user data doesn't exist in Firestore, create it
      if (_user == null) {
        debugPrint('User data not found in Firestore, creating...');
        final userModel = UserModel(
          id: currentUser.uid,
          email: currentUser.email ?? email,
          firstName: 'Kullanıcı',
          lastName: '',
          createdAt: DateTime.now(),
          lastLoginAt: DateTime.now(),
        );
        
        try {
          await _authService.updateUserData(userModel);
          _user = userModel;
          debugPrint('User document created successfully');
        } catch (e) {
          debugPrint('Error creating user document: $e');
          // Continue anyway - user is authenticated in Firebase Auth
          // Create local user model without saving to Firestore
          _user = userModel;
        }
      }
      
      _isLoading = false;
      notifyListeners();
      debugPrint('Sign in successful. User authenticated: ${_user != null}');
      return true;
    } catch (e) {
      _isLoading = false;
      _errorMessage = e.toString();
      debugPrint('Sign in error: $e');
      notifyListeners();
      return false;
    }
  }
  
  Future<bool> register({
    required String email,
    required String password,
    required String firstName,
    required String lastName,
  }) async {
    try {
      _isLoading = true;
      _errorMessage = null;
      notifyListeners();
      
      await _authService.registerWithEmailAndPassword(
        email: email,
        password: password,
        firstName: firstName,
        lastName: lastName,
      );
      
      final currentUser = _authService.currentUser;
      if (currentUser != null) {
        await loadUserData(currentUser.uid);
      }
      
      _isLoading = false;
      notifyListeners();
      return true;
    } catch (e) {
      _isLoading = false;
      _errorMessage = e.toString();
      notifyListeners();
      return false;
    }
  }
  
  Future<bool> sendPasswordReset(String email) async {
    try {
      _isLoading = true;
      _errorMessage = null;
      notifyListeners();
      
      await _authService.sendPasswordResetEmail(email);
      
      _isLoading = false;
      notifyListeners();
      return true;
    } catch (e) {
      _isLoading = false;
      _errorMessage = e.toString();
      notifyListeners();
      return false;
    }
  }
  
  Future<void> signOut() async {
    try {
      await _authService.signOut();
      _user = null;
      notifyListeners();
    } catch (e) {
      _errorMessage = e.toString();
      notifyListeners();
    }
  }
  
  Future<bool> updateProfile(UserModel updatedUser) async {
    try {
      _isLoading = true;
      _errorMessage = null;
      notifyListeners();
      
      await _authService.updateUserData(updatedUser);
      _user = updatedUser;
      
      _isLoading = false;
      notifyListeners();
      return true;
    } catch (e) {
      _isLoading = false;
      _errorMessage = e.toString();
      notifyListeners();
      return false;
    }
  }
  
  void clearError() {
    _errorMessage = null;
    notifyListeners();
  }
}

