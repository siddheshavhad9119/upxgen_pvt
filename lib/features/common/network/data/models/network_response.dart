import 'package:freezed_annotation/freezed_annotation.dart';

part 'network_response.freezed.dart';
part 'network_response.g.dart';

// =============================================================================
// Network
// =============================================================================

/// Flutter/Freezed equivalent of Kotlin [Network].
///
/// Kotlin original:
/// ```kotlin
/// data class Network(
///     val name: String,
///     val description: String,
///     val institution: String,
///     val imageUrl: Any
/// )
/// ```
///
/// Note: [imageUrl] is Kotlin [Any] → [dynamic] in Dart.
@freezed
class Network with _$Network {
  const factory Network({
    @Default('') String name,
    @Default('') String description,
    @Default('') String institution,
    dynamic imageUrl, // Any in Kotlin → dynamic in Dart
  }) = _Network;

  factory Network.fromJson(Map<String, dynamic> json) =>
      _$NetworkFromJson(json);
}

// =============================================================================
// NetworkResponse — root wrapper (used by ALL endpoints)
// =============================================================================

/// Flutter/Freezed equivalent of Kotlin [NetworkResponse].
///
/// Kotlin original:
/// ```kotlin
/// data class NetworkResponse(
///     val code: String,
///     val status: String,
///     val count: String,
///     val message: String,
///     var position: Int? = null,
///     val data: List<NetworkData>
/// )
/// ```
///
/// Note: [code] and [count] are String (not Int).
/// [position] is nullable Int (var — mutable UI state).
@freezed
class NetworkResponse with _$NetworkResponse {
  const factory NetworkResponse({
    @Default('') String code,    // String — not Int
    @Default('') String status,
    @Default('') String count,   // String — not Int
    @Default('') String message,
    int? position,               // var Int? = null — mutable, nullable
    @Default([]) List<NetworkData> data,
  }) = _NetworkResponse;

  factory NetworkResponse.fromJson(Map<String, dynamic> json) =>
      _$NetworkResponseFromJson(json);
}

// =============================================================================
// NetworkData
// =============================================================================

/// Flutter/Freezed equivalent of Kotlin [NetworkData].
///
/// Kotlin original:
/// ```kotlin
/// data class NetworkData(
///     var id: String,
///     var role_id: String,
///     val name: String,
///     val profile_image: String,
///     val designation: String,
///     val connected_user_designation: String,
///     val email: String,
///     val address: String,
///     val college_name: String,
///     val emp_company_name: String,
///     val skill: String,
///     val company_name: String,
///     val connected_user_company_name: String,
///     var request_status: String,
///     val network_connection_id: String,
///     var network_id: String,
///     val connected_user_id: String,
///     val connected_user_name: String,
///     val block_status: String,
///     val pincode: String,
///     val aadhar_image: String,
///     val state_name: String,
///     val district_name: String,
///     val mentor_skill: String,
///     val mentor_education: String,
///     val mentor_specialization: String,
///     val mentor_experience: String
/// )
/// ```
///
/// Note: [id], [role_id], [request_status], [network_id] are `var` in Kotlin
/// (mutable UI state fields).
@freezed
class NetworkData with _$NetworkData {
  const factory NetworkData({
    @Default('') String id,                         // var in Kotlin
    @Default('') String role_id,                    // var in Kotlin
    @Default('') String name,
    @Default('') String profile_image,
    @Default('') String designation,
    @Default('') String connected_user_designation,
    @Default('') String email,
    @Default('') String address,
    @Default('') String college_name,
    @Default('') String emp_company_name,
    @Default('') String skill,
    @Default('') String company_name,
    @Default('') String connected_user_company_name,
    @Default('') String request_status,             // var in Kotlin
    @Default('') String network_connection_id,
    @Default('') String network_id,                 // var in Kotlin
    @Default('') String connected_user_id,
    @Default('') String connected_user_name,
    @Default('') String block_status,
    @Default('') String pincode,
    @Default('') String aadhar_image,
    @Default('') String state_name,
    @Default('') String district_name,
    @Default('') String mentor_skill,
    @Default('') String mentor_education,
    @Default('') String mentor_specialization,
    @Default('') String mentor_experience,
  }) = _NetworkData;

  factory NetworkData.fromJson(Map<String, dynamic> json) =>
      _$NetworkDataFromJson(json);
}