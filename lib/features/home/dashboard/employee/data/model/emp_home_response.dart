import 'package:freezed_annotation/freezed_annotation.dart';

part 'emp_home_response.freezed.dart';
part 'emp_home_response.g.dart';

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
// EmpHomeResponse — root wrapper
// =============================================================================

/// Flutter/Freezed equivalent of Kotlin [EmpHomeResponse].
///
/// Kotlin original:
/// ```kotlin
/// data class EmpHomeResponse(
///     val code: Int,
///     val status: String,
///     val data: List<EmpHomeMainData>,
///     val message: String
/// )
/// ```
@freezed
class EmpHomeResponse with _$EmpHomeResponse {
  const factory EmpHomeResponse({
    @Default(0) int code,
    @Default('') String status,
    @Default([]) List<EmpHomeMainData> data,
    @Default('') String message,
  }) = _EmpHomeResponse;

  factory EmpHomeResponse.fromJson(Map<String, dynamic> json) =>
      _$EmpHomeResponseFromJson(json);
}

// =============================================================================
// EmpHomeMainData
// =============================================================================

/// Flutter/Freezed equivalent of Kotlin [EmpHomeMainData].
///
/// Kotlin original:
/// ```kotlin
/// data class EmpHomeMainData(
///     val available_job_status: String,
///     val got_job_status: String,
///     val community_status: String,
///     val section_data: List<SectionData>,
///     val job_list_data: List<JobListData>,
///     val got_job_requests_data: List<GotJobData>,
///     val skills_data: List<SkillData>,
///     val ads_data: MutableList<AdsData>,
///     val quiz_data: List<QuizData>,
///     val reels_data: List<ReelsData>,
///     val e_learn_data: List<ELearnData>,
///     val community_data: MutableList<CommunityData>,
///     val challenge_types_data: MutableList<ChallenegeTypeData>,
///     val mentor_data: MutableList<MentorData>
/// )
/// ```
@freezed
class EmpHomeMainData with _$EmpHomeMainData {
  const factory EmpHomeMainData({
    @Default('') String available_job_status,
    @Default('') String got_job_status,
    @Default('') String community_status,
    @Default([]) List<SectionData> section_data,
    @Default([]) List<JobListData> job_list_data,
    @Default([]) List<GotJobData> got_job_requests_data,
    @Default([]) List<SkillData> skills_data,
    @Default([]) List<AdsData> ads_data,
    @Default([]) List<QuizData> quiz_data,
    @Default([]) List<ReelsData> reels_data,
    @Default([]) List<ELearnData> e_learn_data,
    @Default([]) List<CommunityData> community_data,
    @Default([]) List<ChallenegeTypeData> challenge_types_data, // typo preserved from Kotlin
    @Default([]) List<MentorData> mentor_data,
  }) = _EmpHomeMainData;

  factory EmpHomeMainData.fromJson(Map<String, dynamic> json) =>
      _$EmpHomeMainDataFromJson(json);
}

// =============================================================================
// SectionData
// =============================================================================

/// Flutter/Freezed equivalent of Kotlin [SectionData].
///
/// Kotlin original:
/// ```kotlin
/// data class SectionData(
///     val id: String,
///     val section_id: String,
///     val main_category_id: String,
///     val section_name: String,
///     val section_status: String,
///     val main_category_name: String,
///     val categories_data: List<CategoryData>
/// )
/// ```
@freezed
class SectionData with _$SectionData {
  const factory SectionData({
    //@Default('') String id,
    //@Default('') String section_id,
    //@Default('') String main_category_id,
    @_StringConverter() @Default('') String id,
    @_StringConverter() @Default('') String section_id,
    @_StringConverter() @Default('') String main_category_id,
    @Default('') String section_name,
    @Default('') String section_status,
    @Default('') String main_category_name,
    @Default([]) List<CategoryData> categories_data,
  }) = _SectionData;

  factory SectionData.fromJson(Map<String, dynamic> json) =>
      _$SectionDataFromJson(json);
}

// =============================================================================
// CategoryData
// =============================================================================

