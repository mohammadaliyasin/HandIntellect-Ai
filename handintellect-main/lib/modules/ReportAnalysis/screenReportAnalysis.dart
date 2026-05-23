// screens/image_analysis_screen.dart
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:handintellect/Widgets/customButton.dart';
import 'package:handintellect/app/constants/colors.dart';
import 'package:handintellect/services/imgAnalysisService.dart';
import 'package:image_picker/image_picker.dart';

class ImageAnalysisScreen extends StatefulWidget {
  const ImageAnalysisScreen({super.key});

  @override
  _ImageAnalysisScreenState createState() => _ImageAnalysisScreenState();
}

class _ImageAnalysisScreenState extends State<ImageAnalysisScreen> {
  final ImageAnalysisService _service = ImageAnalysisService();
  final ImagePicker _picker = ImagePicker();
  File? _selectedImage;
  final TextEditingController _promptController = TextEditingController();
  String _analysisResult = '';
  bool _isLoading = false;

  Future<void> _pickImage() async {
    final image = await _picker.pickImage(source: ImageSource.gallery);
    if (image != null) {
      setState(() => _selectedImage = File(image.path));
    }
  }

  Future<void> _analyzeImage() async {
    if (_selectedImage == null || _promptController.text.isEmpty) return;

    setState(() {
      _isLoading = true;
      _analysisResult = '';
    });

    try {
      final result = await _service.analyzeImageWithPrompt(
        image: _selectedImage!,
        prompt: _promptController.text,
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
            'Report Analysis',
            style: GoogleFonts.outfit(
              color: AppColors.textColor2,
            ),
          )),
      body: _isLoading ? const Center(child: CircularProgressIndicator()) : Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    _buildImageSelector(),
                    const SizedBox(height: 20),
                    _buildPromptInput(),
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
                      Icons.image,
                      size: 52.sp,
                      color: AppColors.textColor3,
                    ),
                    SizedBox(
                      height: 12.h,
                    ),
                    Text(
                      "Add Report\nImage From Gallery",
                      textAlign: TextAlign.center,
                      style: GoogleFonts.outfit(
                        color: AppColors.textColor3,
                        fontSize: 16.sp,
                      ),
                    )
                  ],
                ),
              ),
      ),
    );
  }

  Widget _buildPromptInput() {
    return TextField(
      controller: _promptController,
      style: GoogleFonts.outfit(color: Colors.white),
      decoration: InputDecoration(
        focusedBorder: const OutlineInputBorder(
          borderSide: BorderSide(color: AppColors.checkboxColor),
        ),
        hintText: 'e.g. Analyse my report and tell me more about it.',
        border: const OutlineInputBorder(
            borderSide: BorderSide(color: AppColors.checkboxColor)),
      ),
      maxLines: 3,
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
      text: "Analyze Image",
      width: double.infinity,
      onPressed: () {
        _isLoading ? null : _analyzeImage();
        debugPrint("Button Pressed");
      },
      bdcolor: Colors.transparent,
      color: AppColors.buttonColorLight,
      textColor: AppColors.textColor2,
    );
  }
}
