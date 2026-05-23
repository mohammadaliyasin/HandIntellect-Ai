// screens/scan_image_screen.dart
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:handintellect/Widgets/customButton.dart';
import 'package:handintellect/app/constants/colors.dart';
import 'package:handintellect/services/imgAnalysisService.dart';
import 'package:image_picker/image_picker.dart';

class ScanImageScreen extends StatefulWidget {
  final String condition;
  const ScanImageScreen({super.key, required this.condition});

  @override
  _ScanImageScreenState createState() => _ScanImageScreenState();
}

class _ScanImageScreenState extends State<ScanImageScreen> {
  final ImageAnalysisService _service = ImageAnalysisService();
  final ImagePicker _picker = ImagePicker();
  File? _selectedImage;
  String _analysisResult = '';
  bool _isLoading = false;

  Future<void> _pickImage() async {
    final image = await _picker.pickImage(source: ImageSource.gallery);
    if (image != null) {
      setState(() => _selectedImage = File(image.path));
    }
  }

  Future<void> _analyzeImage() async {
    if (_selectedImage == null) return;

    setState(() {
      _isLoading = true;
      _analysisResult = '';
    });

    try {
      final prompt =
          "Is it safe to eat the food item in the image when I am suffering with ${widget.condition}?";

      final result = await _service.analyzeImageWithPrompt(
        image: _selectedImage!,
        prompt: prompt,
      );

      setState(() => _analysisResult = result);
    } catch (e) {
      setState(() => _analysisResult = 'Error: $e');
    } finally {
      setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bgColor,
      appBar: AppBar(
        backgroundColor: AppColors.bgColor,
        iconTheme: const IconThemeData(color: Colors.white),
        title: Text(
          'Food Safety Scan',
          style: GoogleFonts.outfit(
            color: AppColors.textColor2,
          ),
        ),
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                children: [
                  Expanded(
                    child: SingleChildScrollView(
                      child: Column(
                        children: [
                          _buildImageSelector(),
                          const SizedBox(height: 20),
                          _buildAnalysisResult(),
                        ],
                      ),
                    ),
                  ),
                  _buildAnalyzeButton(),
                ],
              ),
            ),
    );
  }

  Widget _buildImageSelector() {
    return GestureDetector(
      onTap: _pickImage,
      child: Container(
        height: 200,
        decoration: BoxDecoration(
          color: AppColors.buttonColorDark,
          borderRadius: BorderRadius.circular(8),
        ),
        child: _selectedImage != null
            ? Image.file(_selectedImage!, fit: BoxFit.cover)
            : Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.fastfood,
                      size: 52.sp,
                      color: AppColors.textColor3,
                    ),
                    SizedBox(height: 12.h),
                    Text(
                      "Upload Food Image\nFrom Gallery",
                      textAlign: TextAlign.center,
                      style: GoogleFonts.outfit(
                        color: AppColors.textColor3,
                        fontSize: 16.sp,
                      ),
                    ),
                  ],
                ),
              ),
      ),
    );
  }

  Widget _buildAnalysisResult() {
    if (_analysisResult.isEmpty) return const SizedBox.shrink();
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.buttonColorDark,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(
        _analysisResult,
        style: GoogleFonts.outfit(
          color: Colors.white,
          fontSize: 16.sp,
        ),
      ),
    );
  }

  Widget _buildAnalyzeButton() {
    return CustomButton(
      text: "Scan Food Safety",
      width: double.infinity,
      onPressed: () {
        _isLoading ? null : _analyzeImage();
        debugPrint("Scan button pressed");
      },
      bdcolor: Colors.transparent,
      color: AppColors.buttonColorLight,
      textColor: AppColors.textColor2,
    );
  }
}
