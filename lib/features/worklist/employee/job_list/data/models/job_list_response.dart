// ignore_for_file: invalid_annotation_target

import 'package:freezed_annotation/freezed_annotation.dart';

part 'job_list_response.freezed.dart';
part 'job_list_response.g.dart';

// =============================================================================
// Helper Functions for Robust Parsing
// =============================================================================

int? _parseSafeInt(dynamic value) {
  if (value == null) return null;
  if (value is int) return value;
  if (value is double) return value.toInt();
  if (value is String) return int.tryParse(value);
  return null;
}

String? _parseSafeString(dynamic value) {
  if (value == null) return null;
  return value.toString();
}

bool _parseSafeBool(dynamic value) {
  if (value == null) return false;
  if (value is bool) return value;
  if (value is int) return value != 0;
  if (value is String) {
    final lower = value.toLowerCase();
    return lower == 'true' || lower == '1' || lower == 'yes';
  }
  return false;
}

bool? _parseSafeNullableBool(dynamic value) {
  if (value == null) return null;
  if (value is bool) return value;
  if (value is int) return value != 0;
  if (value is String) {
    final lower = value.toLowerCase();
    return lower == 'true' || lower == '1' || lower == 'yes';
  }
  return null;
}

// =============================================================================
// MidWorkListModel
// =============================================================================

/// Flutter/Freezed equivalent of Kotlin [MidWorkListModel].
@freezed
class MidWorkListModel with _$MidWorkListModel {
  const factory MidWorkListModel({
    @JsonKey(fromJson: _parseSafeString) String? title,
    @JsonKey(fromJson: _parseSafeString) String? companyName,
    @JsonKey(fromJson: _parseSafeString) String? vacancy,
    @JsonKey(fromJson: _parseSafeString) String? salary,
    @JsonKey(fromJson: _parseSafeString) String? location,
    @JsonKey(fromJson: _parseSafeString) String? qualification,
    @JsonKey(fromJson: _parseSafeString) String? experiance, // typo preserved from Kotlin
    @JsonKey(fromJson: _parseSafeString) String? time,
    @JsonKey(fromJson: _parseSafeString) String? phoneNumber,
  }) = _MidWorkListModel;

  factory MidWorkListModel.fromJson(Map<String, dynamic> json) =>
      _$MidWorkListModelFromJson(json);
}

// =============================================================================
// JobListResp
// =============================================================================

/// Flutter/Freezed equivalent of Kotlin [JobListResp].
@freezed
class JobListResp with _$JobListResp {
  const factory JobListResp({
    @JsonKey(fromJson: _parseSafeInt) int? code,
    @JsonKey(fromJson: _parseSafeString) String? status,
    @Default([]) List<JobData> data,
    @JsonKey(fromJson: _parseSafeString) String? message,
  }) = _JobListResp;

  factory JobListResp.fromJson(Map<String, dynamic> json) =>
      _$JobListRespFromJson(json);
}

// =============================================================================
// JobData
// =============================================================================

/// Flutter/Freezed equivalent of Kotlin [JobData].
@freezed
class JobData with _$JobData {
  const factory JobData({
    @JsonKey(fromJson: _parseSafeString) String? id,
    @JsonKey(fromJson: _parseSafeString) String? title,
    @JsonKey(fromJson: _parseSafeString) String? job_type_id,
    @JsonKey(fromJson: _parseSafeString) String? description,
    @JsonKey(fromJson: _parseSafeString) String? location,
    @JsonKey(fromJson: _parseSafeString) String? aadhar_no,
    @JsonKey(fromJson: _parseSafeString) String? company_name,
    @JsonKey(fromJson: _parseSafeString) String? image,
    @JsonKey(fromJson: _parseSafeString) String? salary_range,
    @JsonKey(fromJson: _parseSafeString) String? category_id,
    @JsonKey(fromJson: _parseSafeString) String? sub_category_id,
    @JsonKey(fromJson: _parseSafeString) String? category_name,
    @JsonKey(fromJson: _parseSafeString) String? sub_category_name,
    @JsonKey(fromJson: _parseSafeString) String? job_type,
  }) = _JobData;

