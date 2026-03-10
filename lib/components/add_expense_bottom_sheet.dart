import 'package:expense_tracker/constants/app_colors.dart';
import 'package:expense_tracker/constants/text_styles.dart';
import 'package:expense_tracker/models/category_model.dart';
import 'package:expense_tracker/models/expense_model.dart';
import 'package:expense_tracker/viewmodels/category_viewmodel.dart';
import 'package:expense_tracker/viewmodels/expense_viewmodel.dart';
import 'package:expense_tracker/viewmodels/viewmodel.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

class AddExpenseBottomSheet extends StatefulWidget {
  final Expense? expense;
  final String? expenseId;
  const AddExpenseBottomSheet({super.key, this.expense, this.expenseId});

  @override
  State<AddExpenseBottomSheet> createState() => _AddExpenseBottomSheetState();
}

class _AddExpenseBottomSheetState extends State<AddExpenseBottomSheet> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _nameController;
  late TextEditingController _amountController;
  late TextEditingController _dateController;
  late Category _selectedCategory;
  late DateTime _selectedDate;
  final List<Category> categories = Categories.categories.values.toList();

  @override
  void initState() {
    _nameController = TextEditingController(text: widget.expense?.name ?? '');
    _amountController = TextEditingController(text: widget.expense?.amount.toString() ?? '');
    _dateController = TextEditingController();

    if (widget.expense != null) {
      _selectedCategory = categories.firstWhere(
        (cat) => cat.name == widget.expense!.category,
        orElse: () => categories[0],
      );
      _selectedDate = widget.expense!.date;
      _dateController.text = DateFormat('MMMM dd, yyyy').format(_selectedDate);
    } else {
      _selectedCategory = categories[0]; // default value
      _selectedDate = DateTime.now();
      _dateController.text = DateFormat('MMMM dd, yyyy').format(_selectedDate);
    }

    super.initState();
  }

    @override
  void dispose() {
    _nameController.dispose();
    _amountController.dispose();
    _dateController.dispose();
    super.dispose();
  }

  Future<void> _selectDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context, 
      firstDate: DateTime(2000), 
      lastDate: DateTime.now());

      if (picked != null && picked != _selectedDate) {
        setState(() {
          _selectedDate = picked;
          _dateController.text = DateFormat('dd/MM/yyyy').format(_selectedDate);
        });
      }
  }

  @override
  Widget build(BuildContext context) {
    final isEditing = widget.expense != null;

    return SafeArea(
      child: Padding(
        padding: EdgeInsets.only(
          left: 16, 
          right: 16,
          top: 16,
          bottom: MediaQuery.of(context).viewInsets.bottom + 16
        ),
        child: Form(
          key: _formKey,
          child: SizedBox(
            height: MediaQuery.of(context).size.height * 0.55,
            child: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.max,
                children: [
                    Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        isEditing ? 'Edit Expense' : 'Add Expense',
                        style: AppTextStyles.sectionTitle,
                      ),
                      IconButton(
                        icon: const Icon(Icons.close),
                        onPressed: () => Navigator.pop(context),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                    
                  TextFormField(
                    controller: _nameController,
                    decoration: InputDecoration(
                      labelText: 'Title *',
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8)
                      )
                    ),
                    validator: _validateTitle,
                  ),
                  const SizedBox(height: 16),
                    
                  TextFormField(
                    controller: _amountController,
                    keyboardType: TextInputType.number,
                    decoration: InputDecoration(
                      labelText: 'Amount *',
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8)
                      )
                    ),
                    validator: _validateAmount,
                  ),
                  const SizedBox(height: 16),
                    
                  CategoryDropDown(
                    selectedCategory: _selectedCategory, 
                    categories: categories, 
                    onChanged: (newCategory) {
                      setState(() {
                        _selectedCategory = newCategory;
                      });
                    }
                  ), 
                  const SizedBox(height: 16),
                  
                  TextFormField(
                    controller: _dateController,
                    readOnly: true,
                    decoration: InputDecoration(
                      labelText: 'Date *',
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8)
                      )
                    ),
                    onTap: () {
                      _selectDate(context);
                    }
                  ), 
                  SizedBox(height: 16),
                    
                  ElevatedButton(
                    onPressed: _saveExpense, 
                    style: ButtonStyle(
                      backgroundColor: WidgetStateProperty.all(AppColors.primary),
                    ),
                    child: Text(
                      isEditing ? 'Update Expense' : 'Add Expense',
                      style: AppTextStyles.buttonText,
                    ))
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  String? _validateTitle(String? value) {
    if(value == null || value.isEmpty) {
      return 'Please enter a title.';
    } 
    if(value.length > 255) {
      return 'Cannot have a title of more than 255 characters in length';
    }
    return null;
  }

  String? _validateAmount(String? value) {
    if(value == null || value.isEmpty) {
      return 'Please enter an amount.';
    }

    final amount = double.tryParse(value);
  if (amount == null) {
    return 'Please enter a valid number';
  }
  if (amount <= 0) {
    return 'Amount must be greater than 0';
  }
    return null;
  }

  void _saveExpense() {
    if(_formKey.currentState!.validate()) {
      final viewModel = Provider.of<ViewModel>(context, listen: false);

      
      final expense = Expense(
        id: widget.expense?.id,
        name: _nameController.text, 
        amount: double.tryParse(_amountController.text) ?? 0.0, 
        category: _selectedCategory.name, 
        date: _selectedDate); 

        if (widget.expenseId != null) {
          viewModel.editExpense(expense);
        } else {
          viewModel.addExpense(expense);
        }
        
        Navigator.pop(context);

        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: widget.expenseId == null ? Text('Successfully added expense!') : Text('Successfully edited expense!'),
            backgroundColor: AppColors.secondary,)
        );
        
    }
  }
}

class CategoryDropDown extends StatelessWidget {
  final Category selectedCategory;
  final List<Category> categories;
  final Function(Category) onChanged;

  const CategoryDropDown({
    super.key, 
    required this.selectedCategory, 
    required this.categories,
    required this.onChanged
  });

  @override
  Widget build(BuildContext context) {
    return DropdownButtonFormField<Category>(
                  initialValue: selectedCategory,
                  decoration: InputDecoration(
                    labelText: 'Select a category',
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8)
                    )
                  ),

                  selectedItemBuilder: (BuildContext context) {
                    return categories
                      .map((Category category) {
                      return _buildDropDownItem(category);
                    }).toList();
                  },

                  items: categories.map((Category category) {
                    return DropdownMenuItem<Category>(
                      value: category,
                      child: _buildDropDownItem(category)
                      );
                  }).toList(),

                  onChanged: (Category? newValue) {
                    if (newValue != null) {
                      onChanged(newValue);
                    }
                  }
                );
  }

  Widget _buildDropDownItem(Category category) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(category.icon, color: category.color, size: 20),
        const SizedBox(width: 12),
        Text(category.name),
      ],
    );
  }
}