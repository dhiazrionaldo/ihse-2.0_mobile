import 'dart:convert';
import 'package:http/http.dart' as http;
import '../../../config/api_config.dart';
import '../../../config/localStorage.dart';
import '../../../model/equipment_chart.dart';
import '../../../model/tagno_list.dart';

class FireEquipmentServices {
  final http.Client _client = http.Client();
  final LocalStorage _localStorage = LocalStorage();

  Future<List<EquipmentChartModel>> getEquipment() async {
    try {
      final cookie = await _localStorage.getLocalStorage();

      final response = await _client.get(
        Uri.parse(
            '${ApiConfig.baseUrl}/api/FireEquipment/GetFireEquipmentChart'),
        headers: {'Content-Type': 'application/json', 'Cookie': cookie},
      );

      final List result = jsonDecode(response.body);
      if (response.statusCode == 200) {
        return result.map((e) => EquipmentChartModel.fromJson(e)).toList();
      } else {
        return result.map((e) => EquipmentChartModel.fromJson(e)).toList();
      }
    } catch (e) {
      throw Exception('Error: $e');
    }
  }

  Future<List<TagNoModel>> getTagNo(String? equipment) async {
    try {
      final cookie = await _localStorage.getLocalStorage();

      final response = await _client.get(
        Uri.parse(
            '${ApiConfig.baseUrl}/api/FireEquipment/GetEquipmentListByNameForDropdown/' +
                equipment!),
        headers: {'Content-Type': 'application/json', 'Cookie': cookie},
      );

      if (response.statusCode == 200) {
        final List result = jsonDecode(response.body);

        return result.map((e) => TagNoModel.fromJson(e)).toList();
      } else {
        throw Exception('Failed to load data !');
      }
    } catch (e) {
      throw Exception('Error: $e');
    }
  }
}
