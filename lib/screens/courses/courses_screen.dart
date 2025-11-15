import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/course_provider.dart';
import '../../utils/theme.dart';
import '../../utils/constants.dart';
import '../../widgets/common/loading_indicator.dart';
import '../../widgets/common/empty_state.dart';
import '../../widgets/course/course_card.dart';
import 'course_detail_screen.dart';
import '../search/search_screen.dart';

class CoursesScreen extends StatefulWidget {
  const CoursesScreen({super.key});
  
  @override
  State<CoursesScreen> createState() => _CoursesScreenState();
}

class _CoursesScreenState extends State<CoursesScreen> {
  String? _selectedLevel;
  
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final courseProvider = Provider.of<CourseProvider>(context, listen: false);
      courseProvider.loadCourses();
    });
  }
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Eğitimler'),
        actions: [
          IconButton(
            icon: const Icon(Icons.search),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const SearchScreen(),
                ),
              );
            },
          ),
        ],
      ),
      body: Column(
        children: [
          // Filter Bar
          Container(
            padding: const EdgeInsets.symmetric(
              horizontal: AppConstants.paddingLarge,
              vertical: AppConstants.paddingSmall,
            ),
            decoration: BoxDecoration(
              color: AppTheme.grayLight,
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.05),
                  blurRadius: 4,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: Row(
              children: [
                const Text(
                  'Seviye:',
                  style: AppTheme.bodyMediumTextStyle,
                ),
                const SizedBox(width: AppConstants.paddingSmall),
                Expanded(
                  child: DropdownButton<String>(
                    value: _selectedLevel,
                    isExpanded: true,
                    hint: const Text('Tümü'),
                    items: [
                      const DropdownMenuItem<String>(
                        value: null,
                        child: Text('Tümü'),
                      ),
                      DropdownMenuItem<String>(
                        value: AppConstants.levelBeginner,
                        child: Text(AppConstants.levelBeginner),
                      ),
                      DropdownMenuItem<String>(
                        value: AppConstants.levelIntermediate,
                        child: Text(AppConstants.levelIntermediate),
                      ),
                      DropdownMenuItem<String>(
                        value: AppConstants.levelAdvanced,
                        child: Text(AppConstants.levelAdvanced),
                      ),
                    ],
                    onChanged: (value) {
                      setState(() {
                        _selectedLevel = value;
                      });
                      final courseProvider = Provider.of<CourseProvider>(
                        context,
                        listen: false,
                      );
                      courseProvider.loadCourses(level: value);
                    },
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
                
                if (courseProvider.courses.isEmpty) {
                  return const EmptyState(
                    message: 'Henüz eğitim bulunmuyor',
                    icon: Icons.school_outlined,
                  );
                }
                
                return RefreshIndicator(
                  onRefresh: () => courseProvider.loadCourses(level: _selectedLevel),
                  child: ListView.builder(
                    padding: const EdgeInsets.all(AppConstants.paddingLarge),
                    itemCount: courseProvider.courses.length,
                    itemBuilder: (context, index) {
                      final course = courseProvider.courses[index];
                      return CourseCard(
                        course: course,
                        onTap: () {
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
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

