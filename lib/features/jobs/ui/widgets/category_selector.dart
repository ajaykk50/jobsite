import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:jobs/features/jobs/data/models/category_model.dart';

class CategorySelector extends StatelessWidget {
  final List<CategoryModel> categories;
  final String? activeCategory;

  const CategorySelector({
    super.key,
    required this.categories,
    this.activeCategory,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    // Prepend a virtual "All" category for resetting filters
    final displayCategories = [
      const CategoryModel(id: 'all', name: 'All', subcategories: []),
      ...categories,
    ];

    return SizedBox(
      height: 56,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: displayCategories.length,
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 8),
        physics: const BouncingScrollPhysics(),
        itemBuilder: (context, index) {
          final category = displayCategories[index];
          final isSelected = (activeCategory == null && category.id == 'all') ||
              (activeCategory != null &&
                  activeCategory!.toLowerCase() == category.name.toLowerCase());

          return Padding(
            padding: const EdgeInsets.only(right: 12),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 250),
              curve: Curves.easeInOut,
              child: ChoiceChip(
                label: Text(
                  category.name,
                  style: TextStyle(
                    fontWeight: isSelected ? FontWeight.bold : FontWeight.w500,
                    color: isSelected
                        ? (isDark ? Colors.white : theme.colorScheme.onPrimary)
                        : (isDark ? Colors.grey[400] : Colors.grey[700]),
                  ),
                ),
                selected: isSelected,
                onSelected: (bool selected) {
                  if (selected) {
                    if (category.id == 'all') {
                      context.go('/');
                    } else {
                      context.go('/jobs/${category.name}');
                    }
                  }
                },
                selectedColor: theme.colorScheme.primary,
                backgroundColor: isDark ? Colors.grey[900] : Colors.grey[100],
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(30),
                  side: BorderSide(
                    color: isSelected
                        ? theme.colorScheme.primary
                        : (isDark ? Colors.grey[800]! : Colors.grey[300]!),
                    width: 1,
                  ),
                ),
                elevation: isSelected ? 4 : 0,
                pressElevation: 2,
                showCheckmark: false,
              ),
            ),
          );
        },
      ),
    );
  }
}
