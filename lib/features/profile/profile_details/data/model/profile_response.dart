// import 'package:freezed_annotation/freezed_annotation.dart';
//
// part 'profile_response.freezed.dart';
// part 'profile_response.g.dart';
//
// // =============================================================================
// // ProfileResponse — root wrapper (used by most endpoints)
// // =============================================================================
//
// /// Flutter/Freezed equivalent of Kotlin [ProfileResponse].
// ///
// /// Kotlin original:
// /// ```kotlin
// /// data class ProfileResponse(
// ///     val code: String,
// ///     val status: String,
// ///     val message: String,
// ///     val data: List<ProfileData>
// /// )
// /// ```
// @freezed
// class ProfileResponse with _$ProfileResponse {
//   const factory ProfileResponse({
//     @Default('') String code,   // String — not Int
//     @Default('') String status,
//     @Default('') String message,
//     @Default([]) List<ProfileData> data,
//   }) = _ProfileResponse;
//
//   factory ProfileResponse.fromJson(Map<String, dynamic> json) =>
//       _$ProfileResponseFromJson(json);
// }
//
// // =============================================================================
// // ProfileData
// // =============================================================================
//
// /// Flutter/Freezed equivalent of Kotlin [ProfileData].
// ///
// /// Kotlin original:
// /// ```kotlin
// /// data class ProfileData(
// ///     val profile_completed_status: Boolean,
// ///     val redirect_page: String,
// ///     val user_id: String, val user_name: String,
// ///     val profile_image: String,
// ///     val total_columns: String, val filled_columns: String,
// ///     val completion_percentage: String,
// ///     val name: String, val mobile_no: String, val email: String,
// ///     val address: String, val state_name: String, val district_name: String,
// ///     val state_id: Int, val state: Int,
// ///     val district_id: Int, val district: Int,
// ///     val pincode: String,
// ///     val gender: String, val gender_id: Int,
// ///     val education_id: Int, val work_experience_id: Int, val current_year_id: Int,
// ///     val current_year: String, val work_experience: String, val education: String,
// ///     val university_name: String, val college_name: String, val experience: String,
// ///     val emp_company_name: String,
// ///     val main_category_id: String, val main_category_name: String,
// ///     val categories: List<Category>,
// ///     val mentor_main_categories: List<MentorCategory>,
// ///     val sub_categories: List<SubCategory>,
// ///     val skill: String, val mentor_skill: String, val about_me: String,
// ///     val mentor_education: String, val mentor_experience: String,
// ///     val role: String, val role_id: String,
// ///     val company_name: String, val company_description: String,
// ///     val cin_no: String, val designation: String,
// ///     val aadhar_image: String, val aadhar_name: String, val aadhar_no: String
// /// )
// /// ```
// @freezed
// class ProfileData with _$ProfileData {
//   const factory ProfileData({
//     @Default(false) bool profile_completed_status,
//     @Default('') String redirect_page,
//     @Default('') String user_id,
//     @Default('') String user_name,
//     @Default('') String profile_image,
//     @Default('') String total_columns,
//     @Default('') String filled_columns,
//     @Default('') String completion_percentage,
//     @Default('') String name,
//     @Default('') String mobile_no,
//     @Default('') String email,
//     @Default('') String address,
//     @Default('') String state_name,
//     @Default('') String district_name,
//     @Default(0) int state_id,
//     @Default(0) int state,
//     @Default(0) int district_id,
//     @Default(0) int district,
//     @Default('') String pincode,
//     @Default('') String gender,
//     @Default(0) int gender_id,
//     @Default(0) int education_id,
//     @Default(0) int work_experience_id,
//     @Default(0) int current_year_id,
//     @Default('') String current_year,
//     @Default('') String work_experience,
//     @Default('') String education,
//     @Default('') String university_name,
//     @Default('') String college_name,
//     @Default('') String experience,
//     @Default('') String emp_company_name,
//     @Default('') String main_category_id,
//     @Default('') String main_category_name,
//     @Default([]) List<Category> categories,
//     @Default([]) List<MentorCategory> mentor_main_categories,
//     @Default([]) List<SubCategory> sub_categories,
//     @Default('') String skill,
//     @Default('') String mentor_skill,
//     @Default('') String about_me,
//     @Default('') String mentor_education,
//     @Default('') String mentor_experience,
//     @Default('') String role,
//     @Default('') String role_id,
//     @Default('') String company_name,
//     @Default('') String company_description,
//     @Default('') String cin_no,
//     @Default('') String designation,
//     @Default('') String aadhar_image,
//     @Default('') String aadhar_name,
//     @Default('') String aadhar_no,
//   }) = _ProfileData;
//
//   factory ProfileData.fromJson(Map<String, dynamic> json) =>
//       _$ProfileDataFromJson(json);
// }
//
// // =============================================================================
// // Category
// // =============================================================================
//
// /// Flutter/Freezed equivalent of Kotlin [Category] (profile package).
// ///
// /// Kotlin original:
// /// ```kotlin
// /// data class Category(val id: Int, val name: String)
// /// ```
// @freezed
// class Category with _$Category {
//   const factory Category({
//     @Default(0) int id,
//     @Default('') String name,
//   }) = _Category;
//
//   factory Category.fromJson(Map<String, dynamic> json) =>
//       _$CategoryFromJson(json);
// }
//
// // =============================================================================
// // MentorCategory
// // =============================================================================
//
// /// Flutter/Freezed equivalent of Kotlin [MentorCategory].
// ///
// /// Kotlin original:
// /// ```kotlin
// /// data class MentorCategory(val id: Int, val name: String)
// /// ```
// @freezed
// class MentorCategory with _$MentorCategory {
//   const factory MentorCategory({
//     @Default(0) int id,
//     @Default('') String name,
//   }) = _MentorCategory;
//
//   factory MentorCategory.fromJson(Map<String, dynamic> json) =>
//       _$MentorCategoryFromJson(json);
// }
//
// // =============================================================================
// // SubCategory
// // =============================================================================
//
// /// Flutter/Freezed equivalent of Kotlin [SubCategory] (profile package).
// ///
// /// Kotlin original:
// /// ```kotlin
// /// data class SubCategory(val id: Int, val name: String)
// /// ```
// @freezed
// class SubCategory with _$SubCategory {
//   const factory SubCategory({
//     @Default(0) int id,
//     @Default('') String name,
//   }) = _SubCategory;
//
//   factory SubCategory.fromJson(Map<String, dynamic> json) =>
//       _$SubCategoryFromJson(json);
// }
//
// // =============================================================================
// // CategoryResponse
// // =============================================================================
//
// /// Flutter/Freezed equivalent of Kotlin [CategoryResponse].
// ///
// /// Kotlin original:
// /// ```kotlin
// /// data class CategoryResponse(
// ///     val code: Int,
// ///     val status: String,
// ///     val data: List<CategoryData>
// /// )
// /// ```
// @freezed
// class CategoryResponse with _$CategoryResponse {
//   const factory CategoryResponse({
//     @Default(0) int code,
//     @Default('') String status,
//     @Default([]) List<CategoryData> data,
//   }) = _CategoryResponse;
//
//   factory CategoryResponse.fromJson(Map<String, dynamic> json) =>
//       _$CategoryResponseFromJson(json);
// }
//
// // =============================================================================
// // CategoryData
// // =============================================================================
//
// /// Flutter/Freezed equivalent of Kotlin [CategoryData].
// ///
// /// Kotlin original:
// /// ```kotlin
// /// data class CategoryData(
// ///     val id: Int,
// ///     var category_name: String   // var — mutable UI state
// /// )
// /// ```
// @freezed
// class CategoryData with _$CategoryData {
//   const factory CategoryData({
//     @Default(0) int id,
//     @Default('') String category_name, // var in Kotlin — mutable UI state
//   }) = _CategoryData;
//
//   factory CategoryData.fromJson(Map<String, dynamic> json) =>
//       _$CategoryDataFromJson(json);
// }
//
// // =============================================================================
// // PrfileRequest  (typo preserved from Kotlin)
// // =============================================================================
//
// /// Flutter/Freezed equivalent of Kotlin [PrfileRequest].
// ///
// /// Note: [PrfileRequest] — typo preserved exactly from Kotlin source.
// /// Used as @Body in the commented-out edit_profile endpoint.
// ///
// /// Kotlin original:
// /// ```kotlin
// /// data class PrfileRequest(
// ///     val user_id: String, val mobile_no: String, val email: String,
// ///     val address: String, val pincode: String, val skill: String,
// ///     val company_description: String, val cin_no: String,
// ///     val state: Int, val district: Int,
// ///     val gender_id: Int, val education_id: Int,
// ///     val current_year_id: Int, val work_experience_id: Int,
// ///     val emp_company_name: String, val university_name: String,
// ///     val college_name: String, val main_category_id: String,
// ///     val category_id: List<Int>, val role: String, val aadhar_image: String
// /// )
// /// ```
// @freezed
// class PrfileRequest with _$PrfileRequest {
//   const factory PrfileRequest({
//     @Default('') String user_id,
//     @Default('') String mobile_no,
//     @Default('') String email,
//     @Default('') String address,
//     @Default('') String pincode,
//     @Default('') String skill,
//     @Default('') String company_description,
//     @Default('') String cin_no,
//     @Default(0) int state,
//     @Default(0) int district,
//     @Default(0) int gender_id,
//     @Default(0) int education_id,
//     @Default(0) int current_year_id,
//     @Default(0) int work_experience_id,
//     @Default('') String emp_company_name,
//     @Default('') String university_name,
//     @Default('') String college_name,
//     @Default('') String main_category_id,
//     @Default([]) List<int> category_id,
//     @Default('') String role,
//     @Default('') String aadhar_image,
//   }) = _PrfileRequest;
//
//   factory PrfileRequest.fromJson(Map<String, dynamic> json) =>
//       _$PrfileRequestFromJson(json);
// }
//
// // =============================================================================
// // ProfileResponse1  (referenced in generateProfile1/2 but not defined in Kotlin file)
// // =============================================================================
//
// /// Flutter/Freezed equivalent of Kotlin [ProfileResponse1].
// ///
// /// NOTE: [ProfileResponse1] is referenced in the Kotlin API interface for
// /// [generateProfile1] and [generateProfile2] endpoints but its data class
// /// definition is NOT present in the provided Kotlin source file.
// /// This is a placeholder — update fields once the actual Kotlin class is available.
// @freezed
// class ProfileResponse1 with _$ProfileResponse1 {
//   const factory ProfileResponse1({
//     @Default('') String code,
//     @Default('') String status,
//     @Default('') String message,
//   }) = _ProfileResponse1;
//
//   factory ProfileResponse1.fromJson(Map<String, dynamic> json) =>
//       _$ProfileResponse1FromJson(json);
// }
//
// // =============================================================================
// // PrfileRequest1  (referenced in generateProfile1 but not defined in Kotlin file)
// // =============================================================================
//
// /// Flutter/Freezed equivalent of Kotlin [PrfileRequest1].
// ///
// /// NOTE: [PrfileRequest1] is referenced in the Kotlin API interface for
// /// [generateProfile1] but its data class definition is NOT present in the
// /// provided Kotlin source file.
// /// This is a placeholder — update fields once the actual Kotlin class is available.
// @freezed
// class PrfileRequest1 with _$PrfileRequest1 {
//   const factory PrfileRequest1() = _PrfileRequest1;
//
//   factory PrfileRequest1.fromJson(Map<String, dynamic> json) =>
//       _$PrfileRequest1FromJson(json);
// }
//
// // =============================================================================
// // PrfileRequest2  (referenced in generateProfile2 but not defined in Kotlin file)
// // =============================================================================
//
// /// Flutter/Freezed equivalent of Kotlin [PrfileRequest2].
// ///
// /// NOTE: [PrfileRequest2] is referenced in the Kotlin API interface for
// /// [generateProfile2] but its data class definition is NOT present in the
// /// provided Kotlin source file.
// /// This is a placeholder — update fields once the actual Kotlin class is available.
// @freezed
// class PrfileRequest2 with _$PrfileRequest2 {
//   const factory PrfileRequest2() = _PrfileRequest2;
//
//   factory PrfileRequest2.fromJson(Map<String, dynamic> json) =>
//       _$PrfileRequest2FromJson(json);
// }

