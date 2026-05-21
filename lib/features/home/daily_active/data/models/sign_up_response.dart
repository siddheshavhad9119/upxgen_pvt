import 'package:freezed_annotation/freezed_annotation.dart';

part 'sign_up_response.freezed.dart';
part 'sign_up_response.g.dart';

// =============================================================================
// SignUpResponse
// =============================================================================

/// Flutter/Freezed equivalent of Kotlin [SignUpResponse].
///
/// Kotlin original:
/// ```kotlin
/// data class SignUpResponse(
///     val code: String,
///     val message: String,
///     val status: String,
///     val available_status: String
/// )
/// ```
@freezed
class SignUpResponse with _$SignUpResponse {
  const factory SignUpResponse({
    @Default('') String code,
    @Default('') String message,
    @Default('') String status,
    @Default('') String available_status,
  }) = _SignUpResponse;

  factory SignUpResponse.fromJson(Map<String, dynamic> json) =>
      _$SignUpResponseFromJson(json);
}

// =============================================================================
// SignUpRequest
// =============================================================================

/// Flutter/Freezed equivalent of Kotlin [SignUpRequest].
///
/// Kotlin original:
/// ```kotlin
/// data class SignUpRequest(
///     val key: String,
///     val iv: String,
///     val profile_image: String,
///     val name: String,
///     val mobile_no: String,
///     val email: String,
///     val address: String,
///     val state: String,
///     val district: String,
///     val pincode: String,
///     val gender_id: String,
///     val education_id: String,
///     val experience: String,
///     val main_category_id: String,
///     val category_id: String,
///     val sub_category_id: String,
///     //val category_id: List<Int>,      // commented out in Kotlin
///     //val sub_category_id: List<Int>,  // commented out in Kotlin
///     val skill: String,
///     val role: String,
///     val company_name: String,
///     val designation: String,
///     val aadhar_image: String,
///     val aadhar_no: String,
///     val aadhar_name: String,
///     val other_category_name: String
///     //val other_category_name: List<String>  // commented out in Kotlin
/// )
/// ```
///
/// Note: [category_id], [sub_category_id], and [other_category_name] are
/// plain String here — the List alternatives are commented out in Kotlin.
@freezed
class SignUpRequest with _$SignUpRequest {
  const factory SignUpRequest({
    @Default('') String key,
    @Default('') String iv,
    @Default('') String profile_image,
    @Default('') String name,
    @Default('') String mobile_no,
    @Default('') String email,
    @Default('') String address,
    @Default('') String state,
    @Default('') String district,
    @Default('') String pincode,
    @Default('') String gender_id,
    @Default('') String education_id,
    @Default('') String experience,
    @Default('') String main_category_id,
    @Default('') String category_id,      // String — List<Int> version commented out
    @Default('') String sub_category_id,  // String — List<Int> version commented out
    // Commented-out alternatives (kept for reference):
    // List<int> category_id,
    // List<int> sub_category_id,
    @Default('') String skill,
    @Default('') String role,
    @Default('') String company_name,
    @Default('') String designation,
    @Default('') String aadhar_image,
    @Default('') String aadhar_no,
    @Default('') String aadhar_name,
    @Default('') String other_category_name, // String — List<String> version commented out
    // Commented-out alternative (kept for reference):
    // List<String> other_category_name,
  }) = _SignUpRequest;

  factory SignUpRequest.fromJson(Map<String, dynamic> json) =>
      _$SignUpRequestFromJson(json);
}