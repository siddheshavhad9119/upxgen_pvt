import 'package:freezed_annotation/freezed_annotation.dart';

part 'worklist_response.freezed.dart';
part 'worklist_response.g.dart';

// =============================================================================
// WorklistResponse — root wrapper
// =============================================================================

/// Flutter/Freezed equivalent of Kotlin [WorklistResponse].
///
/// Kotlin original:
/// ```kotlin
/// data class WorklistResponse(
///     val code: String,
///     val status: String,
///     val data: List<WorklistData>,
///     val categories: List<Category>,
///     val message: String
/// )
/// ```
///
/// Note: [code] is String here (unlike job_list package where it is Int).
@freezed
class WorklistResponse with _$WorklistResponse {
  const factory WorklistResponse({
    @Default('') String code,   // String — not Int
    @Default('') String status,
    @Default([]) List<WorklistData> data,
    @Default([]) List<Category> categories,
    @Default('') String message,
  }) = _WorklistResponse;

  factory WorklistResponse.fromJson(Map<String, dynamic> json) =>
      _$WorklistResponseFromJson(json);
}

// =============================================================================
// WorklistData
// =============================================================================

/// Flutter/Freezed equivalent of Kotlin [WorklistData].
///
/// Kotlin original:
/// ```kotlin
/// data class WorklistData(
///     val id: String, val user_id: String, val user_name: String,
///     val name: String, val profile_image: String, val save_job_id: String,
///     val title: String, val description: String, val location: String,
///     val employer_select_status: String,
///     val created_date: String,
///     val aadhar_no: String, val mobile_no: String,
///     val company_name: String, val gender: String,
///     val education: String, val experience: String,
///     val image: String,
///     val salary_range: String, val salary_range_id: String,
///     val salary: String, val salary_amount: String,
///     val salary_type_id: String, val salary_type: String,
///     val key_responsibilities: String, val qualification: String,
///     val company_description: String, val main_category_name: String,
///     val apply_status: String, var save_status: String?,
///     val job_request_status: String, val job_request_date: String,
///     val jab_request_id: String,   // typo preserved from Kotlin
///     val job_expiry_date: String, val job_id: String,
///     val state_id: String, val district_id: String,
///     val gender_id: String, val education_id: String,
///     val main_category_id: String,
///     val state_name: String, val district_name: String,
///     val save_date: String, val apply_date: String,
///     val job_types: List<JobType>,
///     val categories: List<Category>,
///     val sub_categories: List<SubCategory>
/// )
/// ```
///
/// Note: [save_status] is String? and var (mutable UI state) in Kotlin.
/// [jab_request_id] — typo preserved from Kotlin.
/// All id fields (salary_range_id, salary_type_id, state_id etc.) are String here.
@freezed
class WorklistData with _$WorklistData {
  const factory WorklistData({
    @Default('') String id,
    @Default('') String user_id,
    @Default('') String user_name,
    @Default('') String name,
    @Default('') String profile_image,
    @Default('') String save_job_id,
    @Default('') String title,
    @Default('') String description,
    @Default('') String location,
    @Default('') String employer_select_status,
    @Default('') String created_date,
    @Default('') String aadhar_no,
    @Default('') String mobile_no,
    @Default('') String company_name,
    @Default('') String gender,
    @Default('') String education,
    @Default('') String experience,
    @Default('') String image,
    @Default('') String salary_range,
    @Default('') String salary_range_id,   // String — not Int
    @Default('') String salary,
    @Default('') String salary_amount,
    @Default('') String salary_type_id,    // String — not Int
    @Default('') String salary_type,
    @Default('') String key_responsibilities,
    @Default('') String qualification,
    @Default('') String company_description,
    @Default('') String main_category_name,
    @Default('') String apply_status,
    String? save_status,                   // var String? in Kotlin — nullable + mutable UI state
    @Default('') String job_request_status,
    @Default('') String job_request_date,
    @Default('') String jab_request_id,    // typo preserved from Kotlin
    @Default('') String job_expiry_date,
    @Default('') String job_id,
    @Default('') String state_id,          // String — not Int
    @Default('') String district_id,       // String — not Int
    @Default('') String gender_id,         // String — not Int
    @Default('') String education_id,      // String — not Int
    @Default('') String main_category_id,
    @Default('') String state_name,
    @Default('') String district_name,
    @Default('') String save_date,
    @Default('') String apply_date,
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
///
/// Kotlin original:
/// ```kotlin
/// data class JobType(
///     val job_type_ids: String,
///     val id: String,
///     val job_type_names: String,
///     val job_type: String
/// )
/// ```
///
/// Note: [job_type_ids] and [id] are String here (not Int like job_list package).
@freezed
class JobType with _$JobType {
  const factory JobType({
    @Default('') String job_type_ids, // String — not Int
    @Default('') String id,           // String — not Int
    @Default('') String job_type_names,
    @Default('') String job_type,
  }) = _JobType;

  factory JobType.fromJson(Map<String, dynamic> json) =>
      _$JobTypeFromJson(json);
}

// =============================================================================
// Category
// =============================================================================

/// Flutter/Freezed equivalent of Kotlin [Category].
///
/// Kotlin original:
/// ```kotlin
/// data class Category(
///     val category_ids: String,
///     var vacancies: String,
///     val category_names: String,
///     var isSelected: Boolean = false,    // For checkbox selection
///     var category_applied: Boolean       // For checkbox selection
/// )
/// ```
///
/// Note: [category_ids] and [vacancies] are String here (not Int like job_list package).
/// [vacancies], [isSelected], [category_applied] are var (mutable UI state).
@freezed
class Category with _$Category {
  const factory Category({
    @Default('') String category_ids,    // String — not Int
    @Default('') String vacancies,       // var String in Kotlin — mutable UI state
    @Default('') String category_names,
    @Default(false) bool isSelected,     // var isSelected: Boolean = false
    @Default(false) bool category_applied, // var — mutable UI state
  }) = _Category;

  factory Category.fromJson(Map<String, dynamic> json) =>
      _$CategoryFromJson(json);
}

// =============================================================================
// SubCategory
// =============================================================================

/// Flutter/Freezed equivalent of Kotlin [SubCategory].
///
/// Kotlin original:
/// ```kotlin
/// data class SubCategory(
///     val vacancies: String,
///     val sub_category_ids: String,
///     val sub_category_names: String
/// )
/// ```
///
/// Note: all fields are String here (not Int like job_list package).
@freezed
class SubCategory with _$SubCategory {
  const factory SubCategory({
    @Default('') String vacancies,         // String — not Int
    @Default('') String sub_category_ids,  // String — not Int
    @Default('') String sub_category_names,
  }) = _SubCategory;

  factory SubCategory.fromJson(Map<String, dynamic> json) =>
      _$SubCategoryFromJson(json);
}

// =============================================================================
// ApplyVacancyRequest
// =============================================================================

/// Flutter/Freezed equivalent of Kotlin [ApplyVacancyRequest].
///
/// Kotlin original:
/// ```kotlin
/// data class ApplyVacancyRequest(
///     val user_id: String,
///     val job_id: String,
///     val category_id: List<String>
/// )
/// ```
///
/// Note: [category_id] is List<String> here (not List<Int> like job_list package).
@freezed
class ApplyVacancyRequest with _$ApplyVacancyRequest {
  const factory ApplyVacancyRequest({
    @Default('') String user_id,
    @Default('') String job_id,
    @Default([]) List<String> category_id, // List<String> — not List<Int>
  }) = _ApplyVacancyRequest;

  factory ApplyVacancyRequest.fromJson(Map<String, dynamic> json) =>
      _$ApplyVacancyRequestFromJson(json);
}

// =============================================================================
// ApplyVacancyResponse
// =============================================================================

/// Flutter/Freezed equivalent of Kotlin [ApplyVacancyResponse].
///
/// Kotlin original:
/// ```kotlin
/// data class ApplyVacancyResponse(
///     val code: String,
///     val status: String,
///     val message: String
/// )
/// ```
///
/// Note: [code] is String here (not Int like job_list package).
@freezed
class ApplyVacancyResponse with _$ApplyVacancyResponse {
  const factory ApplyVacancyResponse({
    @Default('') String code,   // String — not Int
    @Default('') String status,
    @Default('') String message,
  }) = _ApplyVacancyResponse;

  factory ApplyVacancyResponse.fromJson(Map<String, dynamic> json) =>
      _$ApplyVacancyResponseFromJson(json);
}