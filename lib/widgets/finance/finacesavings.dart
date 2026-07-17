import 'package:flutter/material.dart';

class FinanceSavingsCard extends StatelessWidget {
  const FinanceSavingsCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),

      decoration: BoxDecoration(
        color: Colors.white, // bg-surface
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

          // Top row
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [

              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [

                  const Text(
                    "Savings goal · Japan trip",
                    style: TextStyle(
                      fontSize: 12,
                      color: Colors.grey,
                    ),
                  ),


                  const SizedBox(height: 4),


                  RichText(
                    text: const TextSpan(
                      children: [

                        TextSpan(
                          text: "\$3,200 ",
                          style: TextStyle(
                            color: Colors.black,
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                          ),
                        ),


                        TextSpan(
                          text: "/ \$5,000",
                          style: TextStyle(
                            color: Colors.grey,
                            fontSize: 12,
                            fontWeight: FontWeight.normal,
                          ),
                        ),

                      ],
                    ),
                  ),
                ],
              ),



              const Text(
                "64%",
                style: TextStyle(
                  color: Colors.green,
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                ),
              ),

            ],
          ),


          const SizedBox(height: 12),


          // Progress bar
          ClipRRect(
            borderRadius: BorderRadius.circular(20),
            child: LinearProgressIndicator(
              value: 0.64,
              minHeight: 8,

              backgroundColor: Color(0xffE5E7EB),

              valueColor: const AlwaysStoppedAnimation<Color>(
                Colors.green,
              ),
            ),
          ),

        ],
      ),
    );
  }
}