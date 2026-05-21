import 'package:freezed_annotation/freezed_annotation.dart';

part 'post_job_response.freezed.dart';
part 'post_job_response.g.dart';

// =============================================================================
// PostJobResponse — root wrapper
// =============================================================================

/// Flutter/Freezed equivalent of Kotlin [PostJobResponse].
///
/// Kotlin original (package: com.uvk.internkart.ui.employeer.worklist.list.response):
/// ```kotlin
/// data class PostJobResponse(
///     val code: String,
///     val status: String,
///     val count: String,
///     val message: String,
///     val data: List<PostJobData>
/// )
/// ```
@freezed
class PostJobResponse with _$PostJobResponse {
  const factory PostJobResponse({
    @Default('') String code,    // String — not Int
    @Default('') String status,
    @Default('') String count,   // String — not Int
    @Default('') String message,
    @Default([]) List<PostJobData> data,
  }) = _PostJobResponse;

  factory PostJobResponse.fromJson(Map<String, dynamic> json) =>
      _$PostJobResponseFromJson(json);
}

// =============================================================================
// PostJobData
// =============================================================================

/// Flutter/Freezed equivalent of Kotlin [PostJobData].
///
/// Kotlin original:
/// ```kotlin
/// data class PostJobData(
///     val id: String, val user_id: String,
///     val available_status: String, val selected_status: String,
///     val user_name: String, val mobile_no: String, val email: String,
///     val skill: String, val designation: String, val address: String,
///     val profile_image: String, val image: String,
///     val job_request_date: String, val job_request_id: String,
///     val title: String, val description: String, val location: String,
///     val name: String, val company_name: String,
///     val salary_amount: String, val salary: String, val salary_type: String,
///     val created_at: String, val job_expiry_date: String, val job_role: String,
///     val job_types: List<JobType>,
///     val categories: List<Category>,
///     val sub_categories: List<SubCategory>,
///     val job_title: String, val job_id: String,
///     val empdata: List<EmpData>
/// )
/// ```
@freezed
class PostJobData with _$PostJobData {
  const factory PostJobData({
    @Default('') String id,
    @Default('') String user_id,
    @Default('') String available_status,
    @Default('') String selected_status,
    @Default('') String user_name,
    @Default('') String mobile_no,
    @Default('') String email,
    @Default('') String skill,
    @Default('') String designation,
    @Default('') String address,
    @Default('') String profile_image,
    @Default('') String image,
    @Default('') String job_request_date,
    @Default('') String job_request_id,
    @Default('') String title,
    @Default('') String description,
    @Default('') String location,
    @Default('') String name,
    @Default('') String company_name,
    @Default('') String salary_amount,
    @Default('') String salary,
    @Default('') String salary_type,
    @Default('') String created_at,
    @Default('') String job_expiry_date,
    @Default('') String job_role,
    @Default([]) List<JobType> job_types,
    @Default([]) List<Category> categories,
    @Default([]) List<SubCategory> sub_categories,
    @Default('') String job_title,
    @Default('') String job_id,
    @Default([]) List<EmpData> empdata,
  }) = _PostJobData;

  factory PostJobData.fromJson(Map<String, dynamic> json) =>
      _$PostJobDataFromJson(json);
}

// =============================================================================
// EmpData
// =============================================================================

/// Flutter/Freezed equivalent of Kotlin [EmpData].
///
/// Kotlin original:
/// ```kotlin
/// data class EmpData(
///     val job_request_id: String?,
///     val job_id: String?,
///     val job_request_status: String?,
///     val job_request_date: String?,
///     val status_date: String?,
///     val user_id: String,
///     val user_name: String,
///     val mobile_no: String,
///     val email: String,
///     val select_status: String?,
///     val apply_status: String?,
///     val apply_date: String?
/// )
/// ```
@freezed
class EmpData with _$EmpData {
  const factory EmpData({
    String? job_request_id,
    String? job_id,
    String? job_request_status,
    String? job_request_date,
    String? status_date,
    @Default('') String user_id,
    @Default('') String user_name,
    @Default('') String mobile_no,
    @Default('') String email,
    String? select_status,
    String? apply_status,
    String? apply_date,
  }) = _EmpData;

  factory EmpData.fromJson(Map<String, dynamic> json) =>
      _$EmpDataFromJson(json);
}

// =============================================================================
// JobType
// =============================================================================

/// Flutter/Freezed equivalent of Kotlin [JobType].
///
/// Kotlin original:
/// ```kotlin
/// data class JobType(
///     val job_type_ids: String,   // String — not Int
///     val job_type_names: String
/// )
/// ```
@freezed
class JobType with _$JobType {
  const factory JobType({
    @Default('') String job_type_ids,  // String — not Int
    @Default('') String job_type_names,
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
///     val category_ids: String,   // String — not Int
///     val category_names: String,
///     val vacancies: String,
///     val name: String,
/// )
/// ```
@freezed
class Category with _$Category {
  const factory Category({
    @Default('') String category_ids,  // String — not Int
    @Default('') String category_names,
    @Default('') String vacancies,     // String
    @Default('') String name,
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
///     val sub_category_ids: String,  // String — not Int
///     val sub_category_names: String,
///     val name: String
/// )
/// ```
@freezed
class SubCategory with _$SubCategory {
  const factory SubCategory({
    @Default('') String sub_category_ids,  // String — not Int
    @Default('') String sub_category_names,
    @Default('') String name,
  }) = _SubCategory;

  factory SubCategory.fromJson(Map<String, dynamic> json) =>
      _$SubCategoryFromJson(json);
}

// =============================================================================
// EmployeerRequest  (note: typo preserved from Kotlin)
// =============================================================================

/// Flutter/Freezed equivalent of Kotlin [EmployeerRequest].
///
/// Note: [EmployeerRequest] — typo preserved exactly from Kotlin source.
/// Redefined in this package (same structure as employer package version).
///
/// Kotlin original:
/// ```kotlin
/// data class EmployeerRequest(
///     val token: String,
///     val user_id: String,
///     val job_id: String,
///     val employee_ids: List<String>
/// )
/// ```
@freezed
class EmployeerRequest with _$EmployeerRequest {
  const factory EmployeerRequest({
    @Default('') String token,
    @Default('') String user_id,
    @Default('') String job_id,
    @Default([]) List<String> employee_ids,
  }) = _EmployeerRequest;

  factory EmployeerRequest.fromJson(Map<String, dynamic> json) =>
      _$EmployeerRequestFromJson(json);
}