/// Flutter/Freezed equivalent of Kotlin [CategoryData].
///
/// Kotlin original:
/// ```kotlin
/// data class CategoryData(
///     val main_category_id: String,
///     val category_id: String,
///     val category_name: String,
///     val image: String
/// )
/// ```
@freezed
class CategoryData with _$CategoryData {
  const factory CategoryData({
    //@Default('') String main_category_id,
    //@Default('') String category_id,
    @_StringConverter() @Default('') String main_category_id,
    @_StringConverter() @Default('') String category_id,
    @Default('') String category_name,
    @Default('') String image,
  }) = _CategoryData;

  factory CategoryData.fromJson(Map<String, dynamic> json) =>
      _$CategoryDataFromJson(json);
}

// =============================================================================
// JobListData
// =============================================================================

/// Flutter/Freezed equivalent of Kotlin [JobListData].
///
/// Kotlin original:
/// ```kotlin
/// data class JobListData(
///     val user_id: String, val user_name: String, val designation: String,
///     val address: String, val profile_image: String,
///     val main_category_id: String, val main_category_name: String,
///     val id: String, val available_status: String, val selected_status: String,
///     val mobile_no: String, val email: String, val skill: String,
///     var job_role: String, val cin_no: String,
///     val image: String, val job_request_date: String, val job_request_id: String,
///     val title: String, val description: String, val location: String,
///     val created_date: String, val name: String, val company_name: String,
///     val salary_amount: String, val salary: String, val salary_type: String,
///     val salary_type_id: String, val salary_range_id: String, val created_at: String,
///     val job_types: List<JobTypes>, val categories: List<Categories>,
///     val sub_categories: List<SubCategories>,
///     val job_title: String, val job_id: String,
///     val apply_status: String,
///     val recently_added: Boolean, var save_status: Boolean?
/// )
/// ```
@freezed
class JobListData with _$JobListData {
  const factory JobListData({
    @_StringConverter() @Default('') String id,
    @_StringConverter() @Default('') String user_id,
    @_StringConverter() @Default('') String main_category_id,
    @_StringConverter() @Default('') String salary_amount,
    @_StringConverter() @Default('') String salary,
    @_StringConverter() @Default('') String salary_type_id,
    @_StringConverter() @Default('') String salary_range_id,
    //@Default('') String user_id,
    @Default('') String user_name,
    @Default('') String designation,
    @Default('') String address,
    @Default('') String profile_image,
    //@Default('') String main_category_id,
    @Default('') String main_category_name,
    //@Default('') String id,
    @Default('') String available_status,
    @Default('') String selected_status,
    @Default('') String mobile_no,
    @Default('') String email,
    @Default('') String skill,
    @Default('') String job_role,       // var in Kotlin — mutable UI state
    @Default('') String cin_no,
    @Default('') String image,
    @Default('') String job_request_date,
    @Default('') String job_request_id,
    @Default('') String title,
    @Default('') String description,
    @Default('') String location,
    @Default('') String created_date,
    @Default('') String name,
    @Default('') String company_name,
    //@Default('') String salary_amount,
    //@Default('') String salary,
    @Default('') String salary_type,
   // @Default('') String salary_type_id,
    //@Default('') String salary_range_id,
    @Default('') String created_at,
    @Default([]) List<JobTypes> job_types,
    @Default([]) List<Categories> categories,
    @Default([]) List<SubCategories> sub_categories,
    @Default('') String job_title,
    @Default('') String job_id,
    @Default('') String apply_status,
    @Default(false) bool recently_added,
    bool? save_status,               // var Boolean? in Kotlin — nullable + mutable UI state
  }) = _JobListData;

  factory JobListData.fromJson(Map<String, dynamic> json) =>
      _$JobListDataFromJson(json);
}

// =============================================================================
// JobTypes / Categories / SubCategories  (used inside JobListData)
// =============================================================================

