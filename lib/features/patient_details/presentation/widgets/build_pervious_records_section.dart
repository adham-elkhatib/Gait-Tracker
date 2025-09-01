//t2 Core Packages Imports
import 'package:flutter/material.dart';

import '../../../../Data/Model/performance_record/performance_log_model.dart';

//t2 Dependencies Imports
//t3 Services
//t3 Models
//t1 Exports

class BuildPreviousRecordsSection extends StatelessWidget {
  // SECTION - Widget Arguments
  final List<PerformanceRecord> previousRecords;

  //!SECTION
  //
  const BuildPreviousRecordsSection({super.key, required this.previousRecords});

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
            const Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "Previous Records",
                  style: TextStyle(fontSize: 18.0, fontWeight: FontWeight.bold),
                ),
              ],
            ),
            const SizedBox(height: 12.0),
            previousRecords.isEmpty
                ? const Text(
                    "No previous records available.",
                    style: TextStyle(fontSize: 14.0, color: Colors.grey),
                  )
                : ListView.separated(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: previousRecords.length,
                    separatorBuilder: (_, __) => const Divider(),
                    itemBuilder: (context, index) {
                      final record = previousRecords[index];
                      return ListTile(
                        title: Text(
                          "Gait Score: ${record.gaitSymmetryScore} | Weight Dist: ${record.weightDistribution}",
                          style: const TextStyle(fontSize: 14.0),
                        ),
                        subtitle: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text("Duration: ${record.durationOfUse} mins"),
                            Text("Comments: ${record.notes}"),
                          ],
                        ),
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
