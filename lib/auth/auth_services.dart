import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/foundation.dart';

class AuthServices {
  final _auth = FirebaseAuth.instance;
  final _firestore = FirebaseFirestore.instance;

  Future logInWithEmailAndPassword(String email, String password) async {
    await _auth.signInWithEmailAndPassword(email: email, password: password);
  }

  Future signUpWithEmailAndPassword(
    String username,
    String email,
    String password,
  ) async {
    UserCredential userCredential = await _auth.createUserWithEmailAndPassword(
      email: email,
      password: password,
    );

    await _firestore.collection("Users").doc(userCredential.user!.uid).set({
      "id": userCredential.user!.uid,
      "username": username,
      "email": email,
    });

    await _auth.signOut();
  }

  Future logOut() async {
    await _auth.signOut();
  }

  String? getCurrentUserEmail() {
    return (_auth.currentUser!).email;
  }

  String? getCurrentUserUID() {
    return (_auth.currentUser!).uid;
  }

  Future getUserData() async {
    try {
      final userDoc =
          await _firestore.collection("Users").doc(getCurrentUserUID()).get();
      return userDoc.data();
    } catch (e) {
      debugPrint("Error fetching user data: $e");
      return null;
    }
  }
}