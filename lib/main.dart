import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:provider/provider.dart';

import 'firebase_options.dart';
import 'providers/senal_provider.dart';
import 'screens/login_screen.dart';
import 'screens/home_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  runApp(const SenalVialApp());
}

class SenalVialApp extends StatelessWidget {
  const SenalVialApp({super.key});

  @override
  Widget build(BuildContext context) {
    // ChangeNotifierProvider pone nuestro "cerebro" disponible para toda la app
    return ChangeNotifierProvider(
      create: (_) => SenalProvider(),
      child: MaterialApp(
        title: 'Señal Vial',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: const Color.fromARGB(255, 0, 144, 216)),
          useMaterial3: true,
        ),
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
