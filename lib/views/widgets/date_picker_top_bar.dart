import 'package:flutter/material.dart';
import 'package:intl/intl.dart'; // intl paketini pubspec.yaml'a eklemeyi unutma

class DatePickerTopBar extends StatelessWidget {
  const DatePickerTopBar({super.key});

  @override
  Widget build(BuildContext context) {
    return WeeklyDatePicker();
  }
}

class WeeklyDatePicker extends StatefulWidget {
  @override
  _WeeklyDatePickerState createState() => _WeeklyDatePickerState();
}

class _WeeklyDatePickerState extends State<WeeklyDatePicker> {
  DateTime selectedDate = DateTime.now();

  List<String> weekDays = ['M', 'T', 'W', 'T', 'F', 'S', 'S'];

  List<DateTime> getCurrentWeekDates() {
    final now = selectedDate;
    final startOfWeek = now.subtract(Duration(days: now.weekday - 1));
    return List.generate(7, (index) => startOfWeek.add(Duration(days: index)));
  }

  @override
  Widget build(BuildContext context) {
    final weekDates = getCurrentWeekDates();
    final monthYear = DateFormat('MMM, yyyy').format(selectedDate);

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      child: Column(
        children: [
          // Ay ve yıl kısmı
          Row(
            children: [
              Text(
                monthYear,
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),

              SizedBox(width: 10),
              Container(
                decoration: BoxDecoration(
                  color: Colors.grey.shade200,
                  borderRadius: BorderRadius.circular(2),
                ),

                child: Icon(Icons.keyboard_arrow_down, size: 32),
              ),
            ],
          ),
          SizedBox(height: 20),
          // Günler ve tarihler
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: List.generate(7, (index) {
              final date = weekDates[index];
              final isSelected =
                  date.day == selectedDate.day &&
                  date.month == selectedDate.month &&
                  date.year == selectedDate.year;

              return GestureDetector(
                onTap: () {
                  setState(() {
                    selectedDate = date;
                  });
                },
                child: Column(
                  children: [
                    Text(
                      weekDays[index],
                      style: TextStyle(
                        color: index == selectedDate.weekday - 1
                            ? Colors.orange
                            : Colors.black,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    Text(
                      '${date.day}',
                      style: TextStyle(
                        color: isSelected ? Colors.orange : Colors.black,
                        fontWeight: isSelected
                            ? FontWeight.bold
                            : FontWeight.normal,
                        fontSize: isSelected ? 16 : 14,
                      ),
                    ),
                  ],
                ),
              );
            }),
          ),
        ],
      ),
    );
  }
}
