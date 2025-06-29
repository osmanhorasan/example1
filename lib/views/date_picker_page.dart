import 'package:example1/views/widgets/bottom_bar_widget.dart';
import 'package:example1/views/widgets/date_picker_timeline.dart';
import 'package:example1/views/widgets/date_picker_top_bar.dart';
import 'package:flutter/material.dart';

class DatePickerPage extends StatefulWidget {
  const DatePickerPage({super.key});

  @override
  State<DatePickerPage> createState() => _DatePickerPageState();
}

class _DatePickerPageState extends State<DatePickerPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Container(
        child: Column(
          children: [
            Expanded(
              flex: 14,
              child: Container(
                child: Column(
                  children: [
                    DatePickerTopBar(),
                    Expanded(
                      child: Container(
                        padding: EdgeInsets.all(20),
                        child: DatePickerTimeline(),
                      ),
                    ),
                  ],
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
