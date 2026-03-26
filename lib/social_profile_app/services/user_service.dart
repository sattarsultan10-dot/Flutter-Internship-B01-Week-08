import 'package:advance_firebase_realtime_apps/social_profile_app/models/user_model.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class UserService {
  final _db = FirebaseFirestore.instance;
  Future<void> createProfile(UserModel user) async {
    _db.collection("users").doc(user.uid).set(user.tomap());
  }

  Stream<DocumentSnapshot> getUser(String uid) {
    return _db.collection("users").doc(uid).snapshots();
  }

  Future<void> updateProfile(String uid, Map<String, dynamic> data) async {
    await _db.collection("users").doc(uid).update(data);
  }
}
