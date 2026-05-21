import 'package:dio/dio.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'api_interceptor.dart';

part 'dio_client.g.dart';

@riverpod
Dio dioClient(DioClientRef ref) {
  final dio = Dio(
    BaseOptions(
      //baseUrl: 'https://upxgen.com/', // Change this to your API base URL
      baseUrl: 'https://upxgen.com/UpxgenDev/',
      connectTimeout: const Duration(seconds: 30),
      receiveTimeout: const Duration(seconds: 30),
      //contentType: 'application/json',
    ),
  );

  dio.interceptors.add(ApiInterceptor());

  return dio;
}
