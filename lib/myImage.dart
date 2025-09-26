import 'package:flutter/widgets.dart';

class MyImage extends StatelessWidget {
  const MyImage({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment:
          MainAxisAlignment.center, // ✅ ชื่อพารามิเตอร์ต้องเป็นตัวเล็ก
      crossAxisAlignment: CrossAxisAlignment
          .center, // ✅ จัดให้อยู่กลางแนวนอน (จะได้เคารพ width 100)
      children: [
        Image.network(
          'https://images.unsplash.com/photo-1519681393784-d120267933ba',
          // height: 100,
          // width: 100, // กำหนดให้รูปเป็นสี่เหลี่ยม 100x100
        ),
        const SizedBox(height: 50), // เว้นระยะห่างระหว่างรูป
        Image.asset("assets/images/view.jpg"), // ใช้รูปจาก assets
      ],
    );
  }
}
