import 'package:flutter/material.dart';
import 'package:planner_app/widgets/finance/transactionrow.dart';



class FinanceTransactionSection extends StatelessWidget {
  const FinanceTransactionSection({super.key});


  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,

      children: [

        // Header
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,

          children: const [

            Text(
              "Recent transactions",
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
              ),
            ),


            Text(
              "All",
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w500,
                color: Colors.green,
              ),
            ),

          ],
        ),


        const SizedBox(height: 12),



        // Transactions list
        Column(
          children: const [

            FinanceTransactionRow(
              name: "Whole Foods",
              category: "Groceries",
              amount: "-\$48.20",
              emoji: "🥑",
              color: Colors.green,
            ),


            SizedBox(height: 10),


            FinanceTransactionRow(
              name: "Salary",
              category: "Income · Jul",
              amount: "+\$4,200",
              emoji: "💼",
              color: Colors.blue,
              income: true,
            ),


            SizedBox(height: 10),


            FinanceTransactionRow(
              name: "Uber",
              category: "Transport",
              amount: "-\$12.40",
              emoji: "🚗",
              color: Colors.orange,
            ),


            SizedBox(height: 10),


            FinanceTransactionRow(
              name: "Netflix",
              category: "Entertainment",
              amount: "-\$15.99",
              emoji: "🎬",
              color: Colors.red,
            ),

          ],
        ),

      ],
    );
  }
}