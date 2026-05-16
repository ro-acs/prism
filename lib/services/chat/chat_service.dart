import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class ChatService {
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  String get uid => FirebaseAuth.instance.currentUser!.uid;

  // =========================
  // SEND MESSAGE
  // =========================
  Future<void> sendMessage({
    required String matchId,
    required String text,
  }) async {
    final messageRef = _db
        .collection('chats')
        .doc(matchId)
        .collection('messages')
        .doc();

    await messageRef.set({
      'senderId': uid,
      'text': text,
      'createdAt': FieldValue.serverTimestamp(),
      'type': 'text',
    });

    await _db.collection('chats').doc(matchId).update({
      'lastMessage': text,
      'updatedAt': FieldValue.serverTimestamp(),
    });

    await _db.collection('matches').doc(matchId).update({
      'lastMessage': text,
      'updatedAt': FieldValue.serverTimestamp(),
    });
  }

  // =========================
  // STREAM MESSAGES (REAL-TIME)
  // =========================
  Stream<QuerySnapshot> getMessages(String matchId) {
    return _db
        .collection('chats')
        .doc(matchId)
        .collection('messages')
        .orderBy('createdAt', descending: true)
        .snapshots();
  }

  // =========================
  // GET CHAT LIST (INBOX)
  // =========================
  Stream<QuerySnapshot> getChats() {
    return _db
        .collection('chats')
        .where('users', arrayContains: uid)
        .orderBy('updatedAt', descending: true)
        .snapshots();
  }
}