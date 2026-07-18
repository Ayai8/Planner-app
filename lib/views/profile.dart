import 'package:flutter/material.dart';
import 'package:planner_app/widgets/footer.dart';
import 'package:planner_app/widgets/profile/button.dart';
import 'package:planner_app/widgets/profile/card.dart';
import 'package:planner_app/widgets/profile/grids.dart';
import 'package:planner_app/widgets/profile/header.dart';

class ProfileView extends StatefulWidget {
  const ProfileView({super.key});

  @override
  State<ProfileView> createState() => _ProfileViewState();
}

class _ProfileViewState extends State<ProfileView> {
  TabItem currentTab = TabItem.profile;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF8F9FC),
      body: Stack(
        children: [
          SafeArea(
            child: Padding(
              // Extra bottom padding so the BottomNav doesn't cover the content
              padding: const EdgeInsets.fromLTRB(20, 10, 20, 120),
              child: SingleChildScrollView(
                child: Column(
                  children: const [
                    ProfileHeader(),

                    SizedBox(height: 20),

                    ProfileCard(),

                    SizedBox(height: 24),

                    SettingsGrid(),

                    SizedBox(height: 24),

                    ButtonProfile(),

                    SizedBox(height: 20),
                  ],
                ),
              ),
            ),
          ),

          // Floating Bottom Navigation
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

