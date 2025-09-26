import 'package:flutter/material.dart';
import 'package:flutter_app1/test4.dart';

void main() {
  runApp(const MyWidget());
}

class MyWidget extends StatelessWidget {
  const MyWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal),
        scaffoldBackgroundColor: const Color(0xFFF6F8FA),
        appBarTheme: AppBarTheme(
          backgroundColor: Colors.white,
          foregroundColor: Colors.teal.shade800,
          elevation: 0,
          centerTitle: true,
          titleTextStyle: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.w700,
            color: Colors.teal.shade800,
          ),
          iconTheme: IconThemeData(color: Colors.teal.shade700, size: 22),
        ),
      ),
      home: Scaffold(
        backgroundColor: const Color(0xFFF6F8FA),
        appBar: AppBar(
          title: const Text("MyFirstApp"),
          leading: const Icon(Icons.menu),
          actions: [
            IconButton(
              onPressed: () {},
              icon: const Icon(Icons.logout),
              tooltip: "Logout",
            ),
          ],
          shape: const RoundedRectangleBorder(
            borderRadius: BorderRadius.vertical(bottom: Radius.circular(16)),
          ),
        ),
        body: const MyList(),
      ),
    );
  }
}

// class _MyList extends StatefulWidget {
//   const _MyList();

//   @override
//   State<_MyList> createState() => __MyListState();
// }

// class __MyListState extends State<_MyList> {
//   final List<String> entries = <String>["A", "B", "C"];
//   final List<int> colorCodes = <int>[800, 500, 100];

//   @override
//   Widget build(BuildContext context) {
//     return ListView.builder(
//       itemCount: entries.length,
//       itemBuilder: (context, index) => Container(
//         height: 50,
//         color: Colors.green[colorCodes[index]],
//         child: Center(child: Text("Entry ${entries[index]}")),
//       ),
//     );
//   }
// }
