import 'package:flutter/material.dart';
import 'package:firebase_analytics/firebase_analytics.dart';

import 'navigation/app_shell.dart';

class SolyonMoveApp extends StatelessWidget {
  const SolyonMoveApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'SOLYON MOVE',
      debugShowCheckedModeBanner: false,
      home: const HomeScreen(),
    );
  }
}

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final FirebaseAnalytics _analytics = FirebaseAnalytics.instance;

  @override
  void initState() {
    super.initState();
    _analytics.logEvent(
      name: 'solyon_move_app_open',
      parameters: {
        'env': 'debug',
        'platform': 'android',
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return AppShell(
      child: const Center(
        child: Text(
          'SOLYON MOVE',
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}
