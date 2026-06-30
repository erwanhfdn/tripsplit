import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

import '../../expense/screens/expense_screen.dart';
import 'trip_members_screen.dart';

class TripDetailScreen extends StatelessWidget {
  final QueryDocumentSnapshot trip;

  const TripDetailScreen({
    super.key,
    required this.trip,
  });

  @override
  Widget build(BuildContext context) {
    final data =
        trip.data() as Map<String, dynamic>;

    final start =
        (data['startDate'] as Timestamp)
            .toDate();

    final end =
        (data['endDate'] as Timestamp)
            .toDate();

    final members =
        (data['members'] as List?) ?? [];

    final budget =
        data['budget'] ?? 0;

    final tripCode =
        data['tripCode'] ?? '-';

    final description =
        data['description'] ?? '';

    return Scaffold(
      backgroundColor:
          const Color(0xffF5F1EC),

      appBar: AppBar(
        backgroundColor:
            const Color(0xffF5F1EC),
        elevation: 0,
        title: Text(
          data['name'],
          style: const TextStyle(
            color: Colors.black,
            fontWeight:
                FontWeight.bold,
          ),
        ),
      ),

      body: SingleChildScrollView(
        padding:
            const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment:
              CrossAxisAlignment.start,
          children: [
            Container(
              width: double.infinity,
              padding:
                  const EdgeInsets.all(25),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius:
                    BorderRadius.circular(
                        25),
                boxShadow: [
                  BoxShadow(
                    color:
                        Colors.grey.shade200,
                    blurRadius: 15,
                    offset:
                        const Offset(0, 5),
                  ),
                ],
              ),
              child: Column(
                children: [
                  Container(
                    width: 90,
                    height: 90,
                    decoration:
                        BoxDecoration(
                      color:
                          const Color(
                            0xffFF6B35,
                          ).withOpacity(
                            0.15,
                          ),
                      borderRadius:
                          BorderRadius
                              .circular(
                                  25),
                    ),
                    child: const Icon(
                      Icons.flight,
                      size: 45,
                      color:
                          Color(
                            0xffFF6B35,
                          ),
                    ),
                  ),

                  const SizedBox(
                    height: 20,
                  ),

                  Text(
                    data['name'],
                    style:
                        const TextStyle(
                      fontSize: 24,
                      fontWeight:
                          FontWeight.bold,
                    ),
                  ),

                  const SizedBox(
                    height: 10,
                  ),

                  Text(
                    data['location'],
                    style:
                        const TextStyle(
                      color:
                          Colors.grey,
                      fontSize: 16,
                    ),
                  ),

                  const SizedBox(
                    height: 20,
                  ),

                  Text(
                    '${start.day}/${start.month}/${start.year} - ${end.day}/${end.month}/${end.year}',
                    style:
                        const TextStyle(
                      fontWeight:
                          FontWeight.w500,
                    ),
                  ),

                  const SizedBox(
                    height: 20,
                  ),

                  Container(
                    padding:
                        const EdgeInsets
                            .symmetric(
                      horizontal: 15,
                      vertical: 10,
                    ),
                    decoration:
                        BoxDecoration(
                      color:
                          const Color(
                            0xffFF6B35,
                          ).withOpacity(
                            0.1,
                          ),
                      borderRadius:
                          BorderRadius
                              .circular(
                                  30),
                    ),
                    child: Text(
                      'Trip Code : $tripCode',
                      style:
                          const TextStyle(
                        color: Color(
                          0xffFF6B35,
                        ),
                        fontWeight:
                            FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(
              height: 30,
            ),

            const Text(
              'Description',
              style: TextStyle(
                fontSize: 20,
                fontWeight:
                    FontWeight.bold,
              ),
            ),

            const SizedBox(
              height: 10,
            ),

            Container(
              width: double.infinity,
              padding:
                  const EdgeInsets.all(
                      20),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius:
                    BorderRadius.circular(
                        20),
              ),
              child: Text(
                description.isEmpty
                    ? 'No description'
                    : description,
              ),
            ),

            const SizedBox(
              height: 30,
            ),

            Row(
              children: [
                Expanded(
                  child: _menuCard(
                    icon:
                        Icons.people,
                    title:
                        'Members',
                    subtitle:
                        '${members.length} People',
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) =>
                              TripMembersScreen(
                            tripId:
                                trip.id,
                          ),
                        ),
                      );
                    },
                  ),
                ),

                const SizedBox(
                  width: 15,
                ),

                Expanded(
                  child: _menuCard(
                    icon:
                        Icons.receipt_long,
                    title:
                        'Expenses',
                    subtitle:
                        'Manage',
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => ExpenseScreen(
                            tripId: trip.id,
                            tripName: data['name'],
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),

            const SizedBox(
              height: 20,
            ),

            Container(
              width: double.infinity,
              padding:
                  const EdgeInsets.all(
                      20),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius:
                    BorderRadius.circular(
                        20),
              ),
              child: Row(
                children: [
                  const Icon(
                    Icons
                        .account_balance_wallet,
                    color:
                        Color(
                          0xffFF6B35,
                        ),
                  ),

                  const SizedBox(
                    width: 10,
                  ),

                  Expanded(
                    child: Text(
                      'Budget : Rp $budget',
                      style:
                          const TextStyle(
                        fontWeight:
                            FontWeight
                                .bold,
                        fontSize: 16,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _menuCard({
    required IconData icon,
    required String title,
    required String subtitle,
    required VoidCallback onTap,
  }) {
    return InkWell(
      borderRadius:
          BorderRadius.circular(
              20),
      onTap: onTap,
      child: Container(
        padding:
            const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius:
              BorderRadius.circular(
                  20),
        ),
        child: Column(
          children: [
            Icon(
              icon,
              size: 35,
              color:
                  const Color(
                    0xffFF6B35,
                  ),
            ),

            const SizedBox(
              height: 10,
            ),

            Text(
              title,
              style:
                  const TextStyle(
                fontWeight:
                    FontWeight.bold,
              ),
            ),

            const SizedBox(
              height: 5,
            ),

            Text(
              subtitle,
              style:
                  const TextStyle(
                color:
                    Colors.grey,
              ),
            ),
          ],
        ),
      ),
    );
  }
}