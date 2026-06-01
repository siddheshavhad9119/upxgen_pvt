import 'package:dio/dio.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'api_interceptor.dart';
import 'package:upxgen/core/network/key_refresh_interceptor.dart';

part 'dio_client.g.dart';

@riverpod
Dio dioClient(DioClientRef ref) {
  final dio = Dio(
    BaseOptions(
      //baseUrl: 'https://upxgen.com/', // Change this to your API base URL
      baseUrl: 'https://upxgen.com/UpxgenDev/',
      connectTimeout: const Duration(seconds: 30),
      receiveTimeout: const Duration(seconds: 30),
    ),
  );

  //dio.interceptors.add(ApiInterceptor());
  dio.interceptors.addAll([
    KeyRefreshInterceptor(dio),  // ← FIRST: handles key expiry + retry
    ApiInterceptor(),            // ← SECOND: your existing logging/headers
  ]);

  return dio;
}
