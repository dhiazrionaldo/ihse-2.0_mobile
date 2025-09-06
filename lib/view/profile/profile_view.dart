import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../config/localStorage.dart';
import '../../view/login/login.dart';
import '../../view/widget/profile/profile_widget.dart';

class ProfileView extends StatelessWidget {
  final LocalStorage _localStorage = LocalStorage();

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(10),
        child: SingleChildScrollView(
          // Wrap with SingleChildScrollView
          child: Column(
            children: [
              ProfileWidget(),
              SizedBox(height: 20),
              ElevatedButton(
                onPressed: () {
                  // Perform any action you want on the home screen
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(builder: (context) => LoginView()),
                  );

                  _localStorage.clearLocalStorage();
                },
                child: Text(
                  'Sign Out'.toUpperCase(),
                  style: GoogleFonts.montserrat(),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
