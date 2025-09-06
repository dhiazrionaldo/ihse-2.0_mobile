import 'package:flutter/material.dart';
import '/view/widget/dashboard/equipment_damage_summary_widget.dart';
import '/view/widget/dashboard/fire_equipment_widget.dart';
import '/view/widget/dashboard/incident_summary_widget.dart';
import '/view/widget/dashboard/terminal_summary_widget.dart';
import '/view/widget/dashboard/unsafeactcondition_summary_widget.dart';

class DashboardView extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(10),
        child: SingleChildScrollView(
          // Wrap with SingleChildScrollView
          child: Column(
            children: [
              TerminalSummaryWidget(),
              SizedBox(height: 8),
              FireEquipmentSummaryWidget(),
              SizedBox(height: 8),
              IncidentSummaryWidget(),
              SizedBox(height: 8),
              EquipmentDamageSummaryWidget(),
              SizedBox(height: 8),
              UnsafeActConditionSummaryWidget(),
            ],
          ),
        ),
      ),
    );
  }
}
