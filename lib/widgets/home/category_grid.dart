import 'package:flutter/material.dart';
import '../../models/category_model.dart';
import '../../utils/theme.dart';
import '../../utils/constants.dart';

class CategoryGrid extends StatelessWidget {
  final List<CategoryModel> categories;
  final Function(CategoryModel)? onCategoryTap;
  
  const CategoryGrid({
    super.key,
    required this.categories,
    this.onCategoryTap,
  });
  
  @override
  Widget build(BuildContext context) {
    if (categories.isEmpty) {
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
                'Kategoriler',
                style: AppTheme.titleTextStyle,
              ),
              TextButton(
                onPressed: () {
                  // Navigate to categories screen
                },
                child: const Text('Tümünü Gör'),
              ),
            ],
          ),
        ),
        SizedBox(
          height: 120,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(
              horizontal: AppConstants.paddingLarge,
            ),
            itemCount: categories.length,
            itemBuilder: (context, index) {
              final category = categories[index];
              return _CategoryItem(
                category: category,
                onTap: () => onCategoryTap?.call(category),
              );
            },
          ),
        ),
      ],
    );
  }
}

class _CategoryItem extends StatelessWidget {
  final CategoryModel category;
  final VoidCallback? onTap;
  
  const _CategoryItem({
    required this.category,
    this.onTap,
  });
  
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 100,
        margin: const EdgeInsets.only(right: AppConstants.paddingMedium),
        decoration: BoxDecoration(
          color: AppTheme.backgroundColor,
          borderRadius: BorderRadius.circular(AppConstants.radiusMedium),
          border: Border.all(
            color: AppTheme.grayLight,
            width: 1,
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 50,
              height: 50,
              decoration: BoxDecoration(
                color: AppTheme.primaryColor.withOpacity(0.1),
                borderRadius: BorderRadius.circular(AppConstants.radiusSmall),
              ),
              child: Icon(
                _getIcon(category.iconName),
                color: AppTheme.primaryColor,
                size: 28,
              ),
            ),
            const SizedBox(height: AppConstants.paddingSmall),
            Text(
              category.name,
              style: AppTheme.bodySmallTextStyle.copyWith(
                fontWeight: FontWeight.w600,
              ),
              textAlign: TextAlign.center,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
          ],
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

