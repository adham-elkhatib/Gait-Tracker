//t2 Core Packages Imports
import 'package:flutter/material.dart';

import '../../../../Data/Model/Patient/patient.dart';
import '../../../../core/Services/Auth/AuthService.dart';
import '../../../chat/presentation/pages/chat_screen.dart';
import 'view_basic_info.screen.dart';
import 'view_health_metrics.screen.dart';
import 'view_health_summary.screen.dart';

//t2 Dependencies Imports
//t3 Services
//t3 Models
//t1 Exports

class PatientProfileScreen extends StatefulWidget {
  //SECTION - Widget Arguments
  final Patient patient;

  //!SECTION
  //
  const PatientProfileScreen({super.key, required this.patient});

  @override
  State<PatientProfileScreen> createState() => _PatientProfileScreenState();
}

class _PatientProfileScreenState extends State<PatientProfileScreen>
    with SingleTickerProviderStateMixin {
  //
  //SECTION - State Variables
  //t2 --Controllers
  late TabController tabController;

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
    tabController = TabController(length: 3, vsync: this);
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

    //SECTION - Build Return
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text(
          "Patient Profile",
          style: Theme.of(context).textTheme.titleLarge,
        ),
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(120),
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.all(16),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        CircleAvatar(
                          backgroundColor: const Color(0xFFF1EAFE),
                          radius: 24,
                          backgroundImage:
                              (widget.patient.imageUrl != null &&
                                  widget.patient.imageUrl!.isNotEmpty)
                              ? NetworkImage(widget.patient.imageUrl!)
                              : null,
                          child:
                              (widget.patient.imageUrl == null ||
                                  widget.patient.imageUrl!.isEmpty)
                              ? Icon(
                                  Icons.person_outlined,
                                  color: Theme.of(context).colorScheme.primary,
                                  size: 24,
                                )
                              : null,
                        ),
                        const SizedBox(width: 8),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              widget.patient.name,
                              style: Theme.of(context).textTheme.labelMedium
                                  ?.copyWith(
                                    color: Theme.of(
                                      context,
                                    ).colorScheme.onSurface,
                                  ),
                            ),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.start,
                              children: [
                                Text(
                                  "${calculateAge(widget.patient.dateOfBirth)}Y",
                                  style: Theme.of(context).textTheme.labelSmall
                                      ?.copyWith(
                                        color: Theme.of(
                                          context,
                                        ).colorScheme.onSurface,
                                      ),
                                ),
                                const SizedBox(width: 8),
                                Text(
                                  "${widget.patient.height}CM",
                                  style: Theme.of(context).textTheme.labelSmall
                                      ?.copyWith(
                                        color: Theme.of(
                                          context,
                                        ).colorScheme.onSurface,
                                      ),
                                ),
                                const SizedBox(width: 8),
                                Text(
                                  "${widget.patient.weight}KG",
                                  style: Theme.of(context).textTheme.labelSmall
                                      ?.copyWith(
                                        color: Theme.of(
                                          context,
                                        ).colorScheme.onSurface,
                                      ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              Container(
                color: Theme.of(context).colorScheme.tertiaryContainer,
                child: TabBar(
                  controller: tabController,
                  tabAlignment: TabAlignment.start,
                  isScrollable: true,
                  tabs: const [
                    Tab(text: 'Basic info'),
                    Tab(text: 'Health Summary'),
                    Tab(text: 'Health Metrics'),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
      body: TabBarView(
        controller: tabController,
        // Disable swipe gestures
        children: [
          ViewBasicInfoScreen(patient: widget.patient),
          ViewHealthSummaryScreen(patient: widget.patient),
          ViewHealthMetricsScreen(patient: widget.patient),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => ChatScreen(
                roomId:
                    AuthService().getCurrentUserId().substring(0, 6) +
                    widget.patient.id.substring(0, 5),
              ),
            ),
          );
        },
        backgroundColor: Theme.of(context).colorScheme.primary,
        child: const Icon(Icons.chat),
      ),
    );
    //!SECTION
  }

  @override
  void dispose() {
    //SECTION - Disposable variables
    //!SECTION
    tabController.dispose();
    super.dispose();
  }
}
