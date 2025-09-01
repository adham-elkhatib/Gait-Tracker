import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../../../Data/Model/Patient/diagnoses.dart';
import '../../../../Data/Model/Patient/medications.dart';
import '../../../../Data/Model/Patient/notes.dart';
import '../../../../Data/Model/Patient/patient.dart';
import '../../../../Data/Repositories/patient.repo.dart';
import 'add_bottom_modal.dart';

class BuildSection extends StatefulWidget {
  final List<dynamic>? items;
  final Patient? patient;
  final String title;
  final String? label;
  final String emptyText;

  final Function(Patient patient, String content)? onSave;
  final IconData? defaultIcon;
  final bool isGoalsSection;

  const BuildSection({
    super.key,
    required this.title,
    this.label,
    this.items,
    this.patient,
    this.onSave,
    this.defaultIcon,
    required this.emptyText,
    this.isGoalsSection = false,
  });

  @override
  State<BuildSection> createState() => _BuildSectionState();
}

class _BuildSectionState extends State<BuildSection> {
  @override
  Widget build(BuildContext context) {
    if (widget.isGoalsSection) {
      return Card(
        margin: const EdgeInsets.symmetric(vertical: 8.0),
        elevation: 4.0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12.0),
        ),
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    widget.title,
                    style: const TextStyle(
                      fontSize: 16.0,
                      fontWeight: FontWeight.bold,
                    ),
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
                              onSave: (String content) async {
                                await widget.onSave!(widget.patient!, content);
                                setState(() {});
                              },
                              label: widget.label!,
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
              const SizedBox(height: 12.0),
              if (widget.items == null || widget.items!.isEmpty)
                Text(
                  widget.emptyText,
                  style: const TextStyle(fontSize: 14.0, color: Colors.grey),
                )
              else
                ListView.separated(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: widget.items?.length ?? 0,
                  separatorBuilder: (_, __) => const Divider(),
                  itemBuilder: (context, index) {
                    final goal = widget.items![index];
                    return Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Checkbox(
                          value: goal?.completed ?? false,
                          onChanged: (bool? value) async {
                            setState(() {
                              goal?.completed = value ?? false;
                            });
                            await PatientRepo().updateSingle(
                              widget.patient!.id,
                              widget.patient!,
                            );
                          },
                        ),
                        const SizedBox(width: 8.0),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                goal!.goal,
                                style: TextStyle(
                                  fontSize: 14.0,
                                  decoration: goal.completed
                                      ? TextDecoration.lineThrough
                                      : TextDecoration.none,
                                  color: goal.completed
                                      ? Colors.grey
                                      : Colors.black,
                                ),
                              ),
                              const SizedBox(height: 4.0),
                              Text(
                                DateFormat(
                                  'MMM dd, yyyy – hh:mm a',
                                ).format(goal.date),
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
    }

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
                Text(
                  widget.title,
                  style: const TextStyle(
                    fontSize: 16.0,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                if (widget.onSave != null)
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
                              onSave: (String content) async {
                                await widget.onSave!(widget.patient!, content);
                                setState(() {});
                              },
                              label: widget.label ?? "",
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
            if (widget.items == null || widget.items!.isEmpty)
              Text(
                widget.emptyText,
                style: const TextStyle(fontSize: 14.0, color: Colors.grey),
              )
            else
              ListView.separated(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: widget.items!.length,
                separatorBuilder: (_, __) => const Divider(),
                itemBuilder: (context, index) {
                  final item = widget.items?[index];
                  String title;
                  String date;
                  IconData? icon = widget.defaultIcon;

                  if (item is Note) {
                    title = item.note;
                    date = DateFormat('yyyy-MM-dd').format(item.date);
                    icon = Icons.note;
                  } else if (item is Medication) {
                    title = item.medication;
                    date = DateFormat('yyyy-MM-dd').format(item.date);
                    icon = Icons.medication;
                  } else if (item is Diagnoses) {
                    title = item.diagnoses;
                    date = DateFormat('yyyy-MM-dd').format(item.date);
                    icon = Icons.local_hospital;
                  } else {
                    title = item.toString();
                    date = "";
                  }

                  return Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Icon(
                        icon ?? Icons.circle,
                        size: 20.0,
                        color: Colors.blue,
                      ),
                      const SizedBox(width: 8.0),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(title, style: const TextStyle(fontSize: 14.0)),
                            if (date != "") const SizedBox(height: 4.0),
                            if (date != "")
                              Text(
                                date,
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
  }
}
