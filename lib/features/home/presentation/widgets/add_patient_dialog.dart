import 'package:flutter/material.dart';

import '../../../../Data/Model/Patient/patient.dart';
import '../../../../Data/Repositories/patient.repo.dart';
import '../../../../Data/Repositories/user.repo.dart';
import '../../../../core/Services/Auth/AuthService.dart';
import '../../../../core/utils/SnackBar/snackbar.helper.dart';

class CustomAlertDialog extends StatefulWidget {
  final VoidCallback refresh;

  const CustomAlertDialog({super.key, required this.refresh});

  @override
  CustomAlertDialogState createState() => CustomAlertDialogState();
}

class CustomAlertDialogState extends State<CustomAlertDialog> {
  Patient? selectedPatient;
  final List<Patient> patients = [];

  @override
  Widget build(BuildContext context) {
    return FutureBuilder(
      future: PatientRepo().readAll(),
      builder: (BuildContext context, AsyncSnapshot<List<Patient?>?> snapshot) {
        if (snapshot.connectionState == ConnectionState.done) {
          return AlertDialog(
            title: const Text('Select a patient'),
            content: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                DropdownButtonFormField<Patient>(
                  value: selectedPatient,
                  hint: const Text('Select a patient'),
                  items: snapshot.data?.map<DropdownMenuItem<Patient>>((
                      Patient? option,) {
                    return DropdownMenuItem<Patient>(
                      value: option,
                      child: Text(option?.name ?? 'Unknown'),
                    );
                  }).toList(),
                  onChanged: (Patient? newValue) {
                    selectedPatient = newValue;
                  },
                  decoration: const InputDecoration(
                    border: OutlineInputBorder(),
                    contentPadding: EdgeInsets.symmetric(horizontal: 10),
                  ),
                ),
              ],
            ),
            actions: [
              TextButton(
                onPressed: () {
                  Navigator.of(context).pop();
                },
                child: const Text('Cancel'),
              ),
              ElevatedButton(
                onPressed: () async {
                  if (selectedPatient == null) {
                    SnackbarHelper.showTemplated(
                      context,
                      title: 'Please select a patient',
                    );
                    return;
                  }

                  final currentUserId = AuthService().getCurrentUserId();
                  final doctor = await AppUserRepo().readSingle(currentUserId);

                  if (doctor == null) {
                    SnackbarHelper.showTemplated(
                      context,
                      title: 'Unable to retrieve doctor information',
                    );
                    return;
                  }

                  selectedPatient?.supervisingDoctorId = currentUserId;
                  selectedPatient?.supervisingDoctorName = doctor.name;

                  await PatientRepo().updateSingle(
                    selectedPatient!.id,
                    selectedPatient!,
                  );

                  widget.refresh();
                  Navigator.of(context).pop();
                },
                child: const Text('Add'),
              ),
            ],
          );
        }
        return const Center(child: CircularProgressIndicator());
      },
    );
  }
}
