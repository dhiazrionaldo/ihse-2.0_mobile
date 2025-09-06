import 'dart:convert';
import '../../config/api_config.dart';
import 'package:http/http.dart' as http;
import '../../config/localStorage.dart';
import '../../model/equipment_chart.dart';
import '../../model/equipment_color_chart.dart';
import '../../model/equipment_damage_summary_chart.dart';
import '../../model/ihse_summary.dart';
import '../../model/incident_summary_chart.dart';
import '../../model/terminal_chart.dart';
import '../../model/unsafeactcondition_summary_chart.dart';

class DashboardServices {
  final http.Client _client = http.Client();
  final LocalStorage _localStorage = LocalStorage();

  Future<List<TerminalChartModel>> getTerminal() async {
    try {
      final cookie = await _localStorage.getLocalStorage();

      final response = await _client.get(
        Uri.parse('${ApiConfig.baseUrl}/api/FireEquipment/getChartEquipment'),
        headers: {'Content-Type': 'application/json', 'Cookie': cookie},
      );

      final List result = jsonDecode(response.body);
      if (response.statusCode == 200) {
        return result.map((e) => TerminalChartModel.fromJson(e)).toList();
      } else {
        return result.map((e) => TerminalChartModel.fromJson(e)).toList();
      }
    } catch (e) {
      throw Exception('Error: $e');
    }
  }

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

  Future<EquipmentColor> getEquipmentColor() async {
    try {
      final cookie = await _localStorage.getLocalStorage();

      final response = await _client.get(
        Uri.parse(
            '${ApiConfig.baseUrl}/api/FireEquipment/GetTotalInfoEquipment'),
        headers: {'Content-Type': 'application/json', 'Cookie': cookie},
      );

      final List result = jsonDecode(response.body);
      int Green = 0;
      int Yellow = 0;
      int Red = 0;
      int total = result.length;
      if (response.statusCode == 200) {
        for (final equipment in result) {
          if (equipment['Percentage'] > 80) {
            Green++;
          } else if (equipment['Percentage'] >= 60 &&
              equipment['Percentage'] <= 80) {
            Yellow++;
          } else {
            Red++;
          }
        }

        return EquipmentColor(
            Green: Green, Yellow: Yellow, Red: Red, Total: total);
      } else {
        return EquipmentColor(
            Green: Green, Yellow: Yellow, Red: Red, Total: total);
      }
    } catch (e) {
      throw Exception('Error: $e');
    }
  }

  Future<List<IhseSummaryChartModel>> getTotalSummary() async {
    final cookie = await _localStorage.getLocalStorage();

    try {
      final response = await _client.get(
        Uri.parse('${ApiConfig.baseUrl}/api/FireEquipment/getChartEquipment'),
        headers: {'Content-Type': 'application/json', 'Cookie': cookie},
      );

      final List result = jsonDecode(response.body);
      double sumScores = 0;
      int totalCount = result.length;

      if (response.statusCode == 200) {
        // Calculate the average score
        for (var data in result) {
          sumScores += data['Score'];
        }
        int averageScore = (sumScores / totalCount).toInt();

        // Create the summary entry with "Total" as CategoryName
        IhseSummaryChartModel summaryEntry = IhseSummaryChartModel(
          CategoryName: 'Total',
          Score: averageScore,
        );

        // Filter the data to exclude entries that are not equal to the average score
        List<IhseSummaryChartModel> summaryList = result
            .map((e) => IhseSummaryChartModel.fromJson(e))
            .where((item) => item.Score == averageScore)
            .toList();

        summaryList.add(summaryEntry);
        return summaryList;
      } else {
        // Create the summary entry with "Total" as CategoryName
        IhseSummaryChartModel summaryEntry = IhseSummaryChartModel(
          CategoryName: 'Total',
          Score: 0,
        );

        // Convert to IhseSummaryChartModel and add the summary entry
        List<IhseSummaryChartModel> summaryList =
            result.map((e) => IhseSummaryChartModel.fromJson(e)).toList();
        summaryList.add(summaryEntry);

        return summaryList;
      }
    } catch (e) {
      throw Exception('Error: $e');
    }
  }

  Future<List<IncidentSummaryModel>> getIncidentSummary() async {
    try {
      final cookie = await _localStorage.getLocalStorage();

      final response = await _client.get(
        Uri.parse('${ApiConfig.baseUrl}/api/FireEquipment/GetSummaryIncident'),
        headers: {'Content-Type': 'application/json', 'Cookie': cookie},
      );

      final List result = jsonDecode(response.body);
      if (response.statusCode == 200) {
        return result.map((e) => IncidentSummaryModel.fromJson(e)).toList();
      } else {
        return result.map((e) => IncidentSummaryModel.fromJson(e)).toList();
      }
    } catch (e) {
      throw Exception('Error: $e');
    }
  }

  Future<List<EquipmentDamageSummaryModel>> getEquipmentDamageSummary() async {
    try {
      final cookie = await _localStorage.getLocalStorage();

      final response = await _client.get(
        Uri.parse(
            '${ApiConfig.baseUrl}/api/FireEquipment/GetEquipmentDamageSummary'),
        headers: {'Content-Type': 'application/json', 'Cookie': cookie},
      );

      final List result = jsonDecode(response.body);
      if (response.statusCode == 200) {
        return result
            .map((e) => EquipmentDamageSummaryModel.fromJson(e))
            .toList();
      } else {
        return result
            .map((e) => EquipmentDamageSummaryModel.fromJson(e))
            .toList();
      }
    } catch (e) {
      throw Exception('Error: $e');
    }
  }

  Future<List<UnsafeActConditionSummaryModel>>
      getUnsafeActConditionSummary() async {
    try {
      final cookie = await _localStorage.getLocalStorage();

      final response = await _client.get(
        Uri.parse(
            '${ApiConfig.baseUrl}/api/FireEquipment/GetUnsafeActConditionSummary'),
        headers: {'Content-Type': 'application/json', 'Cookie': cookie},
      );

      final List result = jsonDecode(response.body);
      if (response.statusCode == 200) {
        return result
            .map((e) => UnsafeActConditionSummaryModel.fromJson(e))
            .toList();
      } else {
        return result
            .map((e) => UnsafeActConditionSummaryModel.fromJson(e))
            .toList();
      }
    } catch (e) {
      throw Exception('Error: $e');
    }
  }
}
