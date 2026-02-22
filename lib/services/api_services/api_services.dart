import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:veebank/models/auth/login_req_model.dart';
import 'package:veebank/models/auth/login_res_model.dart';
import 'package:veebank/models/auth/register_req_model.dart';
import 'package:veebank/models/auth/register_res_model.dart';
import 'package:veebank/models/transactions/transaction_model.dart';
import 'package:veebank/models/users/user_model.dart';
import 'package:veebank/pages/home_page.dart';
import 'package:veebank/services/api_services/shared_services.dart';
import 'package:veebank/utilities/config.dart';

class APIService {
  static var client = http.Client();

  static Future<bool> login(
    LoginReqModel model,
  ) async {
    // Demo accounts for local testing
    if (model.phoneNumber == "08012345678" && model.password == "password") {
      await SharedService.setLoginDetails(
        LoginResponseModel(
          message: "Login Successful",
          data: LoginData(
            phoneNumber: "08012345678",
            email: "user@veebank.com",
            name: "Demo User",
            id: "user_1",
            token: "demo_token_user",
            balance: 10000,
            accountType: "Personal Account",
          ),
        ),
      );
      return true;
    }

    if (model.phoneNumber == "080admin" && model.password == "adminpass") {
      await SharedService.setLoginDetails(
        LoginResponseModel(
          message: "Login Successful",
          data: LoginData(
            phoneNumber: "080admin",
            email: "admin@veebank.com",
            name: "Demo Admin",
            id: "admin_1",
            token: "demo_token_admin",
            balance: 999999,
            accountType: "Business Account",
          ),
        ),
      );
      return true;
    }

    Map<String, String> requestHeaders = {
      'Content-Type': 'application/json',
    };

    var url = Uri.http(
      Config.apiURL,
      Config.loginAPI,
    );

    try {
      var response = await client.post(
        url,
        headers: requestHeaders,
        body: jsonEncode(model.toJson()),
      ).timeout(const Duration(seconds: 5));

      if (response.statusCode == 200) {
        await SharedService.setLoginDetails(
          loginResponseJson(
            response.body,
          ),
        );
        return true;
      }
    } catch (e) {
      print("API Login failed: $e. Falling back to local/mock.");
    }
    return false;
  }

  static Future<RegisterResponseModel> signup(
    RegisterReqModel model,
  ) async {
    Map<String, String> requestHeaders = {
      'Content-Type': 'application/json',
    };

    var url = Uri.http(
      Config.apiURL,
      Config.signupAPI,
    );

    var response = await client.post(
      url,
      headers: requestHeaders,
      body: jsonEncode(model.toJson()),
    );

    return registerResponseJson(
      response.body,
    );
  }

  static Future<bool> transfer(TransactionModel model) async {
    var loginDetails = await SharedService.loginDetails();
    if (loginDetails == null) return false;

    // Mock for demo tokens
    if (loginDetails.data.token.startsWith("demo_token")) {
      return true;
    }

    Map<String, String> requestHeaders = {
      'Content-Type': 'application/json',
      'Authorization': 'Bearer ${loginDetails.data.token}'
    };

    var url = Uri.http(
      Config.apiURL,
      Config.transferAPI,
    );

    try {
      var response = await client.post(
        url,
        headers: requestHeaders,
        body: jsonEncode(model.toJson()),
      ).timeout(const Duration(seconds: 5));

      if (response.statusCode == 200) {
        return true;
      }
    } catch (e) {
      print("Transfer API failed: $e");
    }
    return false;
  }

  static Future<bool> withdraw(TransactionModel model) async {
    var loginDetails = await SharedService.loginDetails();
    if (loginDetails == null) return false;

    // Mock for demo tokens
    if (loginDetails.data.token.startsWith("demo_token")) {
      return true;
    }

    Map<String, String> requestHeaders = {
      'Content-Type': 'application/json',
      'Authorization': 'Bearer ${loginDetails.data.token}'
    };

    var url = Uri.http(
      Config.apiURL,
      Config.withdrawAPI,
    );

    try {
      var response = await client.post(
        url,
        headers: requestHeaders,
        body: jsonEncode(model.toJson()),
      ).timeout(const Duration(seconds: 5));

      if (response.statusCode == 200) {
        return true;
      }
    } catch (e) {
      print("Withdraw API failed: $e");
    }
    return false;
  }

  static Future<List<TransactionModel>?> getTransactions() async {
    var loginDetails = await SharedService.loginDetails();
    if (loginDetails == null) return null;

    // Mock for demo tokens
    if (loginDetails.data.token.startsWith("demo_token")) {
      return [
        TransactionModel(
          phoneNumber: loginDetails.data.phoneNumber,
          transactionAmount: 500,
          sender: "System",
        ),
        TransactionModel(
          phoneNumber: "08012345678",
          transactionAmount: 200,
          sender: loginDetails.data.phoneNumber,
        ),
      ];
    }

    Map<String, String> requestHeaders = {
      'Content-Type': 'application/json',
      'Authorization': 'Bearer ${loginDetails.data.token}'
    };

    var singleTransactionURL =
        "${Config.singleTransactionAPI}/${loginDetails.data.phoneNumber}";

    var url = Uri.http(
      Config.apiURL,
      singleTransactionURL,
    );

    try {
      var response = await client.get(url, headers: requestHeaders).timeout(const Duration(seconds: 5));

      if (response.statusCode == 200) {
        var data = jsonDecode(response.body);
        return transactionsFromJson(data["transaction"]);
      }
    } catch (e) {
      print("GetTransactions API failed: $e");
    }
    return null;
  }

  static Future<List<UserModel>?> getUserProfile() async {
    var loginDetails = await SharedService.loginDetails();
    if (loginDetails == null) return null;

    // Mock for demo tokens
    if (loginDetails.data.token.startsWith("demo_token")) {
      return [
        UserModel(
          phoneNumber: loginDetails.data.phoneNumber,
          email: loginDetails.data.email,
          name: loginDetails.data.name,
          id: loginDetails.data.id,
          token: loginDetails.data.token,
          balance: loginDetails.data.balance,
          accountType: loginDetails.data.accountType,
        )
      ];
    }

    Map<String, String> requestHeaders = {
      'Content-Type': 'application/json',
      'Authorization': 'Basic ${loginDetails.data.token}'
    };

    var userURL = Config.userProfileAPI + "/" + loginDetails.data.phoneNumber;

    var url = Uri.http(Config.apiURL, userURL);

    try {
      var response = await client.get(
        url,
        headers: requestHeaders,
      ).timeout(const Duration(seconds: 5));

      if (response.statusCode == 200) {
        var data = jsonDecode(response.body);
        return usersFromJson(data["data"]);
      }
    } catch (e) {
      print("GetUserProfile API failed: $e");
    }
    return null;
  }
}
