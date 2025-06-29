import 'package:example1/views/widgets/bottom_bar_widget.dart';
import 'package:example1/views/widgets/in_progress_widget.dart';
import 'package:example1/views/widgets/task_top_bar_widget.dart';
import 'package:example1/views/widgets/task_widget.dart';
import 'package:flutter/material.dart';

class TaskPage extends StatelessWidget {
  const TaskPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: TaskTopBarWidget(),
        backgroundColor: Colors.white,
        surfaceTintColor: Colors.white,
        automaticallyImplyLeading: false,
      ),
      body: Container(
        child: Column(
          children: [
            Expanded(
              flex: 14,
              child: Container(
                child: SingleChildScrollView(
                  child: Container(
                    padding: EdgeInsets.symmetric(horizontal: 10, vertical: 30),
                    child: Column(
                      children: [
                        TaskWidgetItemTwo(),
                        Container(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              InProgressWidgetItem(),
                              InProgressWidgetItem(),
                              Container(
                                width: 164,
                                padding: EdgeInsets.all(10),
                                child: ElevatedButton(
                                  onPressed: () {},

                                  style: ElevatedButton.styleFrom(
                                    padding: EdgeInsets.symmetric(
                                      vertical: 15,
                                      horizontal: 10,
                                    ),
                                    backgroundColor: Colors.white,
                                    foregroundColor: Colors.blueAccent,
                                    shadowColor: Colors.transparent,
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(10),
                                      side: BorderSide(
                                        color: Colors.grey.shade200,
                                      ),
                                    ),
                                  ),

                                  child: Row(
                                    children: [
                                      Icon(
                                        Icons.add,
                                        size: 24,
                                        color: Colors.black,
                                      ),
                                      SizedBox(width: 10),
                                      Text(
                                        "Add subtask",

                                        style: TextStyle(
                                          fontWeight: FontWeight.bold,
                                          fontSize: 14,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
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
