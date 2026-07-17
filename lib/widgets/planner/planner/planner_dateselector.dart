import 'package:flutter/material.dart';

class DaysSelector extends StatelessWidget {
  DaysSelector({super.key});

  final days = [
    "Mon",
    "Tue",
    "Wed",
    "Thu",
    "Fri",
    "Sat",
    "Sun"
  ];

  final dates = [12, 13, 14, 15, 16, 17, 18];

  @override
  Widget build(BuildContext context) { //used list l2no fee kteer days 
    return SizedBox(
      height: 95,
      child: ListView.builder(
        scrollDirection: Axis.horizontal, // listview.builder 3shn 3ena list w bdna n7ot litems
        itemCount: days.length,
        itemBuilder: (context, index) {
          bool selected = index == 2;

          return Container(
            width: 62,
            margin: const EdgeInsets.only(right: 10),
            decoration: BoxDecoration(
              gradient: selected
                  ? const LinearGradient(
                      colors: [
                        Color(0xff7B61FF),
                        Color(0xff9D7CFF),
                      ],
                    )
                  : null,
              color: selected ? null : Colors.white,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  days[index].toUpperCase(),
                  style: TextStyle(
                    fontSize: 10,
                    color:
                        selected ? Colors.white70 : Colors.grey,
                  ),
                ),
                SizedBox(height: 5),
                Text(
                  dates[index].toString(),
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color:
                        selected ? Colors.white : Colors.black,
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}