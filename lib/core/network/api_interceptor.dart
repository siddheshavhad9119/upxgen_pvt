import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';

class ApiInterceptor extends Interceptor {
  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    // Add auth token if available
    // final token = ... fetch from local storage
    // if (token != null) options.headers['Authorization'] = 'Bearer $token';

    // if (kDebugMode) {
    //   print('REQUEST[${options.method}] => PATH: ${options.path}');
    // }
    if (kDebugMode) {
      debugPrint("\n===== API REQUEST =====");
      debugPrint("METHOD: ${options.method}");
      debugPrint("URL: ${options.baseUrl}${options.path}");
      debugPrint("QUERY: ${options.queryParameters}");
      debugPrint("BODY: ${options.data}");
      debugPrint("HEADERS: ${options.headers}");
      debugPrint("=======================\n");
    }
    super.onRequest(options, handler);
  }

  @override
  void onResponse(Response response, ResponseInterceptorHandler handler) {
    // if (kDebugMode) {
    //   print(
    //     'RESPONSE[${response.statusCode}] => PATH: ${response.requestOptions.path}',
    //   );
    // }
    if (kDebugMode) {
      debugPrint("\n===== API RESPONSE =====");
      debugPrint("STATUS CODE: ${response.statusCode}");
      debugPrint("URL: ${response.requestOptions.uri}");
      debugPrint("RESPONSE BODY: ${response.data}");
      debugPrint("========================\n");
    }

    super.onResponse(response, handler);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    // if (kDebugMode) {
    //   print(
    //     'ERROR[${err.response?.statusCode}] => PATH: ${err.requestOptions.path}',
    //   );
    // }
    if (kDebugMode) {
      debugPrint("\n===== API ERROR =====");
      debugPrint("STATUS: ${err.response?.statusCode}");
      debugPrint("URL: ${err.requestOptions.uri}");
      debugPrint("ERROR BODY: ${err.response?.data}");
      debugPrint("MESSAGE: ${err.message}");
      debugPrint("=====================\n");
    }

    // Handle specific errors like 401 (Unauthorized)
    if (err.response?.statusCode == 401) {
      // Trigger logout or refresh token
    }

    super.onError(err, handler);
  }
}
