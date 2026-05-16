import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class CoinService {
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  String get uid => FirebaseAuth.instance.currentUser!.uid;

  Future<void> addCoins(int amount) async {
    await _db.collection('users').doc(uid).update({
      'coins': FieldValue.increment(amount),
    });
  }

  Future<void> spendCoins(int amount) async {
    await _db.collection('users').doc(uid).update({
      'coins': FieldValue.increment(-amount),
    });
  }

  Stream<int> getCoinStream() {
    return _db
        .collection('users')
        .doc(uid)
        .snapshots()
        .map((doc) => doc.data()?['coins'] ?? 0);
  }
}