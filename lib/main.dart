import 'package:bmi_calculator/screen/result_page.dart';
import 'package:flutter/material.dart';
import 'screen/input_page.dart';

void main() {
  runApp(MyApp());
}

Color primaryColor = Color(0xffDAFD87);

class MyApp extends StatelessWidget {
  // const MyApp({super.key});
  final ThemeData theme = ThemeData();

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData.dark().copyWith(
        useMaterial3: true,
        appBarTheme: AppBarTheme(
            backgroundColor: Color(0xff1D1B1F), foregroundColor: Colors.white),
        primaryColor: Color(0xff1D1B1F),
        scaffoldBackgroundColor: Color(0xff1D1B1F),
        colorScheme: ColorScheme.fromSeed(seedColor: Color(0xffDAFD87)),
      ),
      home: InputPage(),
    );
  }
}
