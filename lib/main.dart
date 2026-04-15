import 'package:flutter/material.dart';
import 'login.dart';
import 'splashscreen.dart'; // ✅ tambahkan ini

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Farmlytics',

      // 🔥 Splash jadi halaman pertama
      home: const SplashScreen(),

      // 🔗 Routing
      routes: {
        '/login': (context) => const LoginPage(),
      },
    );
  }
}