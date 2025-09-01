import 'dart:convert';

import 'package:cloud_firestore/cloud_firestore.dart';

import '../Shared/gender.enum.dart';
import '../performance_record/performance_log_model.dart';
import 'diagnoses.dart';
import 'goal.dart';
import 'medications.dart';
import 'notes.dart';

class Patient {
  String id;
  String name;
  DateTime dateOfBirth;
  int height;
  int weight;
  String? imageUrl;
  Gender gender;
  String email;
  String phoneNumber;
  String? hospitalName;
  String? supervisingDoctorId;
  String? supervisingDoctorName;
  List<Note?>? notes;
  List<Diagnoses?>? diagnoses;
  List<Medication?>? medications;
  List<Goal?>? goals;
  int? gaitSymmetryScore;
  int? weightDistribution;
  int? totalSessions;
  List<PerformanceRecord?>? previousRecords;

  //
  //
  Patient({
    required this.id,
    required this.name,
    required this.gender,
    this.imageUrl,
    this.supervisingDoctorId,
    this.supervisingDoctorName,
    required this.phoneNumber,
    required this.email,
    required this.dateOfBirth,
    required this.height,
    this.hospitalName,
    required this.weight,
    required this.medications,
    required this.diagnoses,
    this.notes,
    this.goals,
    this.gaitSymmetryScore,
    this.totalSessions,
    this.weightDistribution,
    this.previousRecords,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': id,
      'name': name,
      'gender': gender.index,
      "imageUrl": imageUrl,
      "phoneNumber": phoneNumber,
      "email": email,
      "dateOfBirth": dateOfBirth,
      "height": height,
      "weight": weight,
      "hospitalName": hospitalName,
      "supervisingDoctorId": supervisingDoctorId,
      "supervising_doctor_name": supervisingDoctorName,
      "medications": medications
          ?.map((medication) => medication?.toMap())
          .toList(),
      "diagnoses": diagnoses?.map((diagnoses) => diagnoses?.toMap()).toList(),
      "gait_symmetry_score": gaitSymmetryScore,
      "weight_distribution": weightDistribution,
      "total_sessions": totalSessions,
      "notes": notes?.map((note) => note?.toMap()).toList(),
      "goals": goals?.map((goal) => goal?.toMap()).toList(),
      "previous_records": goals?.map((goal) => goal?.toMap()).toList(),
    };
  }

  factory Patient.fromMap(Map<String, dynamic> map) {
    return Patient(
      id: map['id'] as String,
      name: map['name'] as String,
      gender: Gender.values[map["gender"]],
      imageUrl: map['imageUrl'] != null ? map['imageUrl'] as String : null,
      phoneNumber: map['phoneNumber'] as String,
      email: map['email'] as String,
      dateOfBirth: (map['dateOfBirth'] as Timestamp).toDate(),
      height: map['height'] as int,
      weight: map['weight'] as int,
      hospitalName: map['hospitalName'] != null
          ? map['hospitalName'] as String
          : null,
      supervisingDoctorId: map['supervisingDoctorId'] != null
          ? map['supervisingDoctorId'] as String
          : null,
      supervisingDoctorName: map['supervising_doctor_name'] != null
          ? map['supervising_doctor_name'] as String
          : null,
      gaitSymmetryScore: (map["gait_symmetry_score"] != null)
          ? map["gait_symmetry_score"]
          : null,
      weightDistribution: (map["weight_distribution"] != null)
          ? map["weight_distribution"]
          : null,
      totalSessions: (map["total_sessions"] != null)
          ? map["totalSessions"]
          : null,
      diagnoses: map['diagnoses'] != null
          ? List<Diagnoses>.from(
              (map['diagnoses'] as List<dynamic>).map(
                (diagnoses) => Diagnoses.fromMap(diagnoses),
              ),
            )
          : null,
      medications: map['medications'] != null
          ? List<Medication>.from(
              (map['medications'] as List<dynamic>).map(
                (note) => Medication.fromMap(note),
              ),
            )
          : null,
      notes: map['notes'] != null
          ? List<Note>.from(
              (map['notes'] as List<dynamic>).map((note) => Note.fromMap(note)),
            )
          : null,
      goals: map['goals'] != null
          ? List<Goal>.from(
              (map['goals'] as List<dynamic>).map((goal) => Goal.fromMap(goal)),
            )
          : null,
    );
  }

  String toJson() => json.encode(toMap());

  factory Patient.fromJson(String source) =>
      Patient.fromMap(json.decode(source) as Map<String, dynamic>);

  @override
  bool operator ==(covariant Patient other) {
    if (identical(this, other)) return true;
    return other.id == id;
  }

  @override
  int get hashCode => id.hashCode;
}
