import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

class SettlementScreen extends StatelessWidget {
  final String tripId;

  const SettlementScreen({
    super.key,
    required this.tripId,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar:
          AppBar(
        title: const Text(
          'Settlement',
        ),
      ),
      body:
          StreamBuilder<QuerySnapshot>(
        stream:
            FirebaseFirestore.instance
                .collection('trips')
                .doc(tripId)
                .collection(
                  'expenses',
                )
                .snapshots(),
        builder:
            (context, snapshot) {
          if (!snapshot.hasData) {
            return const Center(
              child:
                  CircularProgressIndicator(),
            );
          }

          final expenses =
              snapshot.data!.docs;

          final List<String>
              results = [];

          for (var expense
              in expenses) {
            final payer =
                expense['paidByName'];

            final amount =
                (expense['splitAmount']
                        as num)
                    .toDouble();

            final participants =
                List<String>.from(
              expense[
                  'participants'],
            );

            for (var member
                in participants) {
              if (member ==
                  expense['paidBy']) {
                continue;
              }

              results.add(
                '$member hutang Rp ${amount.toStringAsFixed(0)} ke $payer',
              );
            }
          }

          if (results.isEmpty) {
            return const Center(
              child:
                  Text(
                'No Settlement',
              ),
            );
          }

          return ListView.builder(
            itemCount:
                results.length,
            itemBuilder:
                (context, index) {
              return ListTile(
                leading:
                    const Icon(
                  Icons.payments,
                ),
                title:
                    Text(
                  results[index],
                ),
              );
            },
          );
        },
      ),
    );
  }
}