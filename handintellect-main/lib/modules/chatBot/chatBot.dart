import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:handintellect/app/constants/api_key.dart';
import 'package:handintellect/app/constants/colors.dart';
import 'package:handintellect/modules/ReportAnalysis/screenReportAnalysis.dart';
import 'package:handintellect/modules/scanImage/scanImage.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

class ChatScreen extends StatefulWidget {
  final String condition;
  const ChatScreen({super.key, required this.condition});

  @override
  _ChatScreenState createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  final TextEditingController _controller = TextEditingController();
  final ScrollController _scrollController = ScrollController();
  final List<Map<String, String>> _messages = [];
  final String apiKey = GeminiApiKey.api_key;
  bool _isLoading = false;

  Future<bool> _isMedicalQuestion(String message) async {
    try {
      final response = await http.post(
        Uri.parse(
            'https://generativelanguage.googleapis.com/v1beta/models/gemini-2.0-flash:generateContent?key=$apiKey'),
        headers: {'Content-Type': 'application/json'},
        body: json.encode({
          "contents": [
            {
              "parts": [
                {
                  "text":
                      "Analyze if this question is strictly about medical/health topics. "
                          "Reply ONLY with 'true' or 'false':\n\n$message"
                }
              ]
            }
          ]
        }),
      );

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        final responseText = data['candidates'][0]['content']['parts'][0]
                ['text']
            .toLowerCase()
            .trim();
        return responseText == 'true';
      }
      return false;
    } catch (e) {
      debugPrint('Medical check error: $e');
      return false;
    }
  }

  Future<void> _sendMessage(String message) async {
    if (message.isEmpty) return;

    FocusScope.of(context).unfocus();
    setState(() {
      _messages.add({'type': 'user', 'message': message});
      _isLoading = true;
    });

    try {
      final isMedical = await _isMedicalQuestion(message);
      if (!isMedical) {
        _addBotMessage(
            "❌ I specialize in medical topics only. Please ask health-related questions.");
        return;
      }

      final response = await http.post(
        Uri.parse(
            'https://generativelanguage.googleapis.com/v1beta/models/gemini-2.0-flash:generateContent?key=$apiKey'),
        headers: {'Content-Type': 'application/json'},
        body: json.encode({
          "contents": [
            {
              "parts": [
                {
                  "text": "You are a medical expert assistant. Provide concise, accurate medical information. "
                      "If a question is not medical-related, say so.\n\nUser: $message"
                }
              ]
            }
          ]
        }),
      );

      final data = json.decode(response.body);
      if (response.statusCode == 200) {
        _addBotMessage(data['candidates'][0]['content']['parts'][0]['text']);
      } else {
        _addBotMessage("❌ Error: Failed to get AI response");
      }
    } catch (error) {
      _addBotMessage("❌ Connection error. Please try again.");
      debugPrint('API error: $error');
    } finally {
      _scrollToBottom();
    }
  }

  void _addBotMessage(String message) {
    if (!mounted) return;
    setState(() {
      _messages.add({'type': 'bot', 'message': message});
      _isLoading = false;
      _controller.clear();
    });
  }

  void _scrollToBottom() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_scrollController.hasClients) {
        _scrollController.animateTo(
          _scrollController.position.maxScrollExtent,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOut,
        );
      }
    });
  }

  Widget _buildMessage(Map<String, String> message) {
    final isUser = message['type'] == 'user';
    return Container(
      alignment: isUser ? Alignment.centerRight : Alignment.centerLeft,
      margin: const EdgeInsets.symmetric(vertical: 6, horizontal: 12),
      child: Container(
        padding: const EdgeInsets.all(12),
        constraints:
            BoxConstraints(maxWidth: MediaQuery.of(context).size.width * 0.75),
        decoration: BoxDecoration(
          color: isUser
              ? const Color(0xff1757FF)
              : const Color.fromRGBO(255, 255, 255, 0.1),
          borderRadius: BorderRadius.circular(16),
        ),
        child: Text(
          message['message'] ?? '',
          style: GoogleFonts.outfit(fontSize: 16, color: Colors.white),
        ),
      ),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xff11151C),
      appBar: AppBar(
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
        iconTheme: const IconThemeData(color: Colors.white),
        backgroundColor: const Color(0xff11151C),
        actions: [
          IconButton(
              onPressed: () {
                Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (context) =>
                            ScanImageScreen(condition: widget.condition)));
              },
              icon: Icon(
                Icons.image,
                color: Colors.white,
              ))
        ],
      ),
      body: Column(
        children: [
          SizedBox(
            height: 14.h,
          ),
          Expanded(
            child: ListView.builder(
              controller: _scrollController,
              itemCount: _messages.length,
              itemBuilder: (_, index) => _buildMessage(_messages[index]),
            ),
          ),
          if (_isLoading)
            Padding(
              padding: EdgeInsets.all(8.h),
              child: CircularProgressIndicator(
                color: Color(0xff4361EE),
              ),
            ),
          Padding(
            padding: EdgeInsets.all(8.h),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _controller,
                    maxLines: null,
                    cursorColor: const Color(0xff4361EE),
                    style: const TextStyle(color: Colors.white),
                    decoration: InputDecoration(
                      hintText: 'Ask a medical question...',
                      hintStyle: GoogleFonts.outfit(
                        color: Color.fromRGBO(255, 255, 255, 0.6),
                      ),
                      filled: true,
                      fillColor: const Color(0xff151A23),
                      focusedBorder: OutlineInputBorder(
                        borderSide: const BorderSide(
                          color: Color(0xff1757FF),
                        ),
                        borderRadius: BorderRadius.circular(8.r),
                      ),
                      border: OutlineInputBorder(
                        borderSide: const BorderSide(
                          color: Color(0xff1757FF),
                        ),
                        borderRadius: BorderRadius.circular(8.r),
                      ),
                    ),
                  ),
                ),
                SizedBox(
                  width: 10.w,
                ),
                Container(
                  decoration: BoxDecoration(
                      color: AppColors.textColor1,
                      borderRadius: BorderRadius.circular(6.r)),
                  padding: EdgeInsets.all(4.h),
                  child: IconButton(
                    icon: const Icon(
                      Icons.send,
                      color: Colors.white,
                    ),
                    onPressed: () => _sendMessage(_controller.text.trim()),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
