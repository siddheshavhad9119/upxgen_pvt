import 'package:freezed_annotation/freezed_annotation.dart';

part 'got_job_response.freezed.dart';
part 'got_job_response.g.dart';

// =============================================================================
// GotJobResponse — root wrapper
// =============================================================================

/// Flutter/Freezed equivalent of Kotlin [GotJobResponse].
///
/// Kotlin original:
/// ```kotlin
/// data class GotJobResponse(
///     val code: Int,
///     val status: String,
///     val message: String,
///     val data: List<Job>
/// )
/// ```
@freezed
class GotJobResponse with _$GotJobResponse {
  const factory GotJobResponse({
    @Default(0) int code,
    @Default('') String status,
    @Default('') String message,
    @Default([]) List<Job> data,
  }) = _GotJobResponse;

  factory GotJobResponse.fromJson(Map<String, dynamic> json) =>
      _$GotJobResponseFromJson(json);
}

// =============================================================================
// Job
// =============================================================================

/// Flutter/Freezed equivalent of Kotlin [Job].
///
/// Kotlin original:
/// ```kotlin
/// data class Job(
///     val id: String,
///     val title: String,
///     val description: String,
///     val location: String,
///     val created_date: String,
///     val profile_image: String,
///     val employee_name: String,
///     val address: String,
///     val designation: String,
///     val job_title: String,
///     val aadhar_no: String,
///     val company_name: String,
///     val image: String?,
///     var save_status: Boolean?,
///     val salary_range: String,
///     val salary: String,
///     val salary_amount: String,
///     val salary_type: String,
///     val recently_added: Boolean,
///     val job_types: List<JobType>,
///     val categories: List<Category>,
///     val sub_categories: List<SubCategory>
/// )
/// ```
///
/// Note: [image] is nullable (String?) matching Kotlin.
/// [save_status] is nullable Boolean? and var (mutable UI state) in Kotlin.
@freezed
class Job with _$Job {
  const factory Job({
    @Default('') String id,
    @Default('') String title,
    @Default('') String description,
    @Default('') String location,
    @Default('') String created_date,
    @Default('') String profile_image,
    @Default('') String employee_name,
    @Default('') String address,
    @Default('') String designation,
    @Default('') String job_title,
    @Default('') String aadhar_no,
    @Default('') String company_name,
    String? image,             // nullable — matches Kotlin String?
    bool? save_status,         // var Boolean? in Kotlin — nullable + mutable UI state
    @Default('') String salary_range,
    @Default('') String salary,
    @Default('') String salary_amount,
    @Default('') String salary_type,
    @Default(false) bool recently_added,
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
///     val job_type_names: String
/// )
/// ```
@freezed
class JobType with _$JobType {
  const factory JobType({
    @Default(0) int job_type_ids,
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
///     val category_names: String
/// )
/// ```
@freezed
class Category with _$Category {
  const factory Category({
    @Default(0) int category_ids,
    @Default('') String category_names,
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
///     val sub_category_names: String
/// )
/// ```
@freezed
class SubCategory with _$SubCategory {
  const factory SubCategory({
    @Default(0) int sub_category_ids,
    @Default('') String sub_category_names,
  }) = _SubCategory;

  factory SubCategory.fromJson(Map<String, dynamic> json) =>
      _$SubCategoryFromJson(json);
}