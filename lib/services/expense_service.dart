import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class ExpenseService {
  final FirebaseFirestore _firestore =
      FirebaseFirestore.instance;

  final FirebaseAuth _auth =
      FirebaseAuth.instance;

  Future<void> addExpense({
  required String tripId,
  required String title,
  String description = '',
  required double amount,
  required String category,
  required List<String> participants,
}) async {
  final user = _auth.currentUser;

  if (user == null) {
    throw Exception('User belum login');
  }

  final splitAmount =
      amount / participants.length;

  await _firestore
      .collection('trips')
      .doc(tripId)
      .collection('expenses')
      .add({
    'title': title,
    'description': description,
    'amount': amount,
    'category': category,
    'paidBy': user.uid,
    'paidByName':
        user.displayName ?? 'User',
    'participants': participants,
    'splitAmount': splitAmount,
    'createdBy': user.uid,
    'createdAt':
        FieldValue.serverTimestamp(),
  });
} 

  Stream<QuerySnapshot>
      getExpenses(String tripId) {
    return _firestore
        .collection('trips')
        .doc(tripId)
        .collection('expenses')
        .orderBy(
          'createdAt',
          descending: true,
        )
        .snapshots();
  }
}