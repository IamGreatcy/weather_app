import 'package:flutter/material.dart'; // นำเข้าแพ็กเกจ Material สำหรับใช้ฟังก์ชันและ widget พื้นฐานของ Flutter

// ---------- Enum และ Model ----------

enum Roles {
  guest,
  staff,
  member,
} // Enum Roles เก็บชุดค่าคงที่ของบทบาทผู้ใช้ (guest, staff, member)

// Enum Vehicle เก็บข้อมูลเกี่ยวกับยานพาหนะ
enum Vehicle {
  car(
    passengers: 5,
    carbon: 400,
  ), // ค่าคงที่ 'car' กำหนดผู้โดยสาร 5 คน และคาร์บอนรวม 400
  bus(
    passengers: 50,
    carbon: 1000,
  ); // ค่าคงที่ 'bus' กำหนดผู้โดยสาร 50 คน และคาร์บอนรวม 1000

  final int passengers; // เก็บจำนวนผู้โดยสาร
  final int carbon; // เก็บค่าคาร์บอนรวม

  const Vehicle({
    required this.passengers,
    required this.carbon,
  }); // กำหนด constructor ให้ต้องส่ง passengers และ carbon มา

  int get carbonFootPrint =>
      (carbon / passengers).round(); // getter คำนวณคาร์บอนเฉลี่ยต่อคนและปัดเศษ
}

// คลาส Person เก็บข้อมูลบุคคลพื้นฐาน
class Person {
  final int id = 65; // id ผู้ใช้
  final String dept = 'COC'; // แผนก
}

// ---------- main function เริ่มโปรแกรม ----------
void main() {
  final Roles userRole = Roles.guest; // กำหนดบทบาทของผู้ใช้เป็น guest
  final bool isGuest =
      userRole == Roles.guest; // ตรวจสอบว่าผู้ใช้เป็น guest หรือไม่
  debugPrint('Is guest: $isGuest'); // แสดงผล true/false ใน console

  final Vehicle v = Vehicle.bus; // กำหนดตัวแปร v เป็น Vehicle.bus
  debugPrint(
    'Vehicle: $v, passengers: ${v.passengers}',
  ); // แสดงข้อมูล Vehicle และจำนวนผู้โดยสาร
  debugPrint(
    'Carbon Footprint: ${v.carbonFootPrint}',
  ); // แสดงคาร์บอนเฉลี่ยต่อคน

  String country = 'TH'; // กำหนดตัวแปร country เป็น "TH"
  debugPrint('Hello, world! $country'); // แสดงข้อความ Hello world พร้อมประเทศ

  const double height = 1.1; // กำหนดค่าคงที่ height เป็น 1.1
  const String base = '11.5'; // กำหนดค่าคงที่ base เป็น "11.5"
  final String name = 'Natchaphong'; // กำหนดชื่อตัวแปร name
  final String lastname = 'Phraibueng'; // กำหนดนามสกุลตัวแปร lastname
  debugPrint('Name: $name $lastname'); // แสดงชื่อและนามสกุล
  debugPrint(
    'Area (as text): $base x $height',
  ); // แสดงข้อความพื้นที่ (ยังไม่คำนวณจริง)

  int myInt = 10; // เก็บค่าจำนวนเต็ม
  double myDouble = 10.111; // เก็บค่าทศนิยม
  num myNum = 10.123456789; // num เก็บได้ทั้ง int และ double
  var myVar = 'flutter'; // var ให้ Dart เดาว่าชนิดข้อมูลเป็น String
  debugPrint(myInt.toString()); // แปลง int เป็น String และแสดง
  debugPrint(myDouble.toStringAsFixed(2)); // ปัดทศนิยมให้เหลือ 2 หลักแล้วแสดง
  debugPrint(myNum.toString()); // แปลง num เป็น String แล้วแสดง
  debugPrint(myVar); // แสดงค่าของ myVar

  String s1 = 'This is a string'; // เก็บสตริงในตัวแปร s1
  debugPrint(s1.toLowerCase()); // แปลงเป็นตัวพิมพ์เล็กทั้งหมดแล้วแสดง
  debugPrint('length: ${s1.length}'); // แสดงความยาวของสตริง
  debugPrint('runtimeType: ${s1.runtimeType}'); // แสดงชนิดข้อมูลของ s1

  final p1 = Person(); // สร้าง object ของคลาส Person
  debugPrint('ID: ${p1.id}, Dept: ${p1.dept}'); // แสดง id และ dept ของ p1

  const email = 'user@email.com'; // เก็บอีเมล
  final bool isAdmin =
      email == 'user@email.com'; // ตรวจว่าอีเมลตรงกับเงื่อนไขหรือไม่
  debugPrint('isAdmin: $isAdmin'); // แสดงผล true/false

  List<String> fruitsList = [
    'Apple',
    'Banana',
    'Orange',
    'Mango',
  ]; // สร้าง List ของ String
  debugPrint('fruitsList: $fruitsList'); // แสดง List ทั้งหมด
  debugPrint('First value: ${fruitsList[0]}'); // แสดงค่าตัวแรกใน List
  debugPrint('Length: ${fruitsList.length}'); // แสดงจำนวนสมาชิกใน List
  final myList = [1, 2, 3, 4]; // สร้าง List ของ int
  debugPrint('myList: $myList'); // แสดง myList

  Set<String> fruitSet = {
    'Apple',
    'Banana',
    'Orange',
    'Mango',
  }; // สร้าง Set ของ String
  debugPrint('fruitSet: $fruitSet'); // แสดง Set ทั้งหมด
  debugPrint(
    'elementAt(1): ${fruitSet.elementAt(1)}',
  ); // เข้าถึงสมาชิกตาม index (แม้ Set จะไม่มีลำดับตายตัว)

  final names = <String>{}; // สร้าง Set ว่างของ String
  names.add('John'); // เพิ่มค่า 'John'
  names.add('Jane'); // เพิ่มค่า 'Jane'
  names.addAll(fruitSet); // เพิ่มค่าทั้งหมดจาก fruitSet
  debugPrint('names: $names'); // แสดง names

  Map<int, String> info = {
    1: 'John',
    2: 'Jane',
    3: 'Doe',
  }; // สร้าง Map ที่ key เป็น int และ value เป็น String
  debugPrint('info[3]: ${info[3]}'); // แสดงค่าของ key = 3
  info[6] = 'Doe'; // เพิ่มคู่ key:value ใหม่
  debugPrint('info: $info'); // แสดง Map ทั้งหมด

  final gifts = <String, String>{
    'first': 'Phone',
  }; // สร้าง Map key,value เป็น String
  gifts['second'] = 'Watch'; // เพิ่มข้อมูล key 'second'
  gifts['third'] = 'Laptop'; // เพิ่มข้อมูล key 'third'
  debugPrint('gifts: $gifts'); // แสดง gifts
}
