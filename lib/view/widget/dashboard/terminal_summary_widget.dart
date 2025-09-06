import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../config/dashboard/api_dashboard.dart';
import '../../../model/terminal_chart.dart';
import 'package:syncfusion_flutter_charts/charts.dart';

class TerminalSummaryWidget extends StatelessWidget {
  final DashboardServices _dashboardServices = DashboardServices();

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<List<TerminalChartModel>>(
        future: _dashboardServices.getTerminal(),
        builder: (context, snapshot) {
          List<TerminalChartModel> chartData = snapshot.data ?? [];
          final _tooltip = TooltipBehavior(enable: true);
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(child: CircularProgressIndicator());
          } else if (snapshot.hasError) {
            return Text(
              'Error: ${snapshot.error}',
              style: TextStyle(
                color: Colors.black,
              ),
            );
          } else if (snapshot.hasData) {
            return Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
                color: Color.fromARGB(242, 255, 255, 255),
              ),
              child: Card(
                elevation: 0,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
                color: Colors.transparent,
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        CircleAvatar(
                          child: Icon(
                            Icons.analytics_rounded,
                            color: Colors.cyan,
                          ),
                          backgroundColor: Colors.white10.withOpacity(0),
                        ),
                        SizedBox(width: 10),
                        FittedBox(
                          child: Text(
                            "Terminal Summary".toUpperCase(),
                            style: GoogleFonts.montserrat(
                              fontWeight: FontWeight.normal,
                            ),
                          ),
                        ),
                      ],
                    ),
                    Padding(
                      padding: const EdgeInsets.only(
                          left: 30, right: 30, bottom: 30, top: 40),
                    ),
                    SfCartesianChart(
                      primaryXAxis: CategoryAxis(),
                      primaryYAxis:
                          NumericAxis(minimum: 0, maximum: 100, interval: 10),
                      tooltipBehavior: _tooltip,
                      series: <ChartSeries<TerminalChartModel, String>>[
                        ColumnSeries<TerminalChartModel, String>(
                          dataSource: chartData,
                          xValueMapper: (TerminalChartModel data, _) =>
                              data.CategoryName,
                          yValueMapper: (TerminalChartModel data, _) =>
                              data.Score.toDouble(),
                          name: 'Score',
                          color: Theme.of(context).colorScheme.error,
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            );
          } else {
            return Center(child: CircularProgressIndicator());
          }
        });
  }
}
