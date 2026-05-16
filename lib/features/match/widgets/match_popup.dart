import 'package:flutter/material.dart';
import '../../chat/screens/chat_screen.dart';

class MatchPopup extends StatelessWidget {
  final String name;
  final String matchId;
  final String otherUserId;

  const MatchPopup({
    super.key,
    required this.name,
    required this.matchId,
    required this.otherUserId,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.black.withOpacity(0.9),
      child: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text(
              "IT'S A MATCH 💖",
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
                color: Colors.pink,
              ),
            ),
            const SizedBox(height: 20),
            Text(
              "You and $name liked each other!",
              style: const TextStyle(color: Colors.white),
            ),
            const SizedBox(height: 30),

            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => ChatScreen(
                      matchId: matchId,
                      otherUserId: otherUserId,
                      otherUserName: name,
                    ),
                  ),
                );
              },
              child: const Text("Start Chat"),
            ),
          ],
        ),
      ),
    );
  }
}