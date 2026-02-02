import 'package:flutter/material.dart';
import 'package:firebase_analytics/firebase_analytics.dart';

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

    /// Evento técnico: apertura de app
    _analytics.logEvent(
      name: 'app_open_solyon_move',
      parameters: {
        'env': 'debug',
        'platform': 'android',
      },
    );
  }

  /// 🔐 EVENTO CANÓNICO — CREACIÓN DE CUENTA
  /// Se llamará SOLO cuando el registro termine correctamente
  Future<void> trackSignUpCompleted() async {
    await _analytics.logEvent(
      name: 'sign_up_completed',
      parameters: {
        'method': 'email',
        'flow_version': 'v1_base',
        'source': 'onboarding',

        // 🔴 FIX CRÍTICO — Firebase NO acepta boolean
        'user_profile_completed': 'true', // ✅ STRING
        // alternativa válida: 1
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text(
              'SOLYON MOVE',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 24),

            /// ⚠️ BOTÓN TEMPORAL DE TEST
            /// (se elimina cuando conectemos Firebase Auth real)
            ElevatedButton(
              onPressed: () async {
                await trackSignUpCompleted();
              },
              child: const Text('TEST SIGN UP COMPLETED'),
            ),
          ],
        ),
      ),
    );
  }
}
