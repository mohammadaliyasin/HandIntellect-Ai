import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:handintellect/Widgets/customButton.dart';
import 'package:handintellect/app/constants/colors.dart';
import 'package:handintellect/modules/Assistance2/screenAssistance2.dart';
import 'package:handintellect/services/moreAssitanceService.dart';

class MoreAssitanceScreen extends StatefulWidget {
  final String extractedText;
  const MoreAssitanceScreen({required this.extractedText, super.key});

  @override
  State<MoreAssitanceScreen> createState() => _MoreAssitanceScreenState();
}

class _MoreAssitanceScreenState extends State<MoreAssitanceScreen> {
  final _formKey = GlobalKey<FormState>();
  final _conditionController = TextEditingController();
  final _ageController = TextEditingController();
  final _durationController = TextEditingController();
  final _genderController = TextEditingController();
  final _mealController = TextEditingController();

  Map<String, dynamic>? _result;
  bool isLoading = false;

  Future<void> _analyze() async {
    if (!_formKey.currentState!.validate()) return;
    try {
      setState(() {
        isLoading = true;
      });

      _result = await MoreAssitanceService().moreAssitance(
          widget.extractedText,
          _conditionController.text.trim(),
          _ageController.text.trim(),
          _durationController.text.trim(),
          _genderController.text.trim(),
          _mealController.text.trim());

      setState(() {
        isLoading = false;
      });

      Navigator.push(
          context,
          MaterialPageRoute(
              builder: (context) => MoreAssitanceChatScreen(
                    analysis: _result?['analysis'],
                    precautions: _result?['precautions'],
                    symptoms: _conditionController.text,
                    lastMeal: _mealController.text,
                    age: _ageController.text,
                    sufferingTime: _durationController.text,
                    extractedText: widget.extractedText,


                  )));
    } catch (e) {
      setState(() {
        isLoading = false;
      });
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text('Analysis Failed: $e')));
    }
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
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
        child: SafeArea(
          child: Padding(
            padding: EdgeInsets.all(size.width * 0.03),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Extracted Text -',
                  style: GoogleFonts.outfit(
                    color: AppColors.textColor2,
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                SizedBox(height: size.height * 0.01),
                Container(
                  width: double.infinity,
                  height: size.height * 0.3,
                  decoration: BoxDecoration(
                    color: Color(0xff151A23),
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: Padding(
                    padding: EdgeInsets.all(size.width * 0.04),
                    child: Text(
                      widget.extractedText,
                      style: GoogleFonts.outfit(
                        color: AppColors.textColor2,
                        fontSize: 20.sp,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ),
                SizedBox(height: size.height * 0.02),
                Text(
                  'Explain Your Condition -',
                  style: GoogleFonts.outfit(
                    color: AppColors.textColor2,
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                Form(
                  key: _formKey,
                  child: Column(
                    children: [
                      SizedBox(height: size.height * 0.01),
                      TextFormFieldMoreAssistance(
                        hintText: 'Explain your condition',
                        controller: _conditionController,
                      ),
                      SizedBox(height: size.height * 0.015),
                      TextFormFieldMoreAssistance(
                        hintText: 'Time since suffering (in hours)',
                        controller: _durationController,
                        keyboardType: TextInputType.number,
                      ),
                      SizedBox(height: size.height * 0.015),
                      TextFormFieldMoreAssistance(
                        hintText: 'Enter time of last meal consumed',
                        controller: _mealController,
                      ),
                      SizedBox(height: size.height * 0.015),
                      TextFormFieldMoreAssistance(
                        hintText: 'Enter your age (in years)',
                        controller: _ageController,
                        keyboardType: TextInputType.number,
                      ),
                      SizedBox(height: size.height * 0.015),
                      TextFormFieldMoreAssistance(
                        hintText: 'Enter your gender',
                        controller: _genderController,
                      ),
                      SizedBox(height: size.height * 0.03),
                      CustomButton(
                        text: "Analyse",
                        width: double.infinity,
                        height: size.height * 0.07,
                        color: AppColors.buttonColorLight,
                        textColor: AppColors.textColor2,
                        onPressed: _analyze,
                        bdcolor: AppColors.buttonColorLight,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class TextFormFieldMoreAssistance extends StatelessWidget {
  final String hintText;
  final TextInputType keyboardType;
  final TextEditingController controller;
  const TextFormFieldMoreAssistance({
    super.key,
    required this.hintText,
    required this.controller,
    this.keyboardType = TextInputType.text,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      style: GoogleFonts.outfit(color: Colors.white),
      controller: controller,
      validator: (value) => value!.isEmpty ? 'Required field' : null,
      keyboardType: keyboardType,
      decoration: InputDecoration(
        hintText: hintText,
        hintStyle: GoogleFonts.outfit(
          color: Color(0xffffffff).withOpacity(0.4),
          fontSize: 16.sp,
          fontWeight: FontWeight.w400,
        ),
        filled: true,
        fillColor: Color(0xff151A23),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(6),
        ),
        enabledBorder: const OutlineInputBorder(
          borderSide: BorderSide(color: Color(0xff1757FF)),
        ),
        focusedBorder: OutlineInputBorder(
          borderSide: BorderSide(color: Color(0xff1757FF)),
        ),
      ),
    );
  }
}
