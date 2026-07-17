import 'package:flutter/material.dart';
import 'package:planner_app/widgets/footer.dart';
import 'package:planner_app/widgets/home/home_quickactions.dart';
import 'package:planner_app/widgets/home/home_todayglance.dart';
import 'package:planner_app/widgets/home/home_upcoming.dart';

class Dashboard extends StatefulWidget {
  const Dashboard({super.key});

  @override
  State<Dashboard> createState() => _DashboardState();
}

class _DashboardState extends State<Dashboard> {
  TabItem currentTab = TabItem.dashboard;
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF6F7FB),
      body: Stack(
          children: [
          // Main page content
          SafeArea(
        child: SingleChildScrollView(
          child: Padding(
           padding: const EdgeInsets.fromLTRB(20, 20, 20, 120),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Header(),

                const SizedBox(height: 24),

                const SearchField(),

                const SizedBox(height: 24),

                const ProgressCard(),

                const SizedBox(height: 24),

                const TodayGlance(),
const SizedBox(height: 24),
                
                const QuickActions(),
                const SizedBox(height: 24),

const UpcomingSection(),


              ],
            ),
          ),
        ),
      ),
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

class Header extends StatelessWidget {
  const Header({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        const Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Tuesday, July 14",
                style: TextStyle(
                  fontSize: 12,
                  color: Colors.grey,
                ),
              ),
              SizedBox(height: 4),
              Text(
                "Hi, Alex 👋",
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),

        Container(
          width: 42,
          height: 42,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(14),
            boxShadow: [
              BoxShadow(
                color: Colors.black12,
                blurRadius: 10,
              ),
            ],
          ),
          child: const Icon(Icons.notifications_none),
        ),

        const SizedBox(width: 12),

        Container(
          width: 42,
          height: 42,
          decoration: const BoxDecoration(
            shape: BoxShape.circle,
            gradient: LinearGradient(
              colors: [
                Color(0xff22C55E),
                Color(0xff16A34A),
              ],
            ),
          ),
          alignment: Alignment.center,
          child: const Text(
            "A",
            style: TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
            ),
          ),
        )
      ],
    );
  }
}

class SearchField extends StatelessWidget {
  const SearchField({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 56,
      padding: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(.05),
            blurRadius: 10,
          )
        ],
      ),
      child: const Row(
        children: [
          Icon(Icons.search, color: Colors.grey),

          SizedBox(width: 12),

          Expanded(
            child: TextField(
              decoration: InputDecoration(
                hintText: "Search tasks, notes, expenses...",
                border: InputBorder.none,
              ),
            ),
          )
        ],
      ),
    );
  }
}

class ProgressCard extends StatelessWidget {
  const ProgressCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(28),
        gradient: const LinearGradient(
          colors: [
            Color(0xff22C55E),
            Color(0xff16A34A),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: Stack(
        children: [
          Positioned(
            right: -50,
            top: -40,
            child: Container(
              width: 170,
              height: 170,
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(.08),
                shape: BoxShape.circle,
              ),
            ),
          ),

          Positioned(
            right: -80,
            top: 60,
            child: Container(
              width: 120,
              height: 120,
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(.08),
                shape: BoxShape.circle,
              ),
            ),
          ),

          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                "Today's progress",
                style: TextStyle(
                  color: Colors.white70,
                  fontSize: 13,
                ),
              ),

              const SizedBox(height: 8),

              const Row(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    "78%",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 42,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  SizedBox(width: 8),

                  Padding(
                    padding: EdgeInsets.only(bottom: 8),
                    child: Text(
                      "of daily goals",
                      style: TextStyle(
                        color: Colors.white70,
                      ),
                    ),
                  )
                ],
              ),

              const SizedBox(height: 20),

              ClipRRect(
                borderRadius: BorderRadius.circular(20),
                child: LinearProgressIndicator(
                  value: .78,
                  minHeight: 8,
                  backgroundColor: Colors.white24,
                  valueColor:
                      AlwaysStoppedAnimation<Color>(Colors.white),
                ),
              ),

              const SizedBox(height: 20),

              Wrap(
                spacing: 10,
                children: [
                  _Chip(text: "🔥 12 day streak"),
                  _Chip(text: "4 / 6 goals"),
                ],
              )
            ],
          ),
        ],
      ),
    );
  }
}

class _Chip extends StatelessWidget {
  final String text;

  const _Chip({required this.text});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 14,
        vertical: 8,
      ),
      decoration: BoxDecoration(
        color: Colors.white24,
        borderRadius: BorderRadius.circular(30),
      ),
      child: Text(
        text,
        style: const TextStyle(
          color: Colors.white,
          fontSize: 12,
        ),
      ),
    );
  }
}
