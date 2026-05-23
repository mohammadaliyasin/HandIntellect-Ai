import 'dart:convert';
import 'dart:io';
import 'package:http/http.dart' as http;
import 'package:http_parser/http_parser.dart';
import 'package:path/path.dart' as p;
import 'package:mime/mime.dart';

class ImageService {
  static const String _baseUrl = 'http://10.0.2.2:5000/api/ocr/scan';

  Future<String?> extractText(File image) async {
    try {
      final mimeType = lookupMimeType(image.path);
      final request = http.MultipartRequest('POST', Uri.parse(_baseUrl));

      request.files.add(await http.MultipartFile.fromBytes(
        'image', // Confirm the correct field name here
        await image.readAsBytes(),
        filename: p.basename(image.path),
        contentType: mimeType != null ? MediaType.parse(mimeType) : null,
      ));

      final response = await request.send();
      final res = await http.Response.fromStream(response);
      print('Response Status: ${response.statusCode}');
      print('Response Body: ${res.body}');

      if (response.statusCode == 200) {
        final data = json.decode(res.body);
        return data['text'];
      } else {
        print('Server Error: ${res.body}');
        return null;
      }
    } catch (e) {
      print('Request Error: $e');
      return null;
    }
  }
}
