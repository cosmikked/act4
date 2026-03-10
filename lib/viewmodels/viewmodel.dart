import 'package:expense_tracker/models/expense_model.dart';
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class ViewModel {
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  Stream<List<Expense>> get expensesStream {
    return _db.collection('expenses').
      where('deletedAt', isNull: true)
      .snapshots()
      .map(
      (snapshot) => snapshot.docs.map(
        (doc) => Expense.fromFirestore(doc, null),
      )
      .toList(),
    );
  }


  Future<String?> addExpense(Expense expense) async {
    if(expense.name.trim().isEmpty) {
      return "Title cannot be empty";
    }

    if(expense.amount <= 0) {
      return "Amount must be greater than zero";
    }

    await _db.collection('expenses').add(expense.toFirestore());

    return null;
  }

  Future<String?> editExpense(Expense expense) async {
    if(expense.name.trim().isEmpty) {
      return "Title cannot be empty";
    }

    if(expense.amount <= 0) {
      return "Amount must be greater than zero";
    }

    await _db.collection('expenses').doc(expense.id).update(expense.toFirestore());

    return null;
  }

  Future<void> deleteExpense(String id) async {
    await _db.collection('expenses').doc(id).update({
      'deletedAt': DateTime.now()
    });
  }
}