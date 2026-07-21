import 'package:flutter/material.dart';

class PlannerDailyPage extends StatelessWidget {
  const PlannerDailyPage({super.key});

  final List<int> hours = const [
    8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19
  ];

  final Map<int, Map<String, dynamic>> events = const {
    9: {
      "title": "Standup",
      "tone": Colors.blue,
      "span": 1,
    },
    11: {
      "title": "Design review",
      "tone": Colors.blue,
      "span": 2,
    },
    13: {
      "title": "Lunch with Sam",
      "tone": Colors.orange,
      "span": 1,
    },
    16: {
      "title": "Focus block",
      "tone": Colors.purple,
      "span": 2,
    },
  };

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF8F9FC),

      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: const Text(
          "Monday, Nov 4",
          style: TextStyle(
            color: Colors.black,
            fontSize: 18,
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
      ),

      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Column(
          children: [

            // Days selector
            SizedBox(
              height: 45,
              child: ListView(
                scrollDirection: Axis.horizontal,
                children: [
                  "Mon 4",
                  "Tue 5",
                  "Wed 6",
                  "Thu 7",
                  "Fri 8",
                ].asMap().entries.map((entry) {

                  int index = entry.key;
                  String day = entry.value;

                  return Container(
                    margin: const EdgeInsets.only(right: 10),
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 10,
                      ),

                      decoration: BoxDecoration(
                        color: index == 0
                            ? const Color(0xff6C63FF)
                            : Colors.white,
                        borderRadius: BorderRadius.circular(18),
                      ),

                      child: Text(
                        day,
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          color: index == 0
                              ? Colors.white
                              : Colors.black,
                        ),
                      ),
                    ),
                  );

                }).toList(),
              ),
            ),


            const SizedBox(height: 15),


            // Timeline
            Expanded(
              child: ListView.builder(
                itemCount: hours.length,
                itemBuilder: (context, index) {

                  int hour = hours[index];

                  final event = events[hour];


                  return Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [

                      // Time
                      SizedBox(
                        width: 55,
                        child: Text(
                          "$hour:00",
                          textAlign: TextAlign.right,
                          style: const TextStyle(
                            fontSize: 11,
                            color: Colors.grey,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),


                      const SizedBox(width: 15),


                      // Timeline line + event
                      Expanded(
                        child: Container(
                          constraints: const BoxConstraints(
                            minHeight: 55,
                          ),

                          decoration: const BoxDecoration(
                            border: Border(
                              left: BorderSide(
                                color: Color(0xffDDDDDD),
                              ),
                            ),
                          ),

                          padding: const EdgeInsets.only(
                            left: 12,
                          ),


                          child: event == null
                              ? null
                              : Container(
                                  padding: const EdgeInsets.all(12),

                                  decoration: BoxDecoration(
                                    color: (event["tone"] as Color)
                                        .withOpacity(0.12),

                                    borderRadius:
                                        BorderRadius.circular(14),

                                    border: Border(
                                      left: BorderSide(
                                        color: event["tone"],
                                        width: 3,
                                      ),
                                    ),
                                  ),


                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,

                                    children: [

                                      Text(
                                        event["title"],
                                        style: const TextStyle(
                                          fontSize: 14,
                                          fontWeight:
                                              FontWeight.bold,
                                        ),
                                      ),


                                      const SizedBox(height: 4),


                                      Row(
                                        children: [

                                          const Icon(
                                            Icons.access_time,
                                            size: 12,
                                            color: Colors.grey,
                                          ),


                                          const SizedBox(width: 4),


                                          Text(
                                            "$hour:00 - ${hour + event["span"]}:00",

                                            style: const TextStyle(
                                              fontSize: 10,
                                              color: Colors.grey,
                                            ),
                                          ),
                                        ],
                                      )
                                    ],
                                  ),
                                ),
                        ),
                      ),
                    ],
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}