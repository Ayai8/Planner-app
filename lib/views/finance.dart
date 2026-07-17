import 'package:flutter/material.dart';
import 'package:planner_app/widgets/finance/finacesavings.dart';
import 'package:planner_app/widgets/finance/financecard.dart';
import 'package:planner_app/widgets/finance/header.dart';
import 'package:planner_app/widgets/finance/spendingbycategory.dart/card.dart';

import 'package:planner_app/widgets/finance/transaction.dart';
import 'package:planner_app/widgets/footer.dart';


class FinancePage extends StatefulWidget {
  const FinancePage({super.key});

  @override
  State<FinancePage> createState() => _FinancePageState();
}


class _FinancePageState extends State<FinancePage> {

  // Stores the selected tab
  TabItem currentTab = TabItem.finance;


  @override
  Widget build(BuildContext context) {

    return Scaffold(

      backgroundColor: const Color(0xffF8F9FC),


      body: Stack(

        children: [

          // Main page content
          SafeArea(

            child: SingleChildScrollView(

              child: Padding(

                // Added extra bottom space
                // because BottomNav floats above the content
                padding: const EdgeInsets.fromLTRB(
                  20,
                  10,
                  20,
                  120,
                ),


                child: Column(

                  crossAxisAlignment: CrossAxisAlignment.start,


                  children: [

                    const FinanceHeader(),


                    const SizedBox(height: 20),



                    const FinanceBalanceCard(),



                    const SizedBox(height: 20),



                    const FinanceSavingsCard(),



                    const SizedBox(height: 20),



                    const FinanceSpendingCard(),



                    const SizedBox(height: 20),



                    const FinanceTransactionSection(),

                  ],
                ),
              ),
            ),
          ),



          // Floating Bottom Navigation
          BottomNav(

            tab: currentTab,


            setTab: (value) {

              setState(() {

                currentTab = value;

              });

            },

          ),

        ],
      ),
    );
  }
}