List<UserModel> usersFromJson(dynamic str) =>
    List<UserModel>.from((str).map((x) => UserModel.fromJson(x)));

class UserModel {
  UserModel({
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

  UserModel.fromJson(Map<String, dynamic> json)
      : phoneNumber = json['phoneNumber'],
        email = json['email'],
        name = json['name'],
        id = json['_id'],
        token = json['token'],
        balance = json['balance'],
        accountType = json['accountType'] ?? "";

  Map<String, dynamic> toJson() {
    final _data = <String, dynamic>{};
    _data['phoneNumber'] = phoneNumber;
    _data['email'] = email;
    _data['name'] = name;
    _data['_id'] = id;
    _data['token'] = token;
    _data['balance'] = balance;
    _data['accountType'] = accountType;
    return _data;
  }
}
