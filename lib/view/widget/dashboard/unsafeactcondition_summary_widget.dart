import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../model/unsafeactcondition_summary_chart.dart';
import '../../../config/dashboard/api_dashboard.dart';
import 'package:percent_indicator/linear_percent_indicator.dart';

class UnsafeActConditionSummaryWidget extends StatelessWidget {
  final DashboardServices _dashboardServices = DashboardServices();

  @override
  Widget build(BuildContext context) {
    return FutureBuilder(
      future: _dashboardServices.getUnsafeActConditionSummary(),
      builder: (context, snapshot) {
        // List<EquipmentChartModel> chartEquipment = snapshot.data ?? [];
        // List<IncidentSummaryModel> chartSummary = snapshot.data ?? [];
        if (snapshot.connectionState == ConnectionState.waiting) {
          return Center(child: CircularProgressIndicator());
        } else if (snapshot.hasError) {
          return Text('Error: ${snapshot.error}');
        } else if (snapshot.hasData) {
          List<UnsafeActConditionSummaryModel> summary = snapshot.data ?? [];
          return Column(
            crossAxisAlignment: CrossAxisAlignment.stretch, // Added
            children: [
              Card(
                elevation: 0,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
                color: Color.fromARGB(242, 255, 255, 255),
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start, // Added
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          CircleAvatar(
                            child: Icon(
                              Icons.front_hand_outlined,
                              color: Theme.of(context).colorScheme.primary,
                            ),
                            backgroundColor: Colors.white10.withOpacity(0),
                          ),
                          SizedBox(width: 10),
                          FittedBox(
                            child: Text(
                              "Unsafe Act/Condition Summary".toUpperCase(),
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
                              child: Column(
                                children: [
                                  Text(
                                    'Closed'.toUpperCase(),
                                    style: GoogleFonts.montserrat(
                                        fontWeight: FontWeight.bold),
                                  ),
                                  SizedBox(height: 10),
                                  ...summary.map((data) {
                                    double close = double.parse(data.Closed!);
                                    double total = double.parse(data.Total!);
                                    return Column(
                                      children: [
                                        Container(
                                          alignment: Alignment.topLeft,
                                          child: Text(
                                            data.Terminal!,
                                            style: GoogleFonts.montserrat(),
                                          ),
                                        ),
                                        SizedBox(height: 8),
                                        LinearPercentIndicator(
                                          percent: close / total,
                                          lineHeight: 16.0,
                                          backgroundColor: Colors.grey,
                                          progressColor: Theme.of(context)
                                              .colorScheme
                                              .primary,
                                          center: Text(
                                            '${close.toInt()} / ${total.toInt()}'
                                                .toUpperCase(),
                                            style: GoogleFonts.montserrat(
                                                fontWeight: FontWeight.bold),
                                          ),
                                          barRadius: const Radius.circular(16),
                                        )
                                      ],
                                    );
                                  })
                                ],
                              ),
                            ),
                          ),
                          SizedBox(width: 8),
                          Expanded(
                            child: Container(
                              alignment: Alignment.topLeft,
                              padding: EdgeInsets.all(8.0),
                              decoration: BoxDecoration(
                                  border: Border.all(width: 0.5),
                                  borderRadius: BorderRadius.circular(20)),
                              child: Column(
                                children: [
                                  Text(
                                    'In Progress'.toUpperCase(),
                                    style: GoogleFonts.montserrat(
                                        fontWeight: FontWeight.bold),
                                  ),
                                  SizedBox(height: 10),
                                  ...summary.map((data) {
                                    double inProgress =
                                        double.parse(data.InProgress!);
                                    double total = double.parse(data.Total!);
                                    return Column(
                                      children: [
                                        Container(
                                          alignment: Alignment.topLeft,
                                          child: Text(
                                            data.Terminal!,
                                            style: GoogleFonts.montserrat(),
                                          ),
                                        ),
                                        SizedBox(height: 8),
                                        LinearPercentIndicator(
                                          percent: inProgress / total,
                                          lineHeight: 16.0,
                                          backgroundColor: Colors.grey,
                                          progressColor: Theme.of(context)
                                              .colorScheme
                                              .primary,
                                          center: Text(
                                            '${inProgress.toInt()} / ${total.toInt()}'
                                                .toUpperCase(),
                                            style: GoogleFonts.montserrat(
                                                fontWeight: FontWeight.bold),
                                          ),
                                          barRadius: const Radius.circular(16),
                                        )
                                      ],
                                    );
                                  })
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ],
          );
        } else {
          return Text('Cookies: N/A');
        }
      },
    );
  }
}
