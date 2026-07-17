import 'package:flutter/material.dart';


class FinanceTransactionRow extends StatelessWidget {

  final String name;
  final String category;
  final String amount;
  final String emoji;
  final Color color;
  final bool income;


  const FinanceTransactionRow({
    super.key,
    required this.name,
    required this.category,
    required this.amount,
    required this.emoji,
    required this.color,
    this.income = false,
  });



  @override
  Widget build(BuildContext context) {

    return Container(

      padding: const EdgeInsets.all(12),


      decoration: BoxDecoration(

        color: Colors.white,

        borderRadius: BorderRadius.circular(16),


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

              color: color.withOpacity(.15),

              borderRadius: BorderRadius.circular(12),

            ),


            child: Text(
              emoji,
              style: const TextStyle(
                fontSize: 18,
              ),
            ),
          ),



          const SizedBox(width: 12),



          // Name + category
          Expanded(

            child: Column(

              crossAxisAlignment: CrossAxisAlignment.start,

              children: [


                Text(
                  name,

                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                  ),

                ),



                const SizedBox(height: 2),



                Text(
                  category,

                  style: const TextStyle(
                    fontSize: 11,
                    color: Colors.grey,
                  ),

                ),

              ],
            ),
          ),




          // Amount
          Text(

            amount,

            style: TextStyle(

              fontSize: 14,

              fontWeight: FontWeight.w600,

              color: income
                  ? Colors.green
                  : Colors.black,

            ),
          ),

        ],
      ),
    );
  }
}