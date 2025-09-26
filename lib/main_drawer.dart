import 'package:flutter/material.dart';
import 'homepage.dart';
import 'productpage.dart';
import 'settingpage.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const HomePage(),
      routes: {
        '/home': (context) => const HomePage(),
        '/product': (context) => const ProductPage(),
        '/setting': (context) => const SettingPage(),
      },
    );
  }
}
