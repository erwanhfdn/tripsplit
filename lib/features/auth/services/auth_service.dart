import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';

class AuthService {
  final FirebaseAuth _auth =
      FirebaseAuth.instance;

  final FirebaseFirestore _firestore =
      FirebaseFirestore.instance;

  final GoogleSignIn _googleSignIn =
      GoogleSignIn.instance;

  User? get currentUser =>
      _auth.currentUser;

  Stream<User?> get authState =>
      _auth.authStateChanges();

  bool get isEmailVerified =>
      _auth.currentUser?.emailVerified ??
      false;

  Future<String?> register({
    required String name,
    required String email,
    required String password,
  }) async {
    try {
      UserCredential credential =
          await _auth
              .createUserWithEmailAndPassword(
        email: email,
        password: password,
      );

      User? user = credential.user;

      if (user != null) {
        await user.updateDisplayName(name);

        await _firestore
            .collection('users')
            .doc(user.uid)
            .set({
          'uid': user.uid,
          'name': name,
          'email': email,
          'photoUrl': '',
          'createdAt':
              FieldValue.serverTimestamp(),
        });

        await user.sendEmailVerification();
      }

      return null;
    } on FirebaseAuthException catch (e) {
      return e.message;
    }
  }

  Future<String?> login({
    required String email,
    required String password,
  }) async {
    try {
      await _auth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );

      return null;
    } on FirebaseAuthException catch (e) {
      return e.message;
    }
  }

  Future<UserCredential?> signInGoogle() async {
    try {
      await _googleSignIn.initialize();

      final GoogleSignInAccount account =
          await _googleSignIn.authenticate();

      final GoogleSignInAuthentication
          googleAuth =
          account.authentication;

      final credential =
          GoogleAuthProvider.credential(
        idToken: googleAuth.idToken,
      );

      UserCredential userCredential =
          await _auth.signInWithCredential(
        credential,
      );

      User? user = userCredential.user;

      if (user != null) {
        final doc = _firestore
            .collection('users')
            .doc(user.uid);

        final snapshot =
            await doc.get();

        if (!snapshot.exists) {
          await doc.set({
            'uid': user.uid,
            'name':
                user.displayName ?? '',
            'email':
                user.email ?? '',
            'photoUrl':
                user.photoURL ?? '',
            'createdAt':
                FieldValue.serverTimestamp(),
          });
        }
      }

      return userCredential;
    } catch (e) {
      return null;
    }
  }

  Future<void> logout() async {
    await _googleSignIn.signOut();
    await _auth.signOut();
  }

  Future<void> resetPassword(
      String email) async {
    await _auth.sendPasswordResetEmail(
      email: email,
    );
  }

  Future<void> resendVerification() async {
    await currentUser
        ?.sendEmailVerification();
  }

  Future<void> reloadUser() async {
    await currentUser?.reload();
  }

  Future<void> refreshUser() async {
    await _auth.currentUser?.reload();
  }

  Future<void> updateProfile({
    required String name,
    String? photoUrl,
  }) async {
    final user = currentUser;

    if (user == null) return;

    await user.updateDisplayName(name);

    if (photoUrl != null) {
      await user.updatePhotoURL(photoUrl);
    }

    await _firestore
        .collection('users')
        .doc(user.uid)
        .update({
      'name': name,
      'photoUrl':
          photoUrl ?? user.photoURL,
    });
  }

  Future<void> deleteAccount() async {
    final user = currentUser;

    if (user == null) return;

    await _firestore
        .collection('users')
        .doc(user.uid)
        .delete();

    await user.delete();
  }
}