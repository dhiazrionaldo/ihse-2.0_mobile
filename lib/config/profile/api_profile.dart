import 'dart:convert';
import '../../config/api_config.dart';
import 'package:http/http.dart' as http;
import '../../config/localStorage.dart';
import '../../model/profile.dart';

class ProfileServices {
  final http.Client _client = http.Client();
  final LocalStorage _localStorage = LocalStorage();

  Future<List<ProfileModel>> getProfile() async {
    try {
      final cookie = await _localStorage.getLocalStorage();

      final response = await _client.get(
        Uri.parse('${ApiConfig.baseUrl}/api/masterSetting/GetUserProfile'),
        headers: {'Content-Type': 'application/json', 'Cookie': cookie},
      );

      final List result = jsonDecode(response.body);
      if (response.statusCode == 200) {
        return result.map((e) => ProfileModel.fromJson(e)).toList();
      } else {
        return result.map((e) => ProfileModel.fromJson(e)).toList();
      }
    } catch (e) {
      throw Exception('Error: $e');
    }
  }
}
