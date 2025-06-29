import 'dart:math';

import 'package:example1/views/widgets/bottom_bar_widget.dart';
import 'package:example1/views/widgets/in_progress_widget.dart';
import 'package:example1/views/widgets/task_widget.dart';
import 'package:example1/views/widgets/todo_widget.dart';
import 'package:example1/views/widgets/top_bar_widget.dart';
import 'package:flutter/material.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      appBar: AppBar(
        title: TopBarWidget(),
        automaticallyImplyLeading: false,
        backgroundColor: Colors.white,
        surfaceTintColor: Colors.white,
      ),
      body: Container(
        child: Column(
          children: [
            Expanded(
              flex: 14,
              child: Container(
                child: SingleChildScrollView(
                  child: Container(
                    child: Column(
                      children: [
                        SizedBox(height: 20),
                        Row(
                          children: [
                            Container(
                              padding: EdgeInsets.only(left: 12),
                              child: Text(
                                "4 New",
                                style: TextStyle(fontWeight: FontWeight.bold),
                              ),
                            ),
                            Container(
                              padding: EdgeInsets.only(left: 8),
                              child: Text("tasks today"),
                            ),
                          ],
                        ),
                        SizedBox(height: 20),
                        Row(
                          children: [
                            Expanded(
                              child: Container(
                                height: 260,
                                child: TaskWidget(),
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: 20),
                        Row(
                          children: [
                            Container(
                              padding: EdgeInsets.only(left: 12),
                              child: Text("To"),
                            ),
                            Container(
                              padding: EdgeInsets.only(left: 8),
                              child: Text(
                                "Do",
                                style: TextStyle(fontWeight: FontWeight.bold),
                              ),
                            ),
                            Container(
                              padding: EdgeInsets.only(left: 8),
                              child: CircleAvatar(
                                backgroundColor: Color.fromARGB(
                                  Random().nextInt(100),
                                  Random().nextInt(256),
                                  Random().nextInt(256),
                                  Random().nextInt(256),
                                ),
                                child: Text("3"),
                                radius: 15,
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: 10),
                        Row(
                          children: [
                            Expanded(
                              child: Container(
                                height: 160,
                                child: TodoWidget(),
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: 20),
                        Row(
                          children: [
                            Container(
                              padding: EdgeInsets.only(left: 12),
                              child: Text(
                                "In",
                                style: TextStyle(fontWeight: FontWeight.bold),
                              ),
                            ),
                            Container(
                              padding: EdgeInsets.only(left: 8),
                              child: Text("Progress"),
                            ),

                            Container(
                              padding: EdgeInsets.only(left: 8),
                              child: CircleAvatar(
                                backgroundColor: Color.fromARGB(
                                  Random().nextInt(100),
                                  Random().nextInt(256),
                                  Random().nextInt(256),
                                  Random().nextInt(256),
                                ),
                                child: Text("3"),
                                radius: 15,
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: 10),
                        Container(height: 1000, child: InProgressWidget()),
                        SizedBox(height: 20),
                      ],
                    ),
                  ),
                ),
              ),
            ),
            BottomBarWidget(),
          ],
        ),
      ),
    );
  }
}
