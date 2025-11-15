class AppConstants {
  // App Info
  static const String appName = 'EduVox';
  static const String appTagline = 'Eğitim Platformu';
  
  // Colors - Kırmızı Beyaz Tema
  static const int primaryColorValue = 0xFFDC143C; // Crimson Red
  static const int secondaryColorValue = 0xFFE63946; // Alternative Red
  static const int backgroundColorValue = 0xFFFFFFFF; // White
  static const int textColorDarkValue = 0xFF2D2D2D; // Dark Gray
  static const int textColorLightValue = 0xFFFFFFFF; // White
  static const int grayLightValue = 0xFFF5F5F5;
  static const int grayMediumValue = 0xFFCCCCCC;
  static const int grayDarkValue = 0xFF666666;
  static const int successColorValue = 0xFF4CAF50;
  static const int errorColorValue = 0xFFDC143C;
  static const int warningColorValue = 0xFFFF9800;
  
  // Spacing
  static const double paddingSmall = 8.0;
  static const double paddingMedium = 16.0;
  static const double paddingLarge = 24.0;
  static const double paddingXLarge = 32.0;
  
  // Border Radius
  static const double radiusSmall = 8.0;
  static const double radiusMedium = 12.0;
  static const double radiusLarge = 16.0;
  static const double radiusXLarge = 24.0;
  
  // Font Sizes
  static const double fontSizeSmall = 12.0;
  static const double fontSizeMedium = 14.0;
  static const double fontSizeLarge = 16.0;
  static const double fontSizeXLarge = 20.0;
  static const double fontSizeXXLarge = 24.0;
  static const double fontSizeTitle = 28.0;
  static const double fontSizeHero = 32.0;
  
  // Animation Durations
  static const Duration animationDurationShort = Duration(milliseconds: 200);
  static const Duration animationDurationMedium = Duration(milliseconds: 300);
  static const Duration animationDurationLong = Duration(milliseconds: 500);
  
  // Firebase Collections
  static const String usersCollection = 'users';
  static const String categoriesCollection = 'categories';
  static const String coursesCollection = 'courses';
  static const String lessonsCollection = 'lessons';
  static const String quizzesCollection = 'quizzes';
  static const String userProgressCollection = 'userProgress';
  static const String userCoursesCollection = 'userCourses';
  
  // Course Levels
  static const String levelBeginner = 'Başlangıç';
  static const String levelIntermediate = 'Orta';
  static const String levelAdvanced = 'İleri';
  
  // Course Status
  static const String statusNotStarted = 'not_started';
  static const String statusInProgress = 'in_progress';
  static const String statusCompleted = 'completed';
}

