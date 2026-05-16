import 'package:flutter/material.dart';

class VipScreen extends StatelessWidget {
  const VipScreen({super.key});

  void _subscribe(BuildContext context) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("VIP Activated (mock)")),
    );

    // TODO: Connect subscription system later
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Go VIP"),
      ),

      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [

            const Icon(Icons.star, size: 80, color: Colors.purple),

            const SizedBox(height: 20),

            const Text(
              "Unlock VIP Benefits",
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 20),

            const Text("✔ Unlimited Super Likes"),
            const Text("✔ See who liked you"),
            const Text("✔ Boost every day"),
            const Text("✔ Priority in swipe stack"),

            const SizedBox(height: 30),

            ElevatedButton(
              onPressed: () => _subscribe(context),
              child: const Text("Subscribe - ₱149/month"),
            ),
          ],
        ),
      ),
    );
  }
}