  factory JobData.fromJson(Map<String, dynamic> json) =>
      _$JobDataFromJson(json);
}

// =============================================================================
// JobListResponse  (used by all 3 API endpoints)
// =============================================================================

/// Flutter/Freezed equivalent of Kotlin [JobListResponse].
@freezed
class JobListResponse with _$JobListResponse {
  const factory JobListResponse({
    @JsonKey(fromJson: _parseSafeInt) int? code,
    @JsonKey(fromJson: _parseSafeString) String? status,
    @Default([]) List<Job> data,
    @Default([]) List<Category> categories,
    @JsonKey(fromJson: _parseSafeString) String? message,
  }) = _JobListResponse;

  factory JobListResponse.fromJson(Map<String, dynamic> json) =>
      _$JobListResponseFromJson(json);
}

// =============================================================================
// Job
// =============================================================================

/// Flutter/Freezed equivalent of Kotlin [Job].
@freezed
class Job with _$Job {
  const factory Job({
    @JsonKey(fromJson: _parseSafeString) String? id,
    @JsonKey(fromJson: _parseSafeString) String? user_id,
    @JsonKey(fromJson: _parseSafeString) String? user_name,
    @JsonKey(fromJson: _parseSafeString) String? name,
    @JsonKey(fromJson: _parseSafeString) String? profile_image,
    @JsonKey(fromJson: _parseSafeString) String? save_job_id,
    @JsonKey(fromJson: _parseSafeString) String? title,
    @JsonKey(fromJson: _parseSafeString) String? description,
    @JsonKey(fromJson: _parseSafeString) String? location,
    @JsonKey(fromJson: _parseSafeString) String? employer_select_status,
    @JsonKey(fromJson: _parseSafeString) String? created_at,
    @JsonKey(fromJson: _parseSafeString) String? created_date,
    @JsonKey(fromJson: _parseSafeString) String? aadhar_no,
    @JsonKey(fromJson: _parseSafeString) String? mobile_no,
    @JsonKey(fromJson: _parseSafeString) String? company_name,
    @JsonKey(fromJson: _parseSafeString) String? cin_no,
    @JsonKey(fromJson: _parseSafeString) String? gender,
    @JsonKey(fromJson: _parseSafeString) String? skill,
    @JsonKey(fromJson: _parseSafeString) String? education,
    @JsonKey(fromJson: _parseSafeString) String? experience,
    @JsonKey(fromJson: _parseSafeString) String? image,
    @JsonKey(fromJson: _parseSafeString) String? user_profile_image,
    @JsonKey(fromJson: _parseSafeString) String? salary_range,
    @JsonKey(fromJson: _parseSafeInt) int? salary_range_id,
    @JsonKey(fromJson: _parseSafeString) String? salary,
    @JsonKey(fromJson: _parseSafeString) String? salary_amount,
    @JsonKey(fromJson: _parseSafeInt) int? salary_type_id,
    @JsonKey(fromJson: _parseSafeString) String? salary_type,
    @JsonKey(fromJson: _parseSafeString) String? key_responsibilities,
    @JsonKey(fromJson: _parseSafeString) String? qualification,
    @JsonKey(fromJson: _parseSafeString) String? company_description,
    @JsonKey(fromJson: _parseSafeString) String? main_category_name,
    @JsonKey(fromJson: _parseSafeString) String? apply_status,
    @JsonKey(fromJson: _parseSafeNullableBool) bool? save_status,               // var Boolean? in Kotlin — nullable + mutable UI state
    @JsonKey(fromJson: _parseSafeString) String? job_request_status,
    @JsonKey(fromJson: _parseSafeString) String? job_request_date,
    @JsonKey(fromJson: _parseSafeString) String? jab_request_id, // typo preserved from Kotlin
    @JsonKey(fromJson: _parseSafeString) String? job_expiry_date,
    @JsonKey(fromJson: _parseSafeString) String? job_id,
    @JsonKey(fromJson: _parseSafeInt) int? state_id,
    @JsonKey(fromJson: _parseSafeInt) int? district_id,
    @JsonKey(fromJson: _parseSafeInt) int? gender_id,
    @JsonKey(fromJson: _parseSafeInt) int? education_id,
    @JsonKey(fromJson: _parseSafeString) String? main_category_id,
    @JsonKey(fromJson: _parseSafeString) String? job_role_id,
    @JsonKey(fromJson: _parseSafeString) String? job_role,
    @JsonKey(fromJson: _parseSafeString) String? state_name,
    @JsonKey(fromJson: _parseSafeString) String? district_name,
    @JsonKey(fromJson: _parseSafeString) String? save_date,
    @JsonKey(fromJson: _parseSafeString) String? apply_date,
    @Default([]) List<JobType> job_types,
    @Default([]) List<Category> categories,
    @Default([]) List<SubCategory> sub_categories,
  }) = _Job;

