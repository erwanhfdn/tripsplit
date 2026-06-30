
import 'package:cloud_firestore/cloud_firestore.dart';

class ExpenseModel {
  final String id;
  final String title;
  final double amount;
  final String category;
  final String paidBy;
  final List<dynamic> splitWith;
  final String note;
  final DateTime createdAt;

  ExpenseModel({
    required this.id,
    required this.title,
    required this.amount,
    required this.category,
    required this.paidBy,
    required this.splitWith,
    required this.note,
    required this.createdAt,
  });

  factory ExpenseModel.fromFirestore(
    DocumentSnapshot doc,
  ) {
    final data =
        doc.data() as Map<String, dynamic>;

    return ExpenseModel(
      id: doc.id,
      title: data['title'],
      amount:
          (data['amount'] as num).toDouble(),
      category: data['category'],
      paidBy: data['paidBy'],
      splitWith: data['splitWith'],
      note: data['note'],
      createdAt:
          (data['createdAt'] as Timestamp)
              .toDate(),
    );
  }
}