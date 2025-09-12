import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:evently_project/model/user_dm.dart';
import 'package:firebase_auth/firebase_auth.dart';

class FirestoreManager {
  static CollectionReference<UserDM> getUserCollection() {
    var collection = FirebaseFirestore.instance
        .collection("User")
        .withConverter(
      fromFirestore: (snapshot, options) {
        var data = snapshot.data();
        return UserDM.fromFirestore(data);
      },
      toFirestore: (user, options) {
        return user.toFirestore();
      },
    );
    return collection;
  }

 static Future<void> createUser(UserDM user)  {
    var collection = getUserCollection();
    var document = collection.doc(user.id);
    return document.set(user);
  }
}
