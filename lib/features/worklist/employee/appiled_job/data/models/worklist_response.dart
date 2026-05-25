// ignore_for_file: invalid_annotation_target

import 'package:freezed_annotation/freezed_annotation.dart';

part 'worklist_response.freezed.dart';
part 'worklist_response.g.dart';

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
// WorklistResponse — root wrapper
// =============================================================================

/// Flutter/Freezed equivalent of Kotlin [WorklistResponse].
@freezed
class WorklistResponse with _$WorklistResponse {
  const factory WorklistResponse({
    @JsonKey(fromJson: _parseSafeString) String? code,   // String — not Int
    @JsonKey(fromJson: _parseSafeString) String? status,
    @Default([]) List<WorklistData> data,
    @Default([]) List<Category> categories,
    @JsonKey(fromJson: _parseSafeString) String? message,
  }) = _WorklistResponse;

  factory WorklistResponse.fromJson(Map<String, dynamic> json) =>
      _$WorklistResponseFromJson(json);
}

// =============================================================================
// WorklistData
// =============================================================================

/// Flutter/Freezed equivalent of Kotlin [WorklistData].
@freezed
class WorklistData with _$WorklistData {
  const factory WorklistData({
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
    @JsonKey(fromJson: _parseSafeString) String? created_date,
    @JsonKey(fromJson: _parseSafeString) String? aadhar_no,
    @JsonKey(fromJson: _parseSafeString) String? mobile_no,
    @JsonKey(fromJson: _parseSafeString) String? company_name,
    @JsonKey(fromJson: _parseSafeString) String? gender,
    @JsonKey(fromJson: _parseSafeString) String? education,
    @JsonKey(fromJson: _parseSafeString) String? experience,
    @JsonKey(fromJson: _parseSafeString) String? image,
    @JsonKey(fromJson: _parseSafeString) String? salary_range,
    @JsonKey(fromJson: _parseSafeString) String? salary_range_id,   // String — not Int
    @JsonKey(fromJson: _parseSafeString) String? salary,
    @JsonKey(fromJson: _parseSafeString) String? salary_amount,
    @JsonKey(fromJson: _parseSafeString) String? salary_type_id,    // String — not Int
    @JsonKey(fromJson: _parseSafeString) String? salary_type,
    @JsonKey(fromJson: _parseSafeString) String? key_responsibilities,
    @JsonKey(fromJson: _parseSafeString) String? qualification,
    @JsonKey(fromJson: _parseSafeString) String? company_description,
    @JsonKey(fromJson: _parseSafeString) String? main_category_name,
    @JsonKey(fromJson: _parseSafeString) String? apply_status,
    @JsonKey(fromJson: _parseSafeString) String? save_status,                   // var String? in Kotlin — nullable + mutable UI state
    @JsonKey(fromJson: _parseSafeString) String? job_request_status,
    @JsonKey(fromJson: _parseSafeString) String? job_request_date,
    @JsonKey(fromJson: _parseSafeString) String? jab_request_id,    // typo preserved from Kotlin
    @JsonKey(fromJson: _parseSafeString) String? job_expiry_date,
    @JsonKey(fromJson: _parseSafeString) String? job_id,
    @JsonKey(fromJson: _parseSafeString) String? state_id,          // String — not Int
    @JsonKey(fromJson: _parseSafeString) String? district_id,       // String — not Int
    @JsonKey(fromJson: _parseSafeString) String? gender_id,         // String — not Int
    @JsonKey(fromJson: _parseSafeString) String? education_id,      // String — not Int
    @JsonKey(fromJson: _parseSafeString) String? main_category_id,
    @JsonKey(fromJson: _parseSafeString) String? state_name,
    @JsonKey(fromJson: _parseSafeString) String? district_name,
    @JsonKey(fromJson: _parseSafeString) String? save_date,
    @JsonKey(fromJson: _parseSafeString) String? apply_date,
    @Default([]) List<JobType> job_types,
    @Default([]) List<Category> categories,
    @Default([]) List<SubCategory> sub_categories,
  }) = _WorklistData;

  factory WorklistData.fromJson(Map<String, dynamic> json) =>
      _$WorklistDataFromJson(json);
}

// =============================================================================
// JobType
// =============================================================================

/// Flutter/Freezed equivalent of Kotlin [JobType].
@freezed
class JobType with _$JobType {
  const factory JobType({
    @JsonKey(fromJson: _parseSafeString) String? job_type_ids, // String — not Int
    @JsonKey(fromJson: _parseSafeString) String? id,           // String — not Int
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
    @JsonKey(fromJson: _parseSafeString) String? category_ids,    // String — not Int
    @JsonKey(fromJson: _parseSafeString) String? vacancies,       // var String in Kotlin — mutable UI state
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
    @JsonKey(fromJson: _parseSafeString) String? vacancies,         // String — not Int
    @JsonKey(fromJson: _parseSafeString) String? sub_category_ids,  // String — not Int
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
    @Default([]) List<String> category_id, // List<String> — not List<Int>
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
    @JsonKey(fromJson: _parseSafeString) String? code,   // String — not Int
    @JsonKey(fromJson: _parseSafeString) String? status,
    @JsonKey(fromJson: _parseSafeString) String? message,
  }) = _ApplyVacancyResponse;

  factory ApplyVacancyResponse.fromJson(Map<String, dynamic> json) =>
      _$ApplyVacancyResponseFromJson(json);
}