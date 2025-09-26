import 'package:flutter/material.dart';
import 'package:flutter_app1/myCustomForm.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.lightBlue,
          title: const Text('MyAppBar'),
          centerTitle: true,
        ),
        body: const MyCustomForm(), // ✅ ต้องมี ()
      ),
    );
  }
}
