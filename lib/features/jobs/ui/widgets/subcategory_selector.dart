import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class SubcategorySelector extends StatelessWidget {
  final List<String> subcategories;
  final String activeCategory;
  final String? activeSubcategory;

  const SubcategorySelector({
    super.key,
    required this.subcategories,
    required this.activeCategory,
    this.activeSubcategory,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    final displaySubcategories = ['All', ...subcategories];

    return SizedBox(
      height: 48,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: displaySubcategories.length,
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 4),
        physics: const BouncingScrollPhysics(),
        itemBuilder: (context, index) {
          final subcat = displaySubcategories[index];
          final isSelected = (activeSubcategory == null && subcat == 'All') ||
              (activeSubcategory != null &&
                  activeSubcategory!.toLowerCase() == subcat.toLowerCase());

          return Padding(
            padding: const EdgeInsets.only(right: 8),
            child: ChoiceChip(
              label: Text(
                subcat,
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: isSelected ? FontWeight.bold : FontWeight.w500,
                  color: isSelected
                      ? theme.colorScheme.primary
                      : (isDark ? Colors.grey[400] : Colors.grey[600]),
                ),
              ),
              selected: isSelected,
              onSelected: (bool selected) {
                if (selected) {
                  if (subcat == 'All') {
                    context.go('/jobs/$activeCategory');
                  } else {
                    context.go('/jobs/$activeCategory/$subcat');
                  }
                }
              },
              selectedColor: theme.colorScheme.primary.withValues(alpha: 0.08),
              backgroundColor: Colors.transparent,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
                side: BorderSide(
                  color: isSelected
                      ? theme.colorScheme.primary
                      : (isDark ? Colors.grey[800]! : Colors.grey[300]!),
                  width: 1,
                ),
              ),
              showCheckmark: false,
            ),
          );
        },
      ),
    );
  }
}
