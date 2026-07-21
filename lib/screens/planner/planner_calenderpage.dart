import 'package:flutter/material.dart';

class PlannerCalendarPage extends StatefulWidget {
  const PlannerCalendarPage({super.key});

  @override
  State<PlannerCalendarPage> createState() =>
      _PlannerCalendarPageState();
}


class _PlannerCalendarPageState
    extends State<PlannerCalendarPage> {


  final List<int> days =
      List.generate(30, (index) => index + 1);


  final Map<int, List<Map<String, dynamic>>> events = {

    4: [
      {
        "title": "Design review",
        "time": "11:00",
        "color": Colors.blue,
      },
      {
        "title": "Lunch",
        "time": "13:00",
        "color": Colors.orange,
      }
    ],

    7: [
      {
        "title": "Dentist",
        "time": "15:00",
        "color": Colors.red,
      }
    ],

    12: [
      {
        "title": "Trip planning",
        "time": "10:00",
        "color": Colors.purple,
      }
    ],

    18: [
      {
        "title": "Team retro",
        "time": "16:00",
        "color": Colors.blue,
      }
    ],

  };


  int selectedDay = 4;


  @override
  Widget build(BuildContext context) {


    final dayEvents = events[selectedDay] ?? [];


    return Scaffold(

      backgroundColor: const Color(0xffF8F9FC),


      appBar: AppBar(

        title: const Text(
          "November 2025",
        ),

        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: (){
            Navigator.pop(context);
          },
        ),

      ),



      body: Padding(

        padding: const EdgeInsets.all(20),

        child: Column(

          crossAxisAlignment:
              CrossAxisAlignment.start,

          children: [


            // Month navigation
            Row(

              mainAxisAlignment:
                  MainAxisAlignment.spaceBetween,

              children: [


                _circleButton(
                  Icons.chevron_left,
                  () {},
                ),



                Row(
                  children: [
                    "M",
                    "T",
                    "W",
                    "T",
                    "F",
                    "S",
                    "S",
                  ]
                      .map(
                        (day) => Container(

                          width: 38,

                          alignment:
                              Alignment.center,

                          child: Text(
                            day,

                            style:
                            const TextStyle(
                              fontSize: 11,
                              fontWeight:
                              FontWeight.bold,
                              color:
                              Colors.grey,
                            ),
                          ),
                        ),
                      )
                      .toList(),
                ),



                _circleButton(
                  Icons.chevron_right,
                  () {},
                ),


              ],
            ),



            const SizedBox(height: 15),



            // Calendar grid
            GridView.builder(

              shrinkWrap: true,

              physics:
                  const NeverScrollableScrollPhysics(),

              itemCount: days.length,


              gridDelegate:
              const SliverGridDelegateWithFixedCrossAxisCount(

                crossAxisCount: 7,

                crossAxisSpacing: 8,

                mainAxisSpacing: 8,

              ),


              itemBuilder: (context,index){


                int day = days[index];


                bool selected =
                    day == selectedDay;


                bool hasEvent =
                    events.containsKey(day);



                return GestureDetector(

                  onTap: (){

                    setState(() {
                      selectedDay = day;
                    });

                  },


                  child: Container(

                    decoration: BoxDecoration(

                      color: selected
                          ? const Color(0xff5B5FEF)
                          : Colors.white,


                      borderRadius:
                      BorderRadius.circular(12),


                    ),



                    child: Stack(

                      alignment:
                      Alignment.center,


                      children: [


                        Text(

                          "$day",

                          style:
                          TextStyle(

                            fontWeight:
                            FontWeight.bold,

                            color:
                            selected
                                ? Colors.white
                                : Colors.black,

                          ),
                        ),



                        if(hasEvent)

                          Positioned(

                            bottom: 7,

                            child: Container(

                              width: 5,

                              height: 5,

                              decoration:
                              BoxDecoration(

                                shape:
                                BoxShape.circle,

                                color:
                                selected
                                    ? Colors.white
                                    : const Color(0xff5B5FEF),

                              ),
                            ),
                          )

                      ],
                    ),
                  ),
                );

              },
            ),



            const SizedBox(height: 25),



            Text(

              "Nov $selectedDay · Monday",

              style:
              const TextStyle(

                fontSize: 16,

                fontWeight:
                FontWeight.bold,

              ),
            ),



            const SizedBox(height: 12),



            // Events
            Expanded(

              child: ListView.builder(

                itemCount: dayEvents.length,


                itemBuilder: (context,index){


                  final event =
                  dayEvents[index];


                  return Container(

                    margin:
                    const EdgeInsets.only(
                      bottom: 10,
                    ),


                    padding:
                    const EdgeInsets.all(15),


                    decoration:
                    BoxDecoration(

                      color:
                      Colors.white,


                      borderRadius:
                      BorderRadius.circular(18),


                      boxShadow: [

                        BoxShadow(

                          color:
                          Colors.black12,

                          blurRadius: 5,

                        )

                      ],

                    ),



                    child: Row(

                      mainAxisAlignment:
                      MainAxisAlignment.spaceBetween,


                      children: [


                        Column(

                          crossAxisAlignment:
                          CrossAxisAlignment.start,


                          children: [


                            Text(

                              event["title"],

                              style:
                              const TextStyle(

                                fontWeight:
                                FontWeight.bold,

                              ),
                            ),


                            Text(

                              event["time"],

                              style:
                              const TextStyle(

                                fontSize: 12,

                                color:
                                Colors.grey,

                              ),
                            ),

                          ],
                        ),



                        Chip(

                          label:
                          const Text(
                            "Event",
                          ),


                          backgroundColor:
                          event["color"]
                              .withOpacity(.15),


                          labelStyle:
                          TextStyle(

                            color:
                            event["color"],

                            fontSize: 12,

                          ),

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




  Widget _circleButton(
      IconData icon,
      VoidCallback onTap,
      ){

    return InkWell(

      onTap: onTap,

      child: Container(

        width: 36,

        height: 36,

        decoration: BoxDecoration(

          color: Colors.white,

          shape:
          BoxShape.circle,

          boxShadow: const [

            BoxShadow(

              color:
              Colors.black12,

              blurRadius: 5,

            )

          ],

        ),


        child: Icon(
          icon,
          size: 20,
        ),

      ),
    );
  }

}