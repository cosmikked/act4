import 'package:expense_tracker/constants/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_slidable/flutter_slidable.dart';

class EditIcon extends StatelessWidget {
  final SlidableActionCallback onPressed;
  
  const EditIcon({super.key, required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return SlidableAction(
      onPressed: onPressed,
      icon: Icons.edit_outlined,
      backgroundColor: AppColors.secondary,
      foregroundColor: AppColors.inverse,
      borderRadius: BorderRadius.only(
        topLeft: Radius.circular(4),
        bottomLeft: Radius.circular(4),
      ),
    );
  }
}