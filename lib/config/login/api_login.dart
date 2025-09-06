import 'dart:convert';
import '../../config/api_config.dart';
import 'package:http/http.dart' as http;
import '../../view/login/login.dart';
import 'package:shared_preferences/shared_preferences.dart';

class LoginService {
  final http.Client _client = http.Client();

  login(String Email, String Password) async {
    final account = jsonEncode({'Email': Email, 'Password': Password});

    try {
      final response = await _client.post(
        Uri.parse('${ApiConfig.baseUrl}/api/Account/Login'),
        headers: {'Content-Type': 'application/json'},
        body: account,
      );

      if (response.statusCode == 200) {
        final String? rawCookie = response.headers['set-cookie'];

        if (rawCookie != null) {
          int index = rawCookie.indexOf(';');
          final String cookie =
              (index == -1) ? rawCookie : rawCookie.substring(0, index);

          getStoredCookies(cookie);

          return 200;
        }
      } else if (response.statusCode == 400) {
        // Return an empty string for cookies
        return 400;
      }
    } catch (e) {
      return LoginView();
    }
  }

  // Method to retrieve cookies from SharedPreferences
  getStoredCookies(String cookies) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();

    await prefs.setString('cookies', cookies);
  }
}
