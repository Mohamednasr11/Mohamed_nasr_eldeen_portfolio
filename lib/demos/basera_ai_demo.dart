import 'package:flutter/material.dart';

import '../showcase/kit.dart';

/// Bassera AI (بصيرة) — AI-Powered Product Feasibility & Launch Success Predictor.
/// Renders real app screenshots from the user's GitHub repository with fake image fallback.
class BaseraAiDemo extends StatelessWidget {
  const BaseraAiDemo({super.key, required this.step});

  final int step;

  static const Color night = Color(0xFF070B14);

  static const List<String> _urls = [
    'https://raw.githubusercontent.com/Mohamednasr11/basera-ai/main/App-ScreenShots/mobile/Shot%20(7).png',
    'https://raw.githubusercontent.com/Mohamednasr11/basera-ai/main/App-ScreenShots/mobile/Shot%20(8).png',
    'https://raw.githubusercontent.com/Mohamednasr11/basera-ai/main/App-ScreenShots/mobile/Shot%20(9).png',
    'https://raw.githubusercontent.com/Mohamednasr11/basera-ai/main/App-ScreenShots/mobile/Shot%20(10).png',
    'https://raw.githubusercontent.com/Mohamednasr11/basera-ai/main/App-ScreenShots/mobile/Shot%20(11).png',
  ];

  static const List<String> _screens = [
    'wizard',
    'predicting',
    'score',
    'economics',
    'pdf',
  ];

  @override
  Widget build(BuildContext context) {
    final idx = step.clamp(0, _screens.length - 1);
    final screen = _screens[idx];
    final url = _urls[idx];

    return AppScreen(
      background: night,
      padding: EdgeInsets.zero,
      tone: DeviceScreenTone.dark,
      child: LiveScreenStack(
        screenKey: screen,
        child: Image.network(
          url,
          fit: BoxFit.contain,
          errorBuilder: (context, _, _) => FakeImage(
            size: const Size(double.infinity, double.infinity),
            from: const Color(0xFF0F172A),
            to: night,
            radius: 0,
            icon: Icons.analytics_rounded,
            iconColor: Colors.white30,
          ),
        ),
      ),
    );
  }
}
