import 'package:intl/intl.dart';

class Helpers {
  // Format Duration
  static String formatDuration(Duration duration) {
    String twoDigits(int n) => n.toString().padLeft(2, '0');
    final hours = twoDigits(duration.inHours);
    final minutes = twoDigits(duration.inMinutes.remainder(60));
    final seconds = twoDigits(duration.inSeconds.remainder(60));
    
    if (duration.inHours > 0) {
      return '$hours:$minutes:$seconds';
    } else {
      return '$minutes:$seconds';
    }
  }
  
  // Format Duration for Display (e.g., "2 saat 30 dakika")
  static String formatDurationDisplay(int minutes) {
    if (minutes < 60) {
      return '$minutes dakika';
    } else {
      final hours = minutes ~/ 60;
      final remainingMinutes = minutes % 60;
      if (remainingMinutes == 0) {
        return '$hours saat';
      } else {
        return '$hours saat $remainingMinutes dakika';
      }
    }
  }
  
  // Format Date
  static String formatDate(DateTime date) {
    return DateFormat('dd MMMM yyyy', 'tr_TR').format(date);
  }
  
  // Format DateTime
  static String formatDateTime(DateTime dateTime) {
    return DateFormat('dd MMMM yyyy HH:mm', 'tr_TR').format(dateTime);
  }
  
  // Calculate Progress Percentage
  static double calculateProgress(int completed, int total) {
    if (total == 0) return 0.0;
    return (completed / total).clamp(0.0, 1.0);
  }
  
  // Format Progress Percentage
  static String formatProgressPercentage(double progress) {
    return '${(progress * 100).toInt()}%';
  }
  
  // Validate Email
  static bool isValidEmail(String email) {
    return RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$').hasMatch(email);
  }
  
  // Validate Password (min 6 characters)
  static bool isValidPassword(String password) {
    return password.length >= 6;
  }
}

