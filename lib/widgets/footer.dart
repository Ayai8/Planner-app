import 'package:flutter/material.dart';

import 'package:planner_app/views/home.dart';
import 'package:planner_app/views/planner.dart';
import 'package:planner_app/views/finance.dart';
import 'package:planner_app/views/health.dart';
import 'package:planner_app/views/profile.dart';


enum TabItem {
  dashboard,
  planner,
  finance,
  health,
  profile,
}


class BottomNav extends StatelessWidget {

  final TabItem tab;
  final ValueChanged<TabItem> setTab;


  const BottomNav({
    super.key,
    required this.tab,
    required this.setTab,
  });



  void navigate(BuildContext context, TabItem item) {

    Widget page;


    switch (item) {

      case TabItem.dashboard:
        page = const Dashboard();
        break;


      case TabItem.planner:
        page = const PlannerPage();
        break;


      case TabItem.finance:
        page = const FinancePage();
        break;


      case TabItem.health:
        page = const HealthPage();
        break;


      case TabItem.profile:
        page = const ProfileView();
        break;

    }


    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (context) => page,
      ),
    );

  }



  @override
  Widget build(BuildContext context) {


    final items = const [

      _NavItem(
        TabItem.dashboard,
        Icons.home,
        "Home",
      ),

      _NavItem(
        TabItem.planner,
        Icons.calendar_month,
        "Planner",
      ),

      _NavItem(
        TabItem.finance,
        Icons.account_balance_wallet,
        "Finance",
      ),

      _NavItem(
        TabItem.health,
        Icons.favorite,
        "Health",
      ),

      _NavItem(
        TabItem.profile,
        Icons.person,
        "Profile",
      ),

    ];



    return Positioned(

      bottom: 0,
      left: 0,
      right: 0,


      child: Padding(

        padding: const EdgeInsets.fromLTRB(
          16,
          8,
          16,
          16,
        ),


        child: Container(

          padding: const EdgeInsets.symmetric(
            horizontal: 8,
            vertical: 8,
          ),


          decoration: BoxDecoration(

            color: Colors.white,

            borderRadius:
                BorderRadius.circular(24),


            border: Border.all(
              color: Colors.grey.withOpacity(.25),
            ),


            boxShadow: [

              BoxShadow(
                color: Colors.black.withOpacity(.08),
                blurRadius: 20,
                offset: const Offset(0, 5),
              ),

            ],

          ),



          child: Row(

            children: items.map((item) {


              final active = item.id == tab;



              return Expanded(

                child: InkWell(

                  borderRadius:
                      BorderRadius.circular(18),


                  onTap: () {

                    if(item.id != tab) {

                      setTab(item.id);

                      navigate(
                        context,
                        item.id,
                      );

                    }

                  },


                  child: Container(

                    padding:
                        const EdgeInsets.symmetric(
                          vertical: 10,
                        ),


                    decoration: BoxDecoration(

                      color: active
                          ? Colors.blue.withOpacity(.12)
                          : Colors.transparent,


                      borderRadius:
                          BorderRadius.circular(18),

                    ),



                    child: Column(

                      mainAxisSize:
                          MainAxisSize.min,


                      children: [

                        Icon(

                          item.icon,

                          size: 22,


                          color: active
                              ? Colors.blue
                              : Colors.grey,

                        ),



                        const SizedBox(height: 2),



                        Text(

                          item.label,


                          style: TextStyle(

                            fontSize: 10,

                            fontWeight:
                                FontWeight.w500,


                            color: active
                                ? Colors.blue
                                : Colors.grey,

                          ),

                        ),

                      ],

                    ),

                  ),

                ),

              );


            }).toList(),

          ),

        ),

      ),

    );

  }

}



class _NavItem {

  final TabItem id;

  final IconData icon;

  final String label;



  const _NavItem(
    this.id,
    this.icon,
    this.label,
  );

}