// lib/features/profile/profile_details/data/model/profile_response.dart
//
// ONLY CHANGE vs original:
//   1. @JsonKey(fromJson: _toInt)   on all int fields that API may send as String/null
//   2. @JsonKey(fromJson: _toStr)   on fields API sends as int but model expects String
//                                   (role_id, main_category_id)
//   3. @JsonKey(fromJson: _toStr?)  on profile_image / aadhar_image (can be null)
//   4. latitude / longitude added   (API sends these — without them json_serializable
//                                    tries to cast double→int and throws)
//   5. Extra API-only fields added   (id, job_title, mentor_company_name, resume,
//                                    emp_company_name already existed; added missing ones)
//
// All existing class names, field names, and field ORDER preserved exactly.

import 'package:freezed_annotation/freezed_annotation.dart';

part 'profile_response.freezed.dart';
part 'profile_response.g.dart';

// ── Type converters ──────────────────────────────────────────────────────────

/// int / double / String → String.  Handles null → ''.
String _toStr(dynamic v) => v?.toString() ?? '';

/// int / double / String → int.  Handles null → 0.
int _toInt(dynamic v) {
  if (v == null) return 0;
  if (v is int) return v;
  if (v is double) return v.toInt();
  return int.tryParse(v.toString()) ?? 0;
}

