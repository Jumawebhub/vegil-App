import 'dart:convert';

LoginResponseModel loginResponseJson(String str) =>
    LoginResponseModel.fromJson(json.decode(str));

class LoginResponseModel {
  LoginResponseModel({
    required this.message,
    required this.data,
  });
  late final String message;
  late final LoginData data;

  LoginResponseModel.fromJson(Map<String, dynamic> json) {
    message = json['message'];
    data = LoginData.fromJson(json['data']);
  }

  Map<String, dynamic> toJson() {
    final _data = <String, dynamic>{};
    _data['message'] = message;
    _data['data'] = data.toJson();
    return _data;
  }
}

class LoginData {
  LoginData({
    required this.phoneNumber,
    required this.email,
    required this.name,
    required this.id,
    required this.token,
    required this.balance,
    required this.accountType,
  });
  final String phoneNumber;
  final String email;
  final String name;
  final String id;
  final String token;
  final int balance;
  final String accountType;

  LoginData.fromJson(Map<String, dynamic> json)
      : phoneNumber = json['phoneNumber'],
        email = json['email'],
        name = json['name'],
        id = json['id'],
        token = json['token'],
        balance = json['balance'],
        accountType = json['accountType'];

  Map<String, dynamic> toJson() {
    final _data = <String, dynamic>{};
    _data['phoneNumber'] = phoneNumber;
    _data['email'] = email;
    _data['name'] = name;
    _data['id'] = id;
    _data['token'] = token;
    _data['balance'] = balance;
    _data['accountType'] = accountType;

    return _data;
  }
}
