import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

import '../widgets/trip_card.dart';
import 'create_trip_screen.dart';
import 'join_trip_screen.dart';

class TripScreen extends StatefulWidget {
  const TripScreen({super.key});

  @override
  State<TripScreen> createState() =>
      _TripScreenState();
}

class _TripScreenState
    extends State<TripScreen> {
  String search = '';

  @override
  Widget build(BuildContext context) {
    final user =
        FirebaseAuth.instance.currentUser;

    return Scaffold(
      backgroundColor:
          const Color(0xffF5F1EC),

      appBar: AppBar(
        backgroundColor:
            const Color(0xffF5F1EC),
        elevation: 0,
        title: const Text(
          "My Trips",
          style: TextStyle(
            color: Colors.black,
            fontWeight:
                FontWeight.bold,
          ),
        ),
      ),

      body: Padding(
        padding:
            const EdgeInsets.all(20),
        child: Column(
          children: [
            TextField(
              onChanged: (value) {
                setState(() {
                  search =
                      value.toLowerCase();
                });
              },
              decoration:
                  InputDecoration(
                hintText:
                    "Search Trip",
                prefixIcon:
                    const Icon(
                  Icons.search,
                ),
                filled: true,
                fillColor:
                    Colors.white,
                border:
                    OutlineInputBorder(
                  borderRadius:
                      BorderRadius.circular(
                          18),
                  borderSide:
                      BorderSide.none,
                ),
              ),
            ),

            const SizedBox(
              height: 20,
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
                        .where(
                          'members',
                          arrayContains:
                              user?.uid,
                        )
                        .orderBy(
                          'createdAt',
                          descending:
                              true,
                        )
                        .snapshots(),
                builder:
                    (context,
                        snapshot) {
                  if (snapshot
                          .connectionState ==
                      ConnectionState
                          .waiting) {
                    return const Center(
                      child:
                          CircularProgressIndicator(),
                    );
                  }

                  if (snapshot
                      .hasError) {
                    return Center(
                      child: Text(
                        snapshot.error
                            .toString(),
                      ),
                    );
                  }

                  if (!snapshot
                          .hasData ||
                      snapshot
                          .data!
                          .docs
                          .isEmpty) {
                    return Center(
                      child: Column(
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
                            height: 20,
                          ),
                          const Text(
                            'No Trips Yet',
                            style:
                                TextStyle(
                              fontSize:
                                  22,
                              fontWeight:
                                  FontWeight
                                      .bold,
                            ),
                          ),
                          const SizedBox(
                            height: 10,
                          ),
                          const Text(
                            'Create your first trip',
                            style:
                                TextStyle(
                              color:
                                  Colors.grey,
                            ),
                          ),
                        ],
                      ),
                    );
                  }

                  final trips =
                      snapshot
                          .data!.docs
                          .where(
                            (trip) {
                              final name =
                                  (trip['tripName']
                                          ??
                                      '')
                                      .toString()
                                      .toLowerCase();

                              return name
                                  .contains(
                                      search);
                            },
                          )
                          .toList();

                  if (trips.isEmpty) {
                    return const Center(
                      child: Text(
                        'Trip tidak ditemukan',
                      ),
                    );
                  }

                  return ListView.builder(
                    itemCount:
                        trips.length,
                    itemBuilder:
                        (context,
                            index) {
                      return TripCard(
                        trip:
                            trips[index],
                      );
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),

      floatingActionButton: Column(
  mainAxisAlignment:
      MainAxisAlignment.end,
  children: [
    FloatingActionButton(
      heroTag: 'join',
      backgroundColor:
          Colors.blue,
      child:
          const Icon(Icons.group_add),
      onPressed: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) =>
                const JoinTripScreen(),
          ),
        );
      },
    ),

    const SizedBox(
      height: 15,
    ),

    FloatingActionButton(
      heroTag: 'add',
      backgroundColor:
          const Color(0xffFF6B35),
      child:
          const Icon(Icons.add),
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
  ],
),
    );
  }
}