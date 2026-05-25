import 'package:freezed_annotation/freezed_annotation.dart';

part 'home_response.freezed.dart';
part 'home_response.g.dart';

String _toString(dynamic value) {
  if (value == null) return '';
  return value.toString();
}

List<String> _toStringList(dynamic value) {
  if (value == null) return [];
  return (value as List).map((e) => e?.toString() ?? '').toList();
}

class _StringConverter implements JsonConverter<String, dynamic> {
  const _StringConverter();

  @override
  String fromJson(dynamic json) => _toString(json);

  @override
  dynamic toJson(String value) => value;
}

// =============================================================================
// HomeResponse — root wrapper
// =============================================================================

/// Flutter/Freezed equivalent of Kotlin [HomeResponse].
///
/// Kotlin original:
/// ```kotlin
/// data class HomeResponse(
///     val code: Int,
///     val status: String,
///     val data: List<HomeMainData>,
///     val message: String
/// )
/// ```
@freezed
class HomeResponse with _$HomeResponse {
  const factory HomeResponse({
    @Default(0) int code,
    @Default('') String status,
    @Default([]) List<HomeMainData> data,
    @Default('') String message,
  }) = _HomeResponse;

  factory HomeResponse.fromJson(Map<String, dynamic> json) =>
      _$HomeResponseFromJson(json);
}

// =============================================================================
// HomeMainData
// =============================================================================

/// Flutter/Freezed equivalent of Kotlin [HomeMainData].
///
/// Kotlin original:
/// ```kotlin
/// data class HomeMainData(
///     val available_employee_status: String,
///     val job_post_status: String,
///     val community_status: String,
///     val section_data: List<SectionData>,
///     val available_employees_data: List<EmployeeData>,
///     val employer_jobs_data: List<JobData>,
///     val skills_data: List<SkillData>,
///     val ads_data: List<AdsData>,
///     val quiz_data: List<QuizData>,
///     val reels_data: List<ReelsData>,
///     val e_learn_data: List<ELearnData>,
///     val community_data: MutableList<CommunityData>,
///     val challenge_types_data: MutableList<ChallenegeTypeData>,
///     val mentor_data: MutableList<MentorData>
/// )
/// ```
@freezed
class HomeMainData with _$HomeMainData {
  const factory HomeMainData({
    @Default('') String available_employee_status,
    @Default('') String job_post_status,
    @Default('') String community_status,
    @Default([]) List<SectionData> section_data,
    @Default([]) List<EmployeeData> available_employees_data,
    @Default([]) List<JobData> employer_jobs_data,
    @Default([]) List<SkillData> skills_data,
    @Default([]) List<AdsData> ads_data,
    @Default([]) List<QuizData> quiz_data,
    @Default([]) List<ReelsData> reels_data,
    @Default([]) List<ELearnData> e_learn_data,
    @Default([]) List<CommunityData> community_data,
    @Default([]) List<ChallenegeTypeData> challenge_types_data,
    @Default([]) List<MentorData> mentor_data,
  }) = _HomeMainData;

  factory HomeMainData.fromJson(Map<String, dynamic> json) =>
      _$HomeMainDataFromJson(json);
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
    // @Default('') String id,
    // @Default('') String section_id,
    // @Default('') String main_category_id,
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
    // @Default('') String main_category_id,
    // @Default('') String category_id,
    @_StringConverter() @Default('') String main_category_id,
    @_StringConverter() @Default('') String category_id,
    @Default('') String category_name,
    @Default('') String image,
  }) = _CategoryData;

  factory CategoryData.fromJson(Map<String, dynamic> json) =>
      _$CategoryDataFromJson(json);
}

// =============================================================================
// EmployeeData
// =============================================================================

