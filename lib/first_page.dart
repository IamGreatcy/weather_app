import 'package:flutter/material.dart';
import 'mainNavigation.dart'; // 👈 import MyApp เข้ามา

class FirstPage extends StatelessWidget {
  const FirstPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Page 1")),
      body: Center(
        child: ElevatedButton(
          style: MyApp.btnStyle,
          child: const Text("Back"),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
      ),
    );
  }
}
