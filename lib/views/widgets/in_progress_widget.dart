import 'dart:math';

import 'package:flutter/material.dart';

class InProgressWidget extends StatelessWidget {
  const InProgressWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: 10,
      itemBuilder: (context, index) {
        return InProgressWidgetItem();
      },
    );
  }
}

class InProgressWidgetItem extends StatelessWidget {
  const InProgressWidgetItem({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.all(10),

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
      child: Row(
        children: [
          Expanded(
            child: Container(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      Container(
                        child: Text(
                          "UX Design for MONS calendar",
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
                  SizedBox(height: 5),
                  Row(
                    children: [
                      Container(child: Image.asset("assets/flag_grey.png")),
                      SizedBox(width: 5),
                      Container(child: Text("Oct 25, 2025")),
                    ],
                  ),
                ],
              ),
            ),
          ),
          Container(
            child: Container(
              width: 24,
              height: 24,
              decoration: BoxDecoration(
                border: Border.all(color: Colors.black),
                borderRadius: BorderRadius.circular(2),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
