import 'package:flutter/material.dart';
import 'package:uts_pemmob2_falix/core/theme/app_colors.dart';

/// Bar filter kategori horizontal menggunakan ListView.separated & ChoiceChip (Chapter 4 & 7).
class CategoryFilterBar extends StatelessWidget {
  final List<String> categories;
  final String selectedCategory;
  final ValueChanged<String> onCategorySelected;

  const CategoryFilterBar({
    super.key,
    required this.categories,
    required this.selectedCategory,
    required this.onCategorySelected,
  });

  IconData _iconForCategory(String category) {
    switch (category) {
      case 'Signature Coffee':
        return Icons.coffee_rounded;
      case 'Cold Brew':
        return Icons.ac_unit_rounded;
      case 'Non-Coffee':
        return Icons.emoji_food_beverage_rounded;
      case 'Artisan Pastry':
        return Icons.bakery_dining_rounded;
      default:
        return Icons.grid_view_rounded;
    }
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 42,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 20),
        itemCount: categories.length,
        separatorBuilder: (context, index) => const SizedBox(width: 10),
        itemBuilder: (context, index) {
          final category = categories[index];
          final isSelected = category == selectedCategory;

          return ChoiceChip(
            showCheckmark: false,
            avatar: Icon(
              _iconForCategory(category),
              size: 16,
              color: isSelected ? Colors.white : AppColors.caramelAccent,
            ),
            label: Text(category),
            selected: isSelected,
            onSelected: (_) => onCategorySelected(category),
            selectedColor: AppColors.caramelAccent,
            backgroundColor: AppColors.surface,
            labelStyle: TextStyle(
              color: isSelected ? Colors.white : AppColors.textPrimary,
              fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
              fontSize: 12.5,
            ),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(14),
              side: BorderSide(
                color: isSelected ? AppColors.caramelAccent : AppColors.border,
              ),
            ),
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
          );
        },
      ),
    );
  }
}
