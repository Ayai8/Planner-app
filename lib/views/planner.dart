import 'package:flutter/material.dart';
import 'package:planner_app/widgets/footer.dart';
// <-- ADDED
import 'package:planner_app/widgets/planner/planner/planner_category.dart';
import 'package:planner_app/widgets/planner/planner/planner_dateselector.dart';
import 'package:planner_app/widgets/planner/planner/planner_header.dart';
import 'package:planner_app/widgets/planner/planner/planner_navigation.dart';
import 'package:planner_app/widgets/planner/planner/planner_taskcard.dart';

// <-- CHANGED: StatelessWidget -> StatefulWidget
class PlannerPage extends StatefulWidget {
  const PlannerPage({super.key});

  @override
  State<PlannerPage> createState() => _PlannerPageState();
}

// <-- ADDED
class _PlannerPageState extends State<PlannerPage> {
  // <-- ADDED: Current selected tab
  TabItem currentTab = TabItem.planner;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF8F9FC),

      // <-- CHANGED: SafeArea replaced with Stack
      body: Stack(
        children: [
          SafeArea(
            child: Padding(
              // <-- CHANGED: Extra bottom padding so BottomNav doesn't cover content
              padding: const EdgeInsets.fromLTRB(20, 10, 20, 120),
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    PlannerHeader(),

                    const SizedBox(height: 25),

                    DaysSelector(),

                    const SizedBox(height: 20),

                    CategorySelector(),
                    const SizedBox(height: 20),

const PlannerNavigation(),

                    const SizedBox(height: 25),

                    const Text(
                      "Morning",
                      style: TextStyle(
                        fontSize: 20,
                        color: Colors.grey,
                        fontWeight: FontWeight.w400,
                      ),
                    ),

                    const SizedBox(height: 12),

                    TaskCard(
                      time: "8:00",
                      title: "Morning workout",
                      category: "Health",
                      priority: "High",
                      color: Colors.deepPurple,
                      done: true,
                    ),

                    TaskCard(
                      time: "9:30",
                      title: "Review Q3 roadmap",
                      category: "Work",
                      priority: "High",
                      color: Colors.blue,
                    ),

                    TaskCard(
                      time: "11:00",
                      title: "Coffee with Sarah",
                      category: "Personal",
                      priority: "Med",
                      color: Colors.orange,
                    ),

                    const SizedBox(height: 20),

                    const Text(
                      "Afternoon",
                      style: TextStyle(
                        fontSize: 20,
                        color: Colors.grey,
                        fontWeight: FontWeight.w400,
                      ),
                    ),

                    const SizedBox(height: 12),

                    TaskCard(
                      time: "14:00",
                      title: "Team standup",
                      category: "Work",
                      priority: "Med",
                      color: Colors.blue,
                      recurring: true,
                    ),

                    TaskCard(
                      time: "16:30",
                      title: "Read design book",
                      category: "Personal",
                      priority: "Low",
                      color: Colors.purple,
                    ),
                  ],
                ),
              ),
            ),
          ),

          // <-- ADDED: Floating Bottom Navigation
          BottomNav(
            tab: currentTab,
            setTab: (value) {
              setState(() {
                currentTab = value;
              });
            },
          ),
        ],
      ),
    );
  }
}