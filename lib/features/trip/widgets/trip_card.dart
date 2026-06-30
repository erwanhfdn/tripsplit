import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

import '../screens/trip_detail_screen.dart';

class TripCard extends StatelessWidget {
  final QueryDocumentSnapshot trip;

  const TripCard({
    super.key,
    required this.trip,
  });

  @override
  Widget build(BuildContext context) {
    final start =
        (trip['startDate'] as Timestamp)
            .toDate();

    final end =
        (trip['endDate'] as Timestamp)
            .toDate();

    final members =
        (trip['members'] as List).length;

    final budget =
        trip.data().toString().contains('budget')
            ? trip['budget']
            : 0;

    final tripCode =
        trip.data().toString().contains(
                  'tripCode',
                )
            ? trip['tripCode']
            : '-';

    return InkWell(
      borderRadius:
          BorderRadius.circular(20),
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) =>
                TripDetailScreen(
              trip: trip,
            ),
          ),
        );
      },
      child: Container(
        margin:
            const EdgeInsets.only(
          bottom: 18,
        ),
        padding:
            const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius:
              BorderRadius.circular(
            20,
          ),
          boxShadow: [
            BoxShadow(
              color:
                  Colors.grey.shade200,
              blurRadius: 15,
              offset: const Offset(
                0,
                5,
              ),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment:
              CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  width: 60,
                  height: 60,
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
                      18,
                    ),
                  ),
                  child: const Icon(
                    Icons.flight_takeoff,
                    color:
                        Color(
                      0xffFF6B35,
                    ),
                    size: 30,
                  ),
                ),

                const SizedBox(
                  width: 15,
                ),

                Expanded(
                  child: Column(
                    crossAxisAlignment:
                        CrossAxisAlignment
                            .start,
                    children: [
                      Text(
                        trip['name'],
                        style:
                            const TextStyle(
                          fontSize: 18,
                          fontWeight:
                              FontWeight
                                  .bold,
                        ),
                      ),

                      const SizedBox(
                        height: 5,
                      ),

                      Text(
                        trip['location'],
                        style:
                            const TextStyle(
                          color:
                              Colors.grey,
                        ),
                      ),
                    ],
                  ),
                ),

                const Icon(
                  Icons
                      .arrow_forward_ios,
                  size: 18,
                ),
              ],
            ),

            const SizedBox(
              height: 20,
            ),

            Row(
              children: [
                const Icon(
                  Icons.calendar_month,
                  size: 18,
                  color: Colors.grey,
                ),
                const SizedBox(
                  width: 8,
                ),
                Expanded(
                  child: Text(
                    '${start.day}/${start.month}/${start.year} - ${end.day}/${end.month}/${end.year}',
                    style:
                        const TextStyle(
                      color:
                          Colors.grey,
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(
              height: 10,
            ),

            Row(
              children: [
                const Icon(
                  Icons.people,
                  size: 18,
                  color: Colors.grey,
                ),
                const SizedBox(
                  width: 8,
                ),
                Text(
                  '$members Members',
                  style:
                      const TextStyle(
                    color:
                        Colors.grey,
                  ),
                ),
              ],
            ),

            const SizedBox(
              height: 10,
            ),

            Row(
              children: [
                const Icon(
                  Icons
                      .account_balance_wallet,
                  size: 18,
                  color: Colors.grey,
                ),
                const SizedBox(
                  width: 8,
                ),
                Text(
                  'Budget : Rp $budget',
                  style:
                      const TextStyle(
                    color:
                        Colors.grey,
                  ),
                ),
              ],
            ),

            const SizedBox(
              height: 15,
            ),

            Container(
              padding:
                  const EdgeInsets
                      .symmetric(
                horizontal: 12,
                vertical: 8,
              ),
              decoration:
                  BoxDecoration(
                color:
                    const Color(
                      0xffFF6B35,
                    ).withOpacity(
                  0.10,
                ),
                borderRadius:
                    BorderRadius
                        .circular(
                  30,
                ),
              ),
              child: Text(
                'Trip Code : $tripCode',
                style:
                    const TextStyle(
                  color:
                      Color(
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
    );
  }
}