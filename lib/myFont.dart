import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class MyFont extends StatefulWidget {
  const MyFont({super.key});

  @override
  State<MyFont> createState() => _MyfontState();
}

class _MyfontState extends State<MyFont> {
  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // ✅ Text แบบ Bold
        Text(
          'I love Poppins Bold',
          style: TextStyle(
            fontFamily: 'Poppins',
            fontSize: 30,
            fontWeight: FontWeight.w700, // w100..w900
          ),
        ),

        // ✅ Text แบบ Italic
        Text(
          'I love Poppins Italic',
          style: TextStyle(
            fontFamily: 'Poppins',
            fontSize: 30,
            fontStyle: FontStyle.italic,
          ),
        ),

        // ✅ Text แบบปกติ (Normal)
        Text(
          'I love Poppins font',
          style: TextStyle(fontFamily: 'Poppins', fontSize: 30),
        ),
        Text("Google Fonts", style: GoogleFonts.kanit(fontSize: 30)),
      ],
    );
  }
}
