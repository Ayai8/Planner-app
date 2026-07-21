import 'package:flutter/material.dart';

class PlannerEditPage extends StatelessWidget {
  const PlannerEditPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF8F9FC),

      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,

        title: const Text(
          "Edit task",
          style: TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.bold,
          ),
        ),

        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            Navigator.pop(context);
          },
        ),

        actions: [
          IconButton(
            icon: const Icon(
              Icons.delete_outline,
              color: Colors.red,
            ),
            onPressed: () {
              // delete task logic here
            },
          ),
        ],
      ),


      body: Padding(
        padding: const EdgeInsets.all(20),

        child: Column(
          children: [

            TextField(
              controller: TextEditingController(
                text: "Design review",
              ),

              decoration: InputDecoration(
                filled: true,
                fillColor: Colors.white,

                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16),
                  borderSide: BorderSide.none,
                ),
              ),

              style: const TextStyle(
                fontWeight: FontWeight.bold,
              ),
            ),


            const SizedBox(height: 15),


            TextField(
              controller: TextEditingController(
                text:
                "Review updated onboarding flows with product team.",
              ),

              maxLines: 3,

              decoration: InputDecoration(
                filled: true,
                fillColor: Colors.white,

                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16),
                  borderSide: BorderSide.none,
                ),
              ),
            ),


            const SizedBox(height: 15),


            EditRow(
              icon: Icons.calendar_today,
              label: "Date",
              value: "Mon, Nov 4",
            ),

            EditRow(
              icon: Icons.access_time,
              label: "Time",
              value: "11:00 - 12:00",
            ),

            EditRow(
              icon: Icons.notifications,
              label: "Reminder",
              value: "10 min before",
            ),

            EditRow(
              icon: Icons.flag,
              label: "Priority",
              value: "Medium",
            ),

            EditRow(
              icon: Icons.label,
              label: "Category",
              value: "Work",
            ),


            const Spacer(),


            Row(
              children: [

                Expanded(
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.red.shade100,
                      foregroundColor: Colors.red,
                      padding: const EdgeInsets.all(16),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                    ),

                    onPressed: () {
                      // delete
                    },

                    child: const Text("Delete"),
                  ),
                ),


                const SizedBox(width: 10),


                Expanded(
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.deepPurple,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.all(16),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                    ),

                    onPressed: () {
                      Navigator.pop(context);
                    },

                    child: const Text("Save changes"),
                  ),
                ),

              ],
            )

          ],
        ),
      ),
    );
  }
}



class EditRow extends StatelessWidget {

  final IconData icon;
  final String label;
  final String value;


  const EditRow({
    super.key,
    required this.icon,
    required this.label,
    required this.value,
  });


  @override
  Widget build(BuildContext context) {

    return Container(

      margin: const EdgeInsets.only(bottom: 12),

      padding: const EdgeInsets.all(14),

      decoration: BoxDecoration(

        color: Colors.white,

        borderRadius: BorderRadius.circular(16),

      ),


      child: Row(

        children: [

          Container(

            width: 40,
            height: 40,

            decoration: BoxDecoration(

              color: Colors.deepPurple.shade50,

              borderRadius: BorderRadius.circular(12),

            ),

            child: Icon(
              icon,
              color: Colors.deepPurple,
            ),

          ),


          const SizedBox(width: 12),


          Column(

            crossAxisAlignment: CrossAxisAlignment.start,

            children: [

              Text(
                label,
                style: const TextStyle(
                  color: Colors.grey,
                  fontSize: 12,
                ),
              ),

              Text(
                value,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 14,
                ),
              ),

            ],
          )

        ],
      ),
    );
  }
}