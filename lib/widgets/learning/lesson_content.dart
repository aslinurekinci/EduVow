import 'package:flutter/material.dart';
import '../../models/lesson_model.dart';
import '../../utils/theme.dart';
import '../../utils/constants.dart';
import '../../utils/helpers.dart';

class LessonContent extends StatelessWidget {
  final LessonModel lesson;
  final bool isCompleted;
  final VoidCallback? onComplete;
  
  const LessonContent({
    super.key,
    required this.lesson,
    this.isCompleted = false,
    this.onComplete,
  });
  
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Lesson Header
        Padding(
          padding: const EdgeInsets.all(AppConstants.paddingLarge),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: AppConstants.paddingSmall,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: _getTypeColor().withOpacity(0.1),
                      borderRadius: BorderRadius.circular(
                        AppConstants.radiusSmall,
                      ),
                    ),
                    child: Text(
                      _getTypeLabel(),
                      style: AppTheme.captionTextStyle.copyWith(
                        color: _getTypeColor(),
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  if (isCompleted) ...[
                    const SizedBox(width: AppConstants.paddingSmall),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: AppConstants.paddingSmall,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: AppTheme.successColor.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(
                          AppConstants.radiusSmall,
                        ),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Icon(
                            Icons.check_circle,
                            size: 16,
                            color: AppTheme.successColor,
                          ),
                          const SizedBox(width: 4),
                          Text(
                            'Tamamlandı',
                            style: AppTheme.captionTextStyle.copyWith(
                              color: AppTheme.successColor,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ],
              ),
              const SizedBox(height: AppConstants.paddingMedium),
              Text(
                lesson.title,
                style: AppTheme.titleTextStyle,
              ),
              const SizedBox(height: AppConstants.paddingSmall),
              if (lesson.duration > 0)
                Row(
                  children: [
                    const Icon(
                      Icons.access_time_outlined,
                      size: 16,
                      color: AppTheme.grayDark,
                    ),
                    const SizedBox(width: 4),
                    Text(
                      Helpers.formatDurationDisplay(lesson.duration),
                      style: AppTheme.captionTextStyle,
                    ),
                  ],
                ),
            ],
          ),
        ),
        // Lesson Description
        if (lesson.description.isNotEmpty)
          Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: AppConstants.paddingLarge,
            ),
            child: Text(
              lesson.description,
              style: AppTheme.bodyMediumTextStyle,
            ),
          ),
        // Text Content
        if (lesson.isText && lesson.content != null && lesson.content!.isNotEmpty)
          Padding(
            padding: const EdgeInsets.all(AppConstants.paddingLarge),
            child: Container(
              padding: const EdgeInsets.all(AppConstants.paddingLarge),
              decoration: BoxDecoration(
                color: AppTheme.grayLight,
                borderRadius: BorderRadius.circular(AppConstants.radiusMedium),
              ),
              child: Text(
                lesson.content!,
                style: AppTheme.bodyLargeTextStyle,
              ),
            ),
          ),
        // Complete Button (for non-quiz lessons)
        if (!lesson.isQuiz && !isCompleted && onComplete != null)
          Padding(
            padding: const EdgeInsets.all(AppConstants.paddingLarge),
            child: ElevatedButton.icon(
              onPressed: onComplete,
              icon: const Icon(Icons.check_circle_outline),
              label: const Text('Dersi Tamamla'),
              style: ElevatedButton.styleFrom(
                minimumSize: const Size(double.infinity, 50),
              ),
            ),
          ),
      ],
    );
  }
  
  String _getTypeLabel() {
    if (lesson.isVideo) return 'Video Ders';
    if (lesson.isText) return 'Metin Ders';
    if (lesson.isQuiz) return 'Quiz';
    return 'Ders';
  }
  
  Color _getTypeColor() {
    if (lesson.isVideo) return AppTheme.primaryColor;
    if (lesson.isText) return AppTheme.successColor;
    if (lesson.isQuiz) return AppTheme.warningColor;
    return AppTheme.grayDark;
  }
}

