import 'package:flutter/material.dart';
import 'package:planner_app/widgets/finance/spendingbycategory.dart/categoryline.dart';
import 'package:planner_app/widgets/finance/spendingbycategory.dart/donutchart.dart';

class FinanceSpendingCard extends StatelessWidget {
  const FinanceSpendingCard({super.key});

  @override
  Widget build(BuildContext context) {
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
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: const [

              Text(
                "Spending by category",
                style: TextStyle(
                  fontWeight: FontWeight.w600,
                ),
              ),

              Text(
                "Jul",
                style: TextStyle(
                  fontSize: 12,
                  color: Colors.grey,
                ),
              ),
            ],
          ),


          const SizedBox(height: 20),


          Row(
            children: [

              // Donut chart
              const DonutChart(),


              const SizedBox(width: 20),


              // Categories
              Expanded(
                child: Column(
                  children: const [

                    CatLine(
                      color: Colors.green,
                      label: "Food",
                      value: "\$620",
                    ),

                    CatLine(
                      color: Colors.blue,
                      label: "Transport",
                      value: "\$445",
                    ),

                    CatLine(
                      color: Colors.orange,
                      label: "Shopping",
                      value: "\$356",
                    ),

                    CatLine(
                      color: Colors.purple,
                      label: "Bills",
                      value: "\$214",
                    ),

                    CatLine(
                      color: Colors.red,
                      label: "Other",
                      value: "\$145",
                    ),

                  ],
                ),
              )

            ],
          ),
        ],
      ),
    );
  }
}