/// Flutter/Freezed equivalent of Kotlin [JobTypes].
///
/// Kotlin original:
/// ```kotlin
/// data class JobTypes(val job_type_ids: Int, val job_type_names: String)
/// ```
@freezed
class JobTypes with _$JobTypes {
  const factory JobTypes({
    //@Default(0) int job_type_ids,
    @_StringConverter() @Default('') String job_type_ids,
    @Default('') String job_type_names,
  }) = _JobTypes;

  factory JobTypes.fromJson(Map<String, dynamic> json) =>
      _$JobTypesFromJson(json);
}

/// Flutter/Freezed equivalent of Kotlin [Categories].
///
/// Kotlin original:
/// ```kotlin
/// data class Categories(
///     val category_ids: Int, val category_names: String,
///     val vacancies: String, val name: String
/// )
/// ```
@freezed
class Categories with _$Categories {
  const factory Categories({
    //@Default(0) int category_ids,
    @Default('') String category_names,
    //@Default('') String vacancies, // String in Kotlin
    @Default('') String name,
    @_StringConverter() @Default('') String category_ids,
    @_StringConverter() @Default('') String vacancies,
  }) = _Categories;

  factory Categories.fromJson(Map<String, dynamic> json) =>
      _$CategoriesFromJson(json);
}

/// Flutter/Freezed equivalent of Kotlin [SubCategories].
///
/// Kotlin original:
/// ```kotlin
/// data class SubCategories(
///     val sub_category_ids: Int, val sub_category_names: String, val name: String
/// )
/// ```
@freezed
class SubCategories with _$SubCategories {
  const factory SubCategories({
    //@Default(0) int sub_category_ids,
    @_StringConverter() @Default('') String sub_category_ids,
    @Default('') String sub_category_names,
    @Default('') String name,
  }) = _SubCategories;

  factory SubCategories.fromJson(Map<String, dynamic> json) =>
      _$SubCategoriesFromJson(json);
}

// =============================================================================
// GotJobData
// =============================================================================

/// Flutter/Freezed equivalent of Kotlin [GotJobData].
///
/// Kotlin original:
/// ```kotlin
/// data class GotJobData(
///     val id: String, val job_id: String, val employee_id: String,
///     val employer_id: String, val employee_name: String,
///     val address: String, val designation: String, val profile_image: String,
///     val job_title: String, val salary: String, val salary_type: String,
///     val salary_amount: String, val select_status: String,
///     val selection_id: String, val company_name: String
/// )
/// ```
@freezed
class GotJobData with _$GotJobData {
  const factory GotJobData({
    @Default('') String id,
    @Default('') String job_id,
    @Default('') String employee_id,
    @Default('') String employer_id,
    @Default('') String employee_name,
    @Default('') String address,
    @Default('') String designation,
    @Default('') String profile_image,
    @Default('') String job_title,
    @Default('') String salary,
    @Default('') String salary_type,
    @Default('') String salary_amount,
    @Default('') String select_status,
    @Default('') String selection_id,
    @Default('') String company_name,
  }) = _GotJobData;

  factory GotJobData.fromJson(Map<String, dynamic> json) =>
      _$GotJobDataFromJson(json);
}

// =============================================================================
// JobType / Category / SubCategory  (standalone — kept from Kotlin)
// =============================================================================

/// Flutter/Freezed equivalent of Kotlin [JobType].
///
/// Kotlin original:
/// ```kotlin
/// data class JobType(val job_type_ids: Int, val job_type_names: String)
/// ```
@freezed
class JobType with _$JobType {
  const factory JobType({
    //@Default(0) int job_type_ids,
    @_StringConverter() @Default('') String job_type_ids,
    @Default('') String job_type_names,
  }) = _JobType;

  factory JobType.fromJson(Map<String, dynamic> json) =>
      _$JobTypeFromJson(json);
}

/// Flutter/Freezed equivalent of Kotlin [Category].
///
/// Kotlin original:
/// ```kotlin
/// data class Category(
///     val category_ids: Int, val category_names: String,
///     val vacancies: String, val name: String
/// )
/// ```
@freezed
class Category with _$Category {
  const factory Category({
    //@Default(0) int category_ids,
    @Default('') String category_names,
    //@Default('') String vacancies,
    @Default('') String name,
    @_StringConverter() @Default('') String category_ids,
    @_StringConverter() @Default('') String vacancies,
  }) = _Category;

