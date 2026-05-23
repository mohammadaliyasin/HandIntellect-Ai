import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:handintellect/app/constants/colors.dart';
import 'package:handintellect/modules/Home/functionHome.dart';
import 'package:handintellect/modules/Home/screen.resultHome.dart';
import 'package:handintellect/modules/ReportAnalysis/screenReportAnalysis.dart';
import 'package:handintellect/services/imageService.dart';
import 'package:image_picker/image_picker.dart';
import 'package:provider/provider.dart';
import 'dart:io';

import '../../Widgets/customButton.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  //For Image
  File? _selectedImage;
  String? _extractedText;
  bool _isLoading = false;

  Future<void> _processImage() async {
    if (_selectedImage == null) return;

    setState(() {
      _isLoading = true;
    });

    final text = await ImageService().extractText(_selectedImage!);

    debugPrint("TEXT RETURNED ${text ?? "Text is not readable"}");

    setState(() {
      _extractedText = text;
      _isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;

    return Scaffold(
      backgroundColor: AppColors.bgColor,
      appBar: AppBar(
        elevation: 0,
        backgroundColor: AppColors.bgColor,
        title: RichText(
          text: TextSpan(
            style: GoogleFonts.outfit(
              fontSize: 24.sp,
              fontWeight: FontWeight.w500,
              color: AppColors.textColor2,
            ),
            children: [
              const TextSpan(text: 'Hand'),
              TextSpan(
                text: 'intellect',
                style: GoogleFonts.outfit(
                    color: AppColors.textColor1, fontWeight: FontWeight.w500),
              ),
              const TextSpan(text: ' AI'),
            ],
          ),
        ),
        centerTitle: true,
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : SingleChildScrollView(
              child: Padding(
                padding: EdgeInsets.all(screenWidth * 0.04),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Select an option to upload image -',
                      style: GoogleFonts.outfit(
                        color: AppColors.textColor2,
                        fontSize: 16.sp,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    SizedBox(height: screenHeight * 0.02),
                    _selectedImage == null
                        ? Row(
                            children: [
                              _uploadButton(
                                icon: Icons.add_a_photo_outlined,
                                label: 'Take photo from\ncamera',
                                screenWidth: screenWidth,
                                onTap: () async {
                                  final image = await HomeProvider.pickedImage(
                                      ImageSource.camera);
                                  setState(() {
                                    _selectedImage = image;
                                  });
                                },
                              ),
                              SizedBox(width: screenWidth * 0.05),
                              _uploadButton(
                                  icon: Icons.add_photo_alternate_outlined,
                                  label: 'Upload photo from\n gallery',
                                  screenWidth: screenWidth,
                                  onTap: () async {
                                    final image =
                                        await HomeProvider.pickedImage(
                                            ImageSource.gallery);
                                    setState(() {
                                      _selectedImage = image;
                                    });
                                  }),
                            ],
                          )
                        : SizedBox(child: Image.file(_selectedImage!)),
                    SizedBox(height: screenHeight * 0.02),
                    CustomButton(
                      text: "Process Image",
                      width: double.infinity,
                      height: screenHeight * 0.07,
                      color: AppColors.buttonColorLight,
                      textColor: AppColors.textColor2,
                      onPressed: () async {
                        if (_selectedImage != null) {
                          try {
                            await _processImage();

                            // Navigate only after data is ready
                            if (_selectedImage != null &&
                                _extractedText != null) {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => ScreenResult(
                                    selectedImage: _selectedImage!,
                                    extractedText: _extractedText!,
                                  ),
                                ),
                              );
                            } else {
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                    content: Text("Failed to extract text")),
                              );
                            }
                          } catch (e) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                  content: Text("Error processing image: $e")),
                            );
                          }
                        } else {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                                content: Text("Please select an image first")),
                          );
                        }
                      },
                      bdcolor: AppColors.buttonColorLight,
                    ),
                    SizedBox(height: screenHeight * 0.015),
                    Text(
                      'Note: After you upload the picture it will be processed in real-time. This might take a few minutes. Patience is appreciated.',
                      style: GoogleFonts.outfit(
                        color: AppColors.textColor2.withOpacity(0.6.r),
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                    SizedBox(height: screenHeight * 0.01),
                    Divider(
                      color: Color(0xffC6C6C6).withOpacity(0.4),
                      thickness: 2,
                    ),
                    SizedBox(height: screenHeight * 0.01),
                    InkWell(
                      onTap: () {
                        Navigator.push(
                            context,
                            MaterialPageRoute(
                                builder: (context) => ImageAnalysisScreen()));
                      },
                      child: Container(
                          decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(6),
                              // color: AppColors.buttonColorLight,
                              border: Border.all(
                                color: AppColors.buttonColorLight,
                              )),
                          padding: EdgeInsets.all(14.h),
                          child: Row(children: [
                            Icon(
                              Icons.search,
                              color: AppColors.buttonColorLight,
                            ),
                            SizedBox(
                              width: 16.w,
                            ),
                            Text(
                              "Analyse my report",
                              style: GoogleFonts.outfit(
                                color: Colors.white,
                                fontSize: 16.sp,
                                fontWeight: FontWeight.w400,
                              ),
                            )
                          ])),
                    )
                  ],
                ),
              ),
            ),
    );
  }

  Widget _uploadButton({
    required IconData icon,
    required String label,
    required double screenWidth,
    required VoidCallback onTap,
    Color color = const Color(0xff151A23),
    Color iconColor = const Color(0xffFFFFFF),
    Color textColor = const Color(0xffFFFFFF),
  }) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          height: screenWidth * 0.4,
          width: screenWidth * 0.45,
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(6.r),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                icon,
                color: iconColor.withOpacity(0.4),
                size: screenWidth * 0.15,
              ),
              SizedBox(height: screenWidth * 0.02),
              Text(
                label,
                textAlign: TextAlign.center,
                style: GoogleFonts.outfit(
                  fontSize: screenWidth * 0.035,
                  fontWeight: FontWeight.w500,
                  color: textColor.withOpacity(0.4),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