/// Flutter/Freezed equivalent of Kotlin [EmployeeData].
///
/// Kotlin original:
/// ```kotlin
/// data class EmployeeData(
///     val user_id: String, val user_name: String, val designation: String,
///     val address: String, val profile_image: String,
///     val main_category_id: String, val main_category_name: String,
///     val id: String, val available_status: String, val selected_status: String,
///     val mobile_no: String, val email: String, val skill: String,
///     val image: String, val job_request_date: String, val job_request_id: String,
///     val title: String, val description: String, val location: String,
///     val name: String, val company_name: String, val salary_amount: String,
///     val salary: String, val salary_type: String, val created_at: String,
///     val job_types: List<JobTypes>, val categories: List<Categories>,
///     val sub_categories: List<SubCategories>,
///     val job_title: String, val job_id: String, val empdata: List<EmpDatas>
/// )
/// ```
@freezed
class EmployeeData with _$EmployeeData {
  const factory EmployeeData({
    @Default('') String user_id,
    @Default('') String user_name,
    @Default('') String designation,
    @Default('') String address,
    @Default('') String profile_image,
    @Default('') String main_category_id,
    @Default('') String main_category_name,
    @Default('') String id,
    @Default('') String available_status,
    @Default('') String selected_status,
    @Default('') String mobile_no,
    @Default('') String email,
    @Default('') String skill,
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
    @Default([]) List<JobTypes> job_types,
    @Default([]) List<Categories> categories,
    @Default([]) List<SubCategories> sub_categories,
    @Default('') String job_title,
    @Default('') String job_id,
    @Default([]) List<EmpDatas> empdata,
  }) = _EmployeeData;

  factory EmployeeData.fromJson(Map<String, dynamic> json) =>
      _$EmployeeDataFromJson(json);
}

// =============================================================================
// EmpDatas  (used inside EmployeeData)
// =============================================================================

/// Flutter/Freezed equivalent of Kotlin [EmpDatas].
///
/// Kotlin original:
/// ```kotlin
/// data class EmpDatas(
///     val job_request_id: String?, val job_id: String?,
///     val job_request_status: String?, val job_request_date: String?,
///     val status_date: String?,
///     val user_id: String, val user_name: String, val mobile_no: String,
///     val email: String,
///     val select_status: String?, val apply_status: String?, val apply_date: String?
/// )
/// ```
@freezed
class EmpDatas with _$EmpDatas {
  const factory EmpDatas({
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
  }) = _EmpDatas;

  factory EmpDatas.fromJson(Map<String, dynamic> json) =>
      _$EmpDatasFromJson(json);
}

// =============================================================================
// JobTypes / Categories / SubCategories  (used inside EmployeeData)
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
    @_StringConverter()
    @Default('')
    String job_type_ids,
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
    @_StringConverter()
    @Default('')
    String category_ids,
    @Default('') String category_names,
    //@Default('') String vacancies, // String in Kotlin
    @_StringConverter()
    @Default('')
    String vacancies,
    @Default('') String name,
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
    @_StringConverter()
    @Default('')
    String sub_category_ids,
    @Default('') String sub_category_names,
    @Default('') String name,
    @_StringConverter()   // ← ADD THIS
    @Default('')
    String vacancies,
  }) = _SubCategories;

  factory SubCategories.fromJson(Map<String, dynamic> json) =>
      _$SubCategoriesFromJson(json);
}

// =============================================================================
// JobData
// =============================================================================

/// Flutter/Freezed equivalent of Kotlin [JobData].
///
/// Kotlin original:
/// ```kotlin
/// data class JobData(
///     val id: String, val title: String, val description: String,
///     val location: String, val company_name: String, val salary: String,
///     val main_category_id: String, val main_category_name: String,
///     val user_id: String, val available_status: String, val selected_status: String,
///     val user_name: String, val mobile_no: String, val email: String,
///     val skill: String, val designation: String, val address: String,
///     val profile_image: String, val image: String,
///     val job_request_date: String, val job_request_id: String,
///     val name: String, val salary_amount: String, val salary_type: String,
///     val created_at: String,
///     val job_types: List<JobType>, val categories: List<Category>,
///     val sub_categories: List<SubCategory>,
///     val job_title: String, val job_id: String, val empdata: List<EmpData>
/// )
/// ```
@freezed
class JobData with _$JobData {
  const factory JobData({
    @Default('') String id,
    @Default('') String title,
    @Default('') String description,
    @Default('') String location,
    @Default('') String company_name,
    //@Default('') String salary,
    @_StringConverter() @Default('') String salary,
    @Default('') String main_category_id,
    @Default('') String main_category_name,
    @Default('') String user_id,
    @Default('') String available_status,
    @Default('') String selected_status,
    @Default('') String user_name,
    @Default('') String mobile_no,
    @Default('') String email,
    @Default('') String skill,
    @Default('') String designation,
    @Default('') String address,
    //@Default('') String profile_image,
    @_StringConverter() @Default('') String profile_image,
    @Default('') String image,
    @Default('') String job_request_date,
    @Default('') String job_request_id,
    @Default('') String name,
    //@Default('') String salary_amount,
    @_StringConverter() @Default('') String salary_amount,
    @Default('') String salary_type,
    @Default('') String created_at,
    @Default([]) List<JobType> job_types,
    @Default([]) List<Category> categories,
    @Default([]) List<SubCategory> sub_categories,
    @Default('') String job_title,
    @Default('') String job_id,
    @Default([]) List<EmpData> empdata,
  }) = _JobData;

