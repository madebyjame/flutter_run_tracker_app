// ignore_for_file: sort_child_properties_last

import 'package:flutter/material.dart';
import 'package:flutter_run_tracker_app/views/add_run_ui.dart';
import 'package:flutter_run_tracker_app/views/update_delete_run_ui.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class ShowAllRunUi extends StatefulWidget {
  const ShowAllRunUi({super.key});

  @override
  State<ShowAllRunUi> createState() => _ShowAllRunUiState();
}

class _ShowAllRunUiState extends State<ShowAllRunUi> {
  // ข้อมูลตัวอย่างตาม Figma (ยังไม่ต่อ Supabase)
  List<Map<String, String>> runList = [
    {'where': 'วิ่งที่ ม.เอเชีย', 'person': 'วิ่งคนเดียว', 'distance': '2'},
    {'where': 'จตุจักร', 'person': 'เพื่อน 3 คน', 'distance': '7'},
    {'where': 'วิ่งที่คูเมืองเชียงใหม่', 'person': 'แฟน', 'distance': '50'},
    {'where': 'วิ่งที่ชายหาดพัทยา', 'person': 'วิ่งคนเดียว', 'distance': '2000'},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFFDF7FF),
      // แสดง appBar
      appBar: AppBar(
        backgroundColor: Color(0xFF011552),
        centerTitle: true,
        title: Text(
          'Run Tracker',
          style: TextStyle(
            color: Colors.white,
            fontSize: 18,
          ),
        ),
      ),
      // ปุ่มไปหน้าเพิ่มข้อมูล
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => AddRunUi()),
          );
        },
        child: Icon(
          Icons.add,
          color: Colors.white,
        ),
        backgroundColor: Color(0xFF011552),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
      body: SingleChildScrollView(
        child: Padding(
          // ซ้ายขวาใช้ 20 ให้การ์ดกว้างเท่า Figma
          padding: const EdgeInsets.only(
            top: 55,
            left: 20,
            right: 20,
            bottom: 100,
          ),
          child: Center(
            child: Column(
              children: [
                // แสดงโลโก้
                Image.asset(
                  'assets/images/logo.png',
                  width: MediaQuery.of(context).size.width * 0.3,
                ),
                SizedBox(height: 20),
                Text(
                  'วิ่งกันเถอะ',
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 20),
                // แสดงรายการวิ่ง
                ListView.builder(
                  shrinkWrap: true,
                  physics: NeverScrollableScrollPhysics(),
                  itemCount: runList.length,
                  itemBuilder: (context, index) {
                    return Container(
                      margin: EdgeInsets.only(bottom: 10),
                      decoration: BoxDecoration(
                        // สลับสีเขียว/เทาตาม Figma
                        color: index % 2 == 0
                            ? Color(0xFFE6F4E7)
                            : Color(0xFFF3EFF5),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: ListTile(
                        contentPadding: EdgeInsets.symmetric(
                          horizontal: 15,
                          vertical: 8,
                        ),
                        leading: Image.asset(
                          'assets/images/logo.png',
                          width: 40,
                        ),
                        title: Text(
                          'วิ่งที่ไหน: ${runList[index]['where']}',
                        ),
                        subtitle: Text(
                          'วิ่งไปเท่าไหร่: ${runList[index]['distance']} กม.',
                        ),
                        // ปุ่มไปหน้าแก้ไข/ลบ
                        trailing: IconButton(
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => UpdateDeleteRunUi(
                                  runWhere: runList[index]['where']!,
                                  runPerson: runList[index]['person']!,
                                  runDistance: runList[index]['distance']!,
                                ),
                              ),
                            );
                          },
                          icon: FaIcon(
                            FontAwesomeIcons.circleInfo,
                            color: Colors.red,
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
