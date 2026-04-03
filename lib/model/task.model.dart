import 'package:flutter/material.dart';
import 'package:todo_app_exam/globals.dart';

class Task {
  int? id;
  String title;
  bool isDone;
  DateTime dateCreated;
  Color colorstate = Colors.green;

  Task({
    this.id,
    required this.title,
    this.isDone = false,
    DateTime? dateCreated,
    this.colorstate = Colors.green,
  }) : dateCreated = dateCreated ?? DateTime.now();

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'isDone': isDone ? 1 : 0,
      'dateCreated': dateCreated.toIso8601String(),
      'colorstate': colorstate,
    };
  }

  Map<String, dynamic> toMapForInsert() {
    return {
      'id': id,
      'title': title,
      'isDone': isDone ? 1 : 0,
      'dateCreated': dateCreated.toIso8601String(),
    };
  }

  Map<String, dynamic> toMapForUpdate() {
    return {'title': title};
  }

  factory Task.fromMap(Map<String, dynamic> map) {
    Color color = Colors.green;
    final now = DateTime.now();
    final difference = now
        .difference(DateTime.parse(map['dateCreated']))
        .inSeconds;
    if (difference > redOverdueThreshold) {
      color = Colors.red;
    } else if (difference > yellowOverdueThreshold) {
      color = Colors.orange;
    }
    return Task(
      id: map['id'],
      title: map['title'],
      isDone: map['isDone'] == 1,
      dateCreated: DateTime.parse(map['dateCreated']),
      colorstate: color,
    );
  }
}
