import 'dart:math';

import 'package:flutter/material.dart';

class TodoWidget extends StatelessWidget {
  const TodoWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      scrollDirection: Axis.horizontal,
      itemCount: 10,
      itemBuilder: (context, index) {
        return TodoWidgetItem();
      },
    );
  }
}

class TodoWidgetItem extends StatelessWidget {
  const TodoWidgetItem({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.all(10),
      height: 160,
      width: 160,
      padding: EdgeInsets.symmetric(horizontal: 20, vertical: 20),
      decoration: BoxDecoration(
        color: Color.fromARGB(
          Random().nextInt(100),
          Random().nextInt(256),
          Random().nextInt(256),
          Random().nextInt(256),
        ),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              Container(
                child: Text(
                  "Urgent",
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                    color: Color(0xffFF1D2C),
                  ),
                ),
              ),
            ],
          ),
          Row(
            children: [
              Container(
                child: Text(
                  "UX Design for\nMONS\ncalendar",
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 0,
                    wordSpacing: 0,
                  ),
                ),
              ),
            ],
          ),
          Row(
            children: [
              Container(child: Image.asset("assets/flag_red.png")),
              SizedBox(width: 5),
              Container(child: Text("Oct 25, 2025")),
            ],
          ),
        ],
      ),
    );
  }
}
