import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:handintellect/app/constants/colors.dart';
import 'package:handintellect/services/validateResultService.dart';

import '../../Widgets/customButton.dart';

class ValidateResultScreen extends StatefulWidget {
  final File selectedImage;
  final String extractedText;
  const ValidateResultScreen(
      {Key? key, required this.selectedImage, required this.extractedText})
      : super(key: key);

  @override
  State<ValidateResultScreen> createState() => _ValidateResultScreenState();
}

class _ValidateResultScreenState extends State<ValidateResultScreen> {
  final TextEditingController conditionController = TextEditingController();
  Map<String, dynamic>? _result;

  bool _isLoading = false;

  Future<void> _validateResult() async {
    try {
      if (conditionController.text.isEmpty) return;

      setState(() {
        _isLoading = true;
      });

      _result = await ValidateResultService().validateResult(
          widget.extractedText, conditionController.text.trim());

      setState(() {
        _isLoading = false;
      });

      debugPrint("MAP FROM VALIDATE RESULT:  $_result");
    } catch (e) {
      setState(() {
        _isLoading = false;
      });
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text('Validation Failed: $e')));
    }
  }

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;
    final screenWidth = MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor: const Color(0xff11151C),
      appBar: AppBar(
        iconTheme: const IconThemeData(color: Colors.white),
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
      body: SingleChildScrollView(
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: screenHeight * 0.02),
                Text(
                  'Uploaded Image -',
                  style: GoogleFonts.outfit(
                      fontSize: 18.sp,
                      fontWeight: FontWeight.w500,
                      color: AppColors.textColor2),
                ),
                SizedBox(height: screenHeight * 0.01),
                Container(
                  width: double.infinity,
                  height: screenHeight * 0.25,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(6.r),
                    color: const Color(0xff151A23),
                  ),
                  child: ClipRRect(
                      borderRadius: BorderRadius.circular(6.r),
                      child: Image.file(widget.selectedImage)),
                ),
                SizedBox(height: screenHeight * 0.02),
                _isLoading
                    ? Center(
                        child: CircularProgressIndicator(),
                      )
                    : _result == null
                        ? Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Enter prompt -',
                                style: GoogleFonts.outfit(
                                    fontSize: 16.sp,
                                    fontWeight: FontWeight.w500,
                                    color: AppColors.textColor2),
                              ),
                              SizedBox(height: screenHeight * 0.01),
                              Container(
                                width: double.infinity,
                                height: 250.h,
                                decoration: BoxDecoration(
                                  color: AppColors.buttonColorDark,
                                  borderRadius: BorderRadius.circular(8.r),
                                  border: Border.all(
                                    color: AppColors.buttonColorLight,
                                    width: 1.w,
                                  ),
                                ),
                                padding: EdgeInsets.all(12.r),
                                child: TextField(
                                  maxLines: null,
                                  expands: true,
                                  controller: conditionController,
                                  style: GoogleFonts.outfit(
                                    color: AppColors.textColor2,
                                    fontSize: 18.sp,
                                  ),
                                  decoration: InputDecoration(
                                    border: InputBorder.none,
                                    hintText: "Enter your text...",
                                    hintStyle: GoogleFonts.outfit(
                                      color: AppColors.textColor3,
                                    ),
                                  ),
                                ),
                              ),
                              SizedBox(height: screenHeight * 0.03),
                              CustomButton(
                                text: "Validate",
                                width: double.infinity,
                                height: screenHeight * 0.07,
                                color: AppColors.buttonColorLight,
                                textColor: AppColors.textColor2,
                                onPressed: _validateResult,
                                bdcolor: AppColors.buttonColorLight,
                              ),
                            ],
                          )
                        : Container(
                            child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [

                              Text(
                                "Score: ${_result!['verdict'].toString()}",
                                style: GoogleFonts.outfit(color: AppColors.buttonColorLight, fontSize: 20.sp),
                              ),
                              Text(
                                _result!['explanation'],
                                style: GoogleFonts.outfit(color: Colors.white, fontSize: 16.sp),
                              ),
                            ],
                          ))
              ],
            ),
          ),
        ),
      ),
    );
  }
}
