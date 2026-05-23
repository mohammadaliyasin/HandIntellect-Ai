// ignore_for_file: file_names
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:handintellect/modules/Signup/screenSignup.dart';
import 'package:handintellect/modules/auth/authProvider.dart';
import 'package:provider/provider.dart';

import '../../Widgets/customButton.dart';
import '../../app/constants/colors.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;

    debugPrint("VALIDATED AND CORRECT");

    try {
      await Provider.of<AuthProvider>(context, listen: false)
          .login(_emailController.text.trim(), _passwordController.text.trim());
      Navigator.pushReplacementNamed(context, '/home');
    } catch (e) {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(e.toString())));
    }
  }

  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    double screenHeight = MediaQuery.of(context).size.height;

    return Scaffold(
      backgroundColor: const Color(0xff11151C),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.symmetric(
              horizontal: screenWidth * 0.08, vertical: screenHeight * 0.1),
          child: Column(
            children: [
              Image.asset('images/Hi.png'),
              SizedBox(height: screenHeight * 0.05),
              Row(
                children: [
                  RichText(
                    text: TextSpan(
                      children: [
                        TextSpan(
                          text: 'LOG',
                          style: GoogleFonts.outfit(
                            color: AppColors.textColor2,
                            fontSize: 44.sp,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        TextSpan(
                          text: 'IN',
                          style: GoogleFonts.outfit(
                            color: AppColors.textColor1,
                            fontSize: 44.sp,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  'Enter your details to login',
                  style: GoogleFonts.outfit(
                    color: AppColors.textColor3.withOpacity(0.7),
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ),
              SizedBox(height: screenHeight * 0.01),
              Form(
                key: _formKey,
                child: Column(
                  children: [
                    TextFormField(
                      controller: _emailController,
                      validator: (value) =>
                          value!.contains('@') ? null : 'Invalid email',
                      style: TextStyle(color: Colors.white),
                      decoration: InputDecoration(
                        hintText: 'Enter your email',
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
                    ),
                    SizedBox(height: screenHeight * 0.015),
                    TextFormField(
                      controller: _passwordController,
                      validator: (value) =>
                          value!.length >= 6 ? null : 'Password too short',
                      style: TextStyle(color: Colors.white),
                      obscureText: true,
                      decoration: InputDecoration(
                        hintText: 'Enter your password',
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
                    ),
                    SizedBox(height: screenHeight * 0.015),
                    Align(
                      alignment: Alignment.centerRight,
                      child: Text(
                        'Forgot Password?',
                        style: GoogleFonts.outfit(
                          color: AppColors.textColor1,
                          fontSize: 16.sp,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                    ),
                    SizedBox(height: screenHeight * 0.01),
                    CustomButton(
                      text: "Login",
                      width: double.infinity,
                      height: screenHeight * 0.06,
                      color: AppColors.buttonColorLight,
                      textColor: AppColors.textColor2,
                      onPressed: () {
                        _submit();
                      }, bdcolor: AppColors.buttonColorLight,
                    ),
                  ],
                ),
              ),
              SizedBox(height: screenHeight * 0.08),
              Text(
                'Don’t have an account?',
                style: GoogleFonts.outfit(
                  color: AppColors.textColor2.withOpacity(0.7),
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w400,
                ),
              ),
              GestureDetector(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (context) => const SignupScreen()),
                  );
                },
                child: Text(
                  'Create Account!',
                  style: GoogleFonts.outfit(
                    color: AppColors.textColor1,
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w500,
                  ),
                ),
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
}
