import '../../core/Providers/FB Firestore/fbfirestore_repo.dart';
import '../Model/Patient/patient.dart';

class PatientRepo extends FirestoreRepo<Patient> {
  PatientRepo() : super('Patients');

  @override
  Patient? toModel(Map<String, dynamic>? item) => Patient.fromMap(item ?? {});

  @override
  Map<String, dynamic>? fromModel(Patient? item) => item?.toMap() ?? {};
}
