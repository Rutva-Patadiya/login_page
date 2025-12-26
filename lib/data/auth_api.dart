import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:login_page/constants.dart';

import 'model/api_response.dart';
import 'model/login_data.dart';

class AuthApi {
  Future<ApiResponse<LoginData>> login({
    required String email,
    required String password,
  }) async {
    final response = await http.post(
      Uri.parse(Constants.baseUrl),
      headers: {
        "Content-Type": "application/json",
        'mode': 'fantasy',
        'device': 'android',
      },
      body: jsonEncode({"email": email, "password": password}),
    );

    final json = jsonDecode(response.body);

    return ApiResponse<LoginData>.fromJson(
      json,
      (data) => LoginData.fromJson(data as Map<String, dynamic>),
    );
  }
}
