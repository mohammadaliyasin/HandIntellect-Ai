import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class MoreAssitanceService {
  static const String _baseUrl =
      'http://10.0.2.2:5000/api/analyze/moreAssistance';

  Future<Map<String, dynamic>?> moreAssitance(String medicine, String condition,
      String age, String duration, String gender, String lastMeal) async {
    try {
      final response = await http.post(Uri.parse(_baseUrl),
          headers: {'Content-Type': 'application/json'},
          body: jsonEncode({
            'medicine': medicine,
            'condition': condition,
            'age': age,
            'duration': duration,
            'gender': gender,
            'lastMeal': lastMeal,
          }));

      debugPrint("RESPONSE FROM ASSISTANCE SERVICE: ${response.body}");
      return jsonDecode(response.body);
    } catch (e) {
      debugPrint("ERROR CAUGHT ON MORE ASSISTANCE SERVICE: $e");
      return null;
    }
  }
}
