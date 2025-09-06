import 'package:flutter/material.dart';
import 'config/localStorage.dart';
import 'view/login/login.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    final LocalStorage _localStorage = LocalStorage();

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          tertiary: Color.fromARGB(255, 255, 233, 0),
          seedColor: Color.fromARGB(255, 255, 233, 0),
          primary: Color.fromARGB(255, 2, 95, 164),
          secondary: Color.fromARGB(255, 236, 0, 14),
          scrim: Color.fromARGB(255, 167, 191, 1),
          error: Color.fromARGB(255, 236, 0, 14),
        ),
        useMaterial3: true,
        fontFamily: 'Roboto',
      ),
      home: FutureBuilder<dynamic>(
        future: _localStorage
            .getLocalStorage(), // Replace String? with the actual type returned by getLocalStorage()
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            // If local storage value is being fetched, show a loading screen
            return CircularProgressIndicator();
          } else if (snapshot.hasError) {
            // If an error occurs while fetching local storage value
            _localStorage.clearLocalStorage();
            return LoginView();
          } else if (snapshot.hasData) {
            final localStorageValue = snapshot.data;

            if (localStorageValue == null) {
              // If local storage value is null, navigate to login page
              return LoginView(); // Replace with your actual login view
            } else {
              // If local storage value is not null, show the main content
              return LoginView(); // Replace with your actual content view
            }
          }
          _localStorage.clearLocalStorage();
          return LoginView();
        },
      ),
    );
  }
}