  factory Category.fromJson(Map<String, dynamic> json) =>
      _$CategoryFromJson(json);
}

/// Flutter/Freezed equivalent of Kotlin [SubCategory].
///
/// Kotlin original:
/// ```kotlin
/// data class SubCategory(
///     val sub_category_ids: Int, val sub_category_names: String, val name: String
/// )
/// ```
@freezed
class SubCategory with _$SubCategory {
  const factory SubCategory({
    //@Default(0) int sub_category_ids,
    @_StringConverter() @Default('') String sub_category_ids,
    @Default('') String sub_category_names,
    @Default('') String name,
  }) = _SubCategory;

  factory SubCategory.fromJson(Map<String, dynamic> json) =>
      _$SubCategoryFromJson(json);
}

// =============================================================================
// EmpData  (standalone — kept from Kotlin)
// =============================================================================

/// Flutter/Freezed equivalent of Kotlin [EmpData].
///
/// Kotlin original:
/// ```kotlin
/// data class EmpData(
///     val job_request_id: String?, val job_id: String?,
///     val job_request_status: String?, val job_request_date: String?,
///     val status_date: String?,
///     val user_id: String, val user_name: String, val mobile_no: String,
///     val email: String,
///     val select_status: String?, val apply_status: String?, val apply_date: String?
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
// SkillData
// =============================================================================

/// Flutter/Freezed equivalent of Kotlin [SkillData].
///
/// Kotlin original:
/// ```kotlin
/// data class SkillData(
///     val id: Int, val training_partner_name: String,
///     val training_center_name: String, val training_center_address: String,
///     val district: String, val state: String,
///     val sector_name: String, val sector: String, val skill_image: String
/// )
/// ```
@freezed
class SkillData with _$SkillData {
  const factory SkillData({
    //@Default(0) int id,
    @_StringConverter() @Default('') String id,
    @Default('') String training_partner_name,
    @Default('') String training_center_name,
    @Default('') String training_center_address,
    @Default('') String district,
    @Default('') String state,
    @Default('') String sector_name,
    @Default('') String sector,
    @Default('') String skill_image,
  }) = _SkillData;

  factory SkillData.fromJson(Map<String, dynamic> json) =>
      _$SkillDataFromJson(json);
}

// =============================================================================
// AdsData
// =============================================================================

/// Flutter/Freezed equivalent of Kotlin [AdsData].
///
/// Kotlin original:
/// ```kotlin
/// data class AdsData(
///     val id: Int, val section_name: String, val name: String,
///     val image: String, val url: String, val status: String
/// )
/// ```
@freezed
class AdsData with _$AdsData {
  const factory AdsData({
    //@Default(0) int id,
    @_StringConverter() @Default('') String id,
    @Default('') String section_name,
    @Default('') String name,
    @Default('') String image,
    @Default('') String url,
    @Default('') String status,
  }) = _AdsData;

  factory AdsData.fromJson(Map<String, dynamic> json) =>
      _$AdsDataFromJson(json);
}

// =============================================================================
// QuizData
// =============================================================================

/// Flutter/Freezed equivalent of Kotlin [QuizData].
///
/// Kotlin original:
/// ```kotlin
/// data class QuizData(val id: String, val title: String, val image: String, val url: String)
/// ```
@freezed
class QuizData with _$QuizData {
  const factory QuizData({
    @Default('') String id,
    @Default('') String title,
    @Default('') String image,
    @Default('') String url,
  }) = _QuizData;

  factory QuizData.fromJson(Map<String, dynamic> json) =>
      _$QuizDataFromJson(json);
}

// =============================================================================
// ReelsData
// =============================================================================