/// int / double / String → double.  Handles null → 0.0.
double _toDouble(dynamic v) {
  if (v == null) return 0.0;
  if (v is double) return v;
  if (v is int) return v.toDouble();
  return double.tryParse(v.toString()) ?? 0.0;
}

/// category_id arrives as [] (empty list) or list of ints — never Category objects.
List<Category> _toCategoryList(dynamic v) {
  if (v == null || v is! List) return [];
  return v.map<Category>((e) {
    if (e is Map<String, dynamic>) return Category.fromJson(e);
    return Category(id: _toInt(e), name: '');
  }).toList();
}

/// sub_category_id can be null or a list.
List<SubCategory> _toSubCategoryList(dynamic v) {
  if (v == null || v is! List) return [];
  return v.map<SubCategory>((e) {
    if (e is Map<String, dynamic>) return SubCategory.fromJson(e);
    return SubCategory(id: _toInt(e), name: '');
  }).toList();
}

// =============================================================================
// ProfileResponse
// =============================================================================

@freezed
class ProfileResponse with _$ProfileResponse {
  const factory ProfileResponse({
    // code arrives as int 200 from get_profile
    @JsonKey(fromJson: _toStr) @Default('') String code,
    @Default('') String status,
    @Default('') String message,
    @Default([]) List<ProfileData> data,
  }) = _ProfileResponse;

