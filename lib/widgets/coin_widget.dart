import 'package:flutter/material.dart';
import '../services/economy/coin_service.dart';

class CoinWidget extends StatelessWidget {
  CoinWidget({super.key});

  final CoinService _coinService = CoinService();

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<int>(
      stream: _coinService.getCoinStream(),
      builder: (context, snapshot) {
        final coins = snapshot.data ?? 0;

        return Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          decoration: BoxDecoration(
            color: Colors.orange.withOpacity(0.2),
            borderRadius: BorderRadius.circular(20),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.monetization_on, color: Colors.orange),
              const SizedBox(width: 5),
              Text("$coins"),
            ],
          ),
        );
      },
    );
  }
}