import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:handintellect/modules/Home/screenHome.dart';
import 'package:handintellect/modules/Login/screenLogin.dart';
import 'package:handintellect/modules/Signup/widget.Signup.dart';
import 'package:handintellect/modules/auth/authProvider.dart';
import 'package:provider/provider.dart';
import '../../Widgets/customButton.dart';
import '../../app/constants/colors.dart';

class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() => _ScreensignupState();
}

class _ScreensignupState extends State<SignupScreen> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  bool _isChecked = false;

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;

    debugPrint("VALIDATED AND CORRECT");

    try {
      await Provider.of<AuthProvider>(context, listen: false).signup(
          _nameController.text.trim(),
          _emailController.text.trim(),
          _passwordController.text.trim());
      debugPrint("SUCESSFULLY CREATED AN ACCOUNT - BACKEND");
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
              SizedBox(height: screenHeight * 0.04),
              Row(
                children: [
                  RichText(
                    text: TextSpan(
                      children: [
                        TextSpan(
                          text: 'SIGN',
                          style: GoogleFonts.outfit(
                            color: AppColors.textColor2,
                            fontSize: 44.sp,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        TextSpan(
                          text: 'UP',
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
                  'Enter details & create account',
                  style: GoogleFonts.outfit(
                    color: AppColors.textColor3.withOpacity(0.7),
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ),
              Form(
                key: _formKey,
                child: Column(
                  children: [
                    SizedBox(height: screenHeight * 0.01),
                    //Full Name Field
                    CustomTextFormField(
                        hintText: "Enter your full name",
                        controller: _nameController,
                        validator: (value) =>
                            value == null ? "Please enter a name" : null),
                    SizedBox(height: screenHeight * 0.015),

                    //Email Field
                    CustomTextFormField(
                      hintText: "Enter your email",
                      controller: _emailController,
                      validator: (value) =>
                          value!.contains('@') ? null : 'Invalid email',
                    ),
                    SizedBox(height: screenHeight * 0.015),

                    //Email Field
                    CustomTextFormField(
                      hintText: "Enter your password",
                      controller: _passwordController,
                      validator: (value) =>
                          value!.length >= 6 ? null : 'Password too short',
                    ),
                    SizedBox(height: screenHeight * 0.015),
                    Row(
                      children: [
                        Checkbox(
                          value: _isChecked,
                          onChanged: (bool? value) {
                            setState(() {
                              _isChecked = value ?? false;
                            });
                          },
                          activeColor: AppColors.textColor1,
                        ),
                        Expanded(
                          child: Text(
                            'By clicking this, you are agreeing to our terms and conditions and privacy policy.',
                            style: GoogleFonts.outfit(
                              color: AppColors.textColor2.withOpacity(0.6),
                            ),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: screenHeight * 0.01),

                    //Main Button
                    CustomButton(
                      text: "SignUp",
                      width: double.infinity,
                      height: screenHeight * 0.06,
                      color: AppColors.buttonColorLight,
                      textColor: AppColors.textColor2,
                      onPressed: (){
                        _submit();
                      },
                      bdcolor: AppColors.buttonColorLight,
                    ),
                  ],
                ),
              ),
              SizedBox(height: screenHeight * 0.06),
              Text(
                'Already have an account?',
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
                        builder: (context) => const LoginScreen()),
                  );
                },
                child: Text(
                  'Login Here!',
                  style: GoogleFonts.outfit(
                    color: AppColors.textColor1,
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
              SizedBox(height: screenHeight * 0.04),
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