/// Flutter/Freezed equivalent of Kotlin [ReelsData].
///
/// Kotlin original:
/// ```kotlin
/// data class ReelsData(
///     val id: Int, val thumbnail: String, val title: String,
///     val videoLow: String, val videoHigh: String,
///     val video: String, val status: String
/// )
/// ```
@freezed
class ReelsData with _$ReelsData {
  const factory ReelsData({
    //@Default(0) int id,
    @_StringConverter() @Default('') String id,
    @Default('') String thumbnail,
    @Default('') String title,
    @Default('') String videoLow,
    @Default('') String videoHigh,
    @Default('') String video,
    @Default('') String status,
  }) = _ReelsData;

  factory ReelsData.fromJson(Map<String, dynamic> json) =>
      _$ReelsDataFromJson(json);
}

// =============================================================================
// ELearnData
// =============================================================================

/// Flutter/Freezed equivalent of Kotlin [ELearnData].
///
/// Kotlin original:
/// ```kotlin
/// data class ELearnData(
///     val id: Int, val e_learn_category_name: String,
///     val title: String, val video_url: String, val status: String
/// )
/// ```
@freezed
class ELearnData with _$ELearnData {
  const factory ELearnData({
    //@Default(0) int id,
    @_StringConverter() @Default('') String id,
    @Default('') String e_learn_category_name,
    @Default('') String title,
    @Default('') String video_url,
    @Default('') String status,
  }) = _ELearnData;

  factory ELearnData.fromJson(Map<String, dynamic> json) =>
      _$ELearnDataFromJson(json);
}

// =============================================================================
// ELearnVideoResponse / ELearnVideoData / ShortsVideoData
// =============================================================================

/// Flutter/Freezed equivalent of Kotlin [ELearnVideoResponse].
///
/// Kotlin original:
/// ```kotlin
/// data class ELearnVideoResponse(
///     @SerializedName("code")    var code: Int? = null,
///     @SerializedName("status")  var status: String? = null,
///     @SerializedName("message") var message: String? = null,
///     @SerializedName("data")    var data: List<ELearnVideoData>
/// )
/// ```
/// Note: In this package data is List<ELearnVideoData> (NOT commented out,
/// unlike the employer version).
@freezed
class ELearnVideoResponse with _$ELearnVideoResponse {
  const factory ELearnVideoResponse({
    @JsonKey(name: 'code') int? code,
    @JsonKey(name: 'status') String? status,
    @JsonKey(name: 'message') String? message,
    @JsonKey(name: 'data') @Default([]) List<ELearnVideoData> data,
  }) = _ELearnVideoResponse;

  factory ELearnVideoResponse.fromJson(Map<String, dynamic> json) =>
      _$ELearnVideoResponseFromJson(json);
}

/// Flutter/Freezed equivalent of Kotlin [ELearnVideoData].
///
/// Kotlin original:
/// ```kotlin
/// data class ELearnVideoData(
///     @SerializedName("category_id")   var categoryId: String? = null,
///     @SerializedName("category_name") var categoryName: String? = null,
///     @SerializedName("shorts")        var shorts: List<ShortsVideoData>
/// )
/// ```
@freezed
class ELearnVideoData with _$ELearnVideoData {
  const factory ELearnVideoData({
    @JsonKey(name: 'category_id') String? categoryId,
    @JsonKey(name: 'category_name') String? categoryName,
    @JsonKey(name: 'shorts') @Default([]) List<ShortsVideoData> shorts,
  }) = _ELearnVideoData;

  factory ELearnVideoData.fromJson(Map<String, dynamic> json) =>
      _$ELearnVideoDataFromJson(json);
}

/// Flutter/Freezed equivalent of Kotlin [ShortsVideoData].
///
/// Kotlin original:
/// ```kotlin
/// data class ShortsVideoData(
///     @SerializedName("id")        var id: String? = null,
///     @SerializedName("title")     var title: String? = null,
///     @SerializedName("video_url") var videoUrl: String? = null,
///     @SerializedName("status")    var status: String? = null
/// )
/// ```
@freezed
class ShortsVideoData with _$ShortsVideoData {
  const factory ShortsVideoData({
    @JsonKey(name: 'id') String? id,
    @JsonKey(name: 'title') String? title,
    @JsonKey(name: 'video_url') String? videoUrl,
    @JsonKey(name: 'status') String? status,
  }) = _ShortsVideoData;

