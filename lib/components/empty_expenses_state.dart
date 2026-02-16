import 'package:flutter/material.dart';

class EmptyExpensesState extends StatelessWidget {
  const EmptyExpensesState({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            'No Expenses Found',
            style: TextStyle(
              fontWeight: FontWeight(600),
              fontSize: 26,
            )
          ),
          Text(
            'Tap + to add your first expense',
            style: TextStyle(
              fontWeight: FontWeight(400),
              fontSize: 16,
              color: Colors.grey,
            )
          )
        ],
      ),
    );
  }
}