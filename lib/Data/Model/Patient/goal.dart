import 'dart:convert';

import 'package:cloud_firestore/cloud_firestore.dart';

class Goal {
  String id;
  String goal;
  bool completed;
  DateTime date;

  //
  //
  Goal({
    required this.id,
    required this.goal,
    required this.date,
    required this.completed,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': id,
      'goal': goal,
      'date': date,
      "completed": completed,
    };
  }

  factory Goal.fromMap(Map<String, dynamic> map) {
    return Goal(
      id: map['id'] as String,
      goal: map['goal'],
      date: (map['date'] as Timestamp).toDate(),
      completed: map['completed'],
    );
  }

  String toJson() => json.encode(toMap());

  factory Goal.fromJson(String source) =>
      Goal.fromMap(json.decode(source) as Map<String, dynamic>);
}
