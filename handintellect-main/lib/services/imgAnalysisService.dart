// services/image_analysis_service.dart
import 'dart:convert';
import 'dart:io';
import 'package:http/http.dart' as http;
import 'package:http_parser/http_parser.dart';
import 'package:path/path.dart' as p;
import 'package:mime/mime.dart';

class ImageAnalysisService {
  static const String _baseUrl = 'http://10.0.2.2:5000/api/image-analysis';

  Future<String> analyzeImageWithPrompt({
    required File image,
    required String prompt,
  }) async {
    final request =
        http.MultipartRequest('POST', Uri.parse('$_baseUrl/analyze-image'));

    request.fields['prompt'] = prompt;

    request.files.add(await http.MultipartFile.fromPath(
      'image',
      image.path,
      contentType: MediaType('image', 'jpeg'),
    ));

    final response = await request.send();
    final body = await response.stream.bytesToString();

    if (response.statusCode == 200) {
      return jsonDecode(body)['result'];
    }
    throw Exception('Failed to analyze image: ${jsonDecode(body)['error']}');
  }
}
