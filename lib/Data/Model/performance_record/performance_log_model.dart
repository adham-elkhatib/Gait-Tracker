import 'dart:convert';

class PerformanceRecord {
  final String id;
  final String gaitSymmetryScore;
  final String weightDistribution;
  final int durationOfUse;
  final String notes;

  PerformanceRecord({
    required this.id,
    required this.gaitSymmetryScore,
    required this.weightDistribution,
    required this.durationOfUse,
    required this.notes,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': id,
      'gait_symmetry_score': gaitSymmetryScore,
      'weight_distribution': weightDistribution,
      "duration_of_use": durationOfUse,
      "notes": notes,
    };
  }

  factory PerformanceRecord.fromMap(Map<String, dynamic> map) {
    return PerformanceRecord(
      id: map['id'] as String,
      durationOfUse: map['duration_of_use'],
      gaitSymmetryScore: (map["gait_symmetry_score"] != null)
          ? map["gait_symmetry_score"]
          : null,
      weightDistribution: (map["weight_distribution"] != null)
          ? map["weight_distribution"]
          : null,
      notes: map['notes'],
    );
  }

  String toJson() => json.encode(toMap());

  factory PerformanceRecord.fromJson(String source) =>
      PerformanceRecord.fromMap(json.decode(source) as Map<String, dynamic>);

  @override
  bool operator ==(covariant PerformanceRecord other) {
    if (identical(this, other)) return true;
    return other.id == id;
  }

  @override
  int get hashCode => id.hashCode;
}
