import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import '/config/login/api_login.dart';
import '../bottom_nav.dart';
// import 'package:ihse_mobile_2/view/bottom_nav.dart';

class LoginView extends StatefulWidget {
  @override
  _LoginViewState createState() => _LoginViewState();
}

class _LoginViewState extends State<LoginView> {
  final LoginService _loginService = LoginService();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  bool loading = false;

  @override
  Widget build(BuildContext context) {
    // final blue = Theme.of(context).colorScheme.primary;
    // final red = Theme.of(context).colorScheme.secondary;
    // final green = Theme.of(context).colorScheme.scrim;
    // final yellow = Theme.of(context).colorScheme.tertiary;

    return Scaffold(
      backgroundColor: Color.fromARGB(255, 220, 220, 220),
      body: Container(
        decoration: BoxDecoration(
          image: DecorationImage(
            image: AssetImage('assets/Background.png'),
            alignment: Alignment.topCenter,
          ),
        ),
        width: double.infinity,
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  decoration: BoxDecoration(
                    color: Colors.white,
                    border: Border.all(color: Colors.white),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(8),
                    child: TextField(
                      controller: _emailController,
                      autofocus: true,
                      decoration: InputDecoration(
                        border: InputBorder.none,
                        hintText: 'Email',
                        icon: Icon(Icons.email_rounded),
                      ),
                    ),
                  ),
                ),
                SizedBox(height: 20),
                Container(
                  decoration: BoxDecoration(
                    color: Colors.white,
                    border: Border.all(color: Colors.white),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(8),
                    child: TextField(
                      controller: _passwordController,
                      decoration: InputDecoration(
                        hintText: 'Password',
                        icon: Icon(Icons.lock),
                        border: InputBorder.none,
                      ),
                      obscureText: true,
                    ),
                  ),
                ),
                SizedBox(height: 20),
                ElevatedButton(
                  onPressed: _performLogin,
                  child: Text('Login'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void _performLogin() async {
    final String email = _emailController.text;
    final String password = _passwordController.text;

    try {
      showLoadingDialog(); // Show loading dialog

      var response = await _loginService.login(email, password);

      Navigator.pop(context); // Hide loading dialog

      if (response == 200) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => BottomNavigationBarView()),
        );
      } else if (response == 400) {
        AlertDialog alert = AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          content: Text(
            'Please Check your User & Password',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w300,
              color: Theme.of(context).colorScheme.secondary,
            ),
          ),
          icon: Icon(
            Icons.highlight_off,
            color: Theme.of(context).colorScheme.secondary,
            size: 60,
          ),
          title: Text(
            'Unable to Login',
            style: TextStyle(fontWeight: FontWeight.w500),
            textAlign: TextAlign.center,
          ),
        );
        showDialog(
          context: context,
          builder: (BuildContext context) {
            return alert;
          },
        );
      }
    } catch (e) {
      throw Exception('Login error: $e');
    }
  }

  // Show loading dialog
  void showLoadingDialog() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext context) {
        return Center(
          child: Container(
            width: 100,
            height: 100,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(10),
            ),
            child: SpinKitFadingCircle(
              color: Colors.blue,
              size: 50.0,
            ),
          ),
        );
      },
    );
  }
}
