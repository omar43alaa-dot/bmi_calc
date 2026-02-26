// import 'package:bmi_calc/counter/CounterScreen.dart';
import 'package:bmi_calc/counter/bmi/bmi_screen.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(home: BmiScreen(), debugShowCheckedModeBanner: false);
  }
}
