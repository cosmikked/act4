import 'package:expense_tracker/components/category_filter_chip.dart';
import 'package:expense_tracker/constants/text_styles.dart';
import 'package:expense_tracker/models/category_model.dart';
import 'package:flutter/material.dart';
import '../constants/app_colors.dart';

class TotalSpentCard extends StatefulWidget {
  final double totalSpent;
  final String? selectedCategory;
  final int totalExpenses;

  const TotalSpentCard({
    super.key,
    required this.totalSpent,
    this.selectedCategory,
    required this.totalExpenses,
  });

  @override
  State<TotalSpentCard> createState() => _TotalSpentCardState();
}

class _TotalSpentCardState extends State<TotalSpentCard> {
  // int _selectedIndex = 0; // [0 - day, 1 - week, 2 - month]

  // get the total spent expenses based on the selected date range
  // double get totalSpent {
  //   switch (_selectedIndex) {
  //     case 0:
  //       return widget.totalSpentDay;
  //     case 1:
  //       return widget.totalSpentWeek;
  //     case 2:
  //       return widget.totalSpentMonth;
  //     default:
  //       return 0.0;
  //   }
  // }

  // String get label {
  //   switch (_selectedIndex) {
  //     case 0:
  //       return 'this day';
  //     case 1:
  //       return 'this week';
  //     case 2:
  //       return 'this month';
  //     default:
  //       return '';
  //   }
  // }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 130,
      child: Card(
        elevation: 4,
        color: AppColors.primary,
        margin: const EdgeInsets.all(8),
        child: Padding(
          padding: const EdgeInsets.all(12.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                widget.selectedCategory != null  ? 'Total Spent on ${widget.selectedCategory!}' : 'Total Spent',
                style: AppTextStyles.expenseTitle.copyWith(
                color: AppColors.inverse.withOpacity(0.95),
              )),
      
              Row(
                crossAxisAlignment: CrossAxisAlignment.baseline,
                textBaseline: TextBaseline.alphabetic,
                children: [
                  Text(
                    '\u20B1${widget.totalSpent.toStringAsFixed(2)}', 
                    style: AppTextStyles.pageTitle
                  ),
                  SizedBox(width: 7),

                  // SizedBox(
                  //   height: 20,
                  //   width: 70,
                  //   child: Column(
                  //     mainAxisSize: MainAxisSize.min,
                  //     children: [
                  //       Text(
                  //         widget.totalExpenses.toString(), 
                  //       ),
                  //       SizedBox(height: 4),
                  //       Text('Expenses')
                  //     ],
                  //   ),
                  //   )
              ],),
      
              SizedBox(height: 6), 
      
              // Row(
              //   children: [
              //   _buildToggleButton('Day', 0),
              //   SizedBox(width: 8),
              //   _buildToggleButton('Week', 1),
              //   SizedBox(width: 8),
              //   _buildToggleButton('Month', 2),
              // ],),
            ],
          ),
        ),
      ),
    );
  }

  // Widget _buildToggleButton(String label, int index) {
  //   bool isSelected = _selectedIndex == index;

  //   return GestureDetector(
  //     onTap:() {
  //       setState(() {
  //         _selectedIndex = index;
  //       });
  //     },
  //     child: Container(
  //       constraints: BoxConstraints(
  //         minWidth: 50,
  //         maxWidth: 70
  //       ),
  //       padding: EdgeInsets.all(8),
  //       decoration: BoxDecoration(
  //         color: isSelected? AppColors.inverse : AppColors.inverse.withOpacity(0.2),
  //         borderRadius: BorderRadius.circular(20),
  //       ),
  //       child: Center(
  //         child: Text(label, 
  //           style: TextStyle(
  //             fontWeight: FontWeight.w600,
  //             color: isSelected ? AppColors.primary : AppColors.inverse,
  //         )),
  //       ),
  //     )
  //   );
  // }


}
