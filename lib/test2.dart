// import 'dart:math'; // นำเข้าไลบรารีคณิตศาสตร์ (มี sqrt, Point, pi ฯลฯ) — ตอนนี้ใช้เฉพาะในบล็อกตัวอย่างที่ถูกคอมเมนต์ไว้

import 'package:flutter/material.dart'; // นำเข้า Flutter material (เพื่อใช้ debugPrint เป็นต้น)

// class point { // ตัวอย่างคลาสจุด 2 มิติ (ตั้งชื่อว่า point ตัวเล็ก ไม่ตาม convention ปกติควรใช้ชื่อขึ้นต้นด้วยตัวใหญ่ เช่น Point)
//   double x, y; // ประกาศฟิลด์พิกัด x, y แบบตัวเลขทศนิยม

//   point(this.x, this.y); // Constructor รับค่า x และ y แบบย่อ (positional parameters)

//   static double distanceBetween(point p1, point p2) { // เมท็อดแบบ static คำนวณระยะระหว่างจุดสองจุด (ไม่ต้องสร้างออบเจ็กต์ถึงจะเรียกได้)
//     // ฟังก์ชันคำนวณระยะห่างระหว่างจุดสองจุด // คอมเมนท์อธิบายหน้าที่ฟังก์ชัน
//     var dx = p1.x - p2.x; // ความต่างของพิกัด x
//     var dy = p1.y - p2.y; // ความต่างของพิกัด y
//     return sqrt(dx * dx + dy * dy); // ระยะทางแบบ Euclidean distance = √(dx^2 + dy^2) (ต้องใช้ sqrt จาก dart:math)
//   }
// }
// void main() { // main ตัวอย่างแรก (ตอนนี้ถูกคอมเมนต์ไว้)
//   var point1 = point(2, 2); // สร้างจุดที่ 1 พิกัด (2,2)
//   var point2 = point(4, 4); // สร้างจุดที่ 2 พิกัด (4,4)
//   debugPrint(
//     'Distance=${point.distanceBetween(point1, point2)}' // แสดงผลระยะห่างระหว่าง point1 กับ point2 ผ่าน debugPrint
//   ); // แสดงระยะห่างระหว่างจุดทั้งสอง
// }

// class Student { // ประกาศคลาส Student แทนข้อมูลนักเรียน/นักศึกษา
//   String name; // ฟิลด์ชื่อ (ตัวอักษร)
//   int age; // ฟิลด์อายุ (จำนวนเต็ม)

//   Student(this.name, this.age); // Constructor ปกติแบบย่อ รับ name และ age ตามลำดับ

//   factory Student.fromJson(Map<String, dynamic> json) { // factory constructor สำหรับสร้าง Student จาก JSON (Map)
//     return Student(json['Name'].toString(), json['age'].toInt()); // ดึงค่า Name (บังคับ toString) และ age (แปลงเป็น int ด้วย toInt) แล้วส่งให้ constructor
//   } // หมายเหตุ: ถ้าค่าใน json เป็น null หรือ type ไม่ตรง อาจเกิด error ได้ (ดูคำอธิบายด้านล่าง)
// }

// void main() { // ฟังก์ชันเริ่มต้นโปรแกรม (ตัวจริงที่กำลังใช้)
//   var myJson = {'Name': 'Natchaphong', 'age': 21}; // สร้าง Map จำลอง JSON ที่มีคีย์ 'Name' (N ใหญ่) และ 'age'
//   debugPrint('My name is ${Student.fromJson(myJson).name}');  // เรียก Student.fromJson เพื่อสร้างออบเจ็กต์ แล้วดึง .name มาแสดง (ตรงนี้สร้างออบเจ็กต์ใหม่ทุกครั้งที่เรียก)
//   debugPrint('My age is ${Student.fromJson(myJson).age.toString()}');  // เช่นเดียวกัน แต่ดึง .age มาแสดง (แปลงเป็นสตริงด้วย toString)
// } // เคล็ดลับ: เพื่อประสิทธิภาพ ควรเรียก fromJson หนเดียว เก็บเป็นตัวแปร แล้วใช้ซ้ำ

// var lst = [3, 4, 5]; // สร้าง List ตัวอย่าง (ไม่เกี่ยวกับคลาส Student)

// void getPerson(String name, int age) {
//   debugPrint('Name: $name\nAge: $age'); // ฟังก์ชันแสดงชื่อและอายุ
// }

// int add(int x, int y) => x + y; // ฟังก์ชันแบบ arrow function สำหรับบวกเลขสองจำนวน

// void main() {
//   getPerson("Alice", 55); // เรียก getPerson แสดงชื่อ Alice อายุ 55
//   for (var item in lst) {
//     debugPrint(add(item, 2).toString()); // แสดงค่าทุกสมาชิกใน List lst
//   }
// }

// void main() {
//   debugPrint('First');
//   Future.delayed(const Duration(second: 3), ()=> debugPrint('Second')); // แสดงข้อความหลังจากดีเลย์ 3 วินาที
//   debugPrint('Third'); // แสดงข้อความทันที
//   debugPrint('Last'); // แสดงข้อความต่อไป
// }

Future<String> getUserName() async {
  // ฟังก์ชัน asynchronous คืนค่าเป็น Future<String>
  // จุดประสงค์: จำลองการดึงข้อมูลผู้ใช้จากที่อื่น (เช่น API/database)
  return Future.delayed(
    // คืนค่า Future ที่หน่วงเวลา
    const Duration(
      seconds: 2, // กำหนดให้ดีเลย์ 2 วินาที
    ),
    () => 'Natchaphong', // เมื่อครบเวลา 2 วิ จะคืนค่า "Natchaphong"
  );
}

void getData() async {
  // ฟังก์ชัน async สำหรับเรียก getUserName
  await getUserName() // เรียกฟังก์ชัน getUserName() → คืนค่า Future<String>
      .then(
        (val) => debugPrint(val),
      ) // ถ้า Future สำเร็จ: val คือผลลัพธ์ → แสดงค่า "Natchaphong"
      .catchError(
        (err) => debugPrint(err.toString()),
      ); // ถ้า Future เกิด error: แสดงข้อความ error
}

void main() {
  // จุดเริ่มโปรแกรมหลัก
  debugPrint('Start'); // แสดง "Start" ทันที (ยังไม่ได้รออะไร)
  getData(); // เรียกใช้ฟังก์ชัน getData() → ไปเริ่ม Future ของ getUserName
  debugPrint('End'); // แสดง "End" ทันที (ไม่ได้รอ Future เสร็จ)
}
