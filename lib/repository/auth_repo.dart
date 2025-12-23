import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class AuthRepo {
  Future<String> registerUser({
    required String email,
    required String password,
  }) async {
    try {
      UserCredential userData = await FirebaseAuth.instance
          .createUserWithEmailAndPassword(email: email, password: password);

      final userId = userData.user?.uid;
      await FirebaseFirestore.instance.collection("users").doc(userId).set({
        "email": email,
        "password": password,
      });

      return "success";
    } catch (e) {
      return "failed";
    }
  }
}
