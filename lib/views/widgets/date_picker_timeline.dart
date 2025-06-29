import 'dart:math';

import 'package:example1/models/event_model.dart';
import 'package:flutter/material.dart';

class DatePickerTimeline extends StatefulWidget {
  const DatePickerTimeline({super.key});

  @override
  State<DatePickerTimeline> createState() => _DatePickerTimelineState();
}

class _DatePickerTimelineState extends State<DatePickerTimeline> {
  final List<EventModel> events = [
    EventModel(
      time: '09:00',
      title: 'Project Discussion',
      description: '',
      times: '09:00AM - 10:00AM',
      color: Color(0xffFFE9D1),
      stripeColor: Color(0xffFC9729),
      isEvent: true,
    ),
    EventModel(
      time: '11:00',
      title: 'Project Discussion',
      description:
          'Many desktop publishin图 Poca0转 and web page editors now uso',
      times: '09:00AM - 10:00AM',
      color: Color(0xffE9F5F5),
      stripeColor: Color(0xff3EC2B8),

      isEvent: true,
    ),
    EventModel(
      time: '13:30',
      title: 'Lunch time',
      description: '',
      times: '09:00AM - 10:00AM',
      color: Color(0xffEEECFA),
      stripeColor: Color(0xffFC9729),
      isEvent: false,
    ),
    EventModel(
      time: '17:00',
      title: 'Team meating',
      description: '',
      times: '09:00AM - 10:00AM',
      color: Color(0xffDAF4FF),
      stripeColor: Color(0xffFC9729),
      isEvent: true,
    ),
    EventModel(
      time: '15:00',
      title: 'Create color style',
      description:
          'Many desktop publishin图 Poca0转 and web page editors now uso',
      times: '09:00AM - 10:00AM',
      color: Color(0xffEAFBE8),
      stripeColor: Color(0xff3EC2B8),

      isEvent: true,
    ),
  ];
  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: EdgeInsets.symmetric(vertical: 20),
      itemCount: events.length,
      itemBuilder: (context, index) {
        final event = events[index];
        return DatePickerTimelineItem(event: event);
      },
    );
  }
}

class DatePickerTimelineItem extends StatefulWidget {
  const DatePickerTimelineItem({super.key, required this.event});
  final EventModel event;

  @override
  State<DatePickerTimelineItem> createState() => _DatePickerTimelineItemState();
}

class _DatePickerTimelineItemState extends State<DatePickerTimelineItem> {
  @override
  Widget build(BuildContext context) {
    return Container(
      child: widget.event.isEvent
          ? Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Expanded(
                  flex: 3,
                  child: Container(
                    child: widget.event.description.length <= 0
                        ? Row(
                            children: [
                              Expanded(
                                flex: 2,
                                child: Container(
                                  child: Text(
                                    widget.event.time,
                                    style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),
                              ),
                              Expanded(
                                flex: 1,
                                child: Container(child: Divider(height: 0)),
                              ),
                            ],
                          )
                        : Column(
                            children: [
                              Container(
                                child: Text(
                                  widget.event.time,
                                  style: TextStyle(fontWeight: FontWeight.bold),
                                ),
                              ),
                              Container(
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.end,
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  children: [
                                    Container(
                                      width: 10,
                                      height: 10,
                                      decoration: BoxDecoration(
                                        color: Color(0xff3EC2B8),
                                        borderRadius: BorderRadius.circular(
                                          100,
                                        ),
                                      ),
                                    ),
                                    Container(
                                      width: 35,
                                      child: Divider(
                                        height: 0,
                                        color: Color(0xff3EC2B8),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                  ),
                ),
                Expanded(
                  flex: 10,
                  child: Container(
                    margin: EdgeInsets.only(bottom: 20),
                    padding: EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: widget.event.color,
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Container(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Container(
                                width: 6,
                                height: widget.event.description.length > 0
                                    ? 120
                                    : 50,
                                decoration: BoxDecoration(
                                  color: widget.event.stripeColor,
                                  borderRadius: BorderRadius.circular(5),
                                ),
                                margin: EdgeInsets.only(right: 8),
                              ),
                              Expanded(
                                child: Container(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        widget.event.title,
                                        style: TextStyle(
                                          fontSize: 16,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                      SizedBox(height: 8),
                                      widget.event.description.length > 0
                                          ? Text(
                                              widget.event.description,
                                              style: TextStyle(fontSize: 13),
                                            )
                                          : Container(),
                                      Text(
                                        widget.event.times,
                                        style: TextStyle(fontSize: 13),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                Expanded(
                  flex: 2,
                  child: Container(child: Container(child: Divider(height: 0))),
                ),
              ],
            )
          : Row(
              children: [
                Expanded(
                  flex: 2,
                  child: Container(
                    child: Text(
                      widget.event.time,
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                  ),
                ),
                Expanded(
                  flex: 13,
                  child: Container(child: Container(child: Divider(height: 0))),
                ),
              ],
            ),
    );
  }
}
