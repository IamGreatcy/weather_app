import 'package:flutter/material.dart';
import 'mainNavigation.dart'; // 👈 เพื่อใช้ MyApp.btnStyle

class ThirdPage extends StatelessWidget {
  const ThirdPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Page 3")),
      body: Center(
        child: ElevatedButton(
          style: MyApp.btnStyle, // 👈 ใช้ปุ่มสไตล์เดียวกัน
          child: const Text("Back"),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
      ),
    );
  }
}
