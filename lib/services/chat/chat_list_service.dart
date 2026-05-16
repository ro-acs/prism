import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class ChatListService {
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  Stream<List<Map<String, dynamic>>> getMatches() {
    final uid = FirebaseAuth.instance.currentUser!.uid;

    return _db
        .collection('chats')
        .where('users', arrayContains: uid)
        .orderBy('updatedAt', descending: true)
        .snapshots()
        .map((snapshot) {
      return snapshot.docs.map((doc) {
        final data = doc.data();
        final users = List<String>.from(data['users']);

        final otherUserId = users.firstWhere((id) => id != uid);

        return {
          'chatId': doc.id,
          'otherUserId': otherUserId,
          'lastMessage': data['lastMessage'] ?? '',
          'updatedAt': data['updatedAt'],
        };
      }).toList();
    });
  }
}