  factory ProfileResponse.fromJson(Map<String, dynamic> json) =>
      _$ProfileResponseFromJson(json);
}

// =============================================================================
// ProfileData  — field order matches original exactly
// =============================================================================

@freezed
class ProfileData with _$ProfileData {
  const factory ProfileData({
    @Default(false) bool profile_completed_status,
    @Default('') String redirect_page,
    // id: int in get_profile response (not in original model — added)
    @JsonKey(fromJson: _toInt) @Default(0) int id,
    @Default('') String user_id,
    @Default('') String user_name,
    // profile_image / aadhar_image can be null from API
    @JsonKey(fromJson: _toStr) @Default('') String profile_image,
    @Default('') String total_columns,
    @Default('') String filled_columns,
    @Default('') String completion_percentage,
    @Default('') String name,
    @Default('') String mobile_no,
    @Default('') String email,
    @Default('') String address,
    @Default('') String state_name,
    @Default('') String district_name,
    @JsonKey(fromJson: _toInt) @Default(0) int state_id,
    @JsonKey(fromJson: _toInt) @Default(0) int state,
    @JsonKey(fromJson: _toInt) @Default(0) int district_id,
    @JsonKey(fromJson: _toInt) @Default(0) int district,
    @Default('') String pincode,
    @Default('') String gender,
    @JsonKey(fromJson: _toInt) @Default(0) int gender_id,
    @JsonKey(fromJson: _toInt) @Default(0) int education_id,
    @JsonKey(fromJson: _toInt) @Default(0) int work_experience_id,
    @JsonKey(fromJson: _toInt) @Default(0) int current_year_id,
    @Default('') String current_year,
    @Default('') String work_experience,
    @Default('') String education,
    @Default('') String university_name,
    @Default('') String college_name,
    @Default('') String experience,
    @Default('') String emp_company_name,
    // main_category_id arrives as int 0 from API
    @JsonKey(fromJson: _toStr) @Default('') String main_category_id,
    @Default('') String main_category_name,
    // category_id in API = raw int list, mapped to List<Category>
    @JsonKey(name: 'category_id', fromJson: _toCategoryList)
    @Default([]) List<Category> categories,
    @Default([]) List<MentorCategory> mentor_main_categories,
    @JsonKey(name: 'sub_category_id', fromJson: _toSubCategoryList)
    @Default([]) List<SubCategory> sub_categories,
    @Default('') String skill,
    @Default('') String mentor_skill,
    @Default('') String about_me,
    @Default('') String mentor_education,
    @Default('') String mentor_experience,
    @Default('') String role,
    // role_id arrives as int 4 from API
    @JsonKey(fromJson: _toStr) @Default('') String role_id,
    @Default('') String company_name,
    @Default('') String company_description,
    @Default('') String cin_no,
    @Default('') String designation,
    @JsonKey(fromJson: _toStr) @Default('') String aadhar_image,
    @Default('') String aadhar_name,
    @Default('') String aadhar_no,
    // ── Extra fields present in get_profile response ──────────────────────
    @Default('') String resume,
    @Default('') String job_title,
    @Default('') String mentor_company_name,
    // latitude / longitude: double in API — must declare or json_serializable
    // tries to infer type and crashes on cast
    @JsonKey(fromJson: _toDouble) @Default(0.0) double latitude,
    @JsonKey(fromJson: _toDouble) @Default(0.0) double longitude,
  }) = _ProfileData;

