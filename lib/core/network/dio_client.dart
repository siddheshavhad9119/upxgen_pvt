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
<<<<<<< HEAD
      //contentType: 'application/json',
=======
      contentType: 'application/json',
>>>>>>> a8a393b34a0a39269b75c6197f9528d658e85fb0
    ),
  );

  dio.interceptors.add(ApiInterceptor());

  return dio;
}
