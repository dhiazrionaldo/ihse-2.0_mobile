import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:percent_indicator/linear_percent_indicator.dart';
import '../../../config/dashboard/api_dashboard.dart';
import '../../../model/ihse_summary.dart';
import 'package:syncfusion_flutter_charts/charts.dart';

class FireEquipmentSummaryWidget extends StatelessWidget {
  final DashboardServices _dashboardServices = DashboardServices();

  @override
  Widget build(BuildContext context) {
    return FutureBuilder(
      future: _dashboardServices.getTotalSummary(),
      builder: (context, snapshot) {
        // List<EquipmentChartModel> chartEquipment = snapshot.data ?? [];
        List<IhseSummaryChartModel> chartSummary = snapshot.data ?? [];
        final _tooltipBehavior = TooltipBehavior(enable: true);
        if (snapshot.connectionState == ConnectionState.waiting) {
          return Center(child: CircularProgressIndicator());
        } else if (snapshot.hasError) {
          return Text('Error: ${snapshot.error}');
        } else if (snapshot.hasData) {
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
                              Icons.local_fire_department_rounded,
                              color: Colors.redAccent,
                            ),
                            backgroundColor: Colors.white10.withOpacity(0),
                          ),
                          SizedBox(width: 10),
                          FittedBox(
                            child: Text(
                              "Fire Equipment Summary".toUpperCase(),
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
                            child: Column(
                              children: [
                                Stack(
                                  children: [
                                    SfCircularChart(
                                      title: ChartTitle(
                                          text: 'Total Score'.toUpperCase(),
                                          textStyle: GoogleFonts.montserrat()),
                                      tooltipBehavior: _tooltipBehavior,
                                      series: <CircularSeries<
                                          IhseSummaryChartModel, String>>[
                                        RadialBarSeries(
                                          dataSource: chartSummary,
                                          maximumValue: 100,
                                          xValueMapper:
                                              (IhseSummaryChartModel data, _) =>
                                                  data.CategoryName,
                                          yValueMapper:
                                              (IhseSummaryChartModel data, _) =>
                                                  data.Score,
                                          dataLabelMapper:
                                              (IhseSummaryChartModel data, _) =>
                                                  data.Score.toString(),
                                          pointColorMapper: (datum, index) =>
                                              Theme.of(context)
                                                  .colorScheme
                                                  .primary,
                                          enableTooltip: true,
                                        )
                                      ],
                                    ),
                                    Positioned(
                                      left: 0,
                                      top: 30,
                                      right: 0,
                                      bottom: 0,
                                      child: Center(
                                        child: Text(
                                          '${chartSummary[0].Score}%', // Replace with your label text
                                          style: GoogleFonts.montserrat(
                                              fontWeight: FontWeight.w600,
                                              fontSize: 20),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                          Expanded(
                            child: Column(
                              children: [
                                FutureBuilder(
                                  future:
                                      _dashboardServices.getEquipmentColor(),
                                  builder: (context, snapshot) {
                                    final equipmentColor = snapshot.data;

                                    if (snapshot.connectionState ==
                                        ConnectionState.waiting) {
                                      return Center(
                                          child: CircularProgressIndicator());
                                    } else if (snapshot.hasError) {
                                      return Text('Error: ${snapshot.error}');
                                    } else if (snapshot.hasData) {
                                      return Column(
                                        children: [
                                          Padding(
                                            padding: const EdgeInsets.all(8.0),
                                            child: Align(
                                              alignment: Alignment.topLeft,
                                              child: FittedBox(
                                                child: Text(
                                                  'Green'.toUpperCase(),
                                                  style: GoogleFonts.montserrat(
                                                      fontWeight:
                                                          FontWeight.w400),
                                                ),
                                              ),
                                            ),
                                          ),
                                          LinearPercentIndicator(
                                            percent: equipmentColor!.Green /
                                                equipmentColor.Total,
                                            lineHeight: 16.0,
                                            backgroundColor: Colors.grey,
                                            progressColor: Colors.green,
                                            center: Text(
                                              '${equipmentColor.Green} / ${equipmentColor.Total}'
                                                  .toUpperCase(),
                                              style: GoogleFonts.montserrat(
                                                  fontWeight: FontWeight.bold),
                                            ),
                                            barRadius:
                                                const Radius.circular(16),
                                          ),
                                          SizedBox(height: 10),
                                          Padding(
                                            padding: const EdgeInsets.all(8.0),
                                            child: Align(
                                              alignment: Alignment.topLeft,
                                              child: FittedBox(
                                                child: Text(
                                                  'Yellow'.toUpperCase(),
                                                  style: GoogleFonts.montserrat(
                                                      fontWeight:
                                                          FontWeight.w400),
                                                ),
                                              ),
                                            ),
                                          ),
                                          LinearPercentIndicator(
                                            percent: equipmentColor.Yellow /
                                                equipmentColor.Total,
                                            lineHeight: 16.0,
                                            backgroundColor: Colors.grey,
                                            progressColor: Colors.yellow,
                                            center: Text(
                                              '${equipmentColor.Yellow} / ${equipmentColor.Total}'
                                                  .toUpperCase(),
                                              style: GoogleFonts.montserrat(
                                                  fontWeight: FontWeight.bold),
                                            ),
                                            barRadius:
                                                const Radius.circular(16),
                                          ),
                                          SizedBox(height: 10),
                                          Padding(
                                            padding: const EdgeInsets.all(8.0),
                                            child: Align(
                                              alignment: Alignment.topLeft,
                                              child: FittedBox(
                                                child: Text(
                                                  'Red'.toUpperCase(),
                                                  style: GoogleFonts.montserrat(
                                                      fontWeight:
                                                          FontWeight.w400),
                                                ),
                                              ),
                                            ),
                                          ),
                                          LinearPercentIndicator(
                                            percent: equipmentColor.Red /
                                                equipmentColor.Total,
                                            lineHeight: 16.0,
                                            backgroundColor: Colors.grey,
                                            progressColor: Theme.of(context)
                                                .colorScheme
                                                .error,
                                            center: Text(
                                              '${equipmentColor.Red} / ${equipmentColor.Total}'
                                                  .toUpperCase(),
                                              style: GoogleFonts.montserrat(
                                                  fontWeight: FontWeight.bold),
                                            ),
                                            barRadius:
                                                const Radius.circular(16),
                                          ),
                                        ],
                                      );
                                    }
                                    return Text('Cookies: N/A');
                                  },
                                ),
                              ],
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
