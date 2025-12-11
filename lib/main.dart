import 'package:flutter/material.dart';
import 'package:flutter_nhom6_bai1/loginform.dart';
import 'package:flutter_nhom6_bai1/mycolor.dart';
import 'exercise_drawer.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(home: ExerciseDrawerScreen());
  }
}
