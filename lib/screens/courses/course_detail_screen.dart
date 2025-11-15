import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/course_provider.dart';
import '../../utils/theme.dart';
import '../../utils/constants.dart';
import '../../widgets/common/loading_indicator.dart';
import '../../widgets/common/custom_button.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../learning/lesson_screen.dart';

class CourseDetailScreen extends StatefulWidget {
  final String courseId;
  
  const CourseDetailScreen({
    super.key,
    required this.courseId,
  });
  
  @override
  State<CourseDetailScreen> createState() => _CourseDetailScreenState();
}

class _CourseDetailScreenState extends State<CourseDetailScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final courseProvider = Provider.of<CourseProvider>(context, listen: false);
      courseProvider.getCourseById(widget.courseId);
    });
  }
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: FutureBuilder(
        future: Provider.of<CourseProvider>(context, listen: false)
            .getCourseById(widget.courseId),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const LoadingIndicator();
          }
          
          final course = snapshot.data;
          
          if (course == null) {
            return const Center(
              child: Text('Eğitim bulunamadı'),
            );
          }
          
          return CustomScrollView(
            slivers: [
              // Course Image
              SliverAppBar(
                expandedHeight: 250,
                pinned: true,
                flexibleSpace: FlexibleSpaceBar(
                  background: course.imageUrl != null
                      ? CachedNetworkImage(
                          imageUrl: course.imageUrl!,
                          fit: BoxFit.cover,
                          placeholder: (context, url) => Container(
                            color: AppTheme.grayLight,
                            child: const Center(
                              child: CircularProgressIndicator(),
                            ),
                          ),
                          errorWidget: (context, url, error) => Container(
                            color: AppTheme.grayLight,
                            child: const Icon(
                              Icons.image_not_supported,
                              size: 50,
                              color: AppTheme.grayMedium,
                            ),
                          ),
                        )
                      : Container(
                          color: AppTheme.grayLight,
                          child: const Icon(
                            Icons.school_outlined,
                            size: 80,
                            color: AppTheme.grayMedium,
                          ),
                        ),
                ),
              ),
              // Course Content
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.all(AppConstants.paddingLarge),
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
                          borderRadius: BorderRadius.circular(
                            AppConstants.radiusSmall,
                          ),
                        ),
                        child: Text(
                          course.categoryName,
                          style: AppTheme.captionTextStyle.copyWith(
                            color: AppTheme.primaryColor,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                      const SizedBox(height: AppConstants.paddingMedium),
                      // Title
                      Text(
                        course.title,
                        style: AppTheme.titleTextStyle,
                      ),
                      const SizedBox(height: AppConstants.paddingMedium),
                      // Course Info
                      Row(
                        children: [
                          _InfoItem(
                            icon: Icons.access_time_outlined,
                            text: '${course.totalDuration} dk',
                          ),
                          const SizedBox(width: AppConstants.paddingLarge),
                          _InfoItem(
                            icon: Icons.video_library_outlined,
                            text: '${course.totalLessons} Ders',
                          ),
                          const SizedBox(width: AppConstants.paddingLarge),
                          _InfoItem(
                            icon: Icons.star_outlined,
                            text: course.rating.toStringAsFixed(1),
                          ),
                        ],
                      ),
                      const SizedBox(height: AppConstants.paddingLarge),
                      // Level Badge
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: AppConstants.paddingSmall,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: _getLevelColor(course.level).withOpacity(0.1),
                          borderRadius: BorderRadius.circular(
                            AppConstants.radiusSmall,
                          ),
                        ),
                        child: Text(
                          course.level,
                          style: AppTheme.captionTextStyle.copyWith(
                            color: _getLevelColor(course.level),
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                      const SizedBox(height: AppConstants.paddingLarge),
                      // Description
                      Text(
                        'Açıklama',
                        style: AppTheme.subtitleTextStyle,
                      ),
                      const SizedBox(height: AppConstants.paddingSmall),
                      Text(
                        course.description,
                        style: AppTheme.bodyMediumTextStyle,
                      ),
                      const SizedBox(height: AppConstants.paddingXLarge),
                      // Start Course Button
                      CustomButton(
                        text: 'Eğitime Başla',
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => LessonScreen(
                                courseId: course.id,
                              ),
                            ),
                          );
                        },
                      ),
                    ],
                  ),
                ),
              ),
            ],
          );
        },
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

class _InfoItem extends StatelessWidget {
  final IconData icon;
  final String text;
  
  const _InfoItem({
    required this.icon,
    required this.text,
  });
  
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, size: 20, color: AppTheme.grayDark),
        const SizedBox(width: 4),
        Text(text, style: AppTheme.bodyMediumTextStyle),
      ],
    );
  }
}

