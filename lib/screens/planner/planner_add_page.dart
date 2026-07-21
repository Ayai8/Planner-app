import 'package:flutter/material.dart';


class PlannerAddTaskPage extends StatelessWidget {
  const PlannerAddTaskPage({super.key});


  @override
  Widget build(BuildContext context) {

    return Scaffold(

      backgroundColor: const Color(0xffF8F9FC),


      appBar: AppBar(

        backgroundColor: Colors.transparent,

        elevation: 0,


        leading: IconButton(

          icon: const Icon(
            Icons.arrow_back,
            color: Colors.black,
          ),

          onPressed: () {
            Navigator.pop(context);
          },
        ),


        title: const Text(

          "New task",

          style: TextStyle(
            color: Colors.black,
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),



      body: SingleChildScrollView(

        padding: const EdgeInsets.symmetric(
          horizontal: 20,
        ),


        child: Column(

          crossAxisAlignment:
              CrossAxisAlignment.start,


          children: [


            _LabelInput(
              label: "Title",
              child: TextField(

                controller: TextEditingController(
                  text: "Prepare quarterly review",
                ),


                decoration: _inputDecoration(),

              ),
            ),



            const SizedBox(height: 16),



            _LabelInput(

              label: "Notes",

              child: TextField(

                maxLines: 3,

                controller: TextEditingController(
                  text:
                  "Compile team wins, KPI updates and next-quarter goals.",
                ),


                decoration: _inputDecoration(),

              ),
            ),



            const SizedBox(height: 16),



            const TaskRow(
              icon: Icons.calendar_today_outlined,
              label: "Date",
              value: "Mon, Nov 4",
            ),


            const SizedBox(height: 12),



            const TaskRow(
              icon: Icons.access_time,
              label: "Time",
              value: "14:00",
            ),


            const SizedBox(height: 12),



            const TaskRow(
              icon: Icons.notifications_none,
              label: "Reminder",
              value: "15 min before",
            ),


            const SizedBox(height: 12),



            const TaskRow(
              icon: Icons.flag_outlined,
              label: "Priority",
              value: "High",
              color: Colors.red,
            ),


            const SizedBox(height: 12),



            const TaskRow(
              icon: Icons.label_outline,
              label: "Category",
              value: "Work",
              color: Colors.blue,
            ),



            const SizedBox(height: 25),



            Row(

              children: [


                Expanded(

                  child: _ActionButton(

                    title: "Cancel",

                    color: Colors.grey.shade200,

                    textColor: Colors.black87,

                    onTap: () {
                      Navigator.pop(context);
                    },
                  ),
                ),



                const SizedBox(width: 10),




                Expanded(

                  child: _ActionButton(

                    title: "Save task",

                    color: const Color(0xff6C63FF),

                    textColor: Colors.white,


                    onTap: () {

                      Navigator.pop(context);

                    },
                  ),
                ),


              ],
            ),



          ],
        ),
      ),
    );
  }
}





class _LabelInput extends StatelessWidget {

  final String label;
  final Widget child;


  const _LabelInput({
    required this.label,
    required this.child,
  });


  @override
  Widget build(BuildContext context) {

    return Column(

      crossAxisAlignment:
          CrossAxisAlignment.start,


      children: [

        Text(

          label,

          style: const TextStyle(

            fontSize: 12,

            fontWeight: FontWeight.w600,

            color: Colors.grey,
          ),
        ),


        const SizedBox(height: 6),


        child,

      ],
    );
  }
}






class TaskRow extends StatelessWidget {

  final IconData icon;
  final String label;
  final String value;
  final Color? color;


  const TaskRow({

    super.key,

    required this.icon,

    required this.label,

    required this.value,

    this.color,

  });



  @override
  Widget build(BuildContext context) {


    return Container(

      padding: const EdgeInsets.all(14),


      decoration: BoxDecoration(

        color: Colors.white,

        borderRadius:
            BorderRadius.circular(16),


        boxShadow: [

          BoxShadow(

            color:
            Colors.black.withOpacity(0.05),

            blurRadius: 10,

            offset:
            const Offset(0,4),
          )

        ],
      ),


      child: Row(

        children: [


          Container(

            width: 38,

            height: 38,


            decoration: BoxDecoration(

              color:
              const Color(0xffECEBFF),

              borderRadius:
              BorderRadius.circular(12),
            ),


            child: Icon(

              icon,

              size: 20,

              color:
              const Color(0xff6C63FF),
            ),
          ),



          const SizedBox(width: 12),



          Expanded(

            child: Column(

              crossAxisAlignment:
                  CrossAxisAlignment.start,


              children: [

                Text(

                  label,

                  style: const TextStyle(

                    fontSize: 12,

                    color: Colors.grey,

                  ),
                ),


                Text(

                  value,

                  style: const TextStyle(

                    fontSize: 14,

                    fontWeight:
                    FontWeight.w600,

                  ),
                ),
              ],
            ),
          ),



          if(color != null)

            Container(

              width: 12,

              height: 12,

              decoration: BoxDecoration(

                color: color,

                shape:
                BoxShape.circle,
              ),
            ),

        ],
      ),
    );
  }
}





class _ActionButton extends StatelessWidget {

  final String title;
  final Color color;
  final Color textColor;
  final VoidCallback onTap;


  const _ActionButton({

    required this.title,

    required this.color,

    required this.textColor,

    required this.onTap,

  });



  @override
  Widget build(BuildContext context) {


    return InkWell(

      onTap: onTap,


      borderRadius:
      BorderRadius.circular(16),


      child: Container(

        padding:
        const EdgeInsets.symmetric(
          vertical: 14,
        ),


        decoration: BoxDecoration(

          color: color,

          borderRadius:
          BorderRadius.circular(16),

        ),


        child: Text(

          title,

          textAlign:
          TextAlign.center,


          style: TextStyle(

            fontSize: 14,

            fontWeight:
            FontWeight.w600,

            color: textColor,

          ),
        ),
      ),
    );
  }
}





InputDecoration _inputDecoration() {

  return InputDecoration(

    filled: true,

    fillColor: Colors.white,


    border: OutlineInputBorder(

      borderRadius:
      BorderRadius.circular(16),

      borderSide:
      BorderSide.none,

    ),


    contentPadding:
    const EdgeInsets.symmetric(

      horizontal: 16,

      vertical: 14,

    ),

  );
}