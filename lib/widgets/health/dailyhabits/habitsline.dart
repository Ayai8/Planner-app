import 'package:flutter/material.dart';


class HabitRow extends StatelessWidget {

  final String icon;
  final String title;
  final int streak;
  final int percentage;


  const HabitRow({

    super.key,

    required this.icon,

    required this.title,

    required this.streak,

    required this.percentage,

  });



  @override
  Widget build(BuildContext context) {


    return Container(

      padding: const EdgeInsets.all(14),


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



      child: Row(

        children: [


          // Emoji container
          Container(

            width: 40,

            height: 40,


            alignment: Alignment.center,


            decoration: BoxDecoration(

              color: Colors.green.withOpacity(.15),

              borderRadius:
                  BorderRadius.circular(12),

            ),


            child: Text(

              icon,

              style: const TextStyle(

                fontSize: 18,

              ),

            ),
          ),



          const SizedBox(width: 12),



          // Content
          Expanded(

            child: Column(

              children: [


                // Title + percentage
                Row(

                  mainAxisAlignment:
                      MainAxisAlignment.spaceBetween,


                  children: [

                    Text(

                      title,

                      style: const TextStyle(

                        fontSize: 14,

                        fontWeight: FontWeight.w600,

                      ),
                    ),



                    Text(

                      "$percentage%",

                      style: const TextStyle(

                        fontSize: 12,

                        fontWeight: FontWeight.w600,

                        color: Colors.green,

                      ),
                    ),

                  ],
                ),



                const SizedBox(height: 8),



                // Progress + streak
                Row(

                  children: [

                    Expanded(

                      child: ClipRRect(

                        borderRadius:
                            BorderRadius.circular(20),


                        child:
                            LinearProgressIndicator(

                          value:
                              percentage / 100,


                          minHeight: 6,


                          backgroundColor:
                              Colors.grey.shade200,


                          valueColor:
                              const AlwaysStoppedAnimation(

                            Colors.green,

                          ),

                        ),
                      ),
                    ),



                    const SizedBox(width: 8),



                    Row(

                      children: [

                        const Icon(

                          Icons.local_fire_department,

                          size: 14,

                          color: Colors.orange,

                        ),



                        const SizedBox(width: 2),



                        Text(

                          "$streak",

                          style: const TextStyle(

                            fontSize: 10,

                            color: Colors.grey,

                          ),

                        ),

                      ],
                    ),

                  ],
                ),

              ],
            ),
          ),

        ],
      ),
    );
  }
}