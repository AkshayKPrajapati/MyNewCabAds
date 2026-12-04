import 'dart:convert';

import 'package:http/http.dart' as http;

import '../core/constants/api_constants.dart';
import '../models/taxi_login_response.dart';

class AuthService {
  Future<TaxiLoginResponse> login({
    required String email,
    required String password,
  }) async {
    final response = await http.post(
      Uri.parse(ApiConstants.login),
      headers: {
        "Content-Type": "application/json",
      },
      body: jsonEncode({
        "email": email,
        "password": password,
      }),
    );

    if (response.statusCode == 200) {
      return TaxiLoginResponse.fromJson(
        jsonDecode(response.body),
      );
    }

    throw Exception("Login Failed");
  }
}