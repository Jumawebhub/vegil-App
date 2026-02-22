import 'dart:convert';

RegisterResponseModel registerResponseJson(String str) =>
    RegisterResponseModel.fromJson(json.decode(str));

class RegisterResponseModel {
  RegisterResponseModel({
    required this.message,
    required this.data,
  });
  late final String? message;
  late final RegisterData? data;

  RegisterResponseModel.fromJson(Map<String, dynamic> json) {
    message = json['message'];
    data = json['data'] != null ? RegisterData.fromJson(json['data']) : null;
  }

  Map<String, dynamic> toJson() {
    final _data = <String, dynamic>{};
    _data['message'] = message;
    _data['data'] = data!.toJson();
    return _data;
  }
}

class RegisterData {
  RegisterData({
    required this.name,
    required this.phoneNumber,
    required this.email,
    required this.accountType,
    required this.balance,
    required this.id,
  });
  final String email;
  final String name;
  final String phoneNumber;
  final String accountType;
  final int balance;
  final String id;

  RegisterData.fromJson(Map<String, dynamic> json)
      : email = json['email'],
        name = json['name'],
        phoneNumber = json['phoneNumber'],
        balance = json['balance'],
        accountType = json['accountType'],
        id = json['id'];

  Map<String, dynamic> toJson() {
    final _data = <String, dynamic>{};
    _data['name'] = name;
    _data['phoneNumber'] = phoneNumber;
    _data['balance'] = balance;
    _data['accountType'] = accountType;
    _data['email'] = email;
    _data['id'] = id;
    return _data;
  }
}
