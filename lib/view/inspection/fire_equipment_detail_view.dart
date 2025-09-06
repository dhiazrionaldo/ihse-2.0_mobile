import 'package:flutter/material.dart';
import '/view/widget/inspection/fire_equipment/fire_equipment_detail.dart';

class FireEquipmentDetailView extends StatelessWidget {
  String equipment;
  FireEquipmentDetailView(this.equipment);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Padding(
          padding: const EdgeInsets.all(10),
          child: Image.asset(
            'assets/ihse2.0_ico/topbar_ico.png',
            fit: BoxFit.cover,
            height: 50,
          ),
        ),
        automaticallyImplyLeading: true,
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        // Wrap with SingleChildScrollView
        child: Container(
          decoration: BoxDecoration(
            image: DecorationImage(
              image: AssetImage('assets/Background.png'),
              fit: BoxFit.cover,
              alignment: Alignment.topCenter,
            ),
            color: Color.fromARGB(255, 220, 220, 220),
          ),
          child: Column(
            children: [
              FireEquipmentDetailWidget(equipment),
            ],
          ),
        ),
      ),
    );
  }
}