  factory ProfileData.fromJson(Map<String, dynamic> json) =>
      _$ProfileDataFromJson(json);
}

// =============================================================================
// Category
// =============================================================================

@freezed
class Category with _$Category {
  const factory Category({
    @JsonKey(fromJson: _toInt) @Default(0) int id,
    @Default('') String name,
  }) = _Category;

  factory Category.fromJson(Map<String, dynamic> json) =>
      _$CategoryFromJson(json);
}

// =============================================================================
// MentorCategory
// =============================================================================

@freezed
class MentorCategory with _$MentorCategory {
  const factory MentorCategory({
    @JsonKey(fromJson: _toInt) @Default(0) int id,
    @Default('') String name,
  }) = _MentorCategory;

  factory MentorCategory.fromJson(Map<String, dynamic> json) =>
      _$MentorCategoryFromJson(json);
}

// =============================================================================
// SubCategory
// =============================================================================

@freezed
class SubCategory with _$SubCategory {
  const factory SubCategory({
    @JsonKey(fromJson: _toInt) @Default(0) int id,
    @Default('') String name,
  }) = _SubCategory;

  factory SubCategory.fromJson(Map<String, dynamic> json) =>
      _$SubCategoryFromJson(json);
}

// =============================================================================
// CategoryResponse
// =============================================================================

@freezed
class CategoryResponse with _$CategoryResponse {
  const factory CategoryResponse({
    @JsonKey(fromJson: _toInt) @Default(0) int code,
    @Default('') String status,
    @Default([]) List<CategoryData> data,
  }) = _CategoryResponse;

  factory CategoryResponse.fromJson(Map<String, dynamic> json) =>
      _$CategoryResponseFromJson(json);
}

// =============================================================================
// CategoryData
// =============================================================================

@freezed
class CategoryData with _$CategoryData {
  const factory CategoryData({
    @JsonKey(fromJson: _toInt) @Default(0) int id,
    @Default('') String category_name,
  }) = _CategoryData;

  factory CategoryData.fromJson(Map<String, dynamic> json) =>
      _$CategoryDataFromJson(json);
}

// =============================================================================
// PrfileRequest  (typo preserved from Kotlin)
// =============================================================================

@freezed
class PrfileRequest with _$PrfileRequest {
  const factory PrfileRequest({
    @Default('') String user_id,
    @Default('') String mobile_no,
    @Default('') String email,
    @Default('') String address,
    @Default('') String pincode,
    @Default('') String skill,
    @Default('') String company_description,
    @Default('') String cin_no,
    @Default(0) int state,
    @Default(0) int district,
    @Default(0) int gender_id,
    @Default(0) int education_id,
    @Default(0) int current_year_id,
    @Default(0) int work_experience_id,
    @Default('') String emp_company_name,
    @Default('') String university_name,
    @Default('') String college_name,
    @Default('') String main_category_id,
    @Default([]) List<int> category_id,
    @Default('') String role,
    @Default('') String aadhar_image,
  }) = _PrfileRequest;

  factory PrfileRequest.fromJson(Map<String, dynamic> json) =>
      _$PrfileRequestFromJson(json);
}

// =============================================================================
// ProfileResponse1
// =============================================================================

@freezed
class ProfileResponse1 with _$ProfileResponse1 {
  const factory ProfileResponse1({
    @Default('') String code,
    @Default('') String status,
    @Default('') String message,
  }) = _ProfileResponse1;

  factory ProfileResponse1.fromJson(Map<String, dynamic> json) =>
      _$ProfileResponse1FromJson(json);
}

// =============================================================================
// PrfileRequest1
// =============================================================================

@freezed
class PrfileRequest1 with _$PrfileRequest1 {
  const factory PrfileRequest1() = _PrfileRequest1;

  factory PrfileRequest1.fromJson(Map<String, dynamic> json) =>
      _$PrfileRequest1FromJson(json);
}

// =============================================================================
// PrfileRequest2
// =============================================================================

@freezed
class PrfileRequest2 with _$PrfileRequest2 {
  const factory PrfileRequest2() = _PrfileRequest2;

  factory PrfileRequest2.fromJson(Map<String, dynamic> json) =>
      _$PrfileRequest2FromJson(json);
}