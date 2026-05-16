import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../../../models/swipe_user.dart';
import '../../../services/swipe/swipe_service.dart';
import '../../match/widgets/match_popup.dart';

class SwipeScreen extends StatefulWidget {
  const SwipeScreen({super.key});

  @override
  State<SwipeScreen> createState() => _SwipeScreenState();
}

class _SwipeScreenState extends State<SwipeScreen> {
  final SwipeService _service = SwipeService();

  List<SwipeUser> users = [];
  bool loading = true;

  int currentIndex = 0;
  bool isProcessing = false;

  @override
  void initState() {
    super.initState();
    loadUsers();
  }

  Future<void> loadUsers() async {
    try {
      final result = await _service.getUsers();

      if (!mounted) return;

      setState(() {
        users = result;
        loading = false;
        currentIndex = 0;
      });
    } catch (_) {
      if (!mounted) return;
      setState(() => loading = false);
    }
  }

  void swipeLeft() {
    if (isProcessing) return;

    setState(() {
      if (currentIndex < users.length - 1) {
        currentIndex++;
      }
    });
  }

  Future<void> swipeRight(SwipeUser user) async {
  if (isProcessing) return;

  setState(() => isProcessing = true);

  try {
    final matchId = await _service.likeUser(user.uid);

    if (!mounted) return;

    if (matchId != null) {
      showDialog(
        context: context,
        builder: (_) => MatchPopup(
          matchId: matchId,
          otherUserId: user.uid,
          name: user.name,
        ),
      );
    }

    setState(() {
      currentIndex = (currentIndex + 1).clamp(0, users.length);
    });
  } finally {
    setState(() => isProcessing = false);
  }
}

SwipeUser? get currentUserSafe {
  if (currentIndex >= users.length) return null;
  return users[currentIndex];
}
  
  @override
  Widget build(BuildContext context) {
    if (loading) {
      return const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      );
    }

    if (users.isEmpty) {
      return const Scaffold(
        body: Center(child: Text("No users found 💔")),
      );
    }

    final user = currentUserSafe;

    if (user == null) {
      return Scaffold(
        backgroundColor: Colors.black,
        body: Center(
          child: ElevatedButton(
            onPressed: loadUsers,
            child: const Text("No more users. Reload"),
          ),
        ),
      );
    }

    return Scaffold(
      backgroundColor: Colors.black,
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Container(
                  decoration: BoxDecoration(
                    color: Colors.grey[900],
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      CircleAvatar(
                        radius: 60,
                        backgroundColor: Colors.pink,
                        child: Text(
                          user.name.isNotEmpty ? user.name[0] : "?",
                          style: const TextStyle(
                            fontSize: 40,
                            color: Colors.white,
                          ),
                        ),
                      ),
                      const SizedBox(height: 20),

                      Text(
                        "${user.name}, ${user.age}",
                        style: const TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),

                      const SizedBox(height: 10),

                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 20),
                        child: Text(
                          user.bio.isEmpty ? "No bio yet" : user.bio,
                          textAlign: TextAlign.center,
                          style: const TextStyle(color: Colors.white70),
                        ),
                      ),

                      const Spacer(),

                      Padding(
                        padding: const EdgeInsets.only(bottom: 30),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: [
                            FloatingActionButton(
                              heroTag: "left",
                              backgroundColor: Colors.red,
                              onPressed: swipeLeft,
                              child: const Icon(Icons.close),
                            ),
                            FloatingActionButton(
                              heroTag: "right",
                              backgroundColor: Colors.green,
                              onPressed: isProcessing
                                  ? null
                                  : () => swipeRight(user),
                              child: isProcessing
                                  ? const CircularProgressIndicator(
                                      color: Colors.white,
                                    )
                                  : const Icon(Icons.favorite),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}