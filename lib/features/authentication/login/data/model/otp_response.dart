// import 'package:freezed_annotation/freezed_annotation.dart';
//
// part 'otp_response.freezed.dart';
// part 'otp_response.g.dart';
//
// /// Response model for [LoginRepository.mobileOtp] (Get OTP / Login screen).
// @freezed
// class OtpResponse with _$OtpResponse {
//   const factory OtpResponse({
//     required String code,
//     required String status,
//     required String key,
//     required String iv,
//     required String message,
//     @JsonKey(name: 'privacy_policy_url') required String privacyPolicyUrl,
//     @JsonKey(name: 'terms_and_conditions_url') required String termsAndConditionsUrl,
//     @JsonKey(name: 'how_it_works_url') required String howItWorksUrl,
//     required List<LoginData> data,
//   }) = _OtpResponse;
//
//   factory OtpResponse.fromJson(Map<String, dynamic> json) =>
//       _$OtpResponseFromJson(json);
// }
//
// /// User data returned alongside the OTP response.
// @freezed
// class LoginData with _$LoginData {
//   const factory LoginData({
//     required String token,
//     required String id,
//     required String name,
//     @JsonKey(name: 'encryption_key') required String encryptionKey,
//     @JsonKey(name: 'mobile_no') required String mobileNo,
//     required String email,
//     required String address,
//     @JsonKey(name: 'state_id') required String stateId,
//     @JsonKey(name: 'district_id') required String districtId,
//     @JsonKey(name: 'profile_image') required String profileImage,
//     required String designation,
//     @JsonKey(name: 'company_name') required String companyName,
//     @JsonKey(name: 'role_id') required String roleId,
//     required String role,
//     required String otp,
//     @JsonKey(name: 'is_logged_in') required int isLoggedIn,
//   }) = _LoginData;
//
//   factory LoginData.fromJson(Map<String, dynamic> json) =>
//       _$LoginDataFromJson(json);
// }

import 'package:freezed_annotation/freezed_annotation.dart';

part 'otp_response.freezed.dart';
part 'otp_response.g.dart';

/// Safely converts server values to String.
/// Handles: null → '', bool → '0'/'1', int/double → toString(), String → as-is.
String _toString(dynamic value) {
  if (value == null) return '';
  if (value is bool) return value ? '1' : '0';
  if (value is String) return value;
  return value.toString();
}

/// Safely converts server values to int.
/// Handles: null → 0, bool → 0/1, String → parseInt, int → as-is.
int _toInt(dynamic value) {
  if (value == null) return 0;
  if (value is bool) return value ? 1 : 0;
  if (value is int) return value;
  if (value is String) return int.tryParse(value) ?? 0;
  return 0;
}

class _StringConverter implements JsonConverter<String, dynamic> {
  const _StringConverter();
  @override
  String fromJson(dynamic json) => _toString(json);
  @override
  dynamic toJson(String value) => value;
}

class _IntConverter implements JsonConverter<int, dynamic> {
  const _IntConverter();
  @override
  int fromJson(dynamic json) => _toInt(json);
  @override
  dynamic toJson(int value) => value;
}

@freezed
class OtpResponse with _$OtpResponse {
  const factory OtpResponse({
    @_StringConverter() @Default('') String code,
    @_StringConverter() @Default('') String status,
    @_StringConverter() @Default('') String key,
    @_StringConverter() @Default('') String iv,
    @_StringConverter() @Default('') String message,
    @JsonKey(name: 'privacy_policy_url')
    @_StringConverter()
    @Default('')
    String privacyPolicyUrl,
    @JsonKey(name: 'terms_and_conditions_url')
    @_StringConverter()
    @Default('')
    String termsAndConditionsUrl,
    @JsonKey(name: 'how_it_works_url')
    @_StringConverter()
    @Default('')
    String howItWorksUrl,
    @Default([]) List<LoginData> data,
  }) = _OtpResponse;

  factory OtpResponse.fromJson(Map<String, dynamic> json) =>
      _$OtpResponseFromJson(json);
}

@freezed
class LoginData with _$LoginData {
  const factory LoginData({
    @_StringConverter() @Default('') String token,
    @_StringConverter() @Default('') String id,
    @_StringConverter() @Default('') String name,
    @JsonKey(name: 'encryption_key') @_StringConverter() @Default('') String encryptionKey,
    @JsonKey(name: 'mobile_no') @_StringConverter() @Default('') String mobileNo,
    @_StringConverter() @Default('') String email,
    @_StringConverter() @Default('') String address,
    @JsonKey(name: 'state_id') @_StringConverter() @Default('') String stateId,
    @JsonKey(name: 'district_id') @_StringConverter() @Default('') String districtId,
    @JsonKey(name: 'profile_image') @_StringConverter() @Default('') String profileImage,
    @_StringConverter() @Default('') String designation,
    @JsonKey(name: 'company_name') @_StringConverter() @Default('') String companyName,
    @JsonKey(name: 'role_id') @_StringConverter() @Default('') String roleId,
    @_StringConverter() @Default('') String role,
    @_StringConverter() @Default('') String otp,
    @JsonKey(name: 'is_logged_in') @_IntConverter() @Default(0) int isLoggedIn,
  }) = _LoginData;

  factory LoginData.fromJson(Map<String, dynamic> json) =>
      _$LoginDataFromJson(json);
}