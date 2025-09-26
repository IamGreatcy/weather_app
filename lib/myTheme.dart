import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

void main() {
  runApp(const MyApp()); // ← ใส่ Widget ที่จะ run
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false, // ← ปิดแถบ debug
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        floatingActionButtonTheme: const FloatingActionButtonThemeData(
          backgroundColor: Colors.deepPurple, // สีปุ่ม
          foregroundColor: Colors.white, // สีไอคอน/ตัวอักษร
        ),
        textTheme: TextTheme(
          displayLarge: const TextStyle(
            fontSize: 60,
            fontWeight: FontWeight.bold,
          ),
          titleLarge: GoogleFonts.pressStart2p(
            fontSize: 25,
            fontStyle: FontStyle.italic,
          ),
          bodyMedium: GoogleFonts.prompt(),
        ),
      ),
      home: const HomePage(), // ✅ เพิ่มหน้าหลักตรงนี้
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  void _onFabPressed() {
    // ใส่สิ่งที่อยากให้ทำเมื่อกดปุ่ม
    debugPrint("FAB Pressed!");
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Welcome', style: Theme.of(context).textTheme.titleLarge),
      ),
      body: Center(
        child: Text(
          "Hello Flutter!",
          style: Theme.of(context).textTheme.displayLarge,
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _onFabPressed,
        child: const Icon(Icons.add),
      ),
    );
  }
}

// @override
// Widget build(BuildContext context) {
//   return Scaffold(
//     appBar: AppBar(
//       title: const Text('My App'),
//     ),
//     body: const Center(
//       child: Text(
//         'Hello, Flutter!',
//         style: TextStyle(fontSize: 24),
//       ),
//     ),
//     floatingActionButton: FloatingActionButton(
//       onPressed: _onFabPressed,
//       child: const Icon(Icons.add), // หรือจะใช้ Text('+') ก็ได้
//     ),
//   );
// }

Widget build(BuildContext context) {
  return Column(
    children: [
      Container(
        padding: const EdgeInsets.all(20),
        color: Theme.of(context).colorScheme.primary,
        child: Text(
          "Apply Now",
          style: Theme.of(
            context,
          ).textTheme.headlineSmall!.copyWith(color: Colors.white),
        ),
      ),
      const SizedBox(height: 12), // เว้นระยะห่างระหว่างกล่อง

      Container(
        padding: const EdgeInsets.all(20),
        color: Theme.of(context).colorScheme.secondary,
        child: Text(
          "Submit Form",
          style: Theme.of(
            context,
          ).textTheme.headlineSmall!.copyWith(color: Colors.white),
        ),
      ),
      const SizedBox(height: 12),

      Container(
        padding: const EdgeInsets.all(20),
        color: Colors.teal,
        child: Text(
          "Continue to Checkout",
          style: Theme.of(
            context,
          ).textTheme.headlineSmall!.copyWith(color: Colors.white),
        ),
      ),
    ],
  );
}
