import 'package:flutter/material.dart';

import 'package:planner_app/widgets/health/dailyhabits/dailyhabits.dart';
import 'package:planner_app/widgets/health/header.dart';
import 'package:planner_app/widgets/health/healthcard.dart/healthcard.dart';
import 'package:planner_app/widgets/health/healthgrid/healthgrid.dart';
import 'package:planner_app/widgets/health/weeklyactivity.dart';
import 'package:planner_app/widgets/health/health_form.dart';

import 'package:planner_app/widgets/footer.dart';

class HealthPage extends StatefulWidget {
  const HealthPage({super.key});

  @override
  State<HealthPage> createState() => _HealthPageState();
}

class _HealthPageState extends State<HealthPage> {
  TabItem currentTab = TabItem.health;

  void _openHealthLogModal() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (context) {
        return HealthLogSheet(
          onSave: (logData) {
            // Updated health log callback
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF8F9FC),
      body: Stack(
        children: [
          // Main page content
          SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(20, 10, 20, 120),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Header
                  HealthHeader(
                    onAddTap: _openHealthLogModal,
                  ),

                  const SizedBox(height: 20),

                  // Ring chart + Move/Water/Steps
                  const HealthSummaryCard(),

                  const SizedBox(height: 20),

                  // Water, Sleep, Heart, Workout cards
                  const HealthStatsGrid(),

                  const SizedBox(height: 20),

                  // Weekly activity chart
                  const WeeklyActivity(),

                  const SizedBox(height: 20),

                  // Daily habits
                  const DailyHabits(),
                ],
              ),
            ),
          ),

          // ADDED:
          // Bottom navigation bar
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
