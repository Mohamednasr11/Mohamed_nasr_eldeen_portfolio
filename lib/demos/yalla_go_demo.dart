import 'package:flutter/material.dart';

import '../showcase/kit.dart';

/// YallaGo (يلا جو) — Full-Featured E-Commerce Ecosystem & Admin Portal.
/// Renders real app screenshots from the user's GitHub repository with fake image fallback.
class YallaGoDemo extends StatelessWidget {
  const YallaGoDemo({super.key, required this.step});

  final int step;

  static const Color night = Color(0xFF090D16);

  static const List<String> _urls = [
    'https://raw.githubusercontent.com/Mohamednasr11/yalla_go_app/main/App-ScreenShots/customer/Shot.png',
    'https://raw.githubusercontent.com/Mohamednasr11/yalla_go_app/main/App-ScreenShots/admin/Shot%20(4).png',
    'https://raw.githubusercontent.com/Mohamednasr11/yalla_go_app/main/App-ScreenShots/admin/Shot%20(5).png',
    'https://raw.githubusercontent.com/Mohamednasr11/yalla_go_app/main/App-ScreenShots/admin/Shot%20(6).png',
    'https://raw.githubusercontent.com/Mohamednasr11/yalla_go_app/main/App-ScreenShots/customer/Shot%20(1).png',
  ];

  static const List<String> _screens = [
    'storefront',
    'admin_dashboard',
    'product_crud',
    'fcm',
    'cart_hive',
  ];

  @override
  Widget build(BuildContext context) {
    final idx = step.clamp(0, _screens.length - 1);
    final screen = _screens[idx];
    final url = _urls[idx];

    return AppScreen(
      background: night,
      padding: EdgeInsets.zero,
      rtl: true,
      tone: DeviceScreenTone.dark,
      child: LiveScreenStack(
        screenKey: screen,
        child: Image.network(
          url,
          fit: BoxFit.contain,
          errorBuilder: (context, _, _) => FakeImage(
            size: const Size(double.infinity, double.infinity),
            from: const Color(0xFF1F2937),
            to: night,
            radius: 0,
            icon: Icons.shopping_bag_rounded,
            iconColor: Colors.white30,
          ),
        ),
      ),
    );
  }
}
