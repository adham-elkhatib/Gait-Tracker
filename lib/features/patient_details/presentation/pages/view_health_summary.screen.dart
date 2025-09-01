import 'package:flutter/material.dart';

import '../../../../Data/Model/Patient/diagnoses.dart';
import '../../../../Data/Model/Patient/goal.dart';
import '../../../../Data/Model/Patient/medications.dart';
import '../../../../Data/Model/Patient/notes.dart';
import '../../../../Data/Model/Patient/patient.dart';
import '../../../../Data/Repositories/patient.repo.dart';
import '../../../../Data/Repositories/user.repo.dart';
import '../../../../core/Services/Id Generating/id_generating.service.dart';
import '../widgets/build_section.dart';

class ViewHealthSummaryScreen extends StatefulWidget {
  final Patient patient;

  const ViewHealthSummaryScreen({super.key, required this.patient});

  @override
  State<ViewHealthSummaryScreen> createState() =>
      _ViewHealthSummaryScreenState();
}

class _ViewHealthSummaryScreenState extends State<ViewHealthSummaryScreen> {
  @override
  Widget build(BuildContext context) {
    Widget buildSection({required String title, required String content}) {
      return SizedBox(
        width: double.infinity,
        child: Card(
          margin: const EdgeInsets.symmetric(vertical: 8.0),
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 16.0,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8.0),
                Text(content, style: const TextStyle(fontSize: 14.0)),
              ],
            ),
          ),
        ),
      );
    }

    return Scaffold(
      body: FutureBuilder(
        future: AppUserRepo().readSingle(widget.patient.supervisingDoctorId!),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.done &&
              snapshot.hasData &&
              snapshot.data != null) {
            return SingleChildScrollView(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  BuildSection(
                    title: "Supervising Doctor",
                    items: ["Dr.${widget.patient.supervisingDoctorName}"],
                    emptyText: "No Supervising Doctor Yet",
                  ),
                  BuildSection(
                    items: widget.patient.notes,
                    patient: widget.patient,
                    title: 'Notes',
                    label: 'Add Note',
                    emptyText: "No Notes Yet",
                    onSave: (patient, content) async {
                      String noteId = IdGeneratingService.generate();
                      Note newNote = Note(
                        id: noteId,
                        note: content,
                        date: DateTime.now(),
                      );
                      patient.notes ??= [];
                      patient.notes?.add(newNote);
                      await PatientRepo().updateSingle(patient.id, patient);
                      setState(() {});
                    },
                  ),
                  BuildSection(
                    items: widget.patient.diagnoses,
                    patient: widget.patient,
                    title: 'Current Diagnoses',
                    label: 'Add Diagnosis',
                    emptyText: "No Goals Yet",
                    onSave: (patient, content) async {
                      String medicationId = IdGeneratingService.generate();
                      Diagnoses diagnoses = Diagnoses(
                        id: medicationId,
                        diagnoses: content,
                        date: DateTime.now(),
                      );
                      patient.diagnoses ??= [];
                      patient.diagnoses?.add(diagnoses);
                      await PatientRepo().updateSingle(patient.id, patient);
                      setState(() {});
                    },
                  ),
                  BuildSection(
                    items: widget.patient.medications,
                    patient: widget.patient,
                    title: 'Current Medications',
                    label: 'Add Medication',
                    emptyText: "No Medications Yet",
                    onSave: (patient, content) async {
                      String medicationId = IdGeneratingService.generate();
                      Medication medication = Medication(
                        id: medicationId,
                        medication: content,
                        date: DateTime.now(),
                      );
                      patient.medications ??= [];
                      patient.medications?.add(medication);
                      await PatientRepo().updateSingle(patient.id, patient);
                      setState(() {});
                    },
                  ),
                  BuildSection(
                    items: widget.patient.goals,
                    patient: widget.patient,
                    title: 'Goals',
                    label: 'Add Goal',
                    emptyText: "No Goals Yet",
                    isGoalsSection: true,
                    onSave: (patient, content) async {
                      String goalId = IdGeneratingService.generate();
                      Goal newGoal = Goal(
                        id: goalId,
                        goal: content,
                        date: DateTime.now(),
                        completed: false,
                      );
                      widget.patient.goals ??= [];
                      widget.patient.goals?.add(newGoal);
                      await PatientRepo().updateSingle(
                        widget.patient.id,
                        widget.patient,
                      );
                      setState(() {});
                    },
                  ),
                ],
              ),
            );
          }
          return const Center(child: CircularProgressIndicator());
        },
      ),
    );
  }
}
