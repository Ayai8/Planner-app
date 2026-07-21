import 'package:flutter/material.dart';

class PlannerCategoriesPage extends StatelessWidget {
  const PlannerCategoriesPage({super.key});

  @override
  Widget build(BuildContext context) {

    final categories = [
      {
        "name": "Work",
        "icon": Icons.work,
        "color": Colors.blue,
        "tasks": 12,
      },
      {
        "name": "Personal",
        "icon": Icons.home,
        "color": Colors.orange,
        "tasks": 6,
      },
      {
        "name": "Health",
        "icon": Icons.favorite,
        "color": Colors.red,
        "tasks": 4,
      },
      {
        "name": "Growth",
        "icon": Icons.school,
        "color": Colors.deepPurple,
        "tasks": 3,
      },
    ];


    final priorities = [
      {
        "name": "Urgent",
        "color": Colors.red,
      },
      {
        "name": "High",
        "color": Colors.orange,
      },
      {
        "name": "Medium",
        "color": Colors.blue,
      },
      {
        "name": "Low",
        "color": Colors.green,
      },
    ];


    return Scaffold(

      backgroundColor: const Color(0xffF8F9FC),


      appBar: AppBar(

        title: const Text(
          "Categories & Priorities",
        ),

        backgroundColor: Colors.white,

        elevation: 0,

        foregroundColor: Colors.black,
      ),


      body: SingleChildScrollView(

        padding: const EdgeInsets.all(20),


        child: Column(

          crossAxisAlignment: CrossAxisAlignment.start,


          children: [


            const Text(
              "Categories",

              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),


            const SizedBox(height: 20),



            // Categories List
            ...categories.map((category) {


              return Container(

                margin: const EdgeInsets.only(
                  bottom: 12,
                ),


                padding: const EdgeInsets.all(16),


                decoration: BoxDecoration(

                  color: Colors.white,

                  borderRadius:
                      BorderRadius.circular(18),
                ),


                child: Row(

                  children: [


                    CircleAvatar(

                      radius: 22,


                      backgroundColor:
                          (category["color"] as Color)
                              .withOpacity(0.15),


                      child: Icon(

                        category["icon"] as IconData,

                        color:
                            category["color"] as Color,
                      ),
                    ),



                    const SizedBox(width: 15),



                    Expanded(

                      child: Column(

                        crossAxisAlignment:
                            CrossAxisAlignment.start,


                        children: [


                          Text(

                            category["name"] as String,


                            style: const TextStyle(

                              fontSize: 17,

                              fontWeight:
                                  FontWeight.bold,
                            ),
                          ),



                          const SizedBox(height: 5),



                          Text(

                            "${category["tasks"]} Tasks",


                            style: const TextStyle(

                              color: Colors.grey,

                              fontSize: 13,
                            ),
                          ),

                        ],
                      ),
                    ),



                    Icon(

                      Icons.arrow_forward_ios,

                      size: 16,

                      color: Colors.grey.shade400,
                    ),

                  ],
                ),
              );

            }),



            const SizedBox(height: 10),



            // Add Category Button
            GestureDetector(

              onTap: () {
                // Add category logic later
              },


              child: Container(

                padding: const EdgeInsets.all(16),


                decoration: BoxDecoration(

                  color: Colors.white,

                  borderRadius:
                      BorderRadius.circular(18),


                  border: Border.all(

                    color: Colors.grey.shade300,

                    width: 1.5,
                  ),
                ),


                child: const Row(

                  children: [


                    Icon(
                      Icons.add,
                      color: Colors.grey,
                    ),


                    SizedBox(width: 12),


                    Text(

                      "Add Category",

                      style: TextStyle(

                        fontWeight:
                            FontWeight.w600,

                        color: Colors.grey,
                      ),
                    ),

                  ],
                ),
              ),
            ),



            const SizedBox(height: 35),




            const Text(

              "Priorities",


              style: TextStyle(

                fontSize: 22,

                fontWeight: FontWeight.bold,
              ),
            ),



            const SizedBox(height: 20),




            // Priorities List
            ...priorities.map((priority) {


              return Container(

                margin: const EdgeInsets.only(
                  bottom: 12,
                ),


                padding: const EdgeInsets.all(18),


                decoration: BoxDecoration(

                  color: Colors.white,

                  borderRadius:
                      BorderRadius.circular(18),
                ),


                child: Row(

                  children: [


                    CircleAvatar(

                      radius: 7,

                      backgroundColor:
                          priority["color"] as Color,
                    ),



                    const SizedBox(width: 15),



                    Text(

                      priority["name"] as String,


                      style: const TextStyle(

                        fontSize: 17,

                        fontWeight:
                            FontWeight.w600,
                      ),
                    ),

                  ],
                ),
              );


            }),


          ],
        ),
      ),
    );
  }
}