import 'package:flutter/material.dart';

import '../../../../Data/Model/Patient/patient.dart';
import '../../../patient_details/presentation/pages/patient_profile.screen.dart';

class PatientCard extends StatelessWidget {
  final Patient patient;

  const PatientCard({super.key, required this.patient});

  @override
  Widget build(BuildContext context) {
    int calculateAge(DateTime dateOfBirth) {
      final now = DateTime.now();
      int age = now.year - dateOfBirth.year;

      // Adjust age if the birthday hasn't occurred this year yet
      if (now.month < dateOfBirth.month ||
          (now.month == dateOfBirth.month && now.day < dateOfBirth.day)) {
        age--;
      }

      return age;
    }

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: GestureDetector(
        onTap: () => Navigator.push(
          context,
          MaterialPageRoute<void>(
            builder: (BuildContext context) =>
                PatientProfileScreen(patient: patient),
          ),
        ),
        child: Container(
          decoration: ShapeDecoration(
            color: const Color(0xFFFEFCFB),
            shape: RoundedRectangleBorder(
              side: const BorderSide(width: 1, color: Color(0xFFE4E2E1)),
              borderRadius: BorderRadius.circular(4),
            ),
          ),
          child: ListTile(
            title: Text(
              patient.name,
              style: Theme.of(context).textTheme.labelMedium?.copyWith(
                color: Theme.of(context).colorScheme.onSurface,
              ),
            ),
            leading: CircleAvatar(
              backgroundColor: const Color(0xFFF1EAFE),
              radius: 24,
              backgroundImage:
                  (patient.imageUrl != null && patient.imageUrl!.isNotEmpty)
                  ? NetworkImage(patient.imageUrl!)
                  : null,
              child: (patient.imageUrl == null || patient.imageUrl!.isEmpty)
                  ? Icon(
                      Icons.person_outlined,
                      color: Theme.of(context).colorScheme.primary,
                      size: 24,
                    )
                  : null,
            ),
            subtitle: Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Text(
                  "${calculateAge(patient.dateOfBirth)}Y",
                  style: Theme.of(context).textTheme.labelSmall?.copyWith(
                    color: Theme.of(context).colorScheme.onSurface,
                  ),
                ),
                const SizedBox(width: 8),
                Text(
                  "${patient.height}CM",
                  style: Theme.of(context).textTheme.labelSmall?.copyWith(
                    color: Theme.of(context).colorScheme.onSurface,
                  ),
                ),
                const SizedBox(width: 8),
                Text(
                  "${patient.weight}KG",
                  style: Theme.of(context).textTheme.labelSmall?.copyWith(
                    color: Theme.of(context).colorScheme.onSurface,
                  ),
                ),
              ],
            ),
            trailing: const Icon(Icons.arrow_forward),
          ),
        ),
      ),
    );
  }
}
