import 'package:flutter/material.dart';

class MatchPopup extends StatelessWidget {
  final String name;

  const MatchPopup({super.key, required this.name});

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: Colors.transparent,
      child: Container(
        padding: const EdgeInsets.all(24),
        decoration: BoxDecoration(
          color: Colors.black,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: Colors.pink, width: 2),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [

            const Text(
              "💥 IT'S A MATCH!",
              style: TextStyle(
                color: Colors.pink,
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 20),

            CircleAvatar(
              radius: 40,
              child: Text(name[0]),
            ),

            const SizedBox(height: 10),

            Text(
              name,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 18,
              ),
            ),

            const SizedBox(height: 20),

            ElevatedButton(
              onPressed: () => Navigator.pop(context),
              child: const Text("Start Chatting"),
            ),
          ],
        ),
      ),
    );
  }
}