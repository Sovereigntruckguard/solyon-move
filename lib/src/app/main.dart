import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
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
  final FirebaseAuth _auth = FirebaseAuth.instance;

  /// 🔐 CREDENCIALES FIJAS DE TEST (SOLO FASE 2)
  static const String testEmail = 'test+v1@solyon.dev';
  static const String testPassword = 'Test1234!';

  @override
  void initState() {
    super.initState();

    /// Evento técnico de apertura
    _analytics.logEvent(
      name: 'app_open_solyon_move',
      parameters: {
        'env': 'debug',
        'platform': 'android',
      },
    );
  }

  /// ✅ EVENTO CANÓNICO: CUENTA CREADA
  /// Se dispara SOLO si Firebase Auth confirma creación
  Future<void> createTestUserAndTrack() async {
    try {
      await _auth.createUserWithEmailAndPassword(
        email: testEmail,
        password: testPassword,
      );

      await _analytics.logEvent(
        name: 'sign_up_completed',
        parameters: {
          'method': 'email',
          'flow_version': 'v1_base',
          'source': 'fixed_credentials_test',
          'user_profile_completed': 'true', // 🔴 SIEMPRE string o number
        },
      );

      debugPrint('✅ Usuario creado y evento enviado');
    } on FirebaseAuthException catch (e) {
      debugPrint('⚠️ FirebaseAuth error: ${e.code}');
    } catch (e) {
      debugPrint('❌ Error inesperado: $e');
    }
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

            /// 🔘 BOTÓN DE TEST CONTROLADO
            ElevatedButton(
              onPressed: createTestUserAndTrack,
              child: const Text('TEST CREATE ACCOUNT'),
            ),
          ],
        ),
      ),
    );
  }
}
