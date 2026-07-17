import 'package:flutter/material.dart';


class WeeklyActivity extends StatelessWidget {
  const WeeklyActivity({super.key});


  @override
  Widget build(BuildContext context) {

    final values = [
      45,
      70,
      55,
      82,
      65,
      90,
      60,
    ];


    final days = [
      "M",
      "T",
      "W",
      "T",
      "F",
      "S",
      "S",
    ];


    return Container(

      padding: const EdgeInsets.all(20),


      decoration: BoxDecoration(

        color: Colors.white,

        borderRadius: BorderRadius.circular(20),


        boxShadow: [

          BoxShadow(
            color: Colors.black.withOpacity(.05),
            blurRadius: 10,
          ),

        ],
      ),



      child: Column(

        children: [

          // Header
          Row(

            mainAxisAlignment:
                MainAxisAlignment.spaceBetween,


            children: [

              Column(

                crossAxisAlignment:
                    CrossAxisAlignment.start,


                children: [

                  const Text(

                    "Weekly activity",

                    style: TextStyle(

                      fontSize: 16,

                      fontWeight: FontWeight.w600,

                    ),
                  ),



                  const SizedBox(height: 4),



                  const Text(

                    "Avg. 8,240 steps",

                    style: TextStyle(

                      fontSize: 12,

                      color: Colors.grey,

                    ),
                  ),

                ],
              ),



              // +12% badge
              Container(

                padding: const EdgeInsets.symmetric(
                  horizontal: 8,
                  vertical: 5,
                ),


                decoration: BoxDecoration(

                  color: Colors.green.withOpacity(.15),

                  borderRadius:
                      BorderRadius.circular(8),

                ),


                child: const Row(

                  children: [

                    Icon(
                      Icons.trending_up,
                      size: 14,
                      color: Colors.green,
                    ),


                    SizedBox(width: 4),


                    Text(

                      "+12%",

                      style: TextStyle(

                        fontSize: 12,

                        fontWeight: FontWeight.w500,

                        color: Colors.green,

                      ),
                    ),

                  ],
                ),
              ),

            ],
          ),



          const SizedBox(height: 20),



          // Chart
          SizedBox(

            height: 120,


            child: Row(

              crossAxisAlignment:
                  CrossAxisAlignment.end,


              children: List.generate(

                values.length,


                (index) {


                  return Expanded(

                    child: Column(

                      mainAxisAlignment:
                          MainAxisAlignment.end,


                      children: [


                        // Bar
                        Expanded(

                          child: Align(

                            alignment:
                                Alignment.bottomCenter,


                            child: FractionallySizedBox(

                              heightFactor:
                                  values[index] / 100,


                              widthFactor: 0.8,


                              child: Container(

                                decoration:
                                    BoxDecoration(

                                  gradient:
                                      const LinearGradient(

                                    colors: [

                                      Colors.green,

                                      Colors.lightGreen,

                                    ],

                                    begin:
                                        Alignment.topCenter,

                                    end:
                                        Alignment.bottomCenter,

                                  ),


                                  borderRadius:
                                      BorderRadius.circular(8),

                                ),
                              ),
                            ),
                          ),
                        ),



                        const SizedBox(height: 6),



                        Text(

                          days[index],

                          style: const TextStyle(

                            fontSize: 10,

                            color: Colors.grey,

                          ),
                        ),

                      ],
                    ),
                  );
                },
              ),
            ),
          ),

        ],
      ),
    );
  }
}