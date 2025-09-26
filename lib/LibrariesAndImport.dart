import 'dart:math';
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    // สุ่มเลข 1–100 โดยใช้ Random จาก Dart SDK
    int randomNumber = Random().nextInt(100) + 1;

    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(title: const Text("Dart SDK Example")),
        body: Center(
          child: Text(
            "เลขสุ่ม: $randomNumber",
            style: const TextStyle(fontSize: 24),
          ),
        ),
      ),
    );
  }
}
