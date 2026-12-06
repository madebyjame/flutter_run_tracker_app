// ignore_for_file: sort_child_properties_last

import 'package:flutter/material.dart';
import 'package:flutter_run_tracker_app/views/splash_screen_ui.dart';
import 'package:google_fonts/google_fonts.dart';

void main() {
  runApp(
    // เรียก MaterialApp เปิดหน้า SplashScreenUi
    MaterialApp(
      debugShowCheckedModeBanner: false,
      home: SplashScreenUi(),
      theme: ThemeData(
        fontFamily: GoogleFonts.prompt().fontFamily,
      ),
    ),
  );
}
