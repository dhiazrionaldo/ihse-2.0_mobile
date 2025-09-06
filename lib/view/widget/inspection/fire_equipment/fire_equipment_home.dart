import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '/config/inspection/fire_equipment/fire_equipment_inspection.dart';
import '/model/equipment_chart.dart';
import '/view/inspection/fire_equipment_detail_view.dart';
import '/view/widget/inspection/fire_equipment/fire_equipment_detail.dart';
import 'package:percent_indicator/linear_percent_indicator.dart';

class FireEquipmentHomeWidget extends StatelessWidget {
  final FireEquipmentServices _fireEquipmentServices = FireEquipmentServices();
  @override
  Widget build(BuildContext context) {
    return FutureBuilder<List<EquipmentChartModel>>(
      future: _fireEquipmentServices.getEquipment(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return Center(child: CircularProgressIndicator());
        } else if (snapshot.hasError) {
          return Center(child: Text('Error: ${snapshot.error}'));
        } else if (snapshot.hasData) {
          return ListView.builder(
            physics: AlwaysScrollableScrollPhysics(),
            shrinkWrap: true,
            itemCount: snapshot.data!.length,
            itemBuilder: (context, index) {
              final total = snapshot.data![index].TotalPart! /
                  snapshot.data![index].TotalEquipment!;

              return Container(
                width: double.infinity,
                padding: const EdgeInsets.only(
                    bottom: 0, left: 32, right: 32, top: 32),
                decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(16),
                    color: Colors.white),
                margin: EdgeInsets.all(10),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            FittedBox(
                              child: Text(
                                snapshot.data![index].EquipmentName!
                                    .toUpperCase(),
                                style: GoogleFonts.montserrat(
                                    fontSize: 20, fontWeight: FontWeight.bold),
                              ),
                            ),
                            const Spacer(),
                            Icon(
                              Icons.local_fire_department_rounded,
                              color: Color.fromARGB(255, 236, 0, 14),
                            ),
                          ],
                        ),
                        SizedBox(height: 10),
                        FittedBox(
                          child: Text(
                            'Ready'.toUpperCase(),
                            style: GoogleFonts.montserrat(),
                          ),
                        ),
                        SizedBox(height: 10),
                        FittedBox(
                          child: Text(
                            '${snapshot.data![index].EquipmentReady} / ${snapshot.data![index].TotalEQList} ',
                            style: GoogleFonts.montserrat(
                                fontWeight: FontWeight.bold, fontSize: 20),
                          ),
                        ),
                        SizedBox(height: 20),
                        LinearPercentIndicator(
                          percent: total,
                          lineHeight: 20,
                          backgroundColor: Colors.grey,
                          progressColor: Color.fromARGB(255, 236, 0, 14),
                          center: Text(
                            '${snapshot.data![index].TotalPart} %'
                                .toUpperCase(),
                            style: GoogleFonts.montserrat(
                                fontWeight: FontWeight.bold,
                                color: Colors.white),
                          ),
                          barRadius: const Radius.circular(16),
                        ),
                        SizedBox(height: 35),
                        Container(
                          width: double.infinity,
                          child: ElevatedButton.icon(
                            style: ElevatedButton.styleFrom(
                                primary: Theme.of(context).colorScheme.primary),
                            onPressed: () {
                              Navigator.of(context).push(
                                MaterialPageRoute(
                                  builder: (context) => FireEquipmentDetailView(
                                      snapshot.data![index].EquipmentName!),
                                ),
                              );
                            },
                            icon: Icon(
                              Icons.document_scanner_outlined,
                              color: Colors.white,
                            ),
                            label: Text(
                              'More Detail'.toUpperCase(),
                              style:
                                  GoogleFonts.montserrat(color: Colors.white),
                            ),
                          ),
                        )
                      ],
                    )
                  ],
                ),
              );
            },
          );
        }
        return Center(child: CircularProgressIndicator());
      },
    );
  }
}
