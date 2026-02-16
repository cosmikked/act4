import 'package:expense_tracker/constants/app_colors.dart';
import 'package:expense_tracker/constants/text_styles.dart';
import 'package:flutter/material.dart';

// reusable widget used when filtering expenses by category
class CategoryFilterChip extends StatelessWidget {
  final String label;
  final IconData icon;
  final Color color;
  final bool isSelected;
  final VoidCallback onTap;

  const CategoryFilterChip({
    super.key,
    required this.label,
    required this.icon,
    required this.color,
    required this.isSelected,
    required this.onTap
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: isSelected ? AppColors.primary : AppColors.inverse,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: isSelected ? AppColors.primary : Colors.grey.shade300,
            width: 1.5,)
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Transform.translate(
              offset: const Offset(0, -5),
              child: Icon(
                icon,
                color: isSelected ? AppColors.inverse.withOpacity(0.95) : color),
            ),
            SizedBox(width: 8),
            Text(
              label,
              style: AppTextStyles.buttonText.copyWith(
                color: isSelected ? AppColors.inverse.withOpacity(0.95) : Colors.grey.shade700,
              ),
            )
          ],
        ),
      )
    );
  }
}