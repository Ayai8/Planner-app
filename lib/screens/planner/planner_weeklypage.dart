import 'package:flutter/material.dart';

class PlannerWeeklyPage extends StatelessWidget {
  const PlannerWeeklyPage({super.key});


  final List<Map<String, dynamic>> week = const [

    {
      "day": "Mon",
      "date": 4,
      "items": [
        {"title": "Standup", "color": Colors.blue},
        {"title": "Design review", "color": Colors.blue},
      ]
    },

    {
      "day": "Tue",
      "date": 5,
      "items": [
        {"title": "Gym", "color": Colors.red},
        {"title": "1:1 with Alex", "color": Color(0xff6C63FF)},
      ]
    },

    {
      "day": "Wed",
      "date": 6,
      "items": [
        {"title": "Deep work", "color": Colors.purple},
      ]
    },

    {
      "day": "Thu",
      "date": 7,
      "items": [
        {"title": "Dentist", "color": Colors.red},
        {"title": "Book club", "color": Colors.purple},
      ]
    },

    {
      "day": "Fri",
      "date": 8,
      "items": [
        {"title": "Team retro", "color": Colors.blue},
        {"title": "Movie night", "color": Colors.orange},
      ]
    },

    {
      "day": "Sat",
      "date": 9,
      "items": [
        {"title": "Farmers market", "color": Colors.orange},
      ]
    },

    {
      "day": "Sun",
      "date": 10,
      "items": [
        {"title": "Weekly review", "color": Color(0xff6C63FF)},
      ]
    },

  ];


  @override
  Widget build(BuildContext context) {

    return Scaffold(
      backgroundColor: const Color(0xffF8F9FC),

      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,

        leading: IconButton(
          icon: const Icon(
            Icons.arrow_back,
            color: Colors.black,
          ),

          onPressed: (){
            Navigator.pop(context);
          },
        ),

        title: const Text(
          "This week",
          style: TextStyle(
            color: Colors.black,
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),


      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,

          children: [

            const Text(
              "Week 45 · Nov 4 – Nov 10",
              style: TextStyle(
                fontSize: 12,
                color: Colors.grey,
              ),
            ),


            const SizedBox(height: 15),


            Expanded(
              child: ListView.builder(

                itemCount: week.length,

                itemBuilder: (context,index){

                  final day = week[index];


                  return Container(

                    margin: const EdgeInsets.only(
                      bottom: 12,
                    ),


                    padding: const EdgeInsets.all(14),


                    decoration: BoxDecoration(
                      color: Colors.white,

                      borderRadius:
                      BorderRadius.circular(18),

                      boxShadow: [
                        BoxShadow(
                          color: Colors.black
                              .withOpacity(0.05),

                          blurRadius: 10,

                          offset: const Offset(0,4),
                        )
                      ],
                    ),


                    child: Column(

                      children: [


                        Row(

                          children: [

                            Container(

                              width: 42,
                              height: 42,


                              decoration: BoxDecoration(

                                color: const Color(0xffECEBFF),

                                borderRadius:
                                BorderRadius.circular(12),
                              ),


                              child: Column(

                                mainAxisAlignment:
                                MainAxisAlignment.center,

                                children: [

                                  Text(
                                    day["day"],
                                    style: const TextStyle(
                                      fontSize: 10,
                                      fontWeight:
                                      FontWeight.bold,
                                    ),
                                  ),


                                  Text(
                                    "${day["date"]}",

                                    style: const TextStyle(
                                      fontSize: 16,
                                      fontWeight:
                                      FontWeight.bold,
                                    ),
                                  ),

                                ],
                              ),
                            ),



                            const SizedBox(width: 12),



                            Text(
                              "${day["items"].length} tasks",

                              style: const TextStyle(
                                fontSize: 14,
                                fontWeight:
                                FontWeight.w600,
                              ),
                            ),
                          ],
                        ),



                        const SizedBox(height: 12),



                        Wrap(

                          spacing: 8,
                          runSpacing: 8,


                          children: [

                            ...day["items"].map<Widget>((item){

                              return Container(

                                padding:
                                const EdgeInsets.symmetric(
                                  horizontal: 12,
                                  vertical: 6,
                                ),


                                decoration: BoxDecoration(

                                  color:
                                  (item["color"] as Color)
                                      .withOpacity(0.12),


                                  borderRadius:
                                  BorderRadius.circular(20),
                                ),


                                child: Text(

                                  item["title"],

                                  style: TextStyle(

                                    fontSize: 12,

                                    fontWeight:
                                    FontWeight.w600,

                                    color:
                                    item["color"],
                                  ),
                                ),
                              );

                            }).toList(),

                          ],
                        )

                      ],
                    ),
                  );
                },
              ),
            )
          ],
        ),
      ),
    );
  }
}