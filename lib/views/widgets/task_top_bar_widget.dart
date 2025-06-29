import 'package:example1/views/home_page.dart';
import 'package:flutter/material.dart';

class TaskTopBarWidget extends StatefulWidget {
  const TaskTopBarWidget({super.key});

  @override
  State<TaskTopBarWidget> createState() => _TaskTopBarWidgetState();
}

class _TaskTopBarWidgetState extends State<TaskTopBarWidget> {
  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        GestureDetector(
          onTap: () {
            Navigator.of(
              context,
            ).push(MaterialPageRoute(builder: (context) => HomePage()));
          },
          child: Container(
            decoration: BoxDecoration(
              color: Colors.grey.shade200,
              borderRadius: BorderRadius.circular(2),
            ),

            child: Icon(Icons.chevron_left, size: 32),
          ),
        ),
        Text("Today task"),
        Container(child: Icon(Icons.edit, size: 32)),
      ],
    );
  }
}
