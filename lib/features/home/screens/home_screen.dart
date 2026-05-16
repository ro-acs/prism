import 'package:flutter/material.dart';

import '../../swipe/screens/swipe_screen.dart';
import '../../chat/screens/chat_list_screen.dart';
import '../../profile/screens/profile_screen.dart';

import '../../shop/screens/coin_shop_screen.dart';
import '../../vip/screens/vip_screen.dart';

import '../../../widgets/coin_widget.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int index = 0;

  late final List<Widget> pages = [
    const SwipeScreen(),
    const Center(child: Text("Discover")),
    const Center(child: Text("Livestream")),
    ChatListScreen(),
    const ProfileScreen(),
  ];

  final List<String> titles = [
    "Nearby",
    "Discover",
    "Live",
    "Chats",
    "My Profile"
  ];

  void _openCoinShop() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => const CoinShopScreen(),
      ),
    );
  }

  void _openVIP() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => const VipScreen(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(titles[index]),

        actions: [
          // 💰 COIN DISPLAY
          Padding(
            padding: EdgeInsets.only(right: 8),
            child: CoinWidget(),
          ),

          // 💰 COIN SHOP BUTTON
          IconButton(
            icon: const Icon(Icons.store),
            tooltip: "Coin Shop",
            onPressed: _openCoinShop,
          ),

          // 👑 VIP BUTTON
          IconButton(
            icon: const Icon(Icons.star),
            tooltip: "VIP",
            onPressed: _openVIP,
          ),
        ],
      ),

      body: pages[index],

      bottomNavigationBar: BottomNavigationBar(
        currentIndex: index,
        onTap: (value) {
          setState(() => index = value);
        },
        type: BottomNavigationBarType.fixed,
        selectedItemColor: Colors.pink,
        unselectedItemColor: Colors.grey,

        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.favorite),
            label: "Swipe",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.explore),
            label: "Discover",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.live_tv),
            label: "Live",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.chat),
            label: "Chat",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: "Profile",
          ),
        ],
      ),
    );
  }
}