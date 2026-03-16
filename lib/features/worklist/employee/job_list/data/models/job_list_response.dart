import 'package:freezed_annotation/freezed_annotation.dart';

part 'job_list_response.freezed.dart';
part 'job_list_response.g.dart';

// =============================================================================
// MidWorkListModel
// =============================================================================

/// Flutter/Freezed equivalent of Kotlin [MidWorkListModel].
///
/// Kotlin original:
/// ```kotlin
/// data class MidWorkListModel(
///     val title: String,
///     val companyName: String,
///     val vacancy: String,
///     val salary: String,
///     val location: String,
///     val qualification: String,
///     val experiance: String,
///     val time: String,
///     val phoneNumber: String
/// )
/// ```
@freezed
class MidWorkListModel with _$MidWorkListModel {
  const factory MidWorkListModel({
    @Default('') String title,
    @Default('') String companyName,
    @Default('') String vacancy,
    @Default('') String salary,
    @Default('') String location,
    @Default('') String qualification,
    @Default('') String experiance, // typo preserved from Kotlin
    @Default('') String time,
    @Default('') String phoneNumber,
  }) = _MidWorkListModel;

  factory MidWorkListModel.fromJson(Map<String, dynamic> json) =>
      _$MidWorkListModelFromJson(json);
}

// =============================================================================
// JobListResp
// =============================================================================

/// Flutter/Freezed equivalent of Kotlin [JobListResp].
///
/// Kotlin original:
/// ```kotlin
/// data class JobListResp(
///     val code: Int,
///     val status: String,
///     val data: List<JobData>,
///     val message: String
/// )
/// ```
@freezed
class JobListResp with _$JobListResp {
  const factory JobListResp({
    @Default(0) int code,
    @Default('') String status,
    @Default([]) List<JobData> data,
    @Default('') String message,
  }) = _JobListResp;

  factory JobListResp.fromJson(Map<String, dynamic> json) =>
      _$JobListRespFromJson(json);
}

// =============================================================================
// JobData
// =============================================================================

/// Flutter/Freezed equivalent of Kotlin [JobData].
///
/// Kotlin original:
/// ```kotlin
/// data class JobData(
///     val id: String,
///     val title: String,
///     val job_type_id: String,
///     val description: String,
///     val location: String,
///     val aadhar_no: String,
///     val company_name: String,
///     val image: String,
///     val salary_range: String,
///     val category_id: String,
///     val sub_category_id: String,
///     val category_name: String,
///     val sub_category_name: String,
///     val job_type: String
/// )
/// ```
@freezed
class JobData with _$JobData {
  const factory JobData({
    @Default('') String id,
    @Default('') String title,
    @Default('') String job_type_id,
    @Default('') String description,
    @Default('') String location,
    @Default('') String aadhar_no,
    @Default('') String company_name,
    @Default('') String image,
    @Default('') String salary_range,
    @Default('') String category_id,
    @Default('') String sub_category_id,
    @Default('') String category_name,
    @Default('') String sub_category_name,
    @Default('') String job_type,
  }) = _JobData;

  factory JobData.fromJson(Map<String, dynamic> json) =>
      _$JobDataFromJson(json);
}

// =============================================================================
// JobListResponse  (used by all 3 API endpoints)
// =============================================================================

/// Flutter/Freezed equivalent of Kotlin [JobListResponse].
///
/// Kotlin original:
/// ```kotlin
/// data class JobListResponse(
///     val code: Int,
///     val status: String,
///     val data: List<Job>,
///     val categories: List<Category>,
///     val message: String
/// )
/// ```
@freezed
class JobListResponse with _$JobListResponse {
  const factory JobListResponse({
    @Default(0) int code,
    @Default('') String status,
    @Default([]) List<Job> data,
    @Default([]) List<Category> categories,
    @Default('') String message,
  }) = _JobListResponse;

  factory JobListResponse.fromJson(Map<String, dynamic> json) =>
      _$JobListResponseFromJson(json);
}

// =============================================================================
// Job
// =============================================================================

