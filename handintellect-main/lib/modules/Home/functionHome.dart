import 'dart:io';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

class HomeProvider {
 
  static final ImagePicker _picker = ImagePicker();

  static Future<File?> pickedImage(ImageSource source) async {
    final pickedFile = await _picker.pickImage(source: source, maxHeight: 800, maxWidth: 800, imageQuality: 85);
    
    return pickedFile !=null ? File(pickedFile.path) : null;
  }
}