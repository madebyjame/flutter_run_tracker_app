import 'package:flutter/material.dart';
import 'package:flutter_run_tracker_app/views/add_run_ui.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('AddRunUi shows form and buttons', (WidgetTester tester) async {
    await tester.pumpWidget(MaterialApp(home: AddRunUi()));

    expect(find.text('Run Tracker (เพิ่ม)'), findsOneWidget);
    expect(find.text('บันทึกข้อมูล'), findsOneWidget);
    expect(find.text('ยกเลิก'), findsOneWidget);
  });
}