/// Flutter/Freezed equivalent of Kotlin [Job].
///
/// Kotlin original:
/// ```kotlin
/// data class Job(
///     val id: String, val user_id: String, val user_name: String,
///     val name: String, val profile_image: String, val save_job_id: String,
///     val title: String, val description: String, val location: String,
///     val employer_select_status: String,
///     val created_at: String, val created_date: String,
///     val aadhar_no: String, val mobile_no: String,
///     val company_name: String, val cin_no: String,
///     val gender: String, val skill: String, val education: String,
///     val experience: String, val image: String, val user_profile_image: String,
///     val salary_range: String, val salary_range_id: Int,
///     val salary: String, val salary_amount: String,
///     val salary_type_id: Int, val salary_type: String,
///     val key_responsibilities: String, val qualification: String,
///     val company_description: String, val main_category_name: String,
///     val apply_status: String, var save_status: Boolean?,
///     val job_request_status: String, val job_request_date: String,
///     val jab_request_id: String,  // typo preserved from Kotlin
///     val job_expiry_date: String, val job_id: String,
///     val state_id: Int, val district_id: Int,
///     val gender_id: Int, val education_id: Int,
///     val main_category_id: String,
///     val job_role_id: String, val job_role: String,
///     val state_name: String, val district_name: String,
///     val save_date: String, val apply_date: String,
///     val job_types: List<JobType>,
///     val categories: List<Category>,
///     val sub_categories: List<SubCategory>
/// )
/// ```
///
/// Note: [save_status] is nullable Boolean? and var (mutable UI state).
/// [jab_request_id] — typo preserved exactly from Kotlin source.
@freezed
class Job with _$Job {
  const factory Job({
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
    @Default('') String created_at,
    @Default('') String created_date,
    @Default('') String aadhar_no,
    @Default('') String mobile_no,
    @Default('') String company_name,
    @Default('') String cin_no,
    @Default('') String gender,
    @Default('') String skill,
    @Default('') String education,
    @Default('') String experience,
    @Default('') String image,
    @Default('') String user_profile_image,
    @Default('') String salary_range,
    @Default(0) int salary_range_id,
    @Default('') String salary,
    @Default('') String salary_amount,
    @Default(0) int salary_type_id,
    @Default('') String salary_type,
    @Default('') String key_responsibilities,
    @Default('') String qualification,
    @Default('') String company_description,
    @Default('') String main_category_name,
    @Default('') String apply_status,
    bool? save_status,               // var Boolean? in Kotlin — nullable + mutable UI state
    @Default('') String job_request_status,
    @Default('') String job_request_date,
    @Default('') String jab_request_id, // typo preserved from Kotlin
    @Default('') String job_expiry_date,
    @Default('') String job_id,
    @Default(0) int state_id,
    @Default(0) int district_id,
    @Default(0) int gender_id,
    @Default(0) int education_id,
    @Default('') String main_category_id,
    @Default('') String job_role_id,
    @Default('') String job_role,
    @Default('') String state_name,
    @Default('') String district_name,
    @Default('') String save_date,
    @Default('') String apply_date,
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
///
/// Kotlin original:
/// ```kotlin
/// data class JobType(
///     val job_type_ids: Int,
///     val id: Int,
///     val job_type_names: String,
///     val job_type: String
/// )
/// ```
@freezed
class JobType with _$JobType {
  const factory JobType({
    @Default(0) int job_type_ids,
    @Default(0) int id,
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
///     val category_ids: Int,
///     var vacancies: Int,
///     val category_names: String,
///     var isSelected: Boolean = false,    // For checkbox selection
///     var category_applied: Boolean       // For checkbox selection
/// )
/// ```
///
/// Note: [vacancies], [isSelected], [category_applied] are var (mutable UI state).
@freezed
class Category with _$Category {
  const factory Category({
    @Default(0) int category_ids,
    @Default(0) int vacancies,           // var in Kotlin — mutable UI state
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
///     val vacancies: Int,
///     val sub_category_ids: Int,
///     val sub_category_names: String
/// )
/// ```
@freezed
class SubCategory with _$SubCategory {
  const factory SubCategory({
    @Default(0) int vacancies,
    @Default(0) int sub_category_ids,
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
///     val category_id: List<Int>
/// )
/// ```
@freezed
class ApplyVacancyRequest with _$ApplyVacancyRequest {
  const factory ApplyVacancyRequest({
    @Default('') String user_id,
    @Default('') String job_id,
    @Default([]) List<int> category_id,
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
///     val code: Int,
///     val status: String,
///     val message: String
/// )
/// ```
@freezed
class ApplyVacancyResponse with _$ApplyVacancyResponse {
  const factory ApplyVacancyResponse({
    @Default(0) int code,
    @Default('') String status,
    @Default('') String message,
  }) = _ApplyVacancyResponse;

  factory ApplyVacancyResponse.fromJson(Map<String, dynamic> json) =>
      _$ApplyVacancyResponseFromJson(json);
}