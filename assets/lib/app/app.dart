import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../features/auth/login_screen.dart';
import '../shared/providers/senal_provider.dart';
import 'home_screen.dart';
import 'theme.dart';

class SenalVialApp extends StatelessWidget {
  const SenalVialApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => SenalProvider(),
      child: MaterialApp(
        title: 'Señal Vial',
        debugShowCheckedModeBanner: false,
        theme: SenalVialTheme.lightTheme,
        // Guardia de seguridad: si no hay sesión, obliga a ir al Login
        home: StreamBuilder<User?>(
          stream: FirebaseAuth.instance.authStateChanges(),
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const Scaffold(
                body: Center(child: CircularProgressIndicator()),
              );
            }
            if (snapshot.hasData) {
              return const HomeScreen();
            }
            return const LoginScreen();
          },
        ),
      ),
    );
  }
}
