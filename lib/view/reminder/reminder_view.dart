import 'package:flutter/material.dart';
import '/config/localStorage.dart';

class ReminderView extends StatelessWidget {
  final LocalStorage _localStorage = LocalStorage();

  @override
  Widget build(BuildContext context) {
    return Container(
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'Welcome to the Reminder Screen!',
              style: TextStyle(fontSize: 18),
            ),
            SizedBox(height: 20),
            // if (_localStorage.getLocalStorage() != null)
            //   Text(
            //     'Cookies: ${_localStorage.cookie}',
            //     style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            //   ),
            FutureBuilder(
              future: _localStorage.getLocalStorage(),
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return CircularProgressIndicator();
                } else if (snapshot.hasError) {
                  return Text('Error: ${snapshot.error}');
                } else if (snapshot.hasData) {
                  final cookie = snapshot.data as String?;
                  return Text(
                    'Cookies: ${cookie ?? "N/A"}',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  );
                } else {
                  return Text('Cookies: N/A');
                }
              },
            ),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                // Perform any action you want on the home screen
              },
              child: Text('Perform Action'),
            ),
          ],
        ),
      ),
    );
  }
}
