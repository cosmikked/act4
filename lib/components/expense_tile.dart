import 'package:expense_tracker/components/category_icon.dart';
import 'package:expense_tracker/constants/app_colors.dart';
import 'package:expense_tracker/constants/text_styles.dart';
import 'package:expense_tracker/models/expense_model.dart';
import 'package:flutter/material.dart';
import 'package:expense_tracker/models/category_model.dart';
import 'package:intl/intl.dart';

class ExpenseTile extends StatelessWidget {
  final Expense expense;
  final Category? category;

  const ExpenseTile({
    super.key,
    required this.expense,
    required this.category});

  @override
  Widget build(BuildContext context) {
    final formattedDate = DateFormat('MMM d, y').format(expense.date);

    return Container(
      decoration: BoxDecoration(
        color: AppColors.inverse,
        borderRadius: BorderRadius.circular(10)
      ),
      child: ListTile(
        leading: CategoryIcon(category: category ?? Category()),
    
        title: Text(
          expense.name,
          style: TextStyle(
            fontWeight: FontWeight.bold,
          )),
    
        subtitle: Text(
          expense.category,
          style: TextStyle(
            color: Colors.grey,
            fontSize: 12
          )),
    
        trailing: Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          mainAxisSize: MainAxisSize.min,
          children: [
          Text(
            '\u20B1${expense.amount.toStringAsFixed(2)}',
            style: AppTextStyles.sectionTitle),
          SizedBox(width: 8),
          Text(
            formattedDate,
            style: TextStyle(
    
            ),
          ),
          // Container(
          //   decoration: BoxDecoration(
          //     borderRadius: BorderRadius.circular(5),
          //     color: AppColors.primary.withOpacity(0.1),
          //   ),
          //   child: Padding(
          //     padding: const EdgeInsets.all(4.0),
          //     child: Icon(
          //       Icons.edit_outlined,
          //       size: 20,
          //       weight: 100, 
          //       color: AppColors.primary.withOpacity(0.9)),
          //   ),
          // )
        ],)
      ),
    );
  }
}