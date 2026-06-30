import 'package:cloud_firestore/cloud_firestore.dart';

class ExpenseModel {
  final String id;
  final String title;
  final String description;
  final double amount;
  final String category;
  final String payerId;
  final String tripId;
  final List participants;
  final Timestamp createdAt;

  ExpenseModel({
    required this.id,
    required this.title,
    required this.description,
    required this.amount,
    required this.category,
    required this.payerId,
    required this.tripId,
    required this.participants,
    required this.createdAt,
  });

  factory ExpenseModel.fromFirestore(
    DocumentSnapshot doc,
  ) {
    final data =
        doc.data() as Map<String, dynamic>;

    return ExpenseModel(
      id: doc.id,
      title: data['title'] ?? '',
      description:
          data['description'] ?? '',
      amount:
          (data['amount'] ?? 0)
              .toDouble(),
      category:
          data['category'] ?? '',
      payerId:
          data['payerId'] ?? '',
      tripId:
          data['tripId'] ?? '',
      participants:
          data['participants'] ?? [],
      createdAt:
          data['createdAt'] ??
              Timestamp.now(),
    );
  }
}