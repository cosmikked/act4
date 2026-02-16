import 'package:expense_tracker/constants/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_slidable/flutter_slidable.dart';

class DeleteIcon extends StatelessWidget {
  final SlidableActionCallback onPressed;
  
  const DeleteIcon({super.key, required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return SlidableAction(
      onPressed: onPressed,
      icon: Icons.delete_outline,
      backgroundColor: AppColors.red,
      foregroundColor: AppColors.inverse,
      borderRadius: BorderRadius.only(
        topRight: Radius.circular(16),
        bottomRight: Radius.circular(16),
      ),
    );
  }
}