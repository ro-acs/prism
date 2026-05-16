import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../models/user_model.dart';

final firestoreProvider = Provider((ref) {
  return FirebaseFirestore.instance;
});

final currentUserProvider = StreamProvider<AppUser?>((ref) {
  final auth = FirebaseAuth.instance;
  final db = ref.read(firestoreProvider);

  return auth.authStateChanges().asyncMap((user) async {
    if (user == null) return null;

    final doc = await db.collection('users').doc(user.uid).get();

    if (!doc.exists) return null;

    return AppUser.fromMap(doc.data()!);
  });
});