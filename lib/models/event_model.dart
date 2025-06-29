import 'dart:ui';

class EventModel {
  final String time;
  final String title;
  final String description;
  final Color color;
  final Color stripeColor;
  final bool isEvent;
  final String times;

  EventModel({
    required this.time,
    required this.title,
    required this.description,
    required this.color,
    required this.stripeColor,
    required this.isEvent,
    required this.times,
  });
}
