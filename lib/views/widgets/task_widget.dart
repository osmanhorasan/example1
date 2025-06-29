import 'dart:math';

import 'package:example1/views/task_page.dart';
import 'package:example1/views/widgets/image_widget.dart';
import 'package:flutter/material.dart';

class TaskWidget extends StatelessWidget {
  const TaskWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      scrollDirection: Axis.horizontal,
      itemCount: 10,
      itemBuilder: (context, index) {
        return TaskWidgetItem();
      },
    );
  }
}

class TaskWidgetItem extends StatelessWidget {
  const TaskWidgetItem({super.key});

  @override
  Widget build(BuildContext context) {
    List<int> numbers = [];
    numbers.add(Random().nextInt(12) + 1);
    numbers.add(Random().nextInt(12) + 1);
    numbers.add(Random().nextInt(12) + 1);
    numbers.add(Random().nextInt(12) + 1);

    return GestureDetector(
      onTap: () {
        Navigator.of(
          context,
        ).push(MaterialPageRoute(builder: (context) => TaskPage()));
      },
      child: Container(
        margin: EdgeInsets.all(10),
        height: 245,
        width: 245,
        padding: EdgeInsets.symmetric(horizontal: 20, vertical: 20),
        decoration: BoxDecoration(
          color: Color.fromARGB(
            Random().nextInt(80),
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
                    "UX Design for MONS\ncalendar",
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
            Row(
              children: [
                Container(
                  child: Text(
                    "n publishing and graphic d与好\nn lor中n psum is a plocehold时",
                  ),
                ),
              ],
            ),
            Row(
              children: [
                Container(
                  child: Row(
                    children: [
                      Container(
                        padding: EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          color: Color(0xffFF9923),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Text(
                          "High",
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 14,
                            color: Colors.white,
                          ),
                        ),
                      ),
                      SizedBox(width: 20),
                      Container(
                        padding: EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          color: Color(0xff8968FF),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Text(
                          "5 Scare",
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 14,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            Row(children: [ImageWidget(urls: numbers)]),
          ],
        ),
      ),
    );
  }
}

class TaskWidgetItemTwo extends StatelessWidget {
  const TaskWidgetItemTwo({super.key});

  @override
  Widget build(BuildContext context) {
    List<int> numbers = [];
    numbers.add(Random().nextInt(12) + 1);
    numbers.add(Random().nextInt(12) + 1);
    numbers.add(Random().nextInt(12) + 1);
    numbers.add(Random().nextInt(12) + 1);
    return Container(
      margin: EdgeInsets.all(10),
      height: 350,
      padding: EdgeInsets.symmetric(vertical: 20),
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

          Container(
            child: Row(
              children: [
                Container(
                  width: 36,
                  height: 36,
                  decoration: BoxDecoration(
                    image: DecorationImage(
                      image: AssetImage("assets/profile_photo.png"),
                      fit: BoxFit.cover,
                    ),
                    borderRadius: BorderRadius.circular(100),
                  ),
                ),
                SizedBox(width: 10),
                Row(
                  children: [
                    Text("Created by", style: TextStyle(fontSize: 16)),
                    Text(","),
                    Text(
                      "Username",
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          Container(
            child: Text(
              "In publishing and graphic design,Lorem ipsum is a placeholder The point of using Lorom Ipsum is that it has a more-or-less normal distribution of letters.",
            ),
          ),
          Row(
            children: [
              Container(child: Image.asset("assets/flag_red.png")),
              SizedBox(width: 5),
              Container(child: Text("Oct 25, 2025")),
            ],
          ),
          Row(
            children: [
              Container(
                child: Row(
                  children: [
                    Container(
                      padding: EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: Color(0xffFF9923),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text(
                        "High",
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 14,
                          color: Colors.white,
                        ),
                      ),
                    ),
                    SizedBox(width: 20),
                    Container(
                      padding: EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: Color(0xff8968FF),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text(
                        "5 Scare",
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 14,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          Row(
            children: [
              Container(
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [ImageWidget(urls: numbers)],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
