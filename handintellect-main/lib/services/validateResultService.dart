import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class ValidateResultService {
  static const String _baseUrl = 'http://10.0.2.2:5000/api/validate';

  Future<Map<String, dynamic>?> validateResult(
      String extractedText, String conditionText) async {
    try {
      final response = await http.post(Uri.parse("${_baseUrl}/validateResult"),
          headers: {'Content-Type': 'application/json'},
          body: jsonEncode({
            'medicine': extractedText,
            'condition': conditionText,
          }));

      return jsonDecode(response.body);
    } catch (e) {
      debugPrint("ERROR CAUGHT ON VALIDATERESULT SERVICE: $e");
      return null;
    }
  }
}
