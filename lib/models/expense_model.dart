import 'package:cloud_firestore/cloud_firestore.dart';

class Expense {
  String? id;
  String name;
  double amount;
  String category;
  DateTime date;
  DateTime? deletedAt;

  Expense({
    this.id,
    required this.name,
    required this.amount,
    required this.category,
    required this.date,

  });

  // converts a firestore document snapshot to an Expense dart object
  factory Expense.fromFirestore(
    DocumentSnapshot<Map<String, dynamic>> snapshot, 
    SnapshotOptions? options
  ) {
    final data = snapshot.data();
    return Expense(
      id: snapshot.id,
      category: data?['category'],
      name: data?['name'],
      amount: data?['amount'],
      date: (data?['date'] as Timestamp).toDate(),
    );
  }

  // converts Expense dart object to a map for Firestore storage prep
  Map<String, dynamic> toFirestore() {
    return {
      'category': category,
      'name': name,
      'amount': amount, 
      'date': Timestamp.fromDate(date),
      'deletedAt': deletedAt
    };
  }
}
