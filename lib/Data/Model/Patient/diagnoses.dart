import 'dart:convert';

import 'package:cloud_firestore/cloud_firestore.dart';

class Diagnoses {
  String id;
  String diagnoses;
  DateTime date;

  //
  //
  Diagnoses({required this.id, required this.diagnoses, required this.date});

  Map<String, dynamic> toMap() {
    return <String, dynamic>{'id': id, 'diagnoses': diagnoses, 'date': date};
  }

  factory Diagnoses.fromMap(Map<String, dynamic> map) {
    return Diagnoses(
      id: map['id'] as String,
      diagnoses: map['diagnoses'],
      date: (map['date'] as Timestamp).toDate(),
    );
  }

  String toJson() => json.encode(toMap());

  factory Diagnoses.fromJson(String source) =>
      Diagnoses.fromMap(json.decode(source) as Map<String, dynamic>);
}
