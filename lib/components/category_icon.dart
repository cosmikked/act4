import 'package:expense_tracker/constants/app_colors.dart';
import 'package:expense_tracker/models/category_model.dart';
import 'package:flutter/material.dart';

// custom labels for category used in the expense tiles and forms
// dynamically changes appearance based on whether name is showed or not
// if name is showed - displays as a pill
// if name not showed - displays as an icon
class CategoryIcon extends StatelessWidget {
  final Category category;
  final bool showName;

  const CategoryIcon({
    super.key,
    required this.category,
    this.showName = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      constraints: showName
          ? const BoxConstraints(maxWidth: 150)
          : const BoxConstraints(
              minWidth: 44,
              minHeight: 44,
              maxWidth: 48,
              maxHeight: 48,
            ),
      decoration: BoxDecoration(
        color: showName
            ? category.color.withOpacity(0.15)
            : category.color.withOpacity(0.3),
        borderRadius: BorderRadius.circular(showName ? 30 : 12),
      ),
      child: Padding(
        padding: showName
            ? const EdgeInsets.symmetric(horizontal: 12, vertical: 8)
            : const EdgeInsets.all(8),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          mainAxisSize: showName ? MainAxisSize.min : MainAxisSize.max,
          children: [
            Icon(category.icon, color: category.color, size: 23),
            if (showName) ...[
            const SizedBox(width: 4),
            Text(
              category.name,
              style: TextStyle(
                color: category.color,
                fontWeight: FontWeight.w500,
                fontSize: 13,
              ),
            ),
          ],
          ],
        ),
      ),
    );
  }
}
