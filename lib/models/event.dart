import 'package:flutter/material.dart';

class Event {
  String id;
  String title;
  String category;
  String description;
  DateTime date;
  TimeOfDay time;
  String? imagePath;

  Event({
    required this.id,
    required this.title,
    required this.category,
    required this.description,
    required this.date,
    required this.time,
    this.imagePath,
  });

  Map<String, dynamic> toJson() => {
        'id': id,
        'title': title,
        'category': category,
        'description': description,
        'date': date.toIso8601String(),
        'time': '${time.hour}:${time.minute}',
        'imagePath': imagePath,
      };

  factory Event.fromJson(Map<String, dynamic> json) {
    final timeParts = json['time'].split(':');
    return Event(
      id: json['id'],
      title: json['title'],
      category: json['category'],
      description: json['description'],
      date: DateTime.parse(json['date']),
      time: TimeOfDay(
        hour: int.parse(timeParts[0]),
        minute: int.parse(timeParts[1]),
      ),
      imagePath: json['imagePath'],
    );
  }
}