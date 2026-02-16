import 'package:expense_tracker/components/category_filter_chip.dart';
import 'package:expense_tracker/constants/app_colors.dart';
import 'package:expense_tracker/models/category_model.dart';
import 'package:expense_tracker/viewmodels/category_viewmodel.dart';
import 'package:flutter/material.dart';

// displays the UI of the category filter tabs 

class CategoryFilters extends StatelessWidget {
  final String? selectedCategory; // null is "all" categories
  final Function(String?) onCategorySelected;

  const CategoryFilters({
    super.key,
    required this.selectedCategory,
    required this.onCategorySelected
    });

  @override
  Widget build(BuildContext context) {
    final List<Category> categories = Categories.categories.values.toList();

    return SizedBox(
      height: 35,
      child: ListView(
        scrollDirection: Axis.horizontal,
        padding: EdgeInsets.symmetric(horizontal: 16),
        children: [
          // 'all' chip
          CategoryFilterChip(
            label: 'All',
            icon: Icons.grid_view_outlined,
            color: AppColors.primary,
            isSelected: selectedCategory == null,
            onTap: () {
              onCategorySelected(null);
            }
          ),
      
          const SizedBox(width: 8),
      
          ...categories.map(
            (category) {
              return Padding(
                padding: const EdgeInsets.only(right: 8.0),
                child: CategoryFilterChip(
                  label: category.name, 
                  icon: category.icon, 
                  color: category.color, 
                  isSelected: selectedCategory == category.name, 
                  onTap: () {
                    onCategorySelected(category.name);
                  }),
              );
            }
          )
        ],
      ),
    );
  }
}