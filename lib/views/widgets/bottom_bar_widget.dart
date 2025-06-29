import 'package:example1/views/date_picker_page.dart';
import 'package:example1/views/home_page.dart';
import 'package:example1/views/task_page.dart';
import 'package:flutter/material.dart';

class BottomBarWidget extends StatelessWidget {
  const BottomBarWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      flex: 2,
      child: Container(
        margin: EdgeInsets.symmetric(horizontal: 20, vertical: 12.5),
        decoration: BoxDecoration(
          boxShadow: [
            BoxShadow(
              color: Colors.grey.shade300,
              spreadRadius: 2,
              blurRadius: 8,
              offset: Offset(0, 4), // yatay ve dikey gölge konumu
            ),
          ],
          color: Colors.white,
          borderRadius: BorderRadius.circular(100),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            Container(
              child: IconButton(
                onPressed: () {},
                icon: GestureDetector(
                  onTap: () {
                    Navigator.of(
                      context,
                    ).push(MaterialPageRoute(builder: (context) => HomePage()));
                  },
                  child: Icon(Icons.home, color: Color(0xffFC9729), size: 36),
                ),
              ),
            ),
            Container(
              child: IconButton(
                onPressed: () {},
                icon: GestureDetector(
                  onTap: () {
                    Navigator.of(
                      context,
                    ).push(MaterialPageRoute(builder: (context) => TaskPage()));
                  },
                  child: Icon(Icons.search, color: Color(0xffFC9729), size: 36),
                ),
              ),
            ),
            Container(
              child: IconButton(
                onPressed: () {
                  Navigator.of(context).push(
                    MaterialPageRoute(builder: (context) => DatePickerPage()),
                  );
                },
                icon: Icon(
                  Icons.check_box_outlined,
                  color: Color(0xffFC9729),
                  size: 36,
                ),
              ),
            ),
            Container(
              child: IconButton(
                onPressed: () {},
                icon: Icon(
                  Icons.notifications_outlined,
                  color: Color(0xffFC9729),
                  size: 36,
                ),
              ),
            ),
            Container(
              child: Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  image: DecorationImage(
                    image: AssetImage("assets/profile_photo.png"),
                    fit: BoxFit.cover,
                  ),
                  borderRadius: BorderRadius.circular(100),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
