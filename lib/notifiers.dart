import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'Data/Model/App User/app_user.model.dart';
import 'Data/Model/Patient/patient.dart';
import 'Data/Repositories/patient.repo.dart';
import 'Data/Repositories/user.repo.dart';
import 'core/Providers/src/condition_model.dart';
import 'core/Services/Auth/AuthService.dart';

final userProvider = StreamProvider<AppUser>((ref) async* {
  final userId = AuthService().getCurrentUserId();
  final userStream = AppUserRepo().streamSingle(userId);
  await for (final appUser in userStream) {
    if (appUser != null) {
      yield appUser;
    }
  }
});

final patientsProvider = StreamProvider<List<Patient?>?>((ref) async* {
  final patientsStream = await PatientRepo().readAllWhere([
    QueryCondition.equals(
      field: "supervisingDoctorId",
      value: AuthService().getCurrentUserId(),
    ),
  ]);
  yield patientsStream;
});
