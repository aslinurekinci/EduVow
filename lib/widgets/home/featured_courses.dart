import 'package:flutter/material.dart';
import 'package:carousel_slider/carousel_slider.dart';
import '../../models/course_model.dart';
import '../../utils/theme.dart';
import '../../utils/constants.dart';
import '../course/course_card.dart';

class FeaturedCourses extends StatelessWidget {
  final List<CourseModel> courses;
  final Function(CourseModel)? onCourseTap;
  
  const FeaturedCourses({
    super.key,
    required this.courses,
    this.onCourseTap,
  });
  
  @override
  Widget build(BuildContext context) {
    if (courses.isEmpty) {
      return const SizedBox.shrink();
    }
    
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: AppConstants.paddingLarge,
            vertical: AppConstants.paddingMedium,
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Öne Çıkan Eğitimler',
                style: AppTheme.titleTextStyle,
              ),
              TextButton(
                onPressed: () {
                  // Navigate to all courses
                },
                child: const Text('Tümünü Gör'),
              ),
            ],
          ),
        ),
        CarouselSlider.builder(
          itemCount: courses.length,
          itemBuilder: (context, index, realIndex) {
            return Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: AppConstants.paddingSmall,
              ),
              child: CourseCard(
                course: courses[index],
                onTap: () => onCourseTap?.call(courses[index]),
              ),
            );
          },
          options: CarouselOptions(
            height: 400,
            viewportFraction: 0.9,
            enlargeCenterPage: true,
            autoPlay: courses.length > 1,
            autoPlayInterval: const Duration(seconds: 4),
            autoPlayAnimationDuration: const Duration(milliseconds: 800),
            autoPlayCurve: Curves.fastOutSlowIn,
          ),
        ),
      ],
    );
  }
}

