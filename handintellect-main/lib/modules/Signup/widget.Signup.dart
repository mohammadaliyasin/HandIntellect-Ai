




import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:handintellect/app/constants/colors.dart';

class CustomTextFormField extends StatelessWidget {
  final controller;
  final validator;
  final String hintText;
  const CustomTextFormField({required this.hintText, required this.controller, required this.validator, super.key});

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      ///obscureText: obscureText,
      controller: controller,
      validator: validator,
      style: GoogleFonts.outfit(color: AppColors.textColor2),
      decoration: InputDecoration(
        hintText: hintText,
        hintStyle: GoogleFonts.outfit(
            color: AppColors.textColor2.withOpacity(0.4),
            fontSize: 14.sp,
            fontWeight: FontWeight.w400),
        filled: true,
        fillColor: AppColors.buttonColorDark,
        border: OutlineInputBorder(
          borderSide: BorderSide.none,
          borderRadius: BorderRadius.circular(4.r),
        ),
      ),
    );
    ;
  }
}