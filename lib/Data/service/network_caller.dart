import 'dart:convert';
import 'package:flutter/cupertino.dart';
import 'package:http/http.dart';
import 'package:taskmanager/app.dart';
import 'package:taskmanager/ui/controllers/auth_controllers.dart';
import 'package:taskmanager/ui/screens/sign_in_screen.dart';

class NetworkResponse {
  final bool isSuccess;
  final int statusCode;
  final Map<String, dynamic>? body;
  final String? errorMessage;

  NetworkResponse({
    required this.isSuccess,
    required this.statusCode,
    this.body,
    this.errorMessage,
  });
}

class NetworkCaller {
  static const _defaultErrorMessage = "Something Went Wrong";
  static const _unAuthorizedMessage = "Un-Authorized token";

  static Future<NetworkResponse> getRequest({required String url}) async {
    try {
      Uri uri = Uri.parse(url);

      _logRequest(url, null, {'Content-Type': 'application/json'});

      Response response = await get(uri, headers: {
        'Content-Type': 'application/json',
        'token': AuthController.accesstoken ?? '',
      });

      _logResponse(url, response);

      if (response.statusCode == 200) {
        try {
          final decodedjson = jsonDecode(response.body);
          return NetworkResponse(
              isSuccess: true, statusCode: response.statusCode, body: decodedjson);
        } catch (e) {
          return NetworkResponse(
              isSuccess: false,
              statusCode: response.statusCode,
              errorMessage: "Invalid JSON response");
        }
      } else if (response.statusCode == 401) {
        _onUnAuthorize();
        return NetworkResponse(
            isSuccess: false,
            statusCode: response.statusCode,
            errorMessage: _unAuthorizedMessage);
      } else {
        // Handle non-JSON error responses (like HTML 404 pages)
        try {
          final decodedjson = jsonDecode(response.body);
          return NetworkResponse(
              isSuccess: false,
              statusCode: response.statusCode,
              errorMessage: decodedjson['data'] ?? decodedjson['message'] ?? _defaultErrorMessage);
        } catch (e) {
          // Response is not JSON (likely HTML error page)
          String errorMsg = _defaultErrorMessage;
          if (response.statusCode == 404) {
            errorMsg = "Endpoint not found. Please check the API URL.";
          } else if (response.statusCode >= 500) {
            errorMsg = "Server error. Please try again later.";
          }
          return NetworkResponse(
              isSuccess: false,
              statusCode: response.statusCode,
              errorMessage: errorMsg);
        }
      }
    } catch (e) {
      debugPrint("GET Request Exception: $e");
      return NetworkResponse(
          isSuccess: false, statusCode: -1, errorMessage: e.toString());
    }
  }

  static Future<NetworkResponse> postRequest(
      {required String url, Map<String, dynamic>? body}) async {
    try {
      Uri uri = Uri.parse(url);

      // ✅ Build headers safely
      final headers = {'Content-Type': 'application/json'};
      if (AuthController.accesstoken != null &&
          AuthController.accesstoken!.isNotEmpty) {
        headers['token'] = AuthController.accesstoken!;
      }

      _logRequest(
          url, body?.map((k, v) => MapEntry(k, v.toString())), headers);

      Response response = await post(
        uri,
        headers: headers,
        body: jsonEncode(body),
      );

      _logResponse(url, response);

      if (response.statusCode == 200) {
        try {
          final decodedjson = jsonDecode(response.body);
          return NetworkResponse(
              isSuccess: true, statusCode: response.statusCode, body: decodedjson);
        } catch (e) {
          return NetworkResponse(
              isSuccess: false,
              statusCode: response.statusCode,
              errorMessage: "Invalid JSON response");
        }
      } else if (response.statusCode == 401) {
        _onUnAuthorize();
        return NetworkResponse(
            isSuccess: false,
            statusCode: response.statusCode,
            errorMessage: _unAuthorizedMessage);
      } else {
        // Handle non-JSON error responses (like HTML 404 pages)
        try {
          final decodedjson = jsonDecode(response.body);
          return NetworkResponse(
              isSuccess: false,
              statusCode: response.statusCode,
              errorMessage: decodedjson['data'] ?? decodedjson['message'] ?? _defaultErrorMessage);
        } catch (e) {
          // Response is not JSON (likely HTML error page)
          String errorMsg = _defaultErrorMessage;
          if (response.statusCode == 404) {
            errorMsg = "Endpoint not found. Please check the API URL.";
          } else if (response.statusCode >= 500) {
            errorMsg = "Server error. Please try again later.";
          }
          return NetworkResponse(
              isSuccess: false,
              statusCode: response.statusCode,
              errorMessage: errorMsg);
        }
      }
    } catch (e) {
      debugPrint("POST Request Exception: $e");
      return NetworkResponse(
          isSuccess: false, statusCode: -1, errorMessage: e.toString());
    }
  }

  static void _logRequest(
      String url, Map<String, String>? body, Map<String, String>? headers) {
    debugPrint('================== REQUEST ========================\n'
        'URL: $url\n'
        'HEADERS: $headers\n'
        'BODY: $body\n'
        '===================================================');
  }

  static void _logResponse(String url, Response response) {
    debugPrint('=================== RESPONSE =======================\n'
        'URL: $url\n'
        'STATUS CODE: ${response.statusCode}\n'
        'BODY: ${response.body}\n'
        '===================================================');
  }

  static Future<void> _onUnAuthorize() async {
    await AuthController.ClearData();
    Navigator.of(TaskManagerApp.navigatorKey.currentContext!)
        .pushNamedAndRemoveUntil(SignInScreen.name, (predicate) => false);
  }
}
