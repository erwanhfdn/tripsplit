import 'dart:math';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class TripService {
  final FirebaseFirestore _firestore =
      FirebaseFirestore.instance;

  final FirebaseAuth _auth =
      FirebaseAuth.instance;

  String generateTripCode() {
    const chars =
        'ABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789';

    final random = Random();

    return List.generate(
      6,
      (index) =>
          chars[random.nextInt(
            chars.length,
          )
      ],
    ).join();
  }

  Future<void> createTrip({
    required String tripName,
    required String destination,
    required double budget,
    required String baseCurrency,
    required DateTime startDate,
    required DateTime endDate,
  }) async {
    final user = _auth.currentUser;

    if (user == null) {
      throw Exception(
        'User belum login.',
      );
    }

    final tripCode =
        generateTripCode();

    await _firestore
        .collection('trips')
        .add({
      'tripName': tripName,
      'destination': destination,
      'budget': budget,
      'baseCurrency':
          baseCurrency,
      'tripCode': tripCode,
      'createdBy': user.uid,
      'members': [user.uid],
      'startDate':
          Timestamp.fromDate(
        startDate,
      ),
      'endDate':
          Timestamp.fromDate(
        endDate,
      ),
      'createdAt':
          FieldValue.serverTimestamp(),
    });
  }

  Stream<QuerySnapshot>
      getTrips() {
    final user =
        _auth.currentUser;

    if (user == null) {
      return const Stream.empty();
    }

    return _firestore
        .collection('trips')
        .where(
          'members',
          arrayContains: user.uid,
        )
        .orderBy(
          'createdAt',
          descending: true,
        )
        .snapshots();
  }

  Future<DocumentSnapshot>
      getTrip(
    String tripId,
  ) async {
    return await _firestore
        .collection('trips')
        .doc(tripId)
        .get();
  }

  Future<String?> joinTrip(
  String tripCode,
) async {
  try {
    final user = _auth.currentUser;

    if (user == null) {
      return 'User belum login';
    }

    final snapshot =
        await _firestore
            .collection('trips')
            .where(
              'tripCode',
              isEqualTo: tripCode,
            )
            .limit(1)
            .get();

    if (snapshot.docs.isEmpty) {
      return 'Trip tidak ditemukan';
    }

    final trip =
        snapshot.docs.first;

    await trip.reference.update({
      'members':
          FieldValue.arrayUnion(
        [user.uid],
      ),
    });

    return null;
  } catch (e) {
    return e.toString();
  }
}
}