import 'package:flutter/material.dart';

class FinanceBalanceCard extends StatelessWidget {
  const FinanceBalanceCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),

      decoration: BoxDecoration(
        color: Colors.black, // bg-foreground
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(.15),
            blurRadius: 20,
          ),
        ],
      ),

      // Like position: relative in CSS
      child: Stack(
        children: [

          // First circle decoration
          Positioned(
            right: -40,
            bottom: -40,
            child: Container(
              width: 160,
              height: 160,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.green.withOpacity(.3),
              ),
            ),
          ),


          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              // Total balance text
              const Text(
                "Total balance",
                style: TextStyle(
                  color: Colors.white60,
                  fontSize: 12,
                ),
              ),


              const SizedBox(height: 4),


              // Amount
              const Text(
                "\$8,420.50",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 32,
                  fontWeight: FontWeight.bold,
                ),
              ),


              const SizedBox(height: 16),


              // Income + Expenses
              Row(
                children: [

                  Expanded(
                    child: Column(
                      crossAxisAlignment:
                          CrossAxisAlignment.start,
                      children: [

                        Row(
                          children: const [
                            Icon(
                              Icons.arrow_downward,
                              size: 14,
                              color: Colors.green,
                            ),

                            SizedBox(width: 4),

                            Text(
                              "Income",
                              style: TextStyle(
                                color: Colors.white70,
                                fontSize: 12,
                              ),
                            ),
                          ],
                        ),


                        const SizedBox(height: 4),


                        const Text(
                          "\$4,200",
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ),



                  Expanded(
                    child: Column(
                      crossAxisAlignment:
                          CrossAxisAlignment.start,
                      children: [

                        Row(
                          children: const [
                            Icon(
                              Icons.arrow_upward,
                              size: 14,
                              color: Colors.red,
                            ),

                            SizedBox(width: 4),

                            Text(
                              "Expenses",
                              style: TextStyle(
                                color: Colors.white70,
                                fontSize: 12,
                              ),
                            ),
                          ],
                        ),


                        const SizedBox(height: 4),


                        const Text(
                          "\$1,780",
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ),

                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}