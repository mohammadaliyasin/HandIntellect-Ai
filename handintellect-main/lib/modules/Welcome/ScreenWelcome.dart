import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:handintellect/app/constants/colors.dart';
import 'package:handintellect/main.dart';

import '../../Widgets/customButton.dart';

class Screenwelcome extends StatelessWidget {
  const Screenwelcome({super.key});

  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    double screenHeight = MediaQuery.of(context).size.height;

    return Scaffold(
      backgroundColor: AppColors.bgColor,
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.symmetric(
              horizontal: screenWidth * 0.08, vertical: screenHeight * 0.1),
          child: Column(
            children: [
              Image.asset('images/Hi.png'),
              SizedBox(height: screenHeight * 0.03),
              RichText(
                textAlign: TextAlign.center,
                text: TextSpan(
                  children: [
                    TextSpan(
                      text: 'Hand',
                      style: GoogleFonts.outfit(
                        color: AppColors.textColor2,
                        fontSize: 44.sp,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    TextSpan(
                        text: 'intellect',
                        style: GoogleFonts.outfit(
                          color: AppColors.textColor1,
                          fontSize: 44.sp,
                          fontWeight: FontWeight.w500,
                        )),
                    TextSpan(
                      text: ' AI',
                      style: GoogleFonts.outfit(
                        color: AppColors.textColor2,
                        fontSize: 44.sp,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),
              Text(
                'Decoding Handwritten Chaos into Digital\nClarity with AI Precision',
                textAlign: TextAlign.center,
                style: GoogleFonts.outfit(
                  color: AppColors.textColor2.withOpacity(0.6),
                  fontSize: 16.sp,
                  fontWeight: FontWeight.w400,
                ),
              ),
              SizedBox(height: screenHeight * 0.14),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  _buildDivider(),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 8.0.w),
                    child: Text(
                      'Select an option',
                      style: GoogleFonts.outfit(
                        color: AppColors.textColor2.withOpacity(0.4),
                        fontSize: 18.sp,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                  ),
                  _buildDivider(),
                ],
              ),
              SizedBox(height: screenHeight * 0.01),
              CustomButton(
                text: "Login/Create Account",
                width: double.infinity,
                height: screenHeight * 0.06,
                color: AppColors.buttonColorLight,
                textColor: AppColors.textColor2,
                onPressed: () {
                  print("Button Pressed!");
                }, bdcolor:AppColors.buttonColorLight,
              ),
              SizedBox(height: screenHeight * 0.03),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  _buildDivider(),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 8.0.w),
                    child: Text(
                      'or',
                      style: GoogleFonts.outfit(
                        color: AppColors.textColor2.withOpacity(0.4),
                        fontSize: 18.sp,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                  ),
                  _buildDivider(),
                ],
              ),
              SizedBox(height: screenHeight * 0.02),
              CustomButton(
                text: "Continue as guest",
                width: double.infinity,
                height: screenHeight * 0.06,
                color: AppColors.buttonColorDark,
                textColor: AppColors.textColor2,
                onPressed: () {
                  print("Button Pressed!");
                }, bdcolor: AppColors.buttonColorDark,
              ),
              SizedBox(height: screenHeight * 0.09),
              Text(
                'Final Year 2025 Major Project',
                style: GoogleFonts.outfit(
                  color: AppColors.textColor2.withOpacity(0.2),
                  fontSize: 16.sp,
                  fontWeight: FontWeight.w400,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildDivider() {
    return Container(
      width: 85,
      height: 1,
      color: AppColors.textColor2.withOpacity(0.4),
    );
  }
}
