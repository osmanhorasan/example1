import 'package:example1/views/date_picker_page.dart';
import 'package:example1/views/home_page.dart';
import 'package:example1/views/task_page.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Demo',
      home: Container(child: HomePage()),
    );
  }
}
