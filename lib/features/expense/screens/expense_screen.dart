import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

import '../widgets/expense_card.dart';
import 'add_expense_screen.dart';

class ExpenseScreen extends StatelessWidget {
  final String tripId;
  final String tripName;

  const ExpenseScreen({
    super.key,
    required this.tripId,
    required this.tripName,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor:
          const Color(0xffF5F1EC),

      appBar: AppBar(
        backgroundColor:
            const Color(0xffF5F1EC),
        elevation: 0,
        title: Text(
          tripName,
          style: const TextStyle(
            color: Colors.black,
            fontWeight:
                FontWeight.bold,
          ),
        ),
      ),

      body: StreamBuilder<QuerySnapshot>(
        stream: FirebaseFirestore.instance
            .collection('trips')
            .doc(tripId)
            .collection('expenses')
            .orderBy(
              'createdAt',
              descending: true,
            )
            .snapshots(),
        builder: (context, snapshot) {
          if (!snapshot.hasData) {
            return const Center(
              child:
                  CircularProgressIndicator(),
            );
          }

          final expenses =
              snapshot.data!.docs;

          double total = 0;

          for (var expense
              in expenses) {
            total +=
                (expense['amount']
                        as num)
                    .toDouble();
          }

          return Column(
            children: [
              Container(
                margin:
                    const EdgeInsets.all(
                        20),
                padding:
                    const EdgeInsets.all(
                        25),
                decoration:
                    BoxDecoration(
                  color:
                      const Color(
                    0xffFF6B35,
                  ),
                  borderRadius:
                      BorderRadius
                          .circular(
                              25),
                ),
                child: Column(
                  children: [
                    const Text(
                      'Total Expense',
                      style: TextStyle(
                        color:
                            Colors.white70,
                      ),
                    ),
                    const SizedBox(
                      height: 10,
                    ),
                    Text(
                      'Rp ${total.toStringAsFixed(0)}',
                      style:
                          const TextStyle(
                        color:
                            Colors.white,
                        fontSize:
                            28,
                        fontWeight:
                            FontWeight
                                .bold,
                      ),
                    ),
                  ],
                ),
              ),

              Expanded(
                child: expenses.isEmpty
                    ? Center(
                        child:
                            Column(
                          mainAxisAlignment:
                              MainAxisAlignment
                                  .center,
                          children: [
                            Icon(
                              Icons
                                  .receipt_long,
                              size:
                                  80,
                              color:
                                  Colors
                                      .grey
                                      .shade400,
                            ),
                            const SizedBox(
                              height:
                                  20,
                            ),
                            const Text(
                              'No Expense Yet',
                              style:
                                  TextStyle(
                                fontSize:
                                    20,
                                fontWeight:
                                    FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      )
                    : ListView.builder(
                        padding:
                            const EdgeInsets
                                .symmetric(
                          horizontal:
                              20,
                        ),
                        itemCount:
                            expenses.length,
                        itemBuilder:
                            (
                          context,
                          index,
                        ) {
                          return ExpenseCard(
                            expense:
                                expenses[
                                    index],
                          );
                        },
                      ),
              ),
            ],
          );
        },
      ),

      floatingActionButton:
          FloatingActionButton(
        backgroundColor:
            const Color(
          0xffFF6B35,
        ),
        child: const Icon(
          Icons.add,
          color: Colors.white,
        ),
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) =>
                  AddExpenseScreen(
                tripId: tripId,
              ),
            ),
          );
        },
      ),
    );
  }
}