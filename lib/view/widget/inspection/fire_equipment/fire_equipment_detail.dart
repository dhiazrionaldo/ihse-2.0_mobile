import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '/config/inspection/fire_equipment/fire_equipment_inspection.dart';
import '/model/equipment_chart.dart';
import '/model/tagno_list.dart';

class FireEquipmentDetailWidget extends StatefulWidget {
  String equipment;
  FireEquipmentDetailWidget(this.equipment);

  @override
  State<FireEquipmentDetailWidget> createState() =>
      _FireEquipmentDetailWidgetState();
}

class _FireEquipmentDetailWidgetState extends State<FireEquipmentDetailWidget> {
  final FireEquipmentServices _fireEquipmentServices = FireEquipmentServices();

  void initState() {
    _fireEquipmentServices.getTagNo(widget.equipment);
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder(
      future: _fireEquipmentServices.getTagNo(widget.equipment),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return Center(child: CircularProgressIndicator());
        } else if (snapshot.hasError) {
          return Center(child: Text('Error: ${snapshot.error}'));
        } else if (snapshot.hasData) {
          List<TagNoModel> tagno = snapshot.data ?? [];
          return Column(
            children: [
              Card(
                clipBehavior: Clip.antiAlias,
                child: Column(
                  children: [
                    ListTile(
                      leading: Icon(
                        Icons.local_fire_department_rounded,
                        color: Theme.of(context).colorScheme.secondary,
                      ),
                      title: Text(
                        widget.equipment.toUpperCase(),
                        style:
                            GoogleFonts.montserrat(fontWeight: FontWeight.w300),
                      ),
                    )
                  ],
                ),
              ),
              FutureBuilder(
                  future: _fireEquipmentServices.getTagNo(widget.equipment),
                  builder: (context, snapshot) {
                    return ListView.builder(
                      physics: AlwaysScrollableScrollPhysics(),
                      shrinkWrap: true,
                      itemCount: snapshot.data!.length,
                      itemBuilder: ((context, index) {
                        return Card(
                          clipBehavior: Clip.antiAlias,
                          child: Column(
                            children: [
                              ListTile(
                                leading: Icon(
                                  Icons.local_fire_department_rounded,
                                  color: Color.fromARGB(255, 236, 0, 14),
                                ),
                                title: Text(
                                  snapshot.data![index].EquipmentName!
                                      .toUpperCase(),
                                  style: GoogleFonts.montserrat(
                                      fontWeight: FontWeight.w300),
                                ),
                              )
                            ],
                          ),
                        );
                      }),
                    );
                  }),
            ],
          );
        }
        return Center(child: CircularProgressIndicator());
      },
    );
    // return Scaffold(
    //   appBar: AppBar(
    //     title: Padding(
    //       padding: const EdgeInsets.all(10),
    //       child: Image.asset(
    //         'assets/ihse2.0_ico/topbar_ico.png',
    //         fit: BoxFit.cover,
    //         height: 50,
    //       ),
    //     ),
    //     automaticallyImplyLeading: true,
    //     centerTitle: true,
    //   ),
    //   body: Container(
    //     decoration: BoxDecoration(
    //       image: DecorationImage(
    //         image: AssetImage('assets/Background.png'),
    //         fit: BoxFit.fitWidth,
    //         alignment: Alignment.topCenter,
    //       ),
    //       color: Color.fromARGB(255, 220, 220, 220),
    //     ),
    //     child: FutureBuilder<List<TagNoModel>>(
    //       future: _fireEquipmentServices.getTagNo(widget.equipment),
    //       builder: (context, snapshot) {
    //         if (snapshot.connectionState == ConnectionState.waiting) {
    //           return Center(child: CircularProgressIndicator());
    //         } else if (snapshot.hasError) {
    //           return Center(child: Text('Error: ${snapshot.error}'));
    //         } else if (snapshot.hasData) {
    //           return ListView.builder(
    //             physics: AlwaysScrollableScrollPhysics(),
    //             shrinkWrap: true,
    //             itemCount: snapshot.data!.length,
    //             itemBuilder: (context, index) {
    //               return Container(
    //                 height: 400,
    //                 width: double.infinity,
    //                 decoration: BoxDecoration(
    //                     borderRadius: BorderRadius.circular(16),
    //                     color: Colors.white),
    //                 margin: EdgeInsets.all(10),
    //                 child: Column(
    //                   mainAxisAlignment: MainAxisAlignment.spaceBetween,
    //                   crossAxisAlignment: CrossAxisAlignment.start,
    //                   children: [
    //                     Column(
    //                       crossAxisAlignment: CrossAxisAlignment.start,
    //                       children: [
    //                         Padding(
    //                           padding: const EdgeInsets.all(10),
    //                           child: Row(
    //                             children: [
    //                               FittedBox(
    //                                 child: Text(
    //                                   snapshot.data![index].EquipmentName!
    //                                       .toUpperCase(),
    //                                   style: GoogleFonts.montserrat(
    //                                       fontSize: 20,
    //                                       fontWeight: FontWeight.bold),
    //                                 ),
    //                               ),
    //                               const Spacer(),
    //                               Icon(
    //                                 Icons.local_fire_department_rounded,
    //                                 color: Colors.red,
    //                               ),
    //                             ],
    //                           ),
    //                         ),
    //                         Divider(
    //                           thickness: 2,
    //                           color: Colors.grey[400],
    //                         ),
    //                         SizedBox(height: 10),
    //                         Padding(
    //                           padding: const EdgeInsets.all(10),
    //                           child: Text(
    //                             'Score Guide'.toUpperCase(),
    //                             style: GoogleFonts.montserrat(
    //                               fontWeight: FontWeight.bold,
    //                             ),
    //                           ),
    //                         ),
    //                         Container(
    //                           child: ListTile(
    //                             leading: Icon(
    //                               Icons.circle,
    //                               color: Colors.green,
    //                             ),
    //                             title: Text(
    //                               snapshot.data![index].Good!.toUpperCase(),
    //                               style: GoogleFonts.montserrat(),
    //                             ),
    //                           ),
    //                         ),
    //                         SizedBox(height: 10),
    //                         Container(
    //                           child: ListTile(
    //                             leading: Icon(
    //                               Icons.circle,
    //                               color: Colors.yellow,
    //                             ),
    //                             title: Text(
    //                               snapshot.data![index].Warning!.toUpperCase(),
    //                               style: GoogleFonts.montserrat(),
    //                             ),
    //                           ),
    //                         ),
    //                         SizedBox(height: 10),
    //                         Container(
    //                           child: ListTile(
    //                             leading: Icon(
    //                               Icons.circle,
    //                               color: Colors.red,
    //                             ),
    //                             title: Text(
    //                               snapshot.data![index].Bad!.toUpperCase(),
    //                               style: GoogleFonts.montserrat(),
    //                             ),
    //                           ),
    //                         ),
    //                         SizedBox(height: 10),
    //                         Divider(
    //                           thickness: 2,
    //                           color: Colors.grey[400],
    //                         ),
    //                         Container(
    //                           width: double.infinity,
    //                           child: ElevatedButton.icon(
    //                             onPressed: () {
    //                               showModalBottomSheet(
    //                                 context: context,
    //                                 shape: const RoundedRectangleBorder(
    //                                   borderRadius: BorderRadius.vertical(
    //                                     top: Radius.circular(50),
    //                                   ),
    //                                 ),
    //                                 builder: (context) {
    //                                   return SizedBox(
    //                                     height:
    //                                         MediaQuery.of(context).size.height,
    //                                     child: Column(
    //                                       crossAxisAlignment:
    //                                           CrossAxisAlignment.start,
    //                                       mainAxisSize: MainAxisSize.min,
    //                                       children: <Widget>[
    //                                         const SizedBox(
    //                                           height: 5,
    //                                         ),
    //                                         Center(
    //                                           child: Container(
    //                                             width: 250,
    //                                             padding:
    //                                                 const EdgeInsets.all(5.0),
    //                                             decoration: BoxDecoration(
    //                                               color: Colors.blueGrey,
    //                                               borderRadius:
    //                                                   BorderRadius.circular(30),
    //                                             ),
    //                                           ),
    //                                         ),
    //                                         Padding(
    //                                           padding:
    //                                               const EdgeInsets.all(10.0),
    //                                           child: ListTile(
    //                                             leading: const Icon(
    //                                               Icons
    //                                                   .local_fire_department_rounded,
    //                                               color: Colors.red,
    //                                               size: 50,
    //                                             ),
    //                                             title: Center(
    //                                               child: Text(
    //                                                 'Choose Inspection Type',
    //                                                 style: GoogleFonts.roboto(
    //                                                   fontWeight:
    //                                                       FontWeight.w500,
    //                                                   fontSize: 27,
    //                                                 ),
    //                                               ),
    //                                             ),
    //                                             trailing: const Icon(
    //                                               Icons.qr_code_scanner_rounded,
    //                                               color: Colors.blue,
    //                                               size: 50,
    //                                             ),
    //                                           ),
    //                                         ),
    //                                         Divider(
    //                                           thickness: 2,
    //                                           color: Colors.grey[400],
    //                                         ),
    //                                         Row(
    //                                           children: [
    //                                             Expanded(
    //                                               child: ListTile(
    //                                                 leading: const Icon(
    //                                                   Icons.adjust,
    //                                                   size: 36,
    //                                                   color: Colors.deepPurple,
    //                                                 ),
    //                                                 title: TextButton(
    //                                                   onPressed: () {
    //                                                     Navigator.pop(context);
    //                                                     // Navigator.push(
    //                                                     //   context,
    //                                                     //   MaterialPageRoute(
    //                                                     //     builder: (context) =>
    //                                                     //         MonthlyInspection(
    //                                                     //       snapshot.data![0]
    //                                                     //           .TagNumber
    //                                                     //           .toString(),
    //                                                     //       'Daily',
    //                                                     //       snapshot.data![0]
    //                                                     //           .TotalScore!,
    //                                                     //     ),
    //                                                     //   ),
    //                                                     // );
    //                                                     // Navigator.push(
    //                                                     //   context,
    //                                                     //   MaterialPageRoute(
    //                                                     //     builder: (context) =>
    //                                                     //         DailyInspection(
    //                                                     //             'Daily',
    //                                                     //             snapshot
    //                                                     //                 .data![0]
    //                                                     //                 .TotalScore!,
    //                                                     //             Cookie),
    //                                                     //   ),
    //                                                     // );
    //                                                   },
    //                                                   child: Row(
    //                                                     crossAxisAlignment:
    //                                                         CrossAxisAlignment
    //                                                             .start,
    //                                                     children: [
    //                                                       Text(
    //                                                         'Daily Inspection',
    //                                                         style: GoogleFonts
    //                                                             .roboto(
    //                                                           fontWeight:
    //                                                               FontWeight
    //                                                                   .w300,
    //                                                           fontSize: 20,
    //                                                           color:
    //                                                               Colors.black,
    //                                                         ),
    //                                                       ),
    //                                                     ],
    //                                                   ),
    //                                                 ),
    //                                               ),
    //                                             ),
    //                                           ],
    //                                         ),
    //                                         const Padding(
    //                                           padding: EdgeInsets.only(
    //                                             left: 20,
    //                                             right: 20,
    //                                             bottom: 0,
    //                                           ),
    //                                           child: Divider(),
    //                                         ),
    //                                         Row(
    //                                           children: [
    //                                             Expanded(
    //                                               child: ListTile(
    //                                                 leading: const Icon(
    //                                                   Icons.adjust,
    //                                                   size: 36,
    //                                                   color: Colors.deepPurple,
    //                                                 ),
    //                                                 title: TextButton(
    //                                                   onPressed: () {
    //                                                     // Navigator.push(
    //                                                     //   context,
    //                                                     //   MaterialPageRoute(
    //                                                     //     builder: (context) =>
    //                                                     //         MonthlyInspection(
    //                                                     //       snapshot.data![0]
    //                                                     //           .TagNumber
    //                                                     //           .toString(),
    //                                                     //       'Weekly',
    //                                                     //       snapshot.data![0]
    //                                                     //           .TotalScore!,
    //                                                     //     ),
    //                                                     //   ),
    //                                                     // );
    //                                                     // Navigator.push(
    //                                                     //   context,
    //                                                     //   MaterialPageRoute(
    //                                                     //     builder: (context) =>
    //                                                     //         DailyInspection(
    //                                                     //             'Weekly',
    //                                                     //             snapshot
    //                                                     //                 .data![0]
    //                                                     //                 .TotalScore!,
    //                                                     //             Cookie),
    //                                                     //   ),
    //                                                     // );
    //                                                   },
    //                                                   child: Row(
    //                                                     crossAxisAlignment:
    //                                                         CrossAxisAlignment
    //                                                             .start,
    //                                                     children: [
    //                                                       Text(
    //                                                         'Weekly Inspection',
    //                                                         style: GoogleFonts
    //                                                             .roboto(
    //                                                           fontWeight:
    //                                                               FontWeight
    //                                                                   .w300,
    //                                                           fontSize: 20,
    //                                                           color:
    //                                                               Colors.black,
    //                                                         ),
    //                                                       ),
    //                                                     ],
    //                                                   ),
    //                                                 ),
    //                                               ),
    //                                             ),
    //                                           ],
    //                                         ),
    //                                         const Padding(
    //                                           padding: EdgeInsets.only(
    //                                             left: 20,
    //                                             right: 20,
    //                                             bottom: 0,
    //                                           ),
    //                                           child: Divider(),
    //                                         ),
    //                                         Row(
    //                                           children: [
    //                                             Expanded(
    //                                               child: ListTile(
    //                                                 leading: const Icon(
    //                                                   Icons.adjust,
    //                                                   size: 36,
    //                                                   color: Colors.deepPurple,
    //                                                 ),
    //                                                 title: TextButton(
    //                                                   onPressed: () {
    //                                                     // Navigator.push(
    //                                                     //   context,
    //                                                     //   MaterialPageRoute(
    //                                                     //     builder: (context) =>
    //                                                     //         MonthlyInspection(
    //                                                     //       snapshot.data![0]
    //                                                     //           .TagNumber
    //                                                     //           .toString(),
    //                                                     //       'Monthly',
    //                                                     //       snapshot.data![0]
    //                                                     //           .TotalScore!,
    //                                                     //     ),
    //                                                     //   ),
    //                                                     // );
    //                                                     // Navigator.push(
    //                                                     //   context,
    //                                                     //   MaterialPageRoute(
    //                                                     //     builder: (context) =>
    //                                                     //         DailyInspection(
    //                                                     //             'Monthly',
    //                                                     //             snapshot
    //                                                     //                 .data![0]
    //                                                     //                 .TotalScore!,
    //                                                     //             Cookie),
    //                                                     //   ),
    //                                                     // );
    //                                                   },
    //                                                   child: Row(
    //                                                     crossAxisAlignment:
    //                                                         CrossAxisAlignment
    //                                                             .start,
    //                                                     children: [
    //                                                       Text(
    //                                                         'Monthly Inspection',
    //                                                         style: GoogleFonts
    //                                                             .roboto(
    //                                                           fontWeight:
    //                                                               FontWeight
    //                                                                   .w300,
    //                                                           fontSize: 20,
    //                                                           color:
    //                                                               Colors.black,
    //                                                         ),
    //                                                       ),
    //                                                     ],
    //                                                   ),
    //                                                 ),
    //                                               ),
    //                                             ),
    //                                           ],
    //                                         ),
    //                                         const Padding(
    //                                           padding: EdgeInsets.only(
    //                                             left: 20,
    //                                             right: 20,
    //                                             bottom: 0,
    //                                           ),
    //                                           child: Divider(),
    //                                         ),
    //                                         Row(
    //                                           children: [
    //                                             Expanded(
    //                                               child: ListTile(
    //                                                 leading: const Icon(
    //                                                   Icons.adjust,
    //                                                   size: 36,
    //                                                   color: Colors.deepPurple,
    //                                                 ),
    //                                                 title: TextButton(
    //                                                   onPressed: () {
    //                                                     // Navigator.push(
    //                                                     //   context,
    //                                                     //   MaterialPageRoute(
    //                                                     //     builder: (context) =>
    //                                                     //         DailyInspection(
    //                                                     //             'Yearly',
    //                                                     //             snapshot
    //                                                     //                 .data![0]
    //                                                     //                 .TotalScore!,
    //                                                     //             Cookie),
    //                                                     //   ),
    //                                                     // );
    //                                                   },
    //                                                   child: Row(
    //                                                     crossAxisAlignment:
    //                                                         CrossAxisAlignment
    //                                                             .start,
    //                                                     children: [
    //                                                       Text(
    //                                                         'Yearly Inspection',
    //                                                         style: GoogleFonts
    //                                                             .roboto(
    //                                                           fontWeight:
    //                                                               FontWeight
    //                                                                   .w300,
    //                                                           fontSize: 20,
    //                                                           color:
    //                                                               Colors.black,
    //                                                         ),
    //                                                       ),
    //                                                     ],
    //                                                   ),
    //                                                 ),
    //                                               ),
    //                                             ),
    //                                           ],
    //                                         ),
    //                                         Divider(
    //                                           thickness: 2,
    //                                           color: Colors.grey[400],
    //                                         ),
    //                                       ],
    //                                     ),
    //                                   );
    //                                   // return
    //                                 },
    //                               );
    //                             },
    //                             icon: Icon(Icons.qr_code_scanner_outlined),
    //                             label: Text(
    //                               'See Detail Information',
    //                               style: GoogleFonts.montserrat(),
    //                             ),
    //                           ),
    //                         )
    //                       ],
    //                     )
    //                   ],
    //                 ),
    //               );
    //             },
    //           );
    //         }
    //         return Center(child: CircularProgressIndicator());
    //       },
    //     ),
    //   ),
    // );
    // Container(
    //   child: Card(
    //     elevation: 0,
    //     shape: RoundedRectangleBorder(
    //       borderRadius: BorderRadius.circular(20),
    //     ),
    //     color: Color.fromARGB(242, 255, 255, 255),
    //     child: Padding(
    //       padding: const EdgeInsets.all(16.0),
    //       child: SingleChildScrollView(
    //         // Wrap the card's content with SingleChildScrollView
    //         child: Column(
    //           crossAxisAlignment: CrossAxisAlignment.start,
    //           children: [
    //             Row(
    //               mainAxisAlignment: MainAxisAlignment.center,
    //               children: [
    //                 CircleAvatar(
    //                   child: Icon(
    //                     Icons.calendar_view_day_rounded,
    //                     color: Color.fromARGB(255, 2, 95, 164),
    //                   ),
    //                   backgroundColor: Colors.white10.withOpacity(0),
    //                 ),
    //                 SizedBox(width: 10),
    //                 FittedBox(
    //                   child: Text(
    //                     "daily report".toUpperCase(),
    //                     style: GoogleFonts.montserrat(
    //                       fontWeight: FontWeight.normal,
    //                     ),
    //                   ),
    //                 ),
    //               ],
    //             ),
    //             Row(
    //               children: [
    //                 Expanded(
    //                   child: Container(
    //                     alignment: Alignment.topLeft,
    //                     padding: EdgeInsets.all(8.0),
    //                     decoration: BoxDecoration(
    //                         border: Border.all(width: 0.5),
    //                         borderRadius: BorderRadius.circular(20)),
    //                     child: ListView.builder(
    //                       physics:
    //                           NeverScrollableScrollPhysics(), // Disable ListView's scrolling
    //                       shrinkWrap: true,
    //                       itemCount: numberOfItems,
    //                       itemBuilder: (BuildContext context, int index) {
    //                         // Replace this with your item content
    //                         return ListTile(
    //                           title: Text('Daily Report is Under Development'),
    //                         );
    //                       },
    //                     ),
    //                   ),
    //                 ),
    //               ],
    //             ),
    //           ],
    //         ),
    //       ),
    //     ),
    //   ),
    // );
  }
}
