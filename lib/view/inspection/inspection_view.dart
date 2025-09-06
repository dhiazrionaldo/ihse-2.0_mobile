import 'package:flutter/material.dart';
import '/view/widget/inspection/SECE/sece_home.dart';
import '/view/widget/inspection/fire_equipment/fire_equipment_home.dart';

class InspectionView extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: Theme.of(context).colorScheme.primary,
          title: Center(
            child: Image.asset(
              'assets/ihse2.0_ico/topbar_ico.png',
              fit: BoxFit.contain,
              height: 72,
            ),
          ),
          bottom: TabBar(
            isScrollable: true,
            labelColor: Colors.cyan,
            unselectedLabelColor: Colors.white,
            tabs: [
              Tab(
                text: 'Fire Equipment Readiness'.toUpperCase(),
                icon: Icon(Icons.local_fire_department_rounded),
              ),
              Tab(
                text: 'SECE Readiness'.toUpperCase(),
                icon: Icon(Icons.warning_rounded),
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
              FireEquipmentHomeWidget(),
              SECEHomeWidget(),
            ],
          ),
        ),
      ),
    );
  }
}
