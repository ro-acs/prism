import 'package:flutter/material.dart';

class CoinShopScreen extends StatelessWidget {
  const CoinShopScreen({super.key});

  void _buyCoins(BuildContext context, String package) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text("Buying $package coins (mock)")),
    );

    // TODO: Connect Stripe / Google Play Billing later
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Coin Shop"),
      ),

      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [

            const Text(
              "Buy Coins",
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 20),

            _coinCard(
              context,
              title: "Starter Pack",
              coins: 100,
              price: "₱49",
              onTap: () => _buyCoins(context, "Starter"),
            ),

            _coinCard(
              context,
              title: "Popular Pack",
              coins: 500,
              price: "₱199",
              onTap: () => _buyCoins(context, "Popular"),
            ),

            _coinCard(
              context,
              title: "Mega Pack",
              coins: 1200,
              price: "₱399",
              onTap: () => _buyCoins(context, "Mega"),
            ),
          ],
        ),
      ),
    );
  }

  Widget _coinCard(
    BuildContext context, {
    required String title,
    required int coins,
    required String price,
    required VoidCallback onTap,
  }) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        leading: const Icon(Icons.monetization_on, color: Colors.amber),
        title: Text(title),
        subtitle: Text("$coins coins"),
        trailing: ElevatedButton(
          onPressed: onTap,
          child: Text(price),
        ),
      ),
    );
  }
}