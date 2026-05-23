import 'dart:ffi';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:handintellect/modules/chatBot/chatBot.dart';

import '../../app/constants/colors.dart';

class MoreAssitanceChatScreen extends StatelessWidget {
  final String analysis;
  final List<dynamic> precautions;
  final String symptoms;
  final String sufferingTime;
  final String lastMeal;
  final String age;
  final String extractedText;
  const MoreAssitanceChatScreen({
    super.key,
    required this.analysis,
    required this.extractedText,
    required this.precautions,
    required this.symptoms,
    required this.sufferingTime,
    required this.lastMeal,
    required this.age,
  });
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFF11151C),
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
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildExtractedText(extractedText),
                const SizedBox(height: 10),
                _buildConditionOptions(),
                const SizedBox(height: 9),
                _buildAssistantSection(analysis, precautions),
                const SizedBox(height: 40),
              ],
            ),
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
          onPressed: () {
            Navigator.push(
                context, MaterialPageRoute(builder: (context) => ChatScreen(condition: symptoms,)));
          },
          backgroundColor: AppColors.buttonColorLight,
          icon: Icon(
            Icons.chat,
            color: Colors.white,
          ),
          label: Text(
            "Chat",
            style: GoogleFonts.outfit(
              color: Colors.white,
              fontSize: 16.sp,
            ),
          )),
    );
  }

  Widget _buildAppTitle() {
    return Center(
      child: RichText(
        text: const TextSpan(
          children: [
            TextSpan(
              text: 'Hand',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            TextSpan(
              text: 'intellect',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Color(0xff1757FF),
              ),
            ),
            TextSpan(
              text: ' AI',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildExtractedText(String extractedText) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Extracted Text -',
          style:
              GoogleFonts.outfit(color: AppColors.textColor2, fontSize: 16.sp),
        ),
        SizedBox(height: 10.h),
        Container(
          width: double.infinity,
          height: 68.h,
          padding: EdgeInsets.all(15.r),
          decoration: BoxDecoration(
            color: AppColors.buttonColorDark,
            borderRadius: BorderRadius.circular(6.r),
          ),
          child: Text(
            extractedText,
            overflow: TextOverflow.ellipsis,
            style: GoogleFonts.outfit(
              color: AppColors.textColor2.withOpacity(0.4),
              fontSize: 14.sp,
              fontWeight: FontWeight.w400,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildConditionOptions() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Your Condition -',
          style:
              GoogleFonts.outfit(color: AppColors.textColor2, fontSize: 16.sp),
        ),
        SizedBox(height: 10.h),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          // children: [symptoms, sufferingTime, lastMeal, age]
          //     .map((text) => _conditionButton(text))
          //     .toList(),
          children: [
            _conditionButton("Symptoms:\n $symptoms"),
            _conditionButton("Time:\n $sufferingTime"),
            _conditionButton("lastMeal:\n $lastMeal"),
            _conditionButton("Age:\n $age")
          ],
        ),
      ],
    );
  }

  Widget _conditionButton(String text) {
    return Padding(
      padding: EdgeInsets.all(2.r),
      child: Container(
        width: 85.w,
        height: 70.h,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: AppColors.buttonColorDark,
          borderRadius: BorderRadius.circular(6.r),
        ),
        child: Padding(
          padding: EdgeInsets.all(7.0.r),
          child: Text(
            text,
            textAlign: TextAlign.center,
            style: GoogleFonts.outfit(
                color: AppColors.textColor2.withOpacity(0.4), fontSize: 14),
          ),
        ),
      ),
    );
  }

  Widget _buildAssistantSection(String analysis, List<dynamic> precautions) {
    return Container(
      width: double.infinity,
      // height: 395.h,
      padding: EdgeInsets.all(16.r),
      decoration: BoxDecoration(
        color: AppColors.buttonColorDark,
        border: Border.all(color: AppColors.textColor1),
        borderRadius: BorderRadius.circular(6.r),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _subSectionTitle('Analysis -'),
          SizedBox(height: 6.h),
          Text(
            analysis,
            style: GoogleFonts.outfit(color: AppColors.textColor2),
          ),
          Divider(
            color: AppColors.textColor2.withOpacity(0.4),
          ),
          _subSectionTitle('Precautions -'),
          SizedBox(
            height: 6.h,
          ),
          _buildPrecautionList(precautions),
        ],
      ),
    );
  }

  Widget _subSectionTitle(String title) {
    return Text(
      title,
      style: GoogleFonts.outfit(
        color: AppColors.textColor2,
        fontWeight: FontWeight.w500,
        fontSize: 16.sp,
      ),
    );
  }

  Widget _buildPrecautionList(List<dynamic> resultData) {
    return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: resultData
            .map((precaution) => Text(
                  precaution,
                  style: GoogleFonts.outfit(color: Colors.white),
                ))
            .toList());
  }

  Widget _precautionItem(String text) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 0),
      child: Row(
        children: [
          Icon(Icons.circle, size: 6, color: Colors.blueAccent),
          SizedBox(width: 8),
          Text(text, style: GoogleFonts.outfit(color: AppColors.textColor2)),
        ],
      ),
    );
  }
}
