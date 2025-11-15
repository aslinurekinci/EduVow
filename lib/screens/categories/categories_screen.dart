import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../models/category_model.dart';
import '../../providers/course_provider.dart';
import '../../utils/theme.dart';
import '../../utils/constants.dart';
import '../../widgets/common/loading_indicator.dart';
import '../../widgets/common/empty_state.dart';
import 'category_detail_screen.dart';

class CategoriesScreen extends StatelessWidget {
  final CategoryModel? initialCategory;
  
  const CategoriesScreen({
    super.key,
    this.initialCategory,
  });
  
  @override
  Widget build(BuildContext context) {
    if (initialCategory != null) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => CategoryDetailScreen(
              category: initialCategory!,
            ),
          ),
        );
      });
    }
    
    return Scaffold(
      appBar: AppBar(
        title: const Text('Kategoriler'),
      ),
      body: Consumer<CourseProvider>(
        builder: (context, courseProvider, _) {
          if (courseProvider.isLoadingCategories) {
            return const LoadingIndicator();
          }
          
          if (courseProvider.categories.isEmpty) {
            return const EmptyState(
              message: 'Henüz kategori bulunmuyor',
              icon: Icons.category_outlined,
            );
          }
          
          return RefreshIndicator(
            onRefresh: () => courseProvider.loadCategories(),
            child: GridView.builder(
              padding: const EdgeInsets.all(AppConstants.paddingLarge),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: AppConstants.paddingMedium,
                mainAxisSpacing: AppConstants.paddingMedium,
                childAspectRatio: 0.85,
              ),
              itemCount: courseProvider.categories.length,
              itemBuilder: (context, index) {
                final category = courseProvider.categories[index];
                return _CategoryCard(
                  category: category,
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => CategoryDetailScreen(
                          category: category,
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
    );
  }
}

class _CategoryCard extends StatelessWidget {
  final CategoryModel category;
  final VoidCallback onTap;
  
  const _CategoryCard({
    required this.category,
    required this.onTap,
  });
  
  @override
  Widget build(BuildContext context) {
    return Card(
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(AppConstants.radiusMedium),
        child: Padding(
          padding: const EdgeInsets.all(AppConstants.paddingMedium),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                width: 60,
                height: 60,
                decoration: BoxDecoration(
                  color: AppTheme.primaryColor.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(AppConstants.radiusMedium),
                ),
                child: Icon(
                  _getIcon(category.iconName),
                  color: AppTheme.primaryColor,
                  size: 32,
                ),
              ),
              const SizedBox(height: AppConstants.paddingMedium),
              Text(
                category.name,
                style: AppTheme.subtitleTextStyle,
                textAlign: TextAlign.center,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
              const SizedBox(height: AppConstants.paddingSmall),
              Text(
                '${category.courseCount} Eğitim',
                style: AppTheme.captionTextStyle,
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }
  
  IconData _getIcon(String iconName) {
    switch (iconName.toLowerCase()) {
      case 'technology':
      case 'tech':
        return Icons.computer_outlined;
      case 'business':
        return Icons.business_outlined;
      case 'design':
        return Icons.design_services_outlined;
      case 'marketing':
        return Icons.trending_up_outlined;
      case 'language':
        return Icons.language_outlined;
      default:
        return Icons.category_outlined;
    }
  }
}

