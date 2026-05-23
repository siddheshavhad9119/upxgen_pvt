import 'package:freezed_annotation/freezed_annotation.dart';

part 'network_response.freezed.dart';
part 'network_response.g.dart';

// =============================================================================
// Network
// =============================================================================

@freezed
class Network with _$Network {
  const factory Network({
    @Default('') String name,
    @Default('') String description,
    @Default('') String institution,
    dynamic imageUrl,
  }) = _Network;

  factory Network.fromJson(Map<String, dynamic> json) =>
      _$NetworkFromJson(json);
}

// =============================================================================
// NetworkResponse — root wrapper (used by ALL endpoints)
// =============================================================================

@freezed
class NetworkResponse with _$NetworkResponse {
  const factory NetworkResponse({
    @Default('') String code,
    @Default('') String status,
    @Default('') String count,
    @Default('') String message,
    int? position,
    @Default([]) List<NetworkData> data,
  }) = _NetworkResponse;

  factory NetworkResponse.fromJson(Map<String, dynamic> json) =>
      _$NetworkResponseFromJson(json);
}

// =============================================================================
// NetworkData
// =============================================================================

@freezed
class NetworkData with _$NetworkData {
  const factory NetworkData({
    @Default('') String id,
    @Default('') String role_id,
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
    @Default('') String request_status,
    @Default('') String network_connection_id,
    @Default('') String network_id,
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
    // ── extra fields seen in API responses ───────────────────────────────────
    @Default('') String connected_user_profile_image,
    @Default('') String category_id,
  }) = _NetworkData;

  factory NetworkData.fromJson(Map<String, dynamic> json) =>
      _$NetworkDataFromJson(json);
}
