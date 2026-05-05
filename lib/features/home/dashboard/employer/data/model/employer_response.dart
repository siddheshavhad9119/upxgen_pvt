import 'package:freezed_annotation/freezed_annotation.dart';

part 'employer_response.freezed.dart';
part 'employer_response.g.dart';

String _toString(dynamic value) {
  if (value == null) return '';
  return value.toString();
}

class _StringConverter implements JsonConverter<String, dynamic> {
  const _StringConverter();

  @override
  String fromJson(dynamic json) => _toString(json);

  @override
  dynamic toJson(String value) => value;
}


// =============================================================================
// EmployeerResponse — root wrapper (note: typo preserved from Kotlin)
// =============================================================================

/// Flutter/Freezed equivalent of Kotlin [EmployeerResponse].
///
/// Note: [EmployeerResponse] — typo preserved exactly from Kotlin source.
///
/// Kotlin original:
/// ```kotlin
/// data class EmployeerResponse(
///     val code: String,
///     val status: String,
///     val count: String,
///     val posted_status: Boolean,
///     val total_jobs_posted: Int,
///     val message: String,
///     val data: List<EmployeerData>
/// )
/// ```
@freezed
class EmployeerResponse with _$EmployeerResponse {
  const factory EmployeerResponse({
    @Default('') String code,             // String — not Int
    @Default('') String status,
    @Default('') String count,            // String — not Int
    @Default(false) bool posted_status,
    //@Default(0) int total_jobs_posted,
    @_StringConverter()
    @Default('')
    String total_jobs_posted,
    @Default('') String message,
    @Default([]) List<EmployeerData> data,
  }) = _EmployeerResponse;

  factory EmployeerResponse.fromJson(Map<String, dynamic> json) =>
      _$EmployeerResponseFromJson(json);
}

// =============================================================================
// EmployeerData  (note: typo preserved from Kotlin)
// =============================================================================

/// Flutter/Freezed equivalent of Kotlin [EmployeerData].
///
/// Note: [EmployeerData] — typo preserved exactly from Kotlin source.
///
/// Kotlin original:
/// ```kotlin
/// data class EmployeerData(
///     val id: String, val user_id: String,
///     val available_status: String, val selected_status: String,
///     val already_applied: String,
///     val user_name: String, val mobile_no: String, val email: String,
///     val mentor_education: String, val mentor_experience: String,
///     val skill: String, val mentor_skill: String,
///     val designation: String, val address: String,
///     val profile_image: String, val aadhar_image: String, val image: String,
///     val job_request_date: String, val job_request_id: String,
///     val title: String, val description: String, val location: String,
///     val name: String, val company_name: String,
///     val salary_amount: String, val salary: String, val salary_type: String,
///     val created_at: String,
///     val job_types: List<JobType>,
///     val categories: List<Category>,
///     val sub_categories: List<SubCategory>,
///     val mentor_connected_status: Boolean,
///     val job_title: String, val job_id: String,
///     val empdata: List<EmpData>
/// )
/// ```
@freezed
class EmployeerData with _$EmployeerData {
  const factory EmployeerData({
    //@Default('') String id,
    @_StringConverter()
    @Default('')
    String id,
    //@Default('') String user_id,
    @_StringConverter()
    @Default('')
    String user_id,
    @Default('') String available_status,
    @Default('') String selected_status,
    @Default('') String already_applied,
    @Default('') String user_name,
    @Default('') String mobile_no,
    @Default('') String email,
    @Default('') String mentor_education,
    @Default('') String mentor_experience,
    @Default('') String skill,
    @Default('') String mentor_skill,
    @Default('') String designation,
    @Default('') String address,
    @Default('') String profile_image,
    @Default('') String aadhar_image,
    @Default('') String image,
    @Default('') String job_request_date,
    @Default('') String job_request_id,
    @Default('') String title,
    @Default('') String description,
    @Default('') String location,
    @Default('') String name,
    @Default('') String company_name,
    //@Default('') String salary_amount,
    @_StringConverter()
    @Default('')
    String salary_amount,
    //@Default('') String salary,
    @_StringConverter()
    @Default('')
    String salary,
    @Default('') String salary_type,
    @Default('') String created_at,
    @Default([]) List<JobType> job_types,
    @Default([]) List<Category> categories,
    @Default([]) List<SubCategory> sub_categories,
    @Default(false) bool mentor_connected_status,
    @Default('') String job_title,
    @Default('') String job_id,
    @Default([]) List<EmpData> empdata,
  }) = _EmployeerData;

  factory EmployeerData.fromJson(Map<String, dynamic> json) =>
      _$EmployeerDataFromJson(json);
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
    //String? job_request_id,
    @_StringConverter()
    @Default('')
    String job_request_id,
    //String? job_id,
    @_StringConverter()
    @Default('')
    String job_id,
    String? job_request_status,
    String? job_request_date,
    String? status_date,
    //@Default('') String user_id,
    @_StringConverter()
    @Default('')
    String user_id,
    @Default('') String user_name,
    //@Default('') String mobile_no,
    @_StringConverter()
    @Default('')
    String mobile_no,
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
///     val job_type_ids: Int,
///     val job_type_names: String
/// )
/// ```
@freezed
class JobType with _$JobType {
  const factory JobType({
    //@Default(0) int job_type_ids,
    @_StringConverter()
    @Default('')
    String job_type_ids,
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
///     val category_ids: Int,
///     val category_names: String,
///     val vacancies: String,
///     val name: String,
/// )
/// ```
@freezed
class Category with _$Category {
  const factory Category({
    //@Default(0) int category_ids,
    @_StringConverter()
    @Default('')
    String category_ids,
    @Default('') String category_names,
    //@Default('') String vacancies, // String in Kotlin
    @_StringConverter()
    @Default('')
    String vacancies,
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
///     val sub_category_ids: Int,
///     val sub_category_names: String,
///     val name: String
/// )
/// ```
@freezed
class SubCategory with _$SubCategory {
  const factory SubCategory({
    //@Default(0) int sub_category_ids,
    @_StringConverter()
    @Default('')
    String sub_category_ids,
    @Default('') String sub_category_names,
    @Default('') String name,
    @_StringConverter()
    @Default('')
    String vacancies,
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
/// Used as @Body in [addSelectedEmployees] and [addVoiceSelectedEmployees].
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