import 'package:flutter/material.dart';
import '/config/localStorage.dart';
import '/view/dashboard/dashboard_view.dart';
import '/view/inspection/inspection_view.dart';
import '/view/profile/profile_view.dart';
import '/view/reminder/reminder_view.dart';
import '/view/report/report_view.dart';

class BottomNavigationBarView extends StatefulWidget {
  @override
  _BottomNavigationBarViewState createState() =>
      _BottomNavigationBarViewState();
}

class _BottomNavigationBarViewState extends State<BottomNavigationBarView> {
  final LocalStorage _localStorage = LocalStorage();
  int _selectedIndex = 0;
  final List<Widget> _views = [
    DashboardView(),
    ReportView(),
    InspectionView(),
    ReminderView(),
    ProfileView(),
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  void dispose() {
    // Clean up resources when the widget is removed
    _localStorage.clearLocalStorage();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
          decoration: BoxDecoration(
            image: DecorationImage(
              image: AssetImage('assets/Background.png'),
              fit: BoxFit.fitWidth,
              alignment: Alignment.topCenter,
            ),
            color: Color.fromARGB(255, 220, 220, 220),
          ),
          child: _views[_selectedIndex]),
      bottomNavigationBar: BottomNavigationBar(
        items: const <BottomNavigationBarItem>[
          BottomNavigationBarItem(
            icon: Icon(
              Icons.dashboard,
              color: Color.fromARGB(255, 2, 95, 164),
            ),
            label: 'Dashboard',
          ),
          BottomNavigationBarItem(
            icon: Icon(
              Icons.description,
              color: Color.fromARGB(255, 2, 95, 164),
            ),
            label: 'Report',
          ),
          BottomNavigationBarItem(
            icon: Icon(
              Icons.qr_code_scanner,
              color: Color.fromARGB(255, 2, 95, 164),
            ),
            label: 'Inspection',
          ),
          BottomNavigationBarItem(
            icon: Icon(
              Icons.calendar_month,
              color: Color.fromARGB(255, 2, 95, 164),
            ),
            label: 'Reminder',
          ),
          BottomNavigationBarItem(
            icon: Icon(
              Icons.account_circle_rounded,
              color: Color.fromARGB(255, 2, 95, 164),
            ),
            label: 'Profile',
          ),
        ],
        currentIndex: _selectedIndex,
        onTap: _onItemTapped,
        selectedItemColor: Color.fromARGB(255, 2, 95, 164),
      ),
    );
  }
}
