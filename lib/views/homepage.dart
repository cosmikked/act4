import 'package:expense_tracker/components/add_expense_bottom_sheet.dart';
import 'package:expense_tracker/components/category_filters.dart';
import 'package:expense_tracker/components/delete.dart';
import 'package:expense_tracker/components/edit.dart';
import 'package:expense_tracker/components/empty_expenses_state.dart';
import 'package:expense_tracker/components/expense_tile.dart';
import 'package:expense_tracker/components/total_spent_card.dart';
import 'package:expense_tracker/components/category_icon.dart';
import 'package:expense_tracker/constants/text_styles.dart';
import 'package:expense_tracker/models/category_model.dart';
import 'package:expense_tracker/constants/app_colors.dart';
import 'package:expense_tracker/models/expense_model.dart';
import 'package:expense_tracker/viewmodels/expense_viewmodel.dart';
import 'package:expense_tracker/viewmodels/viewmodel.dart';
import 'package:provider/provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_slidable/flutter_slidable.dart';
import 'package:expense_tracker/viewmodels/category_viewmodel.dart';


class HomePage extends StatefulWidget {


  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  String? selectedCategory; // null means 'all'

  @override
  Widget build(BuildContext context) {
    final buildContext = context;
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.primary,
        title: Text(
          'Expenses', style: AppTextStyles.appBarTitle,
        ),
        // actions: [
        //   IconB
        // ],
      ),
      body: SafeArea(
        child: StreamBuilder<List<Expense>>(
          stream: Provider.of<ViewModel>(context).expensesStream,
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return Center(child: CircularProgressIndicator());
            }

            if (snapshot.hasError) {
              return Center(child: Text('Error: ${snapshot.error}'));
            }

            // fetches the expenses based on the selected category
            final allExpenses = snapshot.data ?? [];
            final expenses = selectedCategory == null 
              ? allExpenses 
              : allExpenses.where((e) => e.category == selectedCategory).toList();

            final totalSpent = expenses.fold<double>(
            0, 
            (sum, expense) => sum + expense.amount,
            );
        
            return Column(
              children: [
                TotalSpentCard(totalSpent: totalSpent, selectedCategory: selectedCategory,  totalExpenses: expenses.length,),
        
                // instantiates the CategoryFilters stateless widget
                // passes the selectedCategory to determine how filter chips are displayed
                // defines a callback function to be called from the CategoryFilters when a chip is selected 
                // callback function changes the state which determines the list of expenses to be rendered by ListView.builder
                CategoryFilters(
                  selectedCategory: selectedCategory, 
                  onCategorySelected: (category) {
                    setState(() {
                      selectedCategory = category;
                    });
                  }
                ), 
        
              if(expenses.isEmpty) 
                Expanded(child: EmptyExpensesState())
              else
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: ListView.separated(
                      itemCount: expenses.length,
                      separatorBuilder: (context, index) => SizedBox(height: 8),
                      itemBuilder: (context, index) {
                        final item = expenses[index];
                        return Slidable(
                          key: Key(item.id.toString()),
                          endActionPane: ActionPane(
                            extentRatio: 0.3,
                            motion: const ScrollMotion(),
                            children: [
                              EditIcon(
                                onPressed: (context) {
                                  showAddExpenseSheet(
                                  context, 
                                  expenseId: item.id,
                                  expense: item
                                  );
                                  
                                },),
                              DeleteIcon(
                                onPressed: (context) => _confirmDelete(
                                  buildContext, 
                                  context.read<ViewModel>(), 
                                  item.id!
                                ),
                              )
                            ],
                          ),
                          child: ExpenseTile(expense: item, category: Categories.getCategory(item.category))
                        );
                      }
                    ),
                  ),
                )
              ],
            );
          },
        ),
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: AppColors.primary,
        child: const Icon(Icons.add, color: AppColors.inverse),
        onPressed: () => showAddExpenseSheet(context),
      ),
    );
  }

    void showAddExpenseSheet(BuildContext context, {String? expenseId, Expense? expense}) {
    showModalBottomSheet(
      context: context,
      isDismissible: false,
      enableDrag: false,
      isScrollControlled: true,
      builder: (context) => AddExpenseBottomSheet(
        expenseId: expenseId, expense: expense,
      ),
    );
  }

  // confirmation dialog before deleting
  Future<void> _confirmDelete(
    BuildContext context,
    ViewModel viewModel,
    String id,
  ) async {
    final bool? confirmed = await showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Delete Book'),
        content: const Text('Are you sure you want to delete this book?'),
        actions: [
          TextButton(
            onPressed: () {Navigator.of(dialogContext).pop(false);},
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              viewModel.deleteExpense(id);
              Navigator.of(dialogContext).pop(true);
            },
            child: const Text('Delete', style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );

    if(confirmed == true) {
      if(!mounted) return;

      final snackBar = SnackBar(
          content: Text('Expense deleted successfully!'),
          backgroundColor: AppColors.red, //
      );
      
      ScaffoldMessenger.of(context).showSnackBar(snackBar);
    } else {
      if(!mounted) return;
      // The dialog was cancelled or dismissed
      final snackBar = SnackBar(
          content: Text('Deletion cancelled.'),
          backgroundColor: AppColors.red,
      );
      ScaffoldMessenger.of(context).showSnackBar(snackBar);
    }
  }

  
}
