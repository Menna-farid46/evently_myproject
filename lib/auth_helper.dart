import 'package:evently_project/user_dm.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class GoogleSignInService {
  final GoogleSignIn signIn = GoogleSignIn.instance;
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  Future<UserDM?> signInWithGoogle() async {
    try {
      await signIn.initialize();
      final GoogleSignInAccount? googleUser = await signIn.authenticate();
      if (googleUser == null) return null;

      final GoogleSignInAuthentication googleAuth =
       googleUser.authentication;

      final credential = GoogleAuthProvider.credential(
        idToken: googleAuth.idToken,
      );

      final UserCredential userCredential =
      await _auth.signInWithCredential(credential);
      final User? fireBaseUser = userCredential.user;

      if (fireBaseUser != null) {
        UserDM newUser = UserDM(
          id: fireBaseUser.uid,
          email: fireBaseUser.email ?? "Unknown",
          name: fireBaseUser.displayName ?? "",
          favoriteEvents: [],
        );

        await addUserToFirestore(newUser);
        UserDM.currentUser = newUser;
        return newUser;
      }
    } catch (e) {
      print("Error signing in with Google: $e");
    }
    return null;
  }

  Future<void> addUserToFirestore(UserDM user) async {
    try {
      await _firestore.collection("users").doc(user.id).set({
        "id": user.id,
        "name": user.name,
        "email": user.email,
        "favoriteEvents": user.favoriteEvents,
      }, SetOptions(merge: true));
    } catch (e) {
      print("Error adding user to Firestore: $e");
    }
  }
}
