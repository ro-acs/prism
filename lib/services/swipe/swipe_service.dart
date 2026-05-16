import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../../models/swipe_user.dart';

class SwipeService {
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  String get uid => FirebaseAuth.instance.currentUser!.uid;

  // =========================
  // GET USERS (FIXED)
  // =========================
  Future<List<SwipeUser>> getUsers(String currentUid) async {
    final snapshot = await _db.collection('users').get();

    return snapshot.docs.where((doc) {
      final data = doc.data();

      // SAFE UID CHECK (supports both formats)
      final uidFromField = data['uid'];
      final docId = doc.id;

      return uidFromField != currentUid && docId != currentUid;
    }).map((doc) {
      return SwipeUser.fromMap(doc.data());
    }).toList();
  }

  // =========================
  // LIKE USER
  // =========================
  Future<String?> likeUser(String targetUid) async {
    final likeRef = _db
        .collection('likes')
        .doc(uid)
        .collection('userLikes')
        .doc(targetUid);

    final targetLikeRef = _db
        .collection('likes')
        .doc(targetUid)
        .collection('userLikes')
        .doc(uid);

    final existing = await likeRef.get();
    if (existing.exists) return null;

    await likeRef.set({
      'likedAt': FieldValue.serverTimestamp(),
      'type': 'like',
    });

    final targetLike = await targetLikeRef.get();

    if (targetLike.exists) {
      final matchId = _generateMatchId(uid, targetUid);
      await _createMatch(uid, targetUid, matchId);
      return matchId;
    }

    return null;
  }

  // =========================
  // SUPER LIKE
  // =========================
  Future<void> superLikeUser(String targetUid) async {
    await _db
        .collection('likes')
        .doc(uid)
        .collection('userLikes')
        .doc(targetUid)
        .set({
      'likedAt': FieldValue.serverTimestamp(),
      'type': 'super_like',
    });

    await _db.collection('users').doc(uid).update({
      'coins': FieldValue.increment(-5),
    });
  }

  // =========================
  // PASS USER
  // =========================
  Future<void> dislikeUser(String targetUid) async {
    await _db.collection('passes').add({
      'from': uid,
      'to': targetUid,
      'timestamp': FieldValue.serverTimestamp(),
    });
  }

  // =========================
  // MATCH CREATION
  // =========================
  Future<void> _createMatch(String a, String b, String matchId) async {
    final matchRef = _db.collection('matches').doc(matchId);

    if ((await matchRef.get()).exists) return;

    await matchRef.set({
      'users': [a, b],
      'createdAt': FieldValue.serverTimestamp(),
      'updatedAt': FieldValue.serverTimestamp(),
      'lastMessage': null,
    });

    await _db.collection('chats').doc(matchId).set({
      'users': [a, b],
      'createdAt': FieldValue.serverTimestamp(),
      'updatedAt': FieldValue.serverTimestamp(),
      'lastMessage': "",
    });
  }

  String _generateMatchId(String a, String b) {
    final sorted = [a, b]..sort();
    return '${sorted[0]}_${sorted[1]}';
  }
}