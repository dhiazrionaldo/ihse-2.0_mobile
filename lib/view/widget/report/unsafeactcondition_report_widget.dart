import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class UnsafeActConditionReportWidget extends StatelessWidget {
  final int numberOfItems = 100; // Define the number of items you want

  @override
  Widget build(BuildContext context) {
    return Container(
      child: Card(
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
        color: Color.fromARGB(242, 255, 255, 255),
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: SingleChildScrollView(
            // Wrap the card's content with SingleChildScrollView
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    CircleAvatar(
                      child: Icon(
                        Icons.front_hand_rounded,
                        color: Color.fromARGB(255, 2, 95, 164),
                      ),
                      backgroundColor: Colors.white10.withOpacity(0),
                    ),
                    SizedBox(width: 10),
                    FittedBox(
                      child: Text(
                        "Unsafe Act/Condition report".toUpperCase(),
                        style: GoogleFonts.montserrat(
                          fontWeight: FontWeight.normal,
                        ),
                      ),
                    ),
                  ],
                ),
                Row(
                  children: [
                    Expanded(
                      child: Container(
                        alignment: Alignment.topLeft,
                        padding: EdgeInsets.all(8.0),
                        decoration: BoxDecoration(
                            border: Border.all(width: 0.5),
                            borderRadius: BorderRadius.circular(20)),
                        child: ListView.builder(
                          physics:
                              NeverScrollableScrollPhysics(), // Disable ListView's scrolling
                          shrinkWrap: true,
                          itemCount: numberOfItems,
                          itemBuilder: (BuildContext context, int index) {
                            // Replace this with your item content
                            return ListTile(
                              title: Text(
                                  'Unsafe Act/Condition Report is Under Development'),
                            );
                          },
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
