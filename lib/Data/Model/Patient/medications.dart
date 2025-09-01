import 'dart:convert';

import 'package:cloud_firestore/cloud_firestore.dart';

class Medication {
  String id;
  String medication;
  DateTime date;

  //
  Medication({required this.id, required this.medication, required this.date});

  Map<String, dynamic> toMap() {
    return <String, dynamic>{'id': id, 'medication': medication, 'date': date};
  }

  factory Medication.fromMap(Map<String, dynamic> map) {
    return Medication(
      id: map['id'] as String,
      medication: map['medication'],
      date: (map['date'] as Timestamp).toDate(),
    );
  }

  String toJson() => json.encode(toMap());

  factory Medication.fromJson(String source) =>
      Medication.fromMap(json.decode(source) as Map<String, dynamic>);
}
