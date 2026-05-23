import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:handintellect/app/constants/colors.dart';
import 'package:handintellect/modules/Assistance/screenAssistance.dart';
import 'package:handintellect/modules/Validate/screenValidate.dart';
import 'package:share_plus/share_plus.dart';

import '../../Widgets/customButton.dart';

class ScreenResult extends StatelessWidget {
  final File selectedImage;
  final String extractedText;
  ScreenResult(
      {required this.selectedImage, required this.extractedText, super.key});


  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;
    final screenWidth = MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor: AppColors.bgColor,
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
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.r),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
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
                  color: AppColors.buttonColorDark,
                ),
                child: ClipRRect(
                    borderRadius: BorderRadius.circular(6.r),
                    child: Image.file(selectedImage)),
              ),
              SizedBox(height: screenHeight * 0.02),
              Text(
                'Image Processing Result -',
                style: GoogleFonts.outfit(
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w500,
                    color: AppColors.textColor2),
              ),
              SizedBox(height: screenHeight * 0.01),
              Container(
                padding: EdgeInsets.all(16.r),
                width: double.infinity,
                height: screenHeight * 0.35,
                decoration: BoxDecoration(
                  color: const Color(0xff151A23),
                  borderRadius: BorderRadius.circular(6),
                ),
                child: Text(
                  extractedText,
                  
                  style: GoogleFonts.outfit(
                    fontSize: 20.sp,
                    color: AppColors.textColor2,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
              SizedBox(height: screenHeight * 0.02),
              CustomButton(
                text: "More Assistance",
                width: double.infinity,
                height: screenHeight * 0.07,
                color: AppColors.buttonColorLight,
                textColor: AppColors.textColor2,
                onPressed: () {
                  Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (context) => MoreAssitanceScreen(
                                  
                                  extractedText: extractedText)));
                },
                bdcolor: AppColors.buttonColorLight,
              ),
              SizedBox(height: screenHeight * 0.02),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  CustomButton(
                    text: "Validate Result",
                    width: screenWidth * 0.45,
                    height: screenHeight * 0.07,
                    color: AppColors.buttonColorDark,
                    textColor: AppColors.textColor2,
                    onPressed: () {
                      Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (context) => ValidateResultScreen(
                                  selectedImage: selectedImage,
                                  extractedText: extractedText)));
                    },
                    bdcolor: AppColors.textColor2.withOpacity(0.2),
                  ),
                  CustomButton(
                    text: "Quick Share",
                    width: screenWidth * 0.45,
                    height: screenHeight * 0.07,
                    color: AppColors.buttonColorDark,
                    textColor: AppColors.textColor2,
                    onPressed: () {
                      Share.share(extractedText);
                    },
                    bdcolor: AppColors.textColor2.withOpacity(0.2),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
