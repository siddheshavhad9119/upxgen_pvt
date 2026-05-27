import 'package:freezed_annotation/freezed_annotation.dart';

part 'network_response.freezed.dart';
part 'network_response.g.dart';

// ── JSON converters ───────────────────────────────────────────────────────────

String _strFromJson(dynamic v) => v?.toString() ?? '';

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
    @Default('') @JsonKey(fromJson: _strFromJson) String code,
    @Default('') @JsonKey(fromJson: _strFromJson) String status,
    @Default('') @JsonKey(fromJson: _strFromJson) String count,
    @Default('') @JsonKey(fromJson: _strFromJson) String message,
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
    @Default('') @JsonKey(fromJson: _strFromJson) String id,
    @Default('') @JsonKey(fromJson: _strFromJson) String role_id,
    @Default('') @JsonKey(fromJson: _strFromJson) String name,
    @Default('') @JsonKey(fromJson: _strFromJson) String profile_image,
    @Default('') @JsonKey(fromJson: _strFromJson) String designation,
    @Default('')
    @JsonKey(fromJson: _strFromJson)
    String connected_user_designation,
    @Default('') @JsonKey(fromJson: _strFromJson) String email,
    @Default('') @JsonKey(fromJson: _strFromJson) String address,
    @Default('') @JsonKey(fromJson: _strFromJson) String college_name,
    @Default('') @JsonKey(fromJson: _strFromJson) String emp_company_name,
    @Default('') @JsonKey(fromJson: _strFromJson) String skill,
    @Default('') @JsonKey(fromJson: _strFromJson) String company_name,
    @Default('')
    @JsonKey(fromJson: _strFromJson)
    String connected_user_company_name,
    @Default('') @JsonKey(fromJson: _strFromJson) String request_status,
    @Default('') @JsonKey(fromJson: _strFromJson) String network_connection_id,
    @Default('') @JsonKey(fromJson: _strFromJson) String network_id,
    @Default('') @JsonKey(fromJson: _strFromJson) String connected_user_id,
    @Default('') @JsonKey(fromJson: _strFromJson) String connected_user_name,
    @Default('') @JsonKey(fromJson: _strFromJson) String block_status,
    @Default('') @JsonKey(fromJson: _strFromJson) String pincode,
    @Default('') @JsonKey(fromJson: _strFromJson) String aadhar_image,
    @Default('') @JsonKey(fromJson: _strFromJson) String state_name,
    @Default('') @JsonKey(fromJson: _strFromJson) String district_name,
    @Default('') @JsonKey(fromJson: _strFromJson) String mentor_skill,
    @Default('') @JsonKey(fromJson: _strFromJson) String mentor_education,
    @Default('') @JsonKey(fromJson: _strFromJson) String mentor_specialization,
    @Default('') @JsonKey(fromJson: _strFromJson) String mentor_experience,
    @Default('')
    @JsonKey(fromJson: _strFromJson)
    String connected_user_profile_image,
    @Default('') @JsonKey(fromJson: _strFromJson) String category_id,
  }) = _NetworkData;

  factory NetworkData.fromJson(Map<String, dynamic> json) =>
      _$NetworkDataFromJson(json);
}
