//t2 Core Packages Imports
import 'package:flutter/material.dart';

import '../../../../Data/Model/Patient/patient.dart';
import '../widgets/build_current_status_section.dart';
import '../widgets/build_pervious_records_section.dart';

//t2 Dependencies Imports
//t3 Services
//t3 Models
//t1 Exports

class ViewHealthMetricsScreen extends StatefulWidget {
  //SECTION - Widget Arguments
  final Patient patient;

  //!SECTION
  //
  const ViewHealthMetricsScreen({super.key, required this.patient});

  @override
  State<ViewHealthMetricsScreen> createState() =>
      _ViewHealthMetricsScreenState();
}

class _ViewHealthMetricsScreenState extends State<ViewHealthMetricsScreen> {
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
    return Scaffold(
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            BuildCurrentStatusSection(patient: widget.patient),
            // todo implement history records
            const BuildPreviousRecordsSection(previousRecords: []),
          ],
        ),
      ),
    );
  }
}
