import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../models/category_model.dart';
import '../../providers/course_provider.dart';
import '../../utils/theme.dart';
import '../../utils/constants.dart';
import '../../widgets/common/loading_indicator.dart';
import '../../widgets/common/empty_state.dart';
import '../../widgets/course/course_card.dart';
import '../courses/course_detail_screen.dart';

class CategoryDetailScreen extends StatelessWidget {
  final CategoryModel category;
  
  const CategoryDetailScreen({
    super.key,
    required this.category,
  });
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(category.name),
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Category Header
          Container(
            padding: const EdgeInsets.all(AppConstants.paddingXLarge),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  AppTheme.primaryColor,
                  AppTheme.secondaryColor,
                ],
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  category.name,
                  style: AppTheme.titleTextStyle.copyWith(
                    color: AppTheme.textColorLight,
                  ),
                ),
                const SizedBox(height: AppConstants.paddingSmall),
                Text(
                  category.description,
                  style: AppTheme.bodyLargeTextStyle.copyWith(
                    color: AppTheme.textColorLight,
                  ),
                ),
                const SizedBox(height: AppConstants.paddingSmall),
                Text(
                  '${category.courseCount} Eğitim',
                  style: AppTheme.bodyMediumTextStyle.copyWith(
                    color: AppTheme.textColorLight,
                  ),
                ),
              ],
            ),
          ),
          // Courses List
          Expanded(
            child: Consumer<CourseProvider>(
              builder: (context, courseProvider, _) {
                if (courseProvider.isLoadingCourses) {
                  return const LoadingIndicator();
                }
                
                final courses = courseProvider.courses
                    .where((c) => c.categoryId == category.id)
                    .toList();
                
                if (courses.isEmpty) {
                  return const EmptyState(
                    message: 'Bu kategoride henüz eğitim bulunmuyor',
                    icon: Icons.school_outlined,
                  );
                }
                
                return RefreshIndicator(
                  onRefresh: () => courseProvider.loadCourses(
                    categoryId: category.id,
                  ),
                  child: ListView.builder(
                    padding: const EdgeInsets.all(AppConstants.paddingLarge),
                    itemCount: courses.length,
                    itemBuilder: (context, index) {
                      return CourseCard(
                        course: courses[index],
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => CourseDetailScreen(
                                courseId: courses[index].id,
                              ),
                            ),
                          );
                        },
                      );
                    },
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

