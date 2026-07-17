import 'package:flutter/material.dart';
import 'package:planner_app/views/finance.dart';
import 'package:planner_app/views/health.dart';
import 'package:planner_app/views/home.dart';
import 'package:planner_app/views/planner.dart';

void main() {
  runApp(const LifeHubApp());
}

class LifeHubApp extends StatelessWidget {
  const LifeHubApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,

      theme: ThemeData(
        useMaterial3: true,
        iconTheme: const IconThemeData(
          color: Colors.black,
          size: 24,
        ),
      ),

      themeMode: ThemeMode.system,
      home:  HealthPage(),
    );
  }
}