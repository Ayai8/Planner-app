import 'package:flutter/material.dart';

class PlannerRemindersPage extends StatefulWidget {
  const PlannerRemindersPage({super.key});

  @override
  State<PlannerRemindersPage> createState() =>
      _PlannerRemindersPageState();
}

class _PlannerRemindersPageState
    extends State<PlannerRemindersPage> {

  final List<Map<String, dynamic>> reminders = [
    {
      "icon": Icons.wb_sunny_outlined,
      "color": Colors.orange,
      "title": "Morning routine",
      "sub": "07:00 · daily",
      "on": true,
    },
    {
      "icon": Icons.medication_outlined,
      "color": Colors.red,
      "title": "Take vitamins",
      "sub": "08:30 · daily",
      "on": true,
    },
    {
      "icon": Icons.water_drop_outlined,
      "color": Colors.blue,
      "title": "Drink water",
      "sub": "Every 2 hours",
      "on": true,
    },
    {
      "icon": Icons.fitness_center_outlined,
      "color": Colors.purple,
      "title": "Workout",
      "sub": "18:00 · Mon Wed Fri",
      "on": false,
    },
    {
      "icon": Icons.notifications_outlined,
      "color": Colors.deepPurple,
      "title": "Weekly review",
      "sub": "Sun · 21:00",
      "on": true,
    },
  ];


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF8F9FC),

      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,

        title: const Text(
          "Reminders",
          style: TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.bold,
          ),
        ),

        leading: IconButton(
          icon: const Icon(
            Icons.arrow_back,
            color: Colors.black,
          ),
          onPressed: () {
            Navigator.pop(context);
          },
        ),

        actions: [
          IconButton(
            icon: const Icon(
              Icons.add,
              color: Colors.deepPurple,
            ),
            onPressed: () {
              // Add reminder page later
            },
          ),
        ],
      ),


      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),

        child: ListView.builder(
          itemCount: reminders.length,

          itemBuilder: (context, index) {

            final reminder = reminders[index];

            return Container(
              margin: const EdgeInsets.only(bottom: 12),

              padding: const EdgeInsets.all(16),

              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(18),
              ),


              child: Row(
                children: [

                  Container(
                    width: 42,
                    height: 42,

                    decoration: BoxDecoration(
                      color: reminder["color"]
                          .withOpacity(0.15),

                      borderRadius:
                          BorderRadius.circular(12),
                    ),

                    child: Icon(
                      reminder["icon"],
                      color: reminder["color"],
                    ),
                  ),


                  const SizedBox(width: 12),


                  Expanded(
                    child: Column(
                      crossAxisAlignment:
                          CrossAxisAlignment.start,

                      children: [

                        Text(
                          reminder["title"],
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 15,
                          ),
                        ),

                        const SizedBox(height: 4),


                        Text(
                          reminder["sub"],
                          style: const TextStyle(
                            color: Colors.grey,
                            fontSize: 12,
                          ),
                        ),

                      ],
                    ),
                  ),


                  Switch(
                    value: reminder["on"],

                    activeColor: Colors.deepPurple,

                    onChanged: (value) {

                      setState(() {

                        reminder["on"] = value;

                      });

                    },
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}