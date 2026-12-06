// ignore_for_file: sort_child_properties_last

import 'package:flutter/material.dart';
import 'package:flutter_run_tracker_app/views/show_all_run_ui.dart';

class SplashScreenUi extends StatefulWidget {
  const SplashScreenUi({super.key});

  @override
  State<SplashScreenUi> createState() => _SplashScreenUiState();
}

class _SplashScreenUiState extends State<SplashScreenUi> {
  @override
  void initState() {
    super.initState();
    // หน่วง 3 วินาทีแล้วเปิดหน้า ShowAllRunUi แทนหน้านี้
    Future.delayed(
      Duration(seconds: 3),
      () {
        if (!mounted) return;
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => ShowAllRunUi()),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // พื้นหลังสีน้ำเงินเข้มตาม Figma
      backgroundColor: Color(0xFF011552),
      body: Center(
        child: Column(
          children: [
            Spacer(),
            // แสดงโลโก้
            Image.asset(
              'assets/images/logo.png',
              width: MediaQuery.of(context).size.width * 0.45,
            ),
            SizedBox(height: 20),
            // ชื่อแอป
            Text(
              'Run Tracker',
              style: TextStyle(
                color: Colors.white,
                fontSize: 30,
                fontWeight: FontWeight.bold,
                fontStyle: FontStyle.italic,
              ),
            ),
            SizedBox(height: 30),
            // ตัวหมุนโหลด
            CircularProgressIndicator(
              color: Colors.white,
            ),
            Spacer(),
            // ข้อความด้านล่าง
            Text(
              '© 2026 RUN TRACKER',
              style: TextStyle(
                color: Colors.grey[500],
                fontSize: 13,
              ),
            ),
            Text(
              'Created by NinniN SAU TEAM',
              style: TextStyle(
                color: Colors.grey[500],
                fontSize: 13,
              ),
            ),
            SizedBox(height: 40),
          ],
        ),
      ),
    );
  }
}
