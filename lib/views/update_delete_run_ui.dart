// ignore_for_file: sort_child_properties_last

import 'package:flutter/material.dart';

class UpdateDeleteRunUi extends StatefulWidget {
  // ข้อมูลรายการที่เลือกมาจากหน้า ShowAllRunUi
  final String runWhere;
  final String runPerson;
  final String runDistance;

  const UpdateDeleteRunUi({
    super.key,
    this.runWhere = '',
    this.runPerson = '',
    this.runDistance = '',
  });

  @override
  State<UpdateDeleteRunUi> createState() => _UpdateDeleteRunUiState();
}

class _UpdateDeleteRunUiState extends State<UpdateDeleteRunUi> {
  // ตัวควบคุมช่องกรอกข้อมูล
  TextEditingController runWhereCtrl = TextEditingController();
  TextEditingController runPersonCtrl = TextEditingController();
  TextEditingController runDistanceCtrl = TextEditingController();

  @override
  void initState() {
    super.initState();
    // เอาข้อมูลที่ส่งมาใส่ในช่องกรอก
    runWhereCtrl.text = widget.runWhere;
    runPersonCtrl.text = widget.runPerson;
    runDistanceCtrl.text = widget.runDistance;
  }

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
          'Run Tracker (แก้ไข/ลบ)',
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
                // แสดงโลโก้
                Image.asset(
                  'assets/images/logo.png',
                  width: MediaQuery.of(context).size.width * 0.35,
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
                    border: OutlineInputBorder(),
                  ),
                ),
                SizedBox(height: 40),
                // ปุ่มบันทึกแก้ไข
                ElevatedButton(
                  onPressed: () {},
                  child: Text(
                    'บันทึกแก้ไขข้อมูล',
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
                // ปุ่มลบ
                ElevatedButton(
                  onPressed: () {},
                  child: Text(
                    'ลบข้อมูล',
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
