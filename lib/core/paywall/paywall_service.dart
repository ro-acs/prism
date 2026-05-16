import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class PaywallService {
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  Future<bool> hasEnoughCoins(int cost) async {
    final uid = FirebaseAuth.instance.currentUser!.uid;

    final doc = await _db.collection('users').doc(uid).get();

    final coins = doc.data()?['coins'] ?? 0;

    return coins >= cost;
  }

  Future<bool> isVip() async {
    final uid = FirebaseAuth.instance.currentUser!.uid;

    final doc = await _db.collection('users').doc(uid).get();

    return doc.data()?['isVip'] ?? false;
  }
}