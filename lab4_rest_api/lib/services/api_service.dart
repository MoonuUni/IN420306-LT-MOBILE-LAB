import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:http/http.dart' as http;

import '../models/api_result.dart';

/// Thrown with a user-friendly Vietnamese message.
class ApiException implements Exception {
  final String message;
  ApiException(this.message);

  @override
  String toString() => message;
}

class ApiService {
  static const String factUrl = 'https://catfact.ninja/fact';

  // Base URL from the lab spec. Plain HTTP needs cleartext traffic enabled
  // on Android (see README). Switch to https if the server supports it.
  static const String authBaseUrl =
      'http://restapi.adequateshop.com/api/authaccount';

  static const Duration _timeout = Duration(seconds: 15);
  static const Map<String, String> _jsonHeaders = {
    'Content-Type': 'application/json',
    'Accept': 'application/json',
  };

  /// GET a random cat fact and extract the 'fact' field.
  /// Throws [ApiException] on network/HTTP errors so FutureBuilder can show them.
  static Future<String?> getRandomFact() async {
    try {
      final response = await http.get(Uri.parse(factUrl)).timeout(_timeout);
      if (response.statusCode != 200) {
        throw ApiException('Máy chủ trả về lỗi ${response.statusCode}');
      }
      final data = jsonDecode(response.body) as Map<String, dynamic>;
      return data['fact'] as String?;
    } on SocketException {
      throw ApiException('Không có kết nối mạng. Vui lòng kiểm tra Internet.');
    } on TimeoutException {
      throw ApiException('Hết thời gian chờ phản hồi từ máy chủ.');
    } on FormatException {
      throw ApiException('Dữ liệu trả về không đúng định dạng JSON.');
    } on http.ClientException catch (e) {
      throw ApiException('Lỗi kết nối: ${e.message}');
    }
  }

  static Future<ApiResult> registerAPI({
    required String name,
    required String email,
    required String password,
  }) {
    return _postJson('$authBaseUrl/registration', {
      'name': name,
      'email': email,
      'password': password,
    });
  }

  static Future<ApiResult> loginAPI({
    required String email,
    required String password,
  }) {
    return _postJson('$authBaseUrl/login', {
      'email': email,
      'password': password,
    });
  }

  /// Shared POST helper. Never throws: errors become a failed [ApiResult].
  static Future<ApiResult> _postJson(
    String url,
    Map<String, dynamic> body,
  ) async {
    try {
      final response = await http
          .post(Uri.parse(url), headers: _jsonHeaders, body: jsonEncode(body))
          .timeout(_timeout);

      Map<String, dynamic>? json;
      try {
        final decoded = jsonDecode(response.body);
        if (decoded is Map<String, dynamic>) json = decoded;
      } on FormatException {
        json = null;
      }

      final isHttpOk = response.statusCode >= 200 && response.statusCode < 300;
      // adequateshop returns HTTP 200 with {"code": 0} on success and
      // {"code": 1, "message": "..."} on business errors.
      final code = json?['code'];
      final isSuccess = isHttpOk && (code == null || code == 0);
      final message = (json?['message'] as String?) ??
          (isSuccess ? 'Thành công' : 'Lỗi máy chủ (${response.statusCode})');

      return ApiResult(
        success: isSuccess,
        message: message,
        data: json?['data'] is Map<String, dynamic>
            ? json!['data'] as Map<String, dynamic>
            : null,
      );
    } on SocketException {
      return const ApiResult(
        success: false,
        message: 'Không có kết nối mạng. Vui lòng kiểm tra Internet.',
      );
    } on TimeoutException {
      return const ApiResult(
        success: false,
        message: 'Hết thời gian chờ phản hồi từ máy chủ.',
      );
    } on http.ClientException catch (e) {
      return ApiResult(success: false, message: 'Lỗi kết nối: ${e.message}');
    }
  }
}
