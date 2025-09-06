import 'package:flutter/material.dart';
import '/view/widget/inspection/fire_equipment/fire_equipment_home.dart';

class FireEquipmentView extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(10),
        child: SingleChildScrollView(
          // Wrap with SingleChildScrollView
          child: Column(
            children: [
              FireEquipmentHomeWidget(),
              SizedBox(height: 8),
            ],
          ),
        ),
      ),
    );
  }
}
