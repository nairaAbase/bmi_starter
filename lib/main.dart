import 'package:bmi_starter/constants/app_colors.dart';
import 'package:bmi_starter/screens/input_screen.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: InputScreen(),
      theme: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: kAciveColor,
      )
      // theme: ThemeData(),
    );
  }
}