  factory JobData.fromJson(Map<String, dynamic> json) =>
      _$JobDataFromJson(json);
}

// =============================================================================
// JobType / Category / SubCategory  (used inside JobData)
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
    // to:
    @_StringConverter()
    @Default('')
    String job_type_ids,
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
    @_StringConverter()
    @Default('')
    String sub_category_ids,
    @Default('') String sub_category_names,
    @Default('') String name,
  }) = _SubCategory;

  factory SubCategory.fromJson(Map<String, dynamic> json) =>
      _$SubCategoryFromJson(json);
}

// =============================================================================
// EmpData  (used inside JobData)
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
///     val id: Int,
///     val training_partner_name: String, val training_center_name: String,
///     val training_center_address: String, val district: String, val state: String,
///     val sector_name: String, val sector: String, val skill_image: String
/// )
/// ```
@freezed
class SkillData with _$SkillData {
  const factory SkillData({
    //@Default(0) int id,
    @_StringConverter() @Default('') String id,  // ← change from int to String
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
/// data class QuizData(
///     val id: String, val title: String, val image: String, val url: String
/// )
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
///     // @SerializedName("data") var data: List<ELearnVideoData>
///     @SerializedName("data")    var data: List<ShortsVideoData>
/// )
/// ```
@freezed
class ELearnVideoResponse with _$ELearnVideoResponse {
  const factory ELearnVideoResponse({
    int? code,
    String? status,
    String? message,
    // Commented-out alternative preserved from Kotlin:
    // List<ELearnVideoData>? data,
    @Default([]) List<ShortsVideoData> data,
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

/// Flutter/Freezed equivalent of Kotlin [CommunityData]
/// (imported from com.uvk.internkart.ui.home.newhome.UIupdate.reponse).
///
/// Fields derived from the Postman JSON response:
/// id, title, description, image, is_active, join_count, is_community_join
@freezed
class CommunityData with _$CommunityData {
  const factory CommunityData({
    @Default('') String id,
    @Default('') String title,
    @Default('') String description,
    @Default('') String image,
    @Default('') String is_active,
    @Default(0) int join_count,
    @Default(0) int is_community_join,
  }) = _CommunityData;

  factory CommunityData.fromJson(Map<String, dynamic> json) =>
      _$CommunityDataFromJson(json);
}

// =============================================================================
// ChallenegeTypeData  (note: typo preserved from Kotlin)
// =============================================================================

/// Flutter/Freezed equivalent of Kotlin [ChallenegeTypeData].
///
/// Kotlin original:
/// ```kotlin
/// data class ChallenegeTypeData(
///     val id: String,
///     val title: String,
///     val challenge_image: String,
///     val description: String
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
// MentorData
// =============================================================================

/// Flutter/Freezed equivalent of Kotlin [MentorData].
///
/// Kotlin original uses @SerializedName → Flutter uses @JsonKey.
///
/// Kotlin original:
/// ```kotlin
/// data class MentorData(
///     @SerializedName("id")                   var id: String? = null,
///     @SerializedName("name")                 var name: String? = null,
///     @SerializedName("mobile_no")            var mobileNo: String? = null,
///     @SerializedName("email")                var email: String? = null,
///     @SerializedName("address")              var address: String? = null,
///     @SerializedName("role_id")              var roleId: String? = null,
///     @SerializedName("role_name")            var roleName: String? = null,
///     @SerializedName("state_id")             var stateId: String? = null,
///     @SerializedName("district_id")          var districtId: String? = null,
///     @SerializedName("state_name")           var stateName: String? = null,
///     @SerializedName("district_name")        var districtName: String? = null,
///     @SerializedName("pincode")              var pincode: String? = null,
///     @SerializedName("profile_image")        var profileImage: String? = null,
///     @SerializedName("aadhar_image")         var aadharImage: String? = null,
///     @SerializedName("designation")          var designation: String? = null,
///     @SerializedName("mentor_company_name")  var mentorCompanyName: String? = null,
///     @SerializedName("mentor_skill")         var mentorSkill: String? = null,
///     @SerializedName("mentor_experience")    var mentorExperience: String? = null,
///     @SerializedName("about_me")             var aboutMe: String? = null,
///     @SerializedName("mentor_document")      var mentorDocument: String? = null,
///     @SerializedName("mentor_main_category") var mentorMainCategory: ArrayList<MentorMainCategory> = arrayListOf(),
///     @SerializedName("category_id")          var categoryId: ArrayList<String> = arrayListOf(),
///     @SerializedName("sub_category_id")      var subCategoryId: String? = null,
///     @SerializedName("gender_id")            var genderId: String? = null,
///     @SerializedName("created_at")           var createdAt: String? = null,
///     @SerializedName("updated_at")           var updatedAt: String? = null
/// )
/// ```
@freezed
class MentorData with _$MentorData {
  const factory MentorData({
    //@JsonKey(name: 'id') String? id,
    @JsonKey(name: 'id')
    @_StringConverter()
    @Default('')
    String id,
    @JsonKey(name: 'name') String? name,
    @JsonKey(name: 'mobile_no') String? mobileNo,
    @JsonKey(name: 'email') String? email,
    @JsonKey(name: 'address') String? address,
    //@JsonKey(name: 'role_id') String? roleId,
    @JsonKey(name: 'role_id')
    @_StringConverter()
    @Default('')
    String roleId,
    @JsonKey(name: 'role_name') String? roleName,
    //@JsonKey(name: 'state_id') String? stateId,
    @JsonKey(name: 'state_id')
    @_StringConverter()
    @Default('')
    String stateId,
    //@JsonKey(name: 'district_id') String? districtId,
    @JsonKey(name: 'district_id')
    @_StringConverter()
    @Default('')
    String districtId,
    @JsonKey(name: 'state_name') String? stateName,
    @JsonKey(name: 'district_name') String? districtName,
    //@JsonKey(name: 'pincode') String? pincode,
    @JsonKey(name: 'pincode')
    @_StringConverter()
    @Default('')
    String pincode,
    @JsonKey(name: 'profile_image') String? profileImage,
    @JsonKey(name: 'aadhar_image') String? aadharImage,
    @JsonKey(name: 'designation') String? designation,
    @JsonKey(name: 'mentor_company_name') String? mentorCompanyName,
    @JsonKey(name: 'mentor_skill') String? mentorSkill,
    @JsonKey(name: 'mentor_experience') String? mentorExperience,
    @JsonKey(name: 'about_me') String? aboutMe,
    @JsonKey(name: 'mentor_document') String? mentorDocument,
    @JsonKey(name: 'mentor_main_category')
    @Default([])
    List<MentorMainCategory> mentorMainCategory,
    //@JsonKey(name: 'category_id') @Default([]) List<String> categoryId,
    @JsonKey(name: 'category_id', fromJson: _toStringList) @Default([]) List<String> categoryId,
    //@JsonKey(name: 'sub_category_id') String? subCategoryId,
    @JsonKey(name: 'sub_category_id')
    @_StringConverter()
    @Default('')
    String subCategoryId,
    //@JsonKey(name: 'gender_id') String? genderId,
    @JsonKey(name: 'gender_id')
    @_StringConverter()
    @Default('')
    String genderId,
    @JsonKey(name: 'created_at') String? createdAt,
    @JsonKey(name: 'updated_at') String? updatedAt,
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
    @JsonKey(name: 'id') String? id,
    @JsonKey(name: 'name') String? name,
  }) = _MentorMainCategory;

  factory MentorMainCategory.fromJson(Map<String, dynamic> json) =>
      _$MentorMainCategoryFromJson(json);
}