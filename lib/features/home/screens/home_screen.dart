import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

import '../../trip/screens/create_trip_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final user =
        FirebaseAuth.instance.currentUser;

    return Scaffold(
      backgroundColor:
          const Color(0xffF5F1EC),

      body: SafeArea(
        child: Padding(
          padding:
              const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment:
                CrossAxisAlignment.start,
            children: [
              Text(
                'Hello, ${user?.displayName ?? 'Traveler'} 👋',
                style:
                    const TextStyle(
                  fontSize: 28,
                  fontWeight:
                      FontWeight.bold,
                ),
              ),

              const SizedBox(
                height: 8,
              ),

              const Text(
                'Split Smart, Travel Together',
                style: TextStyle(
                  color: Colors.grey,
                  fontSize: 16,
                ),
              ),

              const SizedBox(
                height: 30,
              ),

              Row(
                children: [
                  Expanded(
                    child:
                        _totalTripCard(),
                  ),
                  const SizedBox(
                    width: 15,
                  ),
                  Expanded(
                    child:
                        _totalExpenseCard(),
                  ),
                ],
              ),

              const SizedBox(
                height: 30,
              ),

              const Text(
                'Upcoming Trips',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight:
                      FontWeight.bold,
                ),
              ),

              const SizedBox(
                height: 15,
              ),

              Expanded(
                child:
                    StreamBuilder<
                        QuerySnapshot>(
                  stream:
                      FirebaseFirestore
                          .instance
                          .collection(
                              'trips')
                          .orderBy(
                            'startDate',
                          )
                          .snapshots(),
                  builder: (
                    context,
                    snapshot,
                  ) {
                    if (!snapshot
                        .hasData) {
                      return const Center(
                        child:
                            CircularProgressIndicator(),
                      );
                    }

                    final trips =
                        snapshot
                            .data!.docs;

                    if (trips.isEmpty) {
                      return Center(
                        child:
                            Column(
                          mainAxisAlignment:
                              MainAxisAlignment
                                  .center,
                          children: [
                            Icon(
                              Icons
                                  .flight_takeoff,
                              size: 80,
                              color: Colors
                                  .grey
                                  .shade400,
                            ),
                            const SizedBox(
                              height:
                                  20,
                            ),
                            const Text(
                              'No Trips Yet',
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
                      );
                    }

                    return ListView.builder(
                      itemCount:
                          trips.length,
                      itemBuilder:
                          (context,
                              index) {
                        final trip =
                            trips[index];

                        final data =
                            trip.data()
                                as Map<String,
                                    dynamic>;

                        final start =
                            (data['startDate']
                                    as Timestamp)
                                .toDate();

                        return Container(
                          margin:
                              const EdgeInsets.only(
                                  bottom:
                                      15),
                          padding:
                              const EdgeInsets.all(
                                  20),
                          decoration:
                              BoxDecoration(
                            color:
                                Colors.white,
                            borderRadius:
                                BorderRadius.circular(
                                    20),
                          ),
                          child: Row(
                            children: [
                              Container(
                                width:
                                    60,
                                height:
                                    60,
                                decoration:
                                    BoxDecoration(
                                  color:
                                      const Color(
                                    0xffFF6B35,
                                  ).withOpacity(
                                    0.15,
                                  ),
                                  borderRadius:
                                      BorderRadius.circular(
                                    18,
                                  ),
                                ),
                                child:
                                    const Icon(
                                  Icons.flight,
                                  color:
                                      Color(
                                    0xffFF6B35,
                                  ),
                                ),
                              ),

                              const SizedBox(
                                width:
                                    15,
                              ),

                              Expanded(
                                child:
                                    Column(
                                  crossAxisAlignment:
                                      CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      data['name'],
                                      style:
                                          const TextStyle(
                                        fontWeight:
                                            FontWeight.bold,
                                        fontSize:
                                            18,
                                      ),
                                    ),
                                    const SizedBox(
                                      height:
                                          5,
                                    ),
                                    Text(
                                      data['location'],
                                      style:
                                          const TextStyle(
                                        color:
                                            Colors.grey,
                                      ),
                                    ),
                                    const SizedBox(
                                      height:
                                          5,
                                    ),
                                    Text(
                                      '${start.day}/${start.month}/${start.year}',
                                      style:
                                          const TextStyle(
                                        color:
                                            Colors.grey,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        );
                      },
                    );
                  },
                ),
              ),
            ],
          ),
        ),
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
                  const CreateTripScreen(),
            ),
          );
        },
      ),
    );
  }

  Widget _totalTripCard() {
    return StreamBuilder<
        QuerySnapshot>(
      stream: FirebaseFirestore.instance
          .collection('trips')
          .snapshots(),
      builder:
          (context, snapshot) {
        final total =
            snapshot.data?.docs.length ??
                0;

        return Container(
          padding:
              const EdgeInsets.all(
                  25),
          decoration:
              BoxDecoration(
            color: Colors.white,
            borderRadius:
                BorderRadius.circular(
                    20),
          ),
          child: Column(
            children: [
              const Text(
                'Trips',
                style: TextStyle(
                  color:
                      Colors.grey,
                ),
              ),
              const SizedBox(
                height: 10,
              ),
              Text(
                '$total',
                style:
                    const TextStyle(
                  fontSize: 30,
                  fontWeight:
                      FontWeight.bold,
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _totalExpenseCard() {
    return StreamBuilder<
        QuerySnapshot>(
      stream: FirebaseFirestore.instance
          .collectionGroup(
              'expenses')
          .snapshots(),
      builder:
          (context, snapshot) {
        double total = 0;

        if (snapshot.hasData) {
          for (var doc
              in snapshot.data!.docs) {
            total +=
                (doc['amount']
                        as num)
                    .toDouble();
          }
        }

        return Container(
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
                BorderRadius.circular(
                    20),
          ),
          child: Column(
            children: [
              const Text(
                'Expenses',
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
                textAlign:
                    TextAlign.center,
                style:
                    const TextStyle(
                  color:
                      Colors.white,
                  fontSize: 20,
                  fontWeight:
                      FontWeight.bold,
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}