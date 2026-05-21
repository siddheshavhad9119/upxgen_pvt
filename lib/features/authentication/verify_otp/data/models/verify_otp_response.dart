// import 'package:freezed_annotation/freezed_annotation.dart';
//
// part 'verify_otp_response.freezed.dart';
// part 'verify_otp_response.g.dart';
//
// @freezed
// class VerifyOtpResponse with _$VerifyOtpResponse {
//   const factory VerifyOtpResponse({
//     required String status,
//     required String message,
//     required String otp,
//     @JsonKey(name: 'role_id') required String roleId,
//     @JsonKey(name: 'user_id') required String userId,
//     @JsonKey(name: 'is_logged_in') required String isLoggedIn,
//     required int code,
//     required List<VerifyData> data,
//   }) = _VerifyOtpResponse;
//
//   factory VerifyOtpResponse.fromJson(Map<String, dynamic> json) =>
//       _$VerifyOtpResponseFromJson(json);
// }
//
// @freezed
// class VerifyData with _$VerifyData {
//   const factory VerifyData({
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
//     @JsonKey(name: 'coin_count') required String coinCount,
//     @JsonKey(name: 'is_logged_in') required String isLoggedIn,
//   }) = _VerifyData;
//
//   factory VerifyData.fromJson(Map<String, dynamic> json) =>
//       _$VerifyDataFromJson(json);
// }

// lib/features/authentication/verify_otp/data/model/verify_otp_response.dart
//
// FIXED: Added @JsonKey(fromJson: ...) on fields the API returns as int
// but model expects String — fixes: type 'int' is not a subtype of 'String?'

import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:upxgen/core/utils/json_converters.dart';

part 'verify_otp_response.freezed.dart';
part 'verify_otp_response.g.dart';

@freezed
class VerifyOtpResponse with _$VerifyOtpResponse {
  const factory VerifyOtpResponse({
    required String status,
    required String message,
    @JsonKey(fromJson: intOrStringToString) required String otp,
    @JsonKey(name: 'role_id',      fromJson: intOrStringToString) required String roleId,
    @JsonKey(name: 'user_id',      fromJson: intOrStringToString) required String userId,
    @JsonKey(name: 'is_logged_in', fromJson: intOrStringToString) required String isLoggedIn,
    required int code,
    required List<VerifyData> data,
  }) = _VerifyOtpResponse;

  factory VerifyOtpResponse.fromJson(Map<String, dynamic> json) =>
      _$VerifyOtpResponseFromJson(json);
}

@freezed
class VerifyData with _$VerifyData {
  const factory VerifyData({
    required String                                                        token,
    @JsonKey(fromJson: intOrStringToString)                required String id,
    required String                                                        name,
    @JsonKey(name: 'encryption_key')                       required String encryptionKey,
    @JsonKey(name: 'mobile_no')                            required String mobileNo,
    required String                                                        email,
    required String                                                        address,
    @JsonKey(name: 'state_id',      fromJson: intOrStringToString) required String stateId,
    @JsonKey(name: 'district_id',   fromJson: intOrStringToString) required String districtId,
    @JsonKey(name: 'profile_image')                        required String profileImage,
    required String                                                        designation,
    @JsonKey(name: 'company_name')                         required String companyName,
    @JsonKey(name: 'role_id',       fromJson: intOrStringToString) required String roleId,
    required String                                                        role,
    @JsonKey(fromJson: intOrStringToString)                required String otp,
    @JsonKey(name: 'coin_count',    fromJson: intOrStringToString) required String coinCount,
    @JsonKey(name: 'is_logged_in',  fromJson: intOrStringToString) required String isLoggedIn,
  }) = _VerifyData;

  factory VerifyData.fromJson(Map<String, dynamic> json) =>
      _$VerifyDataFromJson(json);
}