import 'package:freezed_annotation/freezed_annotation.dart';

part 'update_job_post_response.freezed.dart';
part 'update_job_post_response.g.dart';

// =============================================================================
// UpdateJobPostResponse
// =============================================================================

/// Flutter/Freezed equivalent of Kotlin [UpdateJobPostResponse].
///
/// Kotlin original (package: com.uvk.internkart.ui.employeer.job_post.edit):
/// ```kotlin
/// data class UpdateJobPostResponse(
///     val code: Int,
///     val status: Boolean,
///     val message: String
/// )
/// ```
@freezed
class UpdateJobPostResponse with _$UpdateJobPostResponse {
  const factory UpdateJobPostResponse({
    @Default(0) int code,
    @Default(false) bool status,
    @Default('') String message,
  }) = _UpdateJobPostResponse;

  factory UpdateJobPostResponse.fromJson(Map<String, dynamic> json) =>
      _$UpdateJobPostResponseFromJson(json);
}

// =============================================================================
// UpdateJobPostRequest
// =============================================================================

/// Flutter/Freezed equivalent of Kotlin [UpdateJobPostRequest].
///
/// Kotlin original (package: com.uvk.internkart.ui.employeer.job_post.edit):
/// ```kotlin
/// data class UpdateJobPostRequest(
///     val job_id: String,
///     val user_id: String,
///     val job_role_id: String,
///     val title: String,
///     val description: String,
///     val location: String,
///     val job_type_ids: List<Int>,
///     val company_name: String,
///     val cin_no: String,
///     val salary_type_id: Int,
///     val salary_range_id: Int,
///     val salary_amount: String,
///     val main_category_id: String,
///     val categories: List<CategoryVacancy>,
///     val sub_categories: List<SubCategoryVacancy>,
///     val key_responsibilities: String,
///     val skill: String,
///     val qualification: String,
///     val company_description: String,
///     val job_expiry_date: String,
///     val state_id: Int,
///     val district_id: Int,
///     val gender_id: Int,
///     val education_id: Int,
///     val experience: String,
///     val job_post_image: String
/// )
/// ```
@freezed
class UpdateJobPostRequest with _$UpdateJobPostRequest {
  const factory UpdateJobPostRequest({
    @Default('') String job_id,
    @Default('') String user_id,
    @Default('') String job_role_id,
    @Default('') String title,
    @Default('') String description,
    @Default('') String location,
    @Default([]) List<int> job_type_ids,
    @Default('') String company_name,
    @Default('') String cin_no,
    @Default(0) int salary_type_id,
    @Default(0) int salary_range_id,
    @Default('') String salary_amount,
    @Default('') String main_category_id,
    @Default([]) List<CategoryVacancy> categories,      // Now using categories with vacancies
    @Default([]) List<SubCategoryVacancy> sub_categories, // Now using sub_categories with vacancies
    @Default('') String key_responsibilities,
    @Default('') String skill,
    @Default('') String qualification,
    @Default('') String company_description,
    @Default('') String job_expiry_date,
    @Default(0) int state_id,
    @Default(0) int district_id,
    @Default(0) int gender_id,
    @Default(0) int education_id,
    @Default('') String experience,
    @Default('') String job_post_image,
  }) = _UpdateJobPostRequest;

  factory UpdateJobPostRequest.fromJson(Map<String, dynamic> json) =>
      _$UpdateJobPostRequestFromJson(json);
}

// =============================================================================
// CategoryVacancy
// =============================================================================

/// Flutter/Freezed equivalent of Kotlin [CategoryVacancy].
///
/// Kotlin original (package: com.uvk.internkart.ui.employeer.job_post.edit):
/// ```kotlin
/// data class CategoryVacancy(
///     val category_id: Int,
///     val vacancies: Int
/// )
/// ```
///
/// Note: Redefined in this package — same structure as
/// com.uvk.internkart.ui.employeer.job_post.CategoryVacancy.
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
/// Kotlin original (package: com.uvk.internkart.ui.employeer.job_post.edit):
/// ```kotlin
/// data class SubCategoryVacancy(
///     val sub_category_id: Int,
///     val vacancies: Int
/// )
/// ```
///
/// Note: Redefined in this package — same structure as
/// com.uvk.internkart.ui.employeer.job_post.SubCategoryVacancy.
@freezed
class SubCategoryVacancy with _$SubCategoryVacancy {
  const factory SubCategoryVacancy({
    @Default(0) int sub_category_id,
    @Default(0) int vacancies,
  }) = _SubCategoryVacancy;

  factory SubCategoryVacancy.fromJson(Map<String, dynamic> json) =>
      _$SubCategoryVacancyFromJson(json);
}