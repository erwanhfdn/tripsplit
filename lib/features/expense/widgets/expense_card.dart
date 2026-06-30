import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

class ExpenseCard extends StatelessWidget {
  final QueryDocumentSnapshot expense;

  const ExpenseCard({
    super.key,
    required this.expense,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        leading: const CircleAvatar(
          child:
              Icon(Icons.attach_money),
        ),
        title: Text(
          expense['title'],
        ),
        subtitle: Text(
          expense['paidByName'],
        ),
        trailing: Text(
          'Rp ${expense['amount']}',
          style: const TextStyle(
            fontWeight:
                FontWeight.bold,
          ),
        ),
      ),
    );
  }
}