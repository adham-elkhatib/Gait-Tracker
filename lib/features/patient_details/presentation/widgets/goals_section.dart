//t2 Core Packages Imports
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../../../Data/Model/Patient/goal.dart';
import '../../../../Data/Model/Patient/patient.dart';
import '../../../../Data/Repositories/patient.repo.dart';
import '../../../../core/Services/Id Generating/id_generating.service.dart';
import 'add_bottom_modal.dart';

//t2 Dependencies Imports
//t3 Services
//t3 Models
//t1 Exports

class GoalsSection extends StatefulWidget {
  //SECTION - Widget Arguments
  final List<Goal?>? goals;
  final Patient patient;

  //!SECTION
  //
  const GoalsSection({super.key, this.goals, required this.patient});

  @override
  State<GoalsSection> createState() => _GoalsSectionState();
}

class _GoalsSectionState extends State<GoalsSection> {
  //
  //SECTION - State Variables
  //t2 --Controllers
  //t2 --Controllers
  //
  //t2 --State
  //t2 --State
  //
  //t2 --Constants
  //t2 --Constants
  //!SECTION

  @override
  void initState() {
    super.initState();
    //
    //SECTION - State Variables initializations & Listeners
    //t2 --Controllers & Listeners
    //t2 --Controllers & Listeners
    //
    //t2 --State
    //t2 --State
    //
    //t2 --Late & Async Initializers
    //t2 --Late & Async Initializers
    //!SECTION
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    //
    //SECTION - State Variables initializations & Listeners
    //t2 --State
    //t2 --State
    //!SECTION
  }

  //SECTION - Stateless functions
  //!SECTION

  //SECTION - Action Callbacks
  //!SECTION

  @override
  Widget build(BuildContext context) {
    //SECTION - Build Setup
    //t2 -Values
    //double w = MediaQuery.of(context).size.width;
    //double h = MediaQuery.of(context).size.height;
    //t2 -Values
    //
    //t2 -Widgets
    //t2 -Widgets
    //!SECTION

    //SECTION - Build Return
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 8.0),
      elevation: 4.0,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12.0)),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  "Goals",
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
                            onSave: (String goalContent) async {
                              String goalId = IdGeneratingService.generate();
                              Goal newGoal = Goal(
                                id: goalId,
                                goal: goalContent,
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
                            label: 'Add Goal',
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
            if (widget.goals == null || widget.goals!.isEmpty)
              const Text(
                "No goals yet",
                style: TextStyle(fontSize: 14.0, color: Colors.grey),
              )
            else
              ListView.separated(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: widget.goals?.length ?? 0,
                separatorBuilder: (_, __) => const Divider(),
                itemBuilder: (context, index) {
                  final goal = widget.goals![index];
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
                            widget.patient.id,
                            widget.patient,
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
    //!SECTION
  }

  @override
  void dispose() {
    //SECTION - Disposable variables
    //!SECTION
    super.dispose();
  }
}
