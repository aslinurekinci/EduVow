import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/course_provider.dart';
import '../../utils/theme.dart';
import '../../utils/constants.dart';
import '../../widgets/common/loading_indicator.dart';
import '../../widgets/common/empty_state.dart';
import '../../widgets/course/course_card.dart';
import '../courses/course_detail_screen.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});
  
  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final TextEditingController _searchController = TextEditingController();
  final CourseProvider _courseProvider = CourseProvider();
  String? _selectedCategory;
  String? _selectedLevel;
  bool _isSearching = false;
  
  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }
  
  Future<void> _performSearch() async {
    if (_searchController.text.isEmpty) {
      await _courseProvider.loadCourses(
        categoryId: _selectedCategory,
        level: _selectedLevel,
      );
    } else {
      // Search functionality would be implemented here
      await _courseProvider.loadCourses(
        categoryId: _selectedCategory,
        level: _selectedLevel,
      );
    }
    
    setState(() {
      _isSearching = false;
    });
  }
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Arama'),
      ),
      body: Column(
        children: [
          // Search Bar
          Container(
            padding: const EdgeInsets.all(AppConstants.paddingMedium),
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
            child: Column(
              children: [
                TextField(
                  controller: _searchController,
                  decoration: InputDecoration(
                    hintText: 'Eğitim ara...',
                    prefixIcon: const Icon(Icons.search),
                    suffixIcon: _searchController.text.isNotEmpty
                        ? IconButton(
                            icon: const Icon(Icons.clear),
                            onPressed: () {
                              _searchController.clear();
                              _performSearch();
                            },
                          )
                        : null,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(
                        AppConstants.radiusMedium,
                      ),
                    ),
                    filled: true,
                    fillColor: AppTheme.backgroundColor,
                  ),
                  onSubmitted: (_) {
                    setState(() {
                      _isSearching = true;
                    });
                    _performSearch();
                  },
                ),
                const SizedBox(height: AppConstants.paddingMedium),
                // Filters
                Row(
                  children: [
                    Expanded(
                      child: DropdownButtonFormField<String>(
                        value: _selectedCategory,
                        decoration: InputDecoration(
                          labelText: 'Kategori',
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(
                              AppConstants.radiusMedium,
                            ),
                          ),
                          filled: true,
                          fillColor: AppTheme.backgroundColor,
                        ),
                        items: const [
                          DropdownMenuItem<String>(
                            value: null,
                            child: Text('Tümü'),
                          ),
                          // Categories would be loaded from provider
                        ],
                        onChanged: (value) {
                          setState(() {
                            _selectedCategory = value;
                          });
                          _performSearch();
                        },
                      ),
                    ),
                    const SizedBox(width: AppConstants.paddingMedium),
                    Expanded(
                      child: DropdownButtonFormField<String>(
                        value: _selectedLevel,
                        decoration: InputDecoration(
                          labelText: 'Seviye',
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(
                              AppConstants.radiusMedium,
                            ),
                          ),
                          filled: true,
                          fillColor: AppTheme.backgroundColor,
                        ),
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
                          _performSearch();
                        },
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          // Results
          Expanded(
            child: _isSearching
                ? const LoadingIndicator()
                : Consumer<CourseProvider>(
                    builder: (context, courseProvider, _) {
                      if (courseProvider.isLoadingCourses) {
                        return const LoadingIndicator();
                      }
                      
                      if (courseProvider.courses.isEmpty) {
                        return const EmptyState(
                          message: 'Arama sonucu bulunamadı',
                          icon: Icons.search_off,
                        );
                      }
                      
                      return ListView.builder(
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
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}

