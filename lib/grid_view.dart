import 'package:flutter/material.dart';
import 'package:flutter_app1/myFont.dart';
import 'package:flutter_app1/myFont.dart';
import 'package:flutter_app1/myImage.dart';
// import 'package:flutter_app1/test4.dart';

void main() {
  runApp(MyGrid());
}

class MyGrid extends StatelessWidget {
  const MyGrid({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.teal,
          title: Text('MyApp'),
          centerTitle: true,
        ),
        body: MyFont(),
      ),
    );
  }
}

class GridV extends StatefulWidget {
  const GridV({super.key});

  @override
  State<GridV> createState() => _GridVState();
}

class _GridVState extends State<GridV> {
  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      itemCount: 100, // <-- C ต้องพิมพ์ใหญ่
      padding: const EdgeInsets.all(8),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 4, // จำนวนคอลัมน์
      ),
      itemBuilder: (context, index) => Container(
        margin: const EdgeInsets.all(2),
        color: Colors.teal[100],
        child: Text('Item $index'),
      ),
    );
  }
}
