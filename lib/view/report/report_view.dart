import 'package:flutter/material.dart';
import '/view/widget/report/daily_report_widget.dart';
import '/view/widget/report/equipment_damage_report_widget.dart';
import '/view/widget/report/incident_report_widget.dart';
import '/view/widget/report/training_report_widget.dart';
import '/view/widget/report/unsafeactcondition_report_widget.dart';

class ReportView extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 5, // Number of tabs
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: Theme.of(context).colorScheme.primary,
          title: Center(
            child: Image.asset(
              'assets/ihse2.0_ico/topbar_ico.png',
              fit: BoxFit.contain,
              height: 72,
            ),
          ), // Add your preferred title
          bottom: TabBar(
            isScrollable: true, // Enable scrolling for tabs
            labelColor: Colors.cyan,
            unselectedLabelColor: Colors.white,
            tabs: [
              Tab(
                text: 'Daily Report'.toUpperCase(),
                icon: Icon(Icons.calendar_view_day_rounded),
              ),
              Tab(
                text: 'Training Report'.toUpperCase(),
                icon: Icon(Icons.transfer_within_a_station_rounded),
              ),
              Tab(
                text: 'Equipment Damage Report'.toUpperCase(),
                icon: Icon(Icons.fire_hydrant_alt_rounded),
              ),
              Tab(
                text: 'Incident Report'.toUpperCase(),
                icon: Icon(Icons.warning_rounded),
              ),
              Tab(
                text: 'Unsafe Act/Condition Report'.toUpperCase(),
                icon: Icon(Icons.front_hand_rounded),
              ),
            ],
          ),
        ),
        body: Container(
          decoration: BoxDecoration(
            image: DecorationImage(
              image: AssetImage('assets/Background.png'),
              fit: BoxFit.scaleDown,
              alignment: Alignment.topCenter,
            ),
            color: Color.fromARGB(255, 220, 220, 220),
          ),
          child: TabBarView(
            children: [
              DailyReportWidget(),
              TrainingReportWidget(),
              EquipmentDamageReportWidget(),
              IncidentReportWidget(),
              UnsafeActConditionReportWidget(),
            ],
          ),
        ),
      ),
    );
  }
}
