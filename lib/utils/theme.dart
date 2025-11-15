import 'package:flutter/material.dart';
import 'constants.dart';

class AppTheme {
  // Color Scheme
  static const Color primaryColor = Color(AppConstants.primaryColorValue);
  static const Color secondaryColor = Color(AppConstants.secondaryColorValue);
  static const Color backgroundColor = Color(AppConstants.backgroundColorValue);
  static const Color textColorDark = Color(AppConstants.textColorDarkValue);
  static const Color textColorLight = Color(AppConstants.textColorLightValue);
  static const Color grayLight = Color(AppConstants.grayLightValue);
  static const Color grayMedium = Color(AppConstants.grayMediumValue);
  static const Color grayDark = Color(AppConstants.grayDarkValue);
  static const Color successColor = Color(AppConstants.successColorValue);
  static const Color errorColor = Color(AppConstants.errorColorValue);
  static const Color warningColor = Color(AppConstants.warningColorValue);
  
  // Text Styles
  static const TextStyle heroTextStyle = TextStyle(
    fontSize: AppConstants.fontSizeHero,
    fontWeight: FontWeight.bold,
    color: textColorLight,
    letterSpacing: 0.5,
  );
  
  static const TextStyle titleTextStyle = TextStyle(
    fontSize: AppConstants.fontSizeTitle,
    fontWeight: FontWeight.bold,
    color: textColorDark,
    letterSpacing: 0.3,
  );
  
  static const TextStyle subtitleTextStyle = TextStyle(
    fontSize: AppConstants.fontSizeXLarge,
    fontWeight: FontWeight.w600,
    color: textColorDark,
  );
  
  static const TextStyle bodyLargeTextStyle = TextStyle(
    fontSize: AppConstants.fontSizeLarge,
    fontWeight: FontWeight.normal,
    color: textColorDark,
  );
  
  static const TextStyle bodyMediumTextStyle = TextStyle(
    fontSize: AppConstants.fontSizeMedium,
    fontWeight: FontWeight.normal,
    color: textColorDark,
  );
  
  static const TextStyle bodySmallTextStyle = TextStyle(
    fontSize: AppConstants.fontSizeSmall,
    fontWeight: FontWeight.normal,
    color: grayDark,
  );
  
  static const TextStyle buttonTextStyle = TextStyle(
    fontSize: AppConstants.fontSizeLarge,
    fontWeight: FontWeight.w600,
    color: textColorLight,
    letterSpacing: 0.5,
  );
  
  static const TextStyle captionTextStyle = TextStyle(
    fontSize: AppConstants.fontSizeSmall,
    fontWeight: FontWeight.normal,
    color: grayDark,
  );
  
  // Theme Data
  static ThemeData get lightTheme {
    return ThemeData(
      useMaterial3: true,
      colorScheme: ColorScheme.fromSeed(
        seedColor: primaryColor,
        primary: primaryColor,
        secondary: secondaryColor,
        background: backgroundColor,
        error: errorColor,
      ),
      scaffoldBackgroundColor: backgroundColor,
      appBarTheme: const AppBarTheme(
        backgroundColor: primaryColor,
        foregroundColor: textColorLight,
        elevation: 0,
        centerTitle: true,
        titleTextStyle: TextStyle(
          fontSize: AppConstants.fontSizeXLarge,
          fontWeight: FontWeight.bold,
          color: textColorLight,
        ),
      ),
      cardTheme: CardThemeData(
        elevation: 2,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppConstants.radiusMedium),
        ),
        color: backgroundColor,
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: primaryColor,
          foregroundColor: textColorLight,
          padding: const EdgeInsets.symmetric(
            horizontal: AppConstants.paddingLarge,
            vertical: AppConstants.paddingMedium,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppConstants.radiusMedium),
          ),
          textStyle: buttonTextStyle,
          elevation: 2,
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: primaryColor,
          side: const BorderSide(color: primaryColor, width: 2),
          padding: const EdgeInsets.symmetric(
            horizontal: AppConstants.paddingLarge,
            vertical: AppConstants.paddingMedium,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppConstants.radiusMedium),
          ),
          textStyle: buttonTextStyle.copyWith(color: primaryColor),
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: primaryColor,
          textStyle: buttonTextStyle.copyWith(color: primaryColor),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: grayLight,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppConstants.radiusMedium),
          borderSide: BorderSide.none,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppConstants.radiusMedium),
          borderSide: BorderSide.none,
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppConstants.radiusMedium),
          borderSide: const BorderSide(color: primaryColor, width: 2),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppConstants.radiusMedium),
          borderSide: const BorderSide(color: errorColor, width: 1),
        ),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: AppConstants.paddingMedium,
          vertical: AppConstants.paddingMedium,
        ),
      ),
      bottomNavigationBarTheme: const BottomNavigationBarThemeData(
        backgroundColor: backgroundColor,
        selectedItemColor: primaryColor,
        unselectedItemColor: grayDark,
        selectedLabelStyle: TextStyle(
          fontSize: AppConstants.fontSizeSmall,
          fontWeight: FontWeight.w600,
        ),
        unselectedLabelStyle: TextStyle(
          fontSize: AppConstants.fontSizeSmall,
          fontWeight: FontWeight.normal,
        ),
        type: BottomNavigationBarType.fixed,
        elevation: 8,
      ),
    );
  }
}

