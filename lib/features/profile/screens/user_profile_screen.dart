import 'package:flutter/material.dart';

import '../../../models/swipe_user.dart';
import '../../../services/swipe/swipe_service.dart';
import '../../match/widgets/match_popup.dart';

class UserProfileScreen extends StatefulWidget {
  final SwipeUser user;

  const UserProfileScreen({
    super.key,
    required this.user,
  });

  @override
  State<UserProfileScreen> createState() => _UserProfileScreenState();
}

class _UserProfileScreenState extends State<UserProfileScreen> {
  final SwipeService _service = SwipeService();
  bool loading = false;

  Future<void> like() async {
    setState(() => loading = true);

    final matchId = await _service.likeUser(widget.user.uid);

    setState(() => loading = false);

    if (!mounted) return;

    if (matchId != null) {
      showDialog(
        context: context,
        builder: (_) => MatchPopup(
          matchId: matchId,
          otherUserId: widget.user.uid,
          name: widget.user.name,
        ),
      );
    }
  }

  Future<void> pass() async {
    await _service.dislikeUser(widget.user.uid);
    if (mounted) Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    final user = widget.user;

    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        title: Text(user.name),
        backgroundColor: Colors.black,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            CircleAvatar(
              radius: 60,
              backgroundColor: Colors.pink,
              child: Text(
                user.name.isNotEmpty ? user.name[0] : "?",
                style: const TextStyle(fontSize: 40, color: Colors.white),
              ),
            ),

            const SizedBox(height: 20),

            Text(
              "${user.name}, ${user.age}",
              style: const TextStyle(
                fontSize: 24,
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 10),

            Text(
              user.bio,
              textAlign: TextAlign.center,
              style: const TextStyle(color: Colors.white70),
            ),

            const Spacer(),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                FloatingActionButton(
                  backgroundColor: Colors.red,
                  onPressed: pass,
                  child: const Icon(Icons.close),
                ),
                FloatingActionButton(
                  backgroundColor: Colors.green,
                  onPressed: loading ? null : like,
                  child: loading
                      ? const CircularProgressIndicator(color: Colors.white)
                      : const Icon(Icons.favorite),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}