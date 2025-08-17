import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:replica/home_model.dart';

class Repository {
  static String apiUrl = "http://localhost:3000/buildings";
  static String endpoint = "";

 Future<bool> saveBuilding(Building building) async {
    try {
      final jsonBody = jsonEncode(building.toJson());
      print("POST $apiUrl");
      print("Body: $jsonBody");

      final response = await http.post(
        Uri.parse(apiUrl),
        headers: {"Content-Type": "application/json"},
        body: jsonBody,
      );

      print("Response: ${response.statusCode} ${response.body}");

      return response.statusCode == 201;
    } catch (e) {
      print("Exception: $e");
      return false;
    }
  }


  Future<List<Building>> fetchBuilding() async {
    try {
      final response = await http.get(Uri.parse(apiUrl));
      if (response.statusCode == 200) {
        final List<dynamic> jsonData = jsonDecode(response.body);
        return jsonData.map((b) => Building.fromJson(b)).toList();
      }
      print("fetch error: ${response.statusCode}");
      return [];
    } catch (e) {
      print("exception:$e");
      return [];
    }
  }
}
