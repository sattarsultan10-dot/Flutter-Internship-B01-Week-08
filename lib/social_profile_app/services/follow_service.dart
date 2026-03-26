import 'package:cloud_firestore/cloud_firestore.dart';

class FollowService {
  final _db = FirebaseFirestore.instance;
  Future<void> follow(String currentUserId, String targetUserId) async {
    await _db.runTransaction((tx) async {
      final currentUser = _db.collection("users").doc(currentUserId);
      final targetUser = _db.collection("users").doc(targetUserId);
      tx.set(currentUser.collection("following").doc(targetUserId), {});
      tx.set(targetUser.collection('followers').doc(currentUserId), {});
      tx.update(currentUser, {"followingCount": FieldValue.increment(1)});
      tx.update(targetUser, {"followersCount": FieldValue.increment(1)});
    });
  }

  Future<void> unfollow(String currentUserId, String targetUserId) async {
    await _db.runTransaction((tx) async {
      final currentUser = _db.collection("users").doc(currentUserId);
      final targetUser = _db.collection("users").doc(targetUserId);
      tx.delete(currentUser.collection("following").doc(targetUserId));
      tx.delete(targetUser.collection('followers').doc(currentUserId));
      tx.update(currentUser, {"followingCount": FieldValue.increment(-1)});
      tx.update(targetUser, {"followerCount": FieldValue.increment(-1)});
    });
  }
}
