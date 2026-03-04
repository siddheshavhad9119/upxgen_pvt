import 'package:dio/dio.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:upxgen/core/network/dio_client.dart';
import 'package:upxgen/features/authentication/login/data/model/otp_response.dart';


part 'login_repository.g.dart';

/// Flutter/Dio equivalent of the Kotlin Retrofit Login endpoint.
///
/// Kotlin original:
/// ```kotlin
/// @FormUrlEncoded
/// @POST("AuthController/new_direct_login")
/// suspend fun mobileOTP(
///     @Field("key") key: String,
///     @Field("iv") iv: String,
///     @Field("mobile_no") mobile_no: String,
///     @Field("user_name") user_name: String,
/// ): Response<OtpResponse>
/// ```
class LoginRepository {
  LoginRepository(this._dio);

  final Dio _dio;

  // Active endpoint — mirrors the uncommented @POST in Kotlin.
  static const String _endpoint = 'AuthController/new_direct_login';

  // Commented-out alternative (kept for reference):
  // static const String _endpoint = 'AuthController/new_login';

  /// Requests an OTP for the given mobile number (Login / Get OTP button).
  ///
  /// [key]      – AES encryption key (Base64).
  /// [iv]       – AES IV (Base64).
  /// [mobileNo] – Mobile number entered by the user.
  /// [userName] – Username entered by the user.
  ///
  /// Returns [OtpResponse] on success.
  /// Throws [DioException] on network / server errors.
  Future<OtpResponse> mobileOtp({
    required String key,
    required String iv,
    required String mobileNo,
    required String userName,
  }) async {
    final response = await _dio.post<Map<String, dynamic>>(
      _endpoint,
      data: FormData.fromMap({
        'key': key,
        'iv': iv,
        'mobile_no': mobileNo,
        'user_name': userName,
      }),
      options: Options(
        contentType: 'application/x-www-form-urlencoded', // @FormUrlEncoded
      ),
    );

    return OtpResponse.fromJson(response.data!);
  }
}

@riverpod
LoginRepository loginRepository(LoginRepositoryRef ref) {
  final dio = ref.watch(dioClientProvider);
  return LoginRepository(dio);
}