
import 'package:flutter/material.dart';
import 'package:handintellect/modules/auth/authService.dart';

class AuthProvider extends ChangeNotifier{

  final AuthService _authService = AuthService();

  String? _token;

  String? get token => _token;

  Future<void> autoLogin() async {
    _token = await _authService.getToken();
    notifyListeners();
  }

  Future<void> signup(String name, String email, String password) async {
    await _authService.signup(name, email, password);
    await autoLogin();
  }

  Future<void> login(String email, String password) async {
    await _authService.login(email, password);
    await autoLogin();
    debugPrint("PROVIDER LOGIN CALLED SUCCESSFULLY");
  }

  Future<void> logout() async{
    await _authService.logout();
    _token = null;
    notifyListeners();
  }

}