  factory ShortsVideoData.fromJson(Map<String, dynamic> json) =>
      _$ShortsVideoDataFromJson(json);
}

// =============================================================================
// CommunityData
// =============================================================================

/// Flutter/Freezed equivalent of Kotlin [CommunityData].
///
/// Kotlin original:
/// ```kotlin
/// data class CommunityData(
///     val id: String, val title: String, val description: String,
///     var join_count: Int,
///     val image: String,
///     var is_community_join: Int,
///     val is_active: String
/// )
/// ```
@freezed
class CommunityData with _$CommunityData {
  const factory CommunityData({
    @Default('') String id,
    @Default('') String title,
    @Default('') String description,
    @Default(0) int join_count,     // var in Kotlin — mutable UI state
    @Default('') String image,
    @Default(0) int is_community_join, // var in Kotlin — mutable UI state
    @Default('') String is_active,
  }) = _CommunityData;

  factory CommunityData.fromJson(Map<String, dynamic> json) =>
      _$CommunityDataFromJson(json);
}

// =============================================================================
// ChallenegeTypeData  (typo preserved from Kotlin)
// =============================================================================

/// Flutter/Freezed equivalent of Kotlin [ChallenegeTypeData].
///
/// Kotlin original (imported from employer package):
/// ```kotlin
/// data class ChallenegeTypeData(
///     val id: String, val title: String,
///     val challenge_image: String, val description: String
/// )
/// ```
@freezed
class ChallenegeTypeData with _$ChallenegeTypeData {
  const factory ChallenegeTypeData({
    @Default('') String id,
    @Default('') String title,
    @Default('') String challenge_image,
    @Default('') String description,
  }) = _ChallenegeTypeData;

  factory ChallenegeTypeData.fromJson(Map<String, dynamic> json) =>
      _$ChallenegeTypeDataFromJson(json);
}

// =============================================================================
// MentorData  — employee version (has extra fields vs employer version)
// =============================================================================

