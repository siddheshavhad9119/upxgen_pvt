import 'package:freezed_annotation/freezed_annotation.dart';

part 'job_response.freezed.dart';
part 'job_response.g.dart';

// =============================================================================
// JobResponse — root wrapper
// =============================================================================

/// Flutter/Freezed equivalent of Kotlin [JobResponse].
///
/// Kotlin original (package: com.uvk.internkart.ui.employeer.worklist.list.job_request_list):
/// ```kotlin
/// data class JobResponse(
///     val code: String,
///     val status: String,
///     val message: String,
///     val data: List<JobItem>
/// )
/// ```
@freezed
class JobResponse with _$JobResponse {
  const factory JobResponse({
    @Default('') String code,    // String — not Int
    @Default('') String status,
    @Default('') String message,
    @Default([]) List<JobItem> data,
  }) = _JobResponse;

  factory JobResponse.fromJson(Map<String, dynamic> json) =>
      _$JobResponseFromJson(json);
}

// =============================================================================
// JobItem
// =============================================================================

/// Flutter/Freezed equivalent of Kotlin [JobItem].
///
/// Kotlin original:
/// ```kotlin
/// data class JobItem(
///     val id: String, val job_title: String, val job_id: String,
///     val employer_id: String, val employer_name: String,
///     val user_name: String, val title: String, val name: String,
///     val mobile_no: String, val address: String, val skill: String,
///     val job_request_date: String, val apply_date: String,
///     val email: String, val profile_image: String, val aadhar_image: String,
///     val company_name: String, val description: String,
///     val empdata: List<EmployeeData>,
///     val available_status: String, val selected_status: String,
///     val designation: String,
///     var select_status: String,   // var — mutable UI state
///     val location: String, val salary: String, val salary_type: String,
///     val created_at: String,
///     val job_types: List<JobType>,
///     val categories: List<Category>,
///     val sub_categories: List<SubCategory>,
///     val applied_categories: List<ApplyCategory>
/// )
/// ```
///
/// Note: [select_status] is `var` in Kotlin — mutable UI state.
@freezed
class JobItem with _$JobItem {
  const factory JobItem({
    @Default('') String id,
    @Default('') String job_title,
    @Default('') String job_id,
    @Default('') String employer_id,
    @Default('') String employer_name,
    @Default('') String user_name,
    @Default('') String title,
    @Default('') String name,
    @Default('') String mobile_no,
    @Default('') String address,
    @Default('') String skill,
    @Default('') String job_request_date,
    @Default('') String apply_date,
    @Default('') String email,
    @Default('') String profile_image,
    @Default('') String aadhar_image,
    @Default('') String company_name,
    @Default('') String description,
    @Default([]) List<EmployeeData> empdata,
    @Default('') String available_status,
    @Default('') String selected_status,
    @Default('') String designation,
    @Default('') String select_status, // var in Kotlin — mutable UI state
    @Default('') String location,
    @Default('') String salary,
    @Default('') String salary_type,
    @Default('') String created_at,
    @Default([]) List<JobType> job_types,
    @Default([]) List<Category> categories,
    @Default([]) List<SubCategory> sub_categories,
    @Default([]) List<ApplyCategory> applied_categories,
  }) = _JobItem;

  factory JobItem.fromJson(Map<String, dynamic> json) =>
      _$JobItemFromJson(json);
}

// =============================================================================
// EmployeeData
// =============================================================================

/// Flutter/Freezed equivalent of Kotlin [EmployeeData].
///
/// Kotlin original:
/// ```kotlin
/// data class EmployeeData(
///     val job_request_id: String?,
///     val id: String?,
///     val job_id: String?,
///     val job_request_status: String?,
///     val job_request_date: String?,
///     val status_date: String?,
///     val user_id: String,
///     val apply_id: String,
///     val address: String,
///     val profile_image: String,
///     val designation: String,
///     val user_name: String,
///     val mobile_no: String,
///     val select_status: String?,
///     val employer_select_status: String?,
///     val apply_status: String?,
///     val apply_date: String?
/// )
/// ```
@freezed
class EmployeeData with _$EmployeeData {
  const factory EmployeeData({
    String? job_request_id,
    String? id,
    String? job_id,
    String? job_request_status,
    String? job_request_date,
    String? status_date,
    @Default('') String user_id,
    @Default('') String apply_id,
    @Default('') String address,
    @Default('') String profile_image,
    @Default('') String designation,
    @Default('') String user_name,
    @Default('') String mobile_no,
    String? select_status,
    String? employer_select_status,
    String? apply_status,
    String? apply_date,
  }) = _EmployeeData;

  factory EmployeeData.fromJson(Map<String, dynamic> json) =>
      _$EmployeeDataFromJson(json);
}

// =============================================================================
// UpdateStatusRequest
// =============================================================================

/// Flutter/Freezed equivalent of Kotlin [UpdateStatusRequest].
///
/// Kotlin original:
/// ```kotlin
/// data class UpdateStatusRequest(
///     val token: String,
///     val employer_ids: List<String>,
///     val employee_id: String,
///     val job_ids: List<String>,
///     val action: List<String>
/// )
/// ```
@freezed
class UpdateStatusRequest with _$UpdateStatusRequest {
  const factory UpdateStatusRequest({
    @Default('') String token,
    @Default([]) List<String> employer_ids,
    @Default('') String employee_id,
    @Default([]) List<String> job_ids,
    @Default([]) List<String> action,
  }) = _UpdateStatusRequest;

  factory UpdateStatusRequest.fromJson(Map<String, dynamic> json) =>
      _$UpdateStatusRequestFromJson(json);
}

// =============================================================================
// UpdateStatusResponse
// =============================================================================

/// Flutter/Freezed equivalent of Kotlin [UpdateStatusResponse].
///
/// Kotlin original:
/// ```kotlin
/// data class UpdateStatusResponse(
///     val code: Int,
///     val status: String,
///     val message: String
/// )
/// ```
@freezed
class UpdateStatusResponse with _$UpdateStatusResponse {
  const factory UpdateStatusResponse({
    @Default(0) int code,
    @Default('') String status,
    @Default('') String message,
  }) = _UpdateStatusResponse;

  factory UpdateStatusResponse.fromJson(Map<String, dynamic> json) =>
      _$UpdateStatusResponseFromJson(json);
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
///     val category_ids: String,  // String — not Int
///     val category_names: String,
///     val name: String,
/// )
/// ```
///
/// Note: no [vacancies] field in this package — unlike other Category classes.
@freezed
class Category with _$Category {
  const factory Category({
    @Default('') String category_ids,  // String — not Int
    @Default('') String category_names,
    @Default('') String name,
    // Note: no vacancies field — differs from other packages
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
// ApplyCategory
// =============================================================================

/// Flutter/Freezed equivalent of Kotlin [ApplyCategory].
///
/// Kotlin original:
/// ```kotlin
/// data class ApplyCategory(
///     val id: String,
///     val name: String
/// )
/// ```
@freezed
class ApplyCategory with _$ApplyCategory {
  const factory ApplyCategory({
    @Default('') String id,
    @Default('') String name,
  }) = _ApplyCategory;

  factory ApplyCategory.fromJson(Map<String, dynamic> json) =>
      _$ApplyCategoryFromJson(json);
}

// =============================================================================
// EmployeerRequest  (note: typo preserved from Kotlin)
// =============================================================================

/// Flutter/Freezed equivalent of Kotlin [EmployeerRequest].
///
/// Note: [EmployeerRequest] — typo preserved exactly from Kotlin source.
/// Redefined in this package.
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