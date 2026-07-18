import 'package:flutter/material.dart';
import 'package:planner_app/widgets/profile/settingrow.dart';

class SettingsGrid extends StatelessWidget {
  const SettingsGrid({super.key});

  @override
  Widget build(BuildContext context) {
    return  Container(
  margin: const EdgeInsets.symmetric(horizontal: 20),
  decoration: BoxDecoration(
    color: Colors.white,
    borderRadius: BorderRadius.circular(20),
    boxShadow: [
      BoxShadow(
        color: Colors.black.withOpacity(0.05),
        blurRadius: 10,
        offset: const Offset(0, 4),
      ),
    ],
  ),
  child: const Column(
    children: [
      SettingRow(
        icon: Icons.person,
        iconColor: Colors.blue,
        label: "Personal information",
      ),
      Divider(height: 1),
      SettingRow(
        icon: Icons.notifications,
        iconColor: Colors.orange,
        label: "Notifications",
        rightText: "On",
      ),
      Divider(height: 1),
      SettingRow(
        icon: Icons.dark_mode,
        iconColor: Colors.purple,
        label: "Dark mode",
        hasSwitch: true,
      ),
      Divider(height: 1),
      SettingRow(
        icon: Icons.security,
        iconColor: Colors.indigo,
        label: "Security",
      ),
      Divider(height: 1),
      SettingRow(
        icon: Icons.language,
        iconColor: Colors.blue,
        label: "Language",
        rightText: "English",
      ),
      Divider(height: 1),
      SettingRow(
        icon: Icons.menu_book,
        iconColor: Colors.purple,
        label: "Export data",
      ),
    ],
  ),
);
  }
}