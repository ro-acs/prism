import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../../models/user_model.dart';

class UserService {
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  Future<void> createUserProfile(User user) async {
    final userRef = _db.collection('users').doc(user.uid);

    final existing = await userRef.get();
    if (existing.exists) return;

    final newUser = AppUser(
      uid: user.uid,
      email: user.email ?? '',
      name: 'New User',
      age: 18,
      bio: '',
      photos: [],
      coins: 0,
      isVip: false,
    );

    await userRef.set(newUser.toMap());
  }

  Future<AppUser?> getUser(String uid) async {
    final doc = await _db.collection('users').doc(uid).get();

    if (!doc.exists) return null;

    return AppUser.fromMap(doc.data()!);
  }

  Future<void> updateUserProfile(String uid, Map<String, dynamic> data) async {
    await _db.collection('users').doc(uid).update(data);
  }

  Future<void> addPhoto({
    required String uid,
    required String photoUrl,
  }) async {
    await _db.collection('users').doc(uid).update({
      'photos': FieldValue.arrayUnion([photoUrl]),
    });
  }
}