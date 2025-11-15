import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../../models/course_model.dart';
import '../../utils/theme.dart';
import '../../utils/constants.dart';
import '../../utils/helpers.dart';

class CourseCard extends StatelessWidget {
  final CourseModel course;
  final VoidCallback? onTap;
  final double? progress; // 0.0 to 1.0
  
  const CourseCard({
    super.key,
    required this.course,
    this.onTap,
    this.progress,
  });
  
  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: AppConstants.paddingMedium),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(AppConstants.radiusMedium),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Course Image
            ClipRRect(
              borderRadius: const BorderRadius.vertical(
                top: Radius.circular(AppConstants.radiusMedium),
              ),
              child: course.imageUrl != null
                  ? CachedNetworkImage(
                      imageUrl: course.imageUrl!,
                      height: 180,
                      width: double.infinity,
                      fit: BoxFit.cover,
                      placeholder: (context, url) => Container(
                        height: 180,
                        color: AppTheme.grayLight,
                        child: const Center(
                          child: CircularProgressIndicator(),
                        ),
                      ),
                      errorWidget: (context, url, error) => Container(
                        height: 180,
                        color: AppTheme.grayLight,
                        child: const Icon(
                          Icons.image_not_supported,
                          size: 50,
                          color: AppTheme.grayMedium,
                        ),
                      ),
                    )
                  : Container(
                      height: 180,
                      color: AppTheme.grayLight,
                      child: const Icon(
                        Icons.school_outlined,
                        size: 50,
                        color: AppTheme.grayMedium,
                      ),
                    ),
            ),
            Padding(
              padding: const EdgeInsets.all(AppConstants.paddingMedium),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Category Badge
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: AppConstants.paddingSmall,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: AppTheme.primaryColor.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(AppConstants.radiusSmall),
                    ),
                    child: Text(
                      course.categoryName,
                      style: AppTheme.captionTextStyle.copyWith(
                        color: AppTheme.primaryColor,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  const SizedBox(height: AppConstants.paddingSmall),
                  // Course Title
                  Text(
                    course.title,
                    style: AppTheme.subtitleTextStyle,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: AppConstants.paddingSmall),
                  // Course Info
                  Row(
                    children: [
                      Icon(
                        Icons.access_time_outlined,
                        size: 16,
                        color: AppTheme.grayDark,
                      ),
                      const SizedBox(width: 4),
                      Text(
                        Helpers.formatDurationDisplay(course.totalDuration),
                        style: AppTheme.captionTextStyle,
                      ),
                      const SizedBox(width: AppConstants.paddingMedium),
                      Icon(
                        Icons.video_library_outlined,
                        size: 16,
                        color: AppTheme.grayDark,
                      ),
                      const SizedBox(width: 4),
                      Text(
                        '${course.totalLessons} Ders',
                        style: AppTheme.captionTextStyle,
                      ),
                    ],
                  ),
                  const SizedBox(height: AppConstants.paddingSmall),
                  // Level Badge
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: AppConstants.paddingSmall,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: _getLevelColor(course.level).withOpacity(0.1),
                      borderRadius: BorderRadius.circular(AppConstants.radiusSmall),
                    ),
                    child: Text(
                      course.level,
                      style: AppTheme.captionTextStyle.copyWith(
                        color: _getLevelColor(course.level),
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  // Progress Bar (if progress is provided)
                  if (progress != null && progress! > 0) ...[
                    const SizedBox(height: AppConstants.paddingSmall),
                    LinearProgressIndicator(
                      value: progress,
                      backgroundColor: AppTheme.grayLight,
                      valueColor: const AlwaysStoppedAnimation<Color>(
                        AppTheme.primaryColor,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      '${(progress! * 100).toInt()}% tamamlandı',
                      style: AppTheme.captionTextStyle,
                    ),
                  ],
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
  
  Color _getLevelColor(String level) {
    switch (level) {
      case 'Başlangıç':
        return AppTheme.successColor;
      case 'Orta':
        return AppTheme.warningColor;
      case 'İleri':
        return AppTheme.errorColor;
      default:
        return AppTheme.grayDark;
    }
  }
}

