import 'package:freezed_annotation/freezed_annotation.dart';

part 'otp_response.freezed.dart';
part 'otp_response.g.dart';

/// Response model for [LoginRepository.mobileOtp] (Get OTP / Login screen).
@freezed
class OtpResponse with _$OtpResponse {
  const factory OtpResponse({
    required String code,
    required String status,
    required String key,
    required String iv,
    required String message,
    @JsonKey(name: 'privacy_policy_url') required String privacyPolicyUrl,
    @JsonKey(name: 'terms_and_conditions_url') required String termsAndConditionsUrl,
    @JsonKey(name: 'how_it_works_url') required String howItWorksUrl,
    required List<LoginData> data,
  }) = _OtpResponse;

  factory OtpResponse.fromJson(Map<String, dynamic> json) =>
      _$OtpResponseFromJson(json);
}

/// User data returned alongside the OTP response.
@freezed
class LoginData with _$LoginData {
  const factory LoginData({
    required String token,
    required String id,
    required String name,
    @JsonKey(name: 'encryption_key') required String encryptionKey,
    @JsonKey(name: 'mobile_no') required String mobileNo,
    required String email,
    required String address,
    @JsonKey(name: 'state_id') required String stateId,
    @JsonKey(name: 'district_id') required String districtId,
    @JsonKey(name: 'profile_image') required String profileImage,
    required String designation,
    @JsonKey(name: 'company_name') required String companyName,
    @JsonKey(name: 'role_id') required String roleId,
    required String role,
    required String otp,
    @JsonKey(name: 'is_logged_in') required int isLoggedIn,
  }) = _LoginData;

  factory LoginData.fromJson(Map<String, dynamic> json) =>
      _$LoginDataFromJson(json);
}