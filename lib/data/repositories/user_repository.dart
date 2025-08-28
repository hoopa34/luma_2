import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:luma_2/data/models/user_profile.dart';

class UserRepository {
  final _firestore = FirebaseFirestore.instance;

  Future<UserProfile?> getUserProfile(String uid) async {
    final doc = await _firestore.collection("users").doc(uid).get();
    if (!doc.exists) return null;
    return UserProfile.fromJson(doc.data()!, doc.id);
  }

  Future<void> updateUserProfile(UserProfile profile) async {
    await _firestore.collection("users").doc(profile.id).set(
          profile.toJson(),
          SetOptions(merge: true),
        );
  }
}
