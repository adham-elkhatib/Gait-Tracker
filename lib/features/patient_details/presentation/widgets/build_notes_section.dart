//t2 Core Packages Imports
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../../../Data/Model/Patient/notes.dart';
import '../../../../Data/Model/Patient/patient.dart';
import '../../../../Data/Repositories/patient.repo.dart';
import '../../../../core/Services/Id Generating/id_generating.service.dart';
import 'add_bottom_modal.dart';

//t2 Dependencies Imports
//t3 Services
//t3 Models
//t1 Exports

class BuildNotesSection extends StatefulWidget {
  // SECTION - Widget Arguments
  final List<Note?>? notes;
  final Patient patient;

  //!SECTION
  //
  const BuildNotesSection({super.key, this.notes, required this.patient});

  @override
  State<BuildNotesSection> createState() => _BuildNotesSectionState();
}

class _BuildNotesSectionState extends State<BuildNotesSection> {
  @override
  Widget build(BuildContext context) {
    // SECTION - Build Setup
    // Values
    // double w = MediaQuery.of(context).size.width;
    // double h = MediaQuery.of(context).size.height;
    // Widgets
    //
    // Widgets
    //!SECTION

    // SECTION - Build Return
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 8.0),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  "Notes",
                  style: TextStyle(fontSize: 16.0, fontWeight: FontWeight.bold),
                ),
                IconButton(
                  onPressed: () {
                    showModalBottomSheet(
                      context: context,
                      shape: const RoundedRectangleBorder(
                        borderRadius: BorderRadius.vertical(
                          top: Radius.circular(16),
                        ),
                      ),
                      builder: (BuildContext context) {
                        return Padding(
                          padding: const EdgeInsets.all(16.0),
                          child: AddBottomModal(
                            onSave: (String noteContent) async {
                              String noteId = IdGeneratingService.generate();
                              Note newNote = Note(
                                id: noteId,
                                note: noteContent,
                                date: DateTime.now(),
                              );
                              widget.patient.notes ??= [];
                              widget.patient.notes?.add(newNote);
                              await PatientRepo().updateSingle(
                                widget.patient.id,
                                widget.patient,
                              );
                              setState(() {});
                            },
                            label: 'Add Note',
                          ),
                        );
                      },
                    );
                  },
                  icon: Icon(
                    Icons.add,
                    color: Theme.of(context).colorScheme.primary,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8.0),
            if (widget.notes == null || widget.notes!.isEmpty)
              const Text("No notes yet", style: TextStyle(fontSize: 14.0))
            else
              ListView.separated(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: widget.notes!.length,
                separatorBuilder: (_, __) => const Divider(),
                itemBuilder: (context, index) {
                  final note = widget.notes?[index];
                  return Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Icon(Icons.note, color: Colors.blue),
                      const SizedBox(width: 8.0),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              note!.note,
                              style: const TextStyle(fontSize: 14.0),
                            ),
                            const SizedBox(height: 4.0),
                            Text(
                              DateFormat(
                                'yyyy-MM-dd',
                              ).format(DateTime.parse(note.date.toString())),
                              style: const TextStyle(
                                fontSize: 12.0,
                                color: Colors.grey,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  );
                },
              ),
          ],
        ),
      ),
    );

    //!SECTION
  }
}
