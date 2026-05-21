import 'package:freezed_annotation/freezed_annotation.dart';

part 'add_job_post_response.freezed.dart';
part 'add_job_post_response.g.dart';

// =============================================================================
// AddJobPostResponse
// =============================================================================

/// Flutter/Freezed equivalent of Kotlin [AddJobPostResponse].
///
/// Kotlin original:
/// ```kotlin
/// data class AddJobPostResponse(
///     val code: Int,
///     val status: Boolean,
///     val message: String
/// )
/// ```
@freezed
class AddJobPostResponse with _$AddJobPostResponse {
  const factory AddJobPostResponse({
    @Default(0) int code,
    @Default(false) bool status,
    @Default('') String message,
  }) = _AddJobPostResponse;

  factory AddJobPostResponse.fromJson(Map<String, dynamic> json) =>
      _$AddJobPostResponseFromJson(json);
}

// =============================================================================
// AddJobPostRequest
// =============================================================================

/// Flutter/Freezed equivalent of Kotlin [AddJobPostRequest].
///
/// Kotlin original:
/// ```kotlin
/// data class AddJobPostRequest(
///     val user_id: String,
///     val job_role_id: String,
///     val title: String,
///     val description: String,
///     val state_id: Int,
///     val district_id: Int,
///     val gender_id: Int,
///     val location: String,
///     val job_type_ids: List<Int>,
///     val company_name: String,
///     val cin_no: String,
///     val salary_type_id: Int,
///     val salary_range_id: Int,
///     val categories: List<CategoryVacancy>,
///     val main_category_id: String,
///     val sub_categories: List<SubCategoryVacancy>,
///     val key_responsibilities: String,
///     val skill: String,
///     val education_id: Int,
///     val experience: String,
///     val qualification: String,
///     val company_description: String,
///     val job_expiry_date: String,
///     val job_post_image: String,
///     val salary_amount: String
/// )
/// ```
@freezed
class AddJobPostRequest with _$AddJobPostRequest {
  const factory AddJobPostRequest({
    @Default('') String user_id,
    @Default('') String job_role_id,
    @Default('') String title,
    @Default('') String description,
    @Default(0) int state_id,
    @Default(0) int district_id,
    @Default(0) int gender_id,
    @Default('') String location,
    @Default([]) List<int> job_type_ids,
    @Default('') String company_name,
    @Default('') String cin_no,
    @Default(0) int salary_type_id,
    @Default(0) int salary_range_id,
    @Default([]) List<CategoryVacancy> categories,     // Now using categories with vacancies
    @Default('') String main_category_id,
    @Default([]) List<SubCategoryVacancy> sub_categories, // Now using sub_categories with vacancies
    @Default('') String key_responsibilities,
    @Default('') String skill,
    @Default(0) int education_id,
    @Default('') String experience,
    @Default('') String qualification,
    @Default('') String company_description,
    @Default('') String job_expiry_date,
    @Default('') String job_post_image,
    @Default('') String salary_amount,
  }) = _AddJobPostRequest;

  factory AddJobPostRequest.fromJson(Map<String, dynamic> json) =>
      _$AddJobPostRequestFromJson(json);
}

// =============================================================================
// CategoryVacancy
// =============================================================================

/// Flutter/Freezed equivalent of Kotlin [CategoryVacancy].
///
/// Kotlin original:
/// ```kotlin
/// data class CategoryVacancy(
///     val category_id: Int,
///     val vacancies: Int
/// )
/// ```
@freezed
class CategoryVacancy with _$CategoryVacancy {
  const factory CategoryVacancy({
    @Default(0) int category_id,
    @Default(0) int vacancies,
  }) = _CategoryVacancy;

  factory CategoryVacancy.fromJson(Map<String, dynamic> json) =>
      _$CategoryVacancyFromJson(json);
}

// =============================================================================
// SubCategoryVacancy
// =============================================================================

/// Flutter/Freezed equivalent of Kotlin [SubCategoryVacancy].
///
/// Kotlin original:
/// ```kotlin
/// data class SubCategoryVacancy(
///     val sub_category_id: Int,
///     val vacancies: Int
/// )
/// ```
@freezed
class SubCategoryVacancy with _$SubCategoryVacancy {
  const factory SubCategoryVacancy({
    @Default(0) int sub_category_id,
    @Default(0) int vacancies,
  }) = _SubCategoryVacancy;

  factory SubCategoryVacancy.fromJson(Map<String, dynamic> json) =>
      _$SubCategoryVacancyFromJson(json);
}