import 'package:expense_tracker/constants/app_colors.dart';
import 'package:expense_tracker/models/category_model.dart';
import 'package:flutter/material.dart';

// pseudo view model for categories, contains a list of predefined categories 
class Categories {
  static final Map<String, Category> _categories = {
    'Food': Category(name: 'Food', icon: Icons.fastfood_outlined, color: AppColors.food),
    'Transportation': Category(name: 'Transportation', icon: Icons.emoji_transportation_outlined, color: AppColors.transportation),
    'Dormitory': Category(name: 'Dormitory', icon: Icons.house_outlined, color: AppColors.dorm),
    'School': Category(name: 'School', icon: Icons.school_outlined, color: AppColors.school),
    'Utilities': Category(name: 'Utilities', icon: Icons.water_drop_outlined, color: AppColors.utilities),
    'Savings': Category(name: 'Savings', icon: Icons.wallet_outlined, color: AppColors.savings),
    'Personal': Category(name: 'Personal', icon: Icons.favorite_border_outlined, color: AppColors.personal),
    'Miscellaneous': Category(name: 'Miscellaneous', icon: Icons.miscellaneous_services_outlined, color: AppColors.miscellaneous),
  };

  static Map<String, Category> get categories => _categories;
  static Category? getCategory(String key) => _categories[key];
}