  factory Job.fromJson(Map<String, dynamic> json) => _$JobFromJson(json);
}

// =============================================================================
// JobType
// =============================================================================

/// Flutter/Freezed equivalent of Kotlin [JobType].
@freezed
class JobType with _$JobType {
  const factory JobType({
    @JsonKey(fromJson: _parseSafeInt) int? job_type_ids,
    @JsonKey(fromJson: _parseSafeInt) int? id,
    @JsonKey(fromJson: _parseSafeString) String? job_type_names,
    @JsonKey(fromJson: _parseSafeString) String? job_type,
  }) = _JobType;

  factory JobType.fromJson(Map<String, dynamic> json) =>
      _$JobTypeFromJson(json);
}

// =============================================================================
// Category
// =============================================================================

/// Flutter/Freezed equivalent of Kotlin [Category].
@freezed
class Category with _$Category {
  const factory Category({
    @JsonKey(fromJson: _parseSafeInt) int? category_ids,
    @JsonKey(fromJson: _parseSafeInt) int? vacancies,           // var in Kotlin — mutable UI state
    @JsonKey(fromJson: _parseSafeString) String? category_names,
    @JsonKey(fromJson: _parseSafeBool) @Default(false) bool isSelected,     // var isSelected: Boolean = false
    @JsonKey(fromJson: _parseSafeBool) @Default(false) bool category_applied, // var — mutable UI state
  }) = _Category;

  factory Category.fromJson(Map<String, dynamic> json) =>
      _$CategoryFromJson(json);
}

// =============================================================================
// SubCategory
// =============================================================================

/// Flutter/Freezed equivalent of Kotlin [SubCategory].
@freezed
class SubCategory with _$SubCategory {
  const factory SubCategory({
    @JsonKey(fromJson: _parseSafeInt) int? vacancies,
    @JsonKey(fromJson: _parseSafeInt) int? sub_category_ids,
    @JsonKey(fromJson: _parseSafeString) String? sub_category_names,
  }) = _SubCategory;

  factory SubCategory.fromJson(Map<String, dynamic> json) =>
      _$SubCategoryFromJson(json);
}

// =============================================================================
// ApplyVacancyRequest
// =============================================================================

/// Flutter/Freezed equivalent of Kotlin [ApplyVacancyRequest].
@freezed
class ApplyVacancyRequest with _$ApplyVacancyRequest {
  const factory ApplyVacancyRequest({
    @JsonKey(fromJson: _parseSafeString) String? user_id,
    @JsonKey(fromJson: _parseSafeString) String? job_id,
    @Default([]) List<int> category_id,
  }) = _ApplyVacancyRequest;

  factory ApplyVacancyRequest.fromJson(Map<String, dynamic> json) =>
      _$ApplyVacancyRequestFromJson(json);
}

// =============================================================================
// ApplyVacancyResponse
// =============================================================================

/// Flutter/Freezed equivalent of Kotlin [ApplyVacancyResponse].
@freezed
class ApplyVacancyResponse with _$ApplyVacancyResponse {
  const factory ApplyVacancyResponse({
    @JsonKey(fromJson: _parseSafeInt) int? code,
    @JsonKey(fromJson: _parseSafeString) String? status,
    @JsonKey(fromJson: _parseSafeString) String? message,
  }) = _ApplyVacancyResponse;

  factory ApplyVacancyResponse.fromJson(Map<String, dynamic> json) =>
      _$ApplyVacancyResponseFromJson(json);
}