import 'package:flutter/material.dart';

class ButtonProfile extends StatelessWidget {
  const ButtonProfile({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
  width: double.infinity,
  child: ElevatedButton.icon(
    onPressed: () {
      // Log out action
    },
    icon: const Icon(
      Icons.logout,
      size: 18,
      color: Color(0xFFD32F2F), // Red
    ),
    label: const Text(
      'Log out',
      style: TextStyle(
        fontSize: 14,
        fontWeight: FontWeight.w600,
        color: Color(0xFFD32F2F),
      ),
    ),
    style: ElevatedButton.styleFrom(
      backgroundColor: const Color(0xFFFFEBEE), // Light red (red-soft)
      elevation: 0,
      padding: const EdgeInsets.symmetric(vertical: 14),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16), // rounded-2xl
      ),
    ),
  ),
);
  }
}