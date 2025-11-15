import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/course_provider.dart';
import '../../utils/theme.dart';
import '../../utils/constants.dart';
import '../../widgets/home/hero_section.dart';
import '../../widgets/home/category_grid.dart';
import '../../widgets/home/featured_courses.dart';
import '../../widgets/common/loading_indicator.dart';
import '../../widgets/common/empty_state.dart';
import '../courses/courses_screen.dart';
import '../categories/categories_screen.dart';
import '../courses/course_detail_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});
  
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final courseProvider = Provider.of<CourseProvider>(context, listen: false);
      courseProvider.loadCategories();
      courseProvider.loadFeaturedCourses();
    });
  }
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.backgroundColor,
      body: RefreshIndicator(
        onRefresh: () async {
          final courseProvider = Provider.of<CourseProvider>(context, listen: false);
          await courseProvider.loadCategories();
          await courseProvider.loadFeaturedCourses();
        },
        child: CustomScrollView(
          slivers: [
            // Hero Section
            SliverToBoxAdapter(
              child: HeroSection(
                onExplorePressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const CoursesScreen(),
                    ),
                  );
                },
              ),
            ),
            // Categories
            SliverToBoxAdapter(
              child: Consumer<CourseProvider>(
                builder: (context, courseProvider, _) {
                  if (courseProvider.isLoadingCategories) {
                    return const SizedBox(
                      height: 200,
                      child: LoadingIndicator(),
                    );
                  }
                  
                  if (courseProvider.categories.isEmpty) {
                    return const SizedBox.shrink();
                  }
                  
                  return CategoryGrid(
                    categories: courseProvider.categories,
                    onCategoryTap: (category) {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => CategoriesScreen(
                            initialCategory: category,
                          ),
                        ),
                      );
                    },
                  );
                },
              ),
            ),
            // Featured Courses
            SliverToBoxAdapter(
              child: Consumer<CourseProvider>(
                builder: (context, courseProvider, _) {
                  if (courseProvider.isLoadingFeaturedCourses) {
                    return const SizedBox(
                      height: 400,
                      child: LoadingIndicator(),
                    );
                  }
                  
                  if (courseProvider.featuredCourses.isEmpty) {
                    return const EmptyState(
                      message: 'Henüz öne çıkan eğitim bulunmuyor',
                      icon: Icons.school_outlined,
                    );
                  }
                  
                  return FeaturedCourses(
                    courses: courseProvider.featuredCourses,
                    onCourseTap: (course) {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => CourseDetailScreen(
                            courseId: course.id,
                          ),
                        ),
                      );
                    },
                  );
                },
              ),
            ),
            const SliverToBoxAdapter(
              child: SizedBox(height: AppConstants.paddingLarge),
            ),
          ],
        ),
      ),
    );
  }
}

