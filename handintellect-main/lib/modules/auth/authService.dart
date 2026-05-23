
import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';



class AuthService{
  //The Auth API
  static const String baseUrl = "http://10.0.2.2:5000/api/auth";


  //Signup function
  Future<void> signup(String name, String email,  String password)async{
    
    final response = await http.post(Uri.parse('${baseUrl}/signup'), headers: {'Content-Type': 'application/json'}, body: jsonEncode({'name': name, 'email': email, 'password': password}));

    if(response.statusCode == 201){
      debugPrint('SUCCESSFUL SIGNUP');
      final data = jsonDecode(response.body);
      await _saveToken(data['token']);
    }else{
      throw Exception('Signup failed!');
    }
  }


  //login function
  Future<void> login(String email, String password)async{
    final response = await http.post(
      Uri.parse('${baseUrl}/login'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({'email': email, 'password': password}),
    );


    if(response.statusCode == 200){
      final data = jsonDecode(response.body);
      await _saveToken(data['token']);
    }else{
      throw Exception('Login Failed');
    }
  }


  Future<void> _saveToken(String token) async{
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('auth_token', token);
  }


  Future<String?> getToken() async{
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString('auth_token');
  }


  Future<void> logout() async{
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('auth_token');
  }  
}