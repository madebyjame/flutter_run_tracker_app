// ignore_for_file: sort_child_properties_last

import 'package:flutter/material.dart';

class AddRunUi extends StatefulWidget {
  const AddRunUi({super.key});

  @override
  State<AddRunUi> createState() => _AddRunUiState();
}

class _AddRunUiState extends State<AddRunUi> {
  // ตัวควบคุมช่องกรอกข้อมูล
  TextEditingController runWhereCtrl = TextEditingController();
  TextEditingController runPersonCtrl = TextEditingController();
  TextEditingController runDistanceCtrl = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFFDF7FF),
      // แสดง appBar
      appBar: AppBar(
        backgroundColor: Color(0xFF011552),
        centerTitle: true,
        // ปุ่มย้อนกลับ
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: Icon(
            Icons.arrow_back_ios,
            color: Colors.white,
          ),
        ),
        title: Text(
          'Run Tracker (เพิ่ม)',
          style: TextStyle(
            color: Colors.white,
            fontSize: 18,
          ),
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(55),
          child: Center(
            child: Column(
              children: [
                // รูปกล้องสำหรับเลือก/ถ่ายรูป (ยังไม่ทำงาน)
                InkWell(
                  onTap: () {},
                  child: Icon(
                    Icons.add_a_photo,
                    size: MediaQuery.of(context).size.width * 0.3,
                    color: Colors.grey[400],
                  ),
                ),
                SizedBox(height: 40),
                // ช่องวิ่งที่ไหน
                Align(
                  alignment: Alignment.centerLeft,
                  child: Text('วิ่งที่ไหน'),
                ),
                SizedBox(height: 5),
                TextField(
                  controller: runWhereCtrl,
                  decoration: InputDecoration(
                    hintText: 'เช่น สวนสาธารณะ, สนามกีฬา หรือ อื่นๆ',
                    border: OutlineInputBorder(),
                  ),
                ),
                SizedBox(height: 20),
                // ช่องวิ่งกับใคร
                Align(
                  alignment: Alignment.centerLeft,
                  child: Text('วิ่งกับใคร'),
                ),
                SizedBox(height: 5),
                TextField(
                  controller: runPersonCtrl,
                  decoration: InputDecoration(
                    hintText: 'เช่น เพื่อน 3 คน, แฟน หรือ อื่นๆ',
                    border: OutlineInputBorder(),
                  ),
                ),
                SizedBox(height: 20),
                // ช่องระยะทาง
                Align(
                  alignment: Alignment.centerLeft,
                  child: Text('ระยะทาง'),
                ),
                SizedBox(height: 5),
                TextField(
                  controller: runDistanceCtrl,
                  keyboardType: TextInputType.number,
                  decoration: InputDecoration(
                    hintText: 'เช่น 1, 5, 11 หรือ อื่นๆ',
                    border: OutlineInputBorder(),
                  ),
                ),
                SizedBox(height: 40),
                // ปุ่มบันทึก
                ElevatedButton(
                  onPressed: () {},
                  child: Text(
                    'บันทึกข้อมูล',
                    style: TextStyle(color: Colors.white),
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.green,
                    fixedSize: Size(MediaQuery.of(context).size.width, 50),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(5),
                    ),
                  ),
                ),
                SizedBox(height: 15),
                // ปุ่มยกเลิก
                ElevatedButton(
                  onPressed: () {},
                  child: Text(
                    'ยกเลิก',
                    style: TextStyle(color: Colors.white),
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.red,
                    fixedSize: Size(MediaQuery.of(context).size.width, 50),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(5),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