/// Flutter/Freezed equivalent of Kotlin [MentorData] (employee/intern package).
///
/// This version has additional fields over the employer MentorData:
///   - mentorEducation    (@SerializedName("mentor_education"))
///   - averageRating      (@SerializedName("average_rating"))
///   - mentorSpecialization (@SerializedName("mentor_specialization"))
///   - totalMenteesCount  (@SerializedName("total_mentees_count"))
///   - isJoin             (@SerializedName("is_join"))
///
/// Kotlin original:
/// ```kotlin
/// data class MentorData(
///     @SerializedName("id")                    var id: String? = null,
///     @SerializedName("name")                  var name: String? = null,
///     @SerializedName("mobile_no")             var mobileNo: String? = null,
///     @SerializedName("email")                 var email: String? = null,
///     @SerializedName("address")               var address: String? = null,
///     @SerializedName("role_id")               var roleId: String? = null,
///     @SerializedName("role_name")             var roleName: String? = null,
///     @SerializedName("state_id")              var stateId: String? = null,
///     @SerializedName("district_id")           var districtId: String? = null,
///     @SerializedName("state_name")            var stateName: String? = null,
///     @SerializedName("district_name")         var districtName: String? = null,
///     @SerializedName("pincode")               var pincode: String? = null,
///     @SerializedName("profile_image")         var profileImage: String? = null,
///     @SerializedName("aadhar_image")          var aadharImage: String? = null,
///     @SerializedName("designation")           var designation: String? = null,
///     @SerializedName("mentor_company_name")   var mentorCompanyName: String? = null,
///     @SerializedName("mentor_skill")          var mentorSkill: String? = null,
///     @SerializedName("mentor_experience")     var mentorExperience: String? = null,
///     @SerializedName("mentor_education")      var mentorEducation: String? = null,
///     @SerializedName("about_me")              var aboutMe: String? = null,
///     @SerializedName("average_rating")        var averageRating: String? = null,
///     @SerializedName("mentor_document")       var mentorDocument: String? = null,
///     @SerializedName("mentor_specialization") var mentorSpecialization: String? = null,
///     @SerializedName("total_mentees_count")   var totalMenteesCount: String? = null,
///     @SerializedName("mentor_main_category")  var mentorMainCategory: ArrayList<MentorMainCategory> = arrayListOf(),
///     @SerializedName("category_id")           var categoryId: ArrayList<String> = arrayListOf(),
///     @SerializedName("sub_category_id")       var subCategoryId: String? = null,
///     @SerializedName("gender_id")             var genderId: String? = null,
///     @SerializedName("created_at")            var createdAt: String? = null,
///     @SerializedName("updated_at")            var updatedAt: String? = null,
///     @SerializedName("is_join")               var isJoin: Int? = null
/// )
/// ```
@freezed
class MentorData with _$MentorData {
  const factory MentorData({
    @JsonKey(name: 'id') @_StringConverter() @Default('') String id,
    @JsonKey(name: 'name') String? name,
    @JsonKey(name: 'mobile_no') String? mobileNo,
    @JsonKey(name: 'email') String? email,
    @JsonKey(name: 'address') String? address,
    @JsonKey(name: 'role_id') @_StringConverter() @Default('') String roleId,
    @JsonKey(name: 'role_name') String? roleName,
    @JsonKey(name: 'state_id') @_StringConverter() @Default('') String stateId,
    @JsonKey(name: 'district_id') @_StringConverter() @Default('') String districtId,
    @JsonKey(name: 'state_name') String? stateName,
    @JsonKey(name: 'district_name') String? districtName,
    @JsonKey(name: 'pincode') @_StringConverter() @Default('') String pincode,
    @JsonKey(name: 'profile_image') String? profileImage,
    @JsonKey(name: 'aadhar_image') String? aadharImage,
    @JsonKey(name: 'designation') String? designation,
    @JsonKey(name: 'mentor_company_name') String? mentorCompanyName,
    @JsonKey(name: 'mentor_skill') String? mentorSkill,
    @JsonKey(name: 'mentor_experience') String? mentorExperience,
    // Extra field vs employer MentorData:
    @JsonKey(name: 'mentor_education') String? mentorEducation,
    @JsonKey(name: 'about_me') String? aboutMe,
    // Extra field vs employer MentorData:
    @JsonKey(name: 'average_rating') @_StringConverter() @Default('') String averageRating,
    @JsonKey(name: 'mentor_document') String? mentorDocument,
    @JsonKey(name: 'mentor_specialization') String? mentorSpecialization,
    @JsonKey(name: 'total_mentees_count') @_StringConverter() @Default('') String totalMenteesCount,
    @JsonKey(name: 'mentor_main_category')
    @Default([])
    List<MentorMainCategory> mentorMainCategory,
    @JsonKey(name: 'category_id') @Default([]) List<String> categoryId,
    @JsonKey(name: 'sub_category_id') String? subCategoryId,
    @JsonKey(name: 'gender_id') @_StringConverter() @Default('') String genderId,
    @JsonKey(name: 'created_at') String? createdAt,
    @JsonKey(name: 'updated_at') String? updatedAt,
    // Extra field vs employer MentorData:
    @JsonKey(name: 'is_join') int? isJoin,
  }) = _MentorData;

  factory MentorData.fromJson(Map<String, dynamic> json) =>
      _$MentorDataFromJson(json);
}

// =============================================================================
// MentorMainCategory
// =============================================================================

/// Flutter/Freezed equivalent of Kotlin [MentorMainCategory].
///
/// Kotlin original:
/// ```kotlin
/// data class MentorMainCategory(
///     @SerializedName("id")   var id: String? = null,
///     @SerializedName("name") var name: String? = null
/// )
/// ```
@freezed
class MentorMainCategory with _$MentorMainCategory {
  const factory MentorMainCategory({
    @JsonKey(name: 'id') @_StringConverter() @Default('') String id,
    @JsonKey(name: 'name') String? name,
  }) = _MentorMainCategory;

  factory MentorMainCategory.fromJson(Map<String, dynamic> json) =>
      _$MentorMainCategoryFromJson(json);
}