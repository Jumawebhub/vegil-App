import 'dart:convert';
import 'package:flutter/cupertino.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:veebank/auth/login.dart';
import 'package:veebank/models/auth/login_res_model.dart';

class SharedService {
  static Future<bool> isLoggedIn() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.containsKey("login_details");
  }

  static Future<LoginResponseModel?> loginDetails() async {
    final prefs = await SharedPreferences.getInstance();
    String? loginDetailsStr = prefs.getString("login_details");

    if (loginDetailsStr != null) {
      return loginResponseJson(loginDetailsStr);
    }
    return null;
  }

  static Future<void> setLoginDetails(
    LoginResponseModel loginResponse,
  ) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString("login_details", jsonEncode(loginResponse.toJson()));
  }

  static Future<void> logout(BuildContext context) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove("login_details");
    Navigator.pushNamedAndRemoveUntil(
      context,
      LoginScreen.id,
      (route) => false,
    );
  }
}
