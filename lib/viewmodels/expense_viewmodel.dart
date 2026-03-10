// import 'package:expense_tracker/models/expense_model.dart';
// import 'package:flutter/material.dart';

// class ExpenseViewModel with ChangeNotifier{
//   final Map<int, Expense> _expensesById = <int, Expense>{};
//   final Map<String, List<int>> _expensesByCategory = <String, List<int>>{};

//   List<Expense> get expenses => _expensesById.values.toList();

//   // gets all expenses in a specific category 
//   List<Expense> getExpensesByCategory(String category) {
//     final ids = _expensesByCategory[category];
//     if (ids == null) return [];
//     return ids.map((id) => _expensesById[id]).whereType<Expense>().toList();
//   } 

//   void initialExpenses() {
//     final initialExpenses = [
//       Expense(
//         id: 1,
//         name: 'Groceries',
//         amount: 50.0,
//         category: 'Food',
//         date: DateTime.now().subtract(Duration(days: 2)),
//       ),
//       Expense(
//         id: 2,
//         name: 'Bus Ticket',
//         amount: 2.5,
//         category: 'Transportation',
//         date: DateTime.now().subtract(Duration(days: 1)),
//       ),
//     ];

//     for (var expense in initialExpenses) {
//       _expensesById[expense.id] = expense;
//       _expensesByCategory.putIfAbsent(expense.category, () => []);
//       _expensesByCategory[expense.category]!.add(expense.id);
//     }
//     notifyListeners();
//   }

//   // add Expense to the expensesById map, then add its id to the corresponding category list
//   void addExpense(Expense expense) {
//     _expensesById[expense.id] = expense;
//     _expensesByCategory.putIfAbsent(expense.category, () => []);
//     _expensesByCategory[expense.category]!.add(expense.id);
//     notifyListeners();
//   }

//   void updateExpense(int id, Expense updatedExpense) {
//     final oldExpense = _expensesById[id];
//     if (oldExpense == null) return;

//     final String oldCategory = oldExpense.category;
//     final String newCategory = updatedExpense.category;

//     _expensesById[id] = updatedExpense;

//     // need to remove the id from its old category list, then add it to the new category list
//     if (oldCategory != newCategory) {
//       _expensesByCategory[oldCategory]?.remove(id);

//       _expensesByCategory.putIfAbsent(newCategory, () => []);
//       _expensesByCategory[newCategory]!.add(id);
//     }

//     notifyListeners();
//   }

//   void deleteExpense(int id) {
//     if (_expensesById[id] == null) return;

//     String category = _expensesById[id]!.category;

//     _expensesById.remove(id);
//     _expensesByCategory[category]?.remove(id);

//     notifyListeners();
//   }


//   int generateId () {
//     if (_expensesById.isEmpty) {
//     return 1;
//   }
//   // find the max existing ID
//   int maxId = _expensesById.keys.reduce((a, b) => a > b ? a : b);
//   return maxId + 1;
//   }

//   double getTotal(String? category) {
//     if (category != null) {
//       return getExpensesByCategory(category).fold(0.0, (sum, expense) => sum + expense.amount);
//     } else {
//       return _expensesById.values.fold(0.0, (sum, expense) => sum + expense.amount);
//     }
//   }

//   }
