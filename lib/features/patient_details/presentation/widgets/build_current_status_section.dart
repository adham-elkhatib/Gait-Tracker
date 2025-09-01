//t2 Core Packages Imports
import 'package:flutter/material.dart';

import '../../../../Data/Model/Patient/patient.dart';
import 'build_metric_row.dart';

//t2 Dependencies Imports
//t3 Services
//t3 Models
//t1 Exports

class BuildCurrentStatusSection extends StatelessWidget {
  // SECTION - Widget Arguments
  final Patient patient;

  //!SECTION
  //
  const BuildCurrentStatusSection({super.key, required this.patient});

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
      elevation: 4.0,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12.0)),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Current Status",
              style: TextStyle(fontSize: 18.0, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12.0),
            BuildMetricRow(
              label: "Gait Symmetry Score:",
              value: (patient.gaitSymmetryScore != null)
                  ? "${patient.gaitSymmetryScore}"
                  : "0",
            ),
            const SizedBox(height: 8.0),
            BuildMetricRow(
              label: "Weight Distribution:",
              value: (patient.weightDistribution != null)
                  ? "${patient.weightDistribution}"
                  : "0",
            ),
            const SizedBox(height: 8.0),
            BuildMetricRow(
              label: "Total Sessions Logged:",
              value: (patient.totalSessions != null)
                  ? "${patient.totalSessions}"
                  : "0",
            ),
          ],
        ),
      ),
    );

    //!SECTION
  }
}
