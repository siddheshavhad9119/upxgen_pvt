import 'package:json_annotation/json_annotation.dart';

part 'mentor_models.g.dart';

// ── Safe list converters ──────────────────────────────────────────────────────

List<MentorMainCategorys> _mentorMainCategoryFromJson(dynamic v) {
  if (v == null) return [];
  if (v is! List) return [];
  return v
      .whereType<Map<String, dynamic>>()
      .map(MentorMainCategorys.fromJson)
      .toList();
}

List<MentorMainCategory> _mentorMainCategoryAltFromJson(dynamic v) {
  if (v == null) return [];
  if (v is! List) return [];
  return v
      .whereType<Map<String, dynamic>>()
      .map(MentorMainCategory.fromJson)
      .toList();
}

List<String> _stringListFromJson(dynamic v) {
  if (v == null) return [];
  if (v is! List) return [];
  return v.map((e) => e?.toString() ?? '').toList();
}

List<UserRatings> _userRatingsFromJson(dynamic v) {
  if (v == null) return [];
  if (v is! List) return [];
  return v.whereType<Map<String, dynamic>>().map(UserRatings.fromJson).toList();
}

List<MentorDatas> _mentorDatasFromJson(dynamic v) {
  if (v == null) return [];
  if (v is! List) return [];
  return v.whereType<Map<String, dynamic>>().map(MentorDatas.fromJson).toList();
}

List<RatingData> _ratingDataFromJson(dynamic v) {
  if (v == null) return [];
  if (v is! List) return [];
  return v.whereType<Map<String, dynamic>>().map(RatingData.fromJson).toList();
}

List<MentorHomeMainData> _mentorHomeMainDataFromJson(dynamic v) {
  if (v == null) return [];
  if (v is! List) return [];
  return v
      .whereType<Map<String, dynamic>>()
      .map(MentorHomeMainData.fromJson)
      .toList();
}

List<MenteesData> _menteesDataFromJson(dynamic v) {
  if (v == null) return [];
  if (v is! List) return [];
  return v.whereType<Map<String, dynamic>>().map(MenteesData.fromJson).toList();
}

List<MentorData> _mentorDataFromJson(dynamic v) {
  if (v == null) return [];
  if (v is! List) return [];
  return v.whereType<Map<String, dynamic>>().map(MentorData.fromJson).toList();
}

List<MentiesData> _mentiesDataFromJson(dynamic v) {
  if (v == null) return [];
  if (v is! List) return [];
  return v.whereType<Map<String, dynamic>>().map(MentiesData.fromJson).toList();
}

List<MainCategory> _mainCategoryFromJson(dynamic v) {
  if (v == null) return [];
  if (v is! List) return [];
  return v
      .whereType<Map<String, dynamic>>()
      .map(MainCategory.fromJson)
      .toList();
}

List<MentieCategories> _mentieCategoriesFromJson(dynamic v) {
  if (v == null) return [];
  if (v is! List) return [];
  return v
      .whereType<Map<String, dynamic>>()
      .map(MentieCategories.fromJson)
      .toList();
}

// ── Safe int converter ────────────────────────────────────────────────────────

int? _intFromJson(dynamic v) {
  if (v == null) return null;
  if (v is int) return v;
  return int.tryParse(v.toString());
}

// ---------------------------------------------------------------------------
// MentorResponse
// ---------------------------------------------------------------------------

@JsonSerializable()
class MentorResponse {
  final int code;
  final String status;
  final String message;
  @JsonKey(fromJson: _mentorDatasFromJson)
  final List<MentorDatas> data;

  const MentorResponse({
    required this.code,
    required this.status,
    required this.message,
    this.data = const [],
  });

  factory MentorResponse.fromJson(Map<String, dynamic> json) =>
      _$MentorResponseFromJson(json);

  Map<String, dynamic> toJson() => _$MentorResponseToJson(this);
}

// ---------------------------------------------------------------------------
// MentorDatas
// ---------------------------------------------------------------------------

@JsonSerializable()
class MentorDatas {
  @JsonKey(name: 'id')
  final String? id;
  @JsonKey(name: 'name')
  final String? name;
  @JsonKey(name: 'mobile_no')
  final String? mobileNo;
  @JsonKey(name: 'email')
  final String? email;
  @JsonKey(name: 'address')
  final String? address;
  @JsonKey(name: 'role_id')
  final String? roleId;
  @JsonKey(name: 'role_name')
  final String? roleName;
  @JsonKey(name: 'state_id')
  final String? stateId;
  @JsonKey(name: 'district_id')
  final String? districtId;
  @JsonKey(name: 'state_name')
  final String? stateName;
  @JsonKey(name: 'district_name')
  final String? districtName;
  @JsonKey(name: 'pincode')
  final String? pincode;
  @JsonKey(name: 'profile_image')
  final String? profileImage;
  @JsonKey(name: 'aadhar_image')
  final String? aadharImage;
  @JsonKey(name: 'designation')
  final String? designation;
  @JsonKey(name: 'mentor_company_name')
  final String? mentorCompanyName;
  @JsonKey(name: 'mentor_skill')
  final String? mentorSkill;
  @JsonKey(name: 'total_mentees_count')
  final String? totalMenteesCount;
  @JsonKey(name: 'mentor_experience')
  final String? mentorExperience;
  @JsonKey(name: 'mentor_education')
  final String? mentorEducation;
  @JsonKey(name: 'about_me')
  final String? aboutMe;
  @JsonKey(name: 'mentor_specialization')
  final String? mentorSpecialization;
  @JsonKey(name: 'average_rating')
  final String? averageRating;
  @JsonKey(name: 'mentor_document')
  final String? mentorDocument;
  @JsonKey(name: 'mentor_main_category', fromJson: _mentorMainCategoryFromJson)
  final List<MentorMainCategorys> mentorMainCategory;
  @JsonKey(name: 'category_id', fromJson: _stringListFromJson)
  final List<String> categoryId;
  @JsonKey(name: 'sub_category_id')
  final String? subCategoryId;
  @JsonKey(name: 'gender_id')
  final String? genderId;
  @JsonKey(name: 'created_at')
  final String? createdAt;
  @JsonKey(name: 'updated_at')
  final String? updatedAt;
  // ← int? so both int and null parse correctly
  @JsonKey(name: 'is_join', fromJson: _intFromJson)
  final int? isJoin;
  @JsonKey(name: 'mentor_status')
  final String? mentorStatus;
  @JsonKey(name: 'is_mentor_rating')
  final String? isMentorRating;

  const MentorDatas({
    this.id,
    this.name,
    this.mobileNo,
    this.email,
    this.address,
    this.roleId,
    this.roleName,
    this.stateId,
    this.districtId,
    this.stateName,
    this.districtName,
    this.pincode,
    this.profileImage,
    this.aadharImage,
    this.designation,
    this.mentorCompanyName,
    this.mentorSkill,
    this.totalMenteesCount,
    this.mentorExperience,
    this.mentorEducation,
    this.aboutMe,
    this.mentorSpecialization,
    this.averageRating,
    this.mentorDocument,
    this.mentorMainCategory = const [],
    this.categoryId = const [],
    this.subCategoryId,
    this.genderId,
    this.createdAt,
    this.updatedAt,
    this.isJoin,
    this.mentorStatus,
    this.isMentorRating,
  });

  factory MentorDatas.fromJson(Map<String, dynamic> json) =>
      _$MentorDatasFromJson(json);

  Map<String, dynamic> toJson() => _$MentorDatasToJson(this);
}

// ---------------------------------------------------------------------------
// MentorMainCategorys  (used in MentorDatas)
// ---------------------------------------------------------------------------

@JsonSerializable()
class MentorMainCategorys {
  @JsonKey(name: 'id')
  final String? id;
  @JsonKey(name: 'name')
  final String? name;

  const MentorMainCategorys({this.id, this.name});

  factory MentorMainCategorys.fromJson(Map<String, dynamic> json) =>
      _$MentorMainCategorysFromJson(json);

  Map<String, dynamic> toJson() => _$MentorMainCategorysToJson(this);
}

// ---------------------------------------------------------------------------
// MentorMainCategory  (used in MenteesData / MentorData)
// ---------------------------------------------------------------------------

@JsonSerializable()
class MentorMainCategory {
  @JsonKey(name: 'id')
  final String? id;
  @JsonKey(name: 'name')
  final String? name;

  const MentorMainCategory({this.id, this.name});

  factory MentorMainCategory.fromJson(Map<String, dynamic> json) =>
      _$MentorMainCategoryFromJson(json);

  Map<String, dynamic> toJson() => _$MentorMainCategoryToJson(this);
}

// ---------------------------------------------------------------------------
// MentorRequest
// ---------------------------------------------------------------------------

@JsonSerializable()
class MentorRequest {
  @JsonKey(name: 'key')
  final String? key;
  @JsonKey(name: 'iv')
  final String? iv;
  @JsonKey(name: 'user_id')
  final String? userId;
  @JsonKey(name: 'mentor_id')
  final String? mentorId;

  const MentorRequest({this.key, this.iv, this.userId, this.mentorId});

  factory MentorRequest.fromJson(Map<String, dynamic> json) =>
      _$MentorRequestFromJson(json);

  Map<String, dynamic> toJson() => _$MentorRequestToJson(this);
}

// ---------------------------------------------------------------------------
// MentorRatingResponse
// ---------------------------------------------------------------------------

@JsonSerializable()
class MentorRatingResponse {
  @JsonKey(name: 'code')
  final int? code;
  @JsonKey(name: 'status')
  final String? status;
  @JsonKey(name: 'message')
  final String? message;
  @JsonKey(name: 'data', fromJson: _ratingDataFromJson)
  final List<RatingData> data;

  const MentorRatingResponse({
    this.code,
    this.status,
    this.message,
    this.data = const [],
  });

  factory MentorRatingResponse.fromJson(Map<String, dynamic> json) =>
      _$MentorRatingResponseFromJson(json);

  Map<String, dynamic> toJson() => _$MentorRatingResponseToJson(this);
}

// ---------------------------------------------------------------------------
// RatingData
// ---------------------------------------------------------------------------

@JsonSerializable()
class RatingData {
  @JsonKey(name: 'mentor_id')
  final String? mentorId;
  @JsonKey(name: 'mentor_name')
  final String? mentorName;
  @JsonKey(name: 'mentor_email')
  final String? mentorEmail;
  @JsonKey(name: 'mentor_mobile')
  final String? mentorMobile;
  @JsonKey(name: 'mentor_profile_image')
  final String? mentorProfileImage;
  @JsonKey(name: 'user_ratings', fromJson: _userRatingsFromJson)
  final List<UserRatings> userRatings;

  const RatingData({
    this.mentorId,
    this.mentorName,
    this.mentorEmail,
    this.mentorMobile,
    this.mentorProfileImage,
    this.userRatings = const [],
  });

  factory RatingData.fromJson(Map<String, dynamic> json) =>
      _$RatingDataFromJson(json);

  Map<String, dynamic> toJson() => _$RatingDataToJson(this);
}

// ---------------------------------------------------------------------------
// UserRatings
// ---------------------------------------------------------------------------

@JsonSerializable()
class UserRatings {
  @JsonKey(name: 'user_id')
  final String? userId;
  @JsonKey(name: 'name')
  final String? name;
  @JsonKey(name: 'email')
  final String? email;
  @JsonKey(name: 'mobile_no')
  final String? mobileNo;
  @JsonKey(name: 'profile_image')
  final String? profileImage;
  @JsonKey(name: 'rating')
  final String? rating;
  @JsonKey(name: 'rating_date')
  final String? ratingDate;
  @JsonKey(name: 'comment')
  final String? comment;

  const UserRatings({
    this.userId,
    this.name,
    this.email,
    this.mobileNo,
    this.profileImage,
    this.rating,
    this.ratingDate,
    this.comment,
  });

  factory UserRatings.fromJson(Map<String, dynamic> json) =>
      _$UserRatingsFromJson(json);

  Map<String, dynamic> toJson() => _$UserRatingsToJson(this);
}

// ---------------------------------------------------------------------------
// MentorHomeResponse
// ---------------------------------------------------------------------------

@JsonSerializable()
class MentorHomeResponse {
  final int code;
  final String status;
  final String message;
  @JsonKey(fromJson: _mentorHomeMainDataFromJson)
  final List<MentorHomeMainData> data;

  const MentorHomeResponse({
    required this.code,
    required this.status,
    required this.message,
    this.data = const [],
  });

  factory MentorHomeResponse.fromJson(Map<String, dynamic> json) =>
      _$MentorHomeResponseFromJson(json);

  Map<String, dynamic> toJson() => _$MentorHomeResponseToJson(this);
}

// ---------------------------------------------------------------------------
// MentorHomeMainData
// ---------------------------------------------------------------------------

@JsonSerializable()
class MentorHomeMainData {
  @JsonKey(name: 'available_job_status')
  final String? availableJobStatus;
  @JsonKey(name: 'got_job_status')
  final String? gotJobStatus;
  @JsonKey(name: 'community_status')
  final String? communityStatus;
  @JsonKey(name: 'mentor_data', fromJson: _menteesDataFromJson)
  final List<MenteesData> mentorData;
  @JsonKey(name: 'new_mentor_data', fromJson: _mentorDataFromJson)
  final List<MentorData> newMentorData;

  const MentorHomeMainData({
    this.availableJobStatus,
    this.gotJobStatus,
    this.communityStatus,
    this.mentorData = const [],
    this.newMentorData = const [],
  });

  factory MentorHomeMainData.fromJson(Map<String, dynamic> json) =>
      _$MentorHomeMainDataFromJson(json);

  Map<String, dynamic> toJson() => _$MentorHomeMainDataToJson(this);
}

// ---------------------------------------------------------------------------
// MenteesData
// ---------------------------------------------------------------------------

@JsonSerializable()
class MenteesData {
  @JsonKey(name: 'join_mentorship_id')
  final String? joinMentorshipId;
  @JsonKey(name: 'user_id')
  final String? userId;
  @JsonKey(name: 'id')
  final String? id;
  @JsonKey(name: 'name')
  final String? name;
  @JsonKey(name: 'mobile_no')
  final String? mobileNo;
  @JsonKey(name: 'email')
  final String? email;
  @JsonKey(name: 'address')
  final String? address;
  @JsonKey(name: 'role_id')
  final String? roleId;
  @JsonKey(name: 'role_name')
  final String? roleName;
  @JsonKey(name: 'state_id')
  final String? stateId;
  @JsonKey(name: 'district_id')
  final String? districtId;
  @JsonKey(name: 'state_name')
  final String? stateName;
  @JsonKey(name: 'district_name')
  final String? districtName;
  @JsonKey(name: 'pincode')
  final String? pincode;
  @JsonKey(name: 'profile_image')
  final String? profileImage;
  @JsonKey(name: 'aadhar_image')
  final String? aadharImage;
  @JsonKey(name: 'designation')
  final String? designation;
  @JsonKey(name: 'mentor_company_name')
  final String? mentorCompanyName;
  @JsonKey(name: 'mentor_skill')
  final String? mentorSkill;
  @JsonKey(name: 'mentor_experience')
  final String? mentorExperience;
  @JsonKey(name: 'about_me')
  final String? aboutMe;
  @JsonKey(name: 'average_rating')
  final String? averageRating;
  @JsonKey(name: 'mentor_document')
  final String? mentorDocument;
  @JsonKey(
    name: 'mentor_main_category',
    fromJson: _mentorMainCategoryAltFromJson,
  )
  final List<MentorMainCategory> mentorMainCategory;
  @JsonKey(name: 'category_id', fromJson: _stringListFromJson)
  final List<String> categoryId;
  @JsonKey(name: 'sub_category_id', fromJson: _stringListFromJson)
  final List<String> subCategoryId;
  @JsonKey(name: 'gender_id')
  final String? genderId;
  @JsonKey(name: 'created_at')
  final String? createdAt;
  @JsonKey(name: 'updated_at')
  final String? updatedAt;
  @JsonKey(name: 'mentor_status')
  final String? mentorStatus;
  @JsonKey(name: 'is_join', fromJson: _intFromJson)
  final int? isJoin;

  const MenteesData({
    this.joinMentorshipId,
    this.userId,
    this.id,
    this.name,
    this.mobileNo,
    this.email,
    this.address,
    this.roleId,
    this.roleName,
    this.stateId,
    this.districtId,
    this.stateName,
    this.districtName,
    this.pincode,
    this.profileImage,
    this.aadharImage,
    this.designation,
    this.mentorCompanyName,
    this.mentorSkill,
    this.mentorExperience,
    this.aboutMe,
    this.averageRating,
    this.mentorDocument,
    this.mentorMainCategory = const [],
    this.categoryId = const [],
    this.subCategoryId = const [],
    this.genderId,
    this.createdAt,
    this.updatedAt,
    this.mentorStatus,
    this.isJoin,
  });

  factory MenteesData.fromJson(Map<String, dynamic> json) =>
      _$MenteesDataFromJson(json);

  Map<String, dynamic> toJson() => _$MenteesDataToJson(this);
}

// ---------------------------------------------------------------------------
// MentorData
// ---------------------------------------------------------------------------

@JsonSerializable()
class MentorData {
  @JsonKey(name: 'id')
  final String? id;
  @JsonKey(name: 'name')
  final String? name;
  @JsonKey(name: 'mobile_no')
  final String? mobileNo;
  @JsonKey(name: 'email')
  final String? email;
  @JsonKey(name: 'address')
  final String? address;
  @JsonKey(name: 'role_id')
  final String? roleId;
  @JsonKey(name: 'role_name')
  final String? roleName;
  @JsonKey(name: 'state_id')
  final String? stateId;
  @JsonKey(name: 'district_id')
  final String? districtId;
  @JsonKey(name: 'state_name')
  final String? stateName;
  @JsonKey(name: 'district_name')
  final String? districtName;
  @JsonKey(name: 'pincode')
  final String? pincode;
  @JsonKey(name: 'profile_image')
  final String? profileImage;
  @JsonKey(name: 'aadhar_image')
  final String? aadharImage;
  @JsonKey(name: 'designation')
  final String? designation;
  @JsonKey(name: 'mentor_company_name')
  final String? mentorCompanyName;
  @JsonKey(name: 'mentor_skill')
  final String? mentorSkill;
  @JsonKey(name: 'mentor_experience')
  final String? mentorExperience;
  @JsonKey(name: 'mentor_education')
  final String? mentorEducation;
  @JsonKey(name: 'about_me')
  final String? aboutMe;
  @JsonKey(name: 'average_rating')
  final String? averageRating;
  @JsonKey(name: 'mentor_document')
  final String? mentorDocument;
  @JsonKey(name: 'mentor_specialization')
  final String? mentorSpecialization;
  @JsonKey(name: 'total_mentees_count')
  final String? totalMenteesCount;
  @JsonKey(
    name: 'mentor_main_category',
    fromJson: _mentorMainCategoryAltFromJson,
  )
  final List<MentorMainCategory> mentorMainCategory;
  @JsonKey(name: 'category_id', fromJson: _stringListFromJson)
  final List<String> categoryId;
  @JsonKey(name: 'sub_category_id', fromJson: _stringListFromJson)
  final List<String> subCategoryId;
  @JsonKey(name: 'gender_id')
  final String? genderId;
  @JsonKey(name: 'created_at')
  final String? createdAt;
  @JsonKey(name: 'updated_at')
  final String? updatedAt;
  @JsonKey(name: 'is_join', fromJson: _intFromJson)
  final int? isJoin;

  const MentorData({
    this.id,
    this.name,
    this.mobileNo,
    this.email,
    this.address,
    this.roleId,
    this.roleName,
    this.stateId,
    this.districtId,
    this.stateName,
    this.districtName,
    this.pincode,
    this.profileImage,
    this.aadharImage,
    this.designation,
    this.mentorCompanyName,
    this.mentorSkill,
    this.mentorExperience,
    this.mentorEducation,
    this.aboutMe,
    this.averageRating,
    this.mentorDocument,
    this.mentorSpecialization,
    this.totalMenteesCount,
    this.mentorMainCategory = const [],
    this.categoryId = const [],
    this.subCategoryId = const [],
    this.genderId,
    this.createdAt,
    this.updatedAt,
    this.isJoin,
  });

  factory MentorData.fromJson(Map<String, dynamic> json) =>
      _$MentorDataFromJson(json);

  Map<String, dynamic> toJson() => _$MentorDataToJson(this);
}

// ---------------------------------------------------------------------------
// MentiesResponse
// ---------------------------------------------------------------------------

@JsonSerializable()
class MentiesResponse {
  @JsonKey(name: 'code')
  final int? code;
  @JsonKey(name: 'status')
  final String? status;
  @JsonKey(name: 'message')
  final String? message;
  @JsonKey(name: 'data', fromJson: _mentiesDataFromJson)
  final List<MentiesData> data;

  const MentiesResponse({
    this.code,
    this.status,
    this.message,
    this.data = const [],
  });

  factory MentiesResponse.fromJson(Map<String, dynamic> json) =>
      _$MentiesResponseFromJson(json);

  Map<String, dynamic> toJson() => _$MentiesResponseToJson(this);
}

// ---------------------------------------------------------------------------
// MentiesData
// ---------------------------------------------------------------------------

@JsonSerializable()
class MentiesData {
  @JsonKey(name: 'id')
  final String? id;
  @JsonKey(name: 'join_mentorship_id')
  final String? joinMentorshipId;
  @JsonKey(name: 'name')
  final String? name;
  @JsonKey(name: 'mobile_no')
  final String? mobileNo;
  @JsonKey(name: 'email')
  final String? email;
  @JsonKey(name: 'designation')
  final String? designation;
  @JsonKey(name: 'address')
  final String? address;
  @JsonKey(name: 'role_id')
  final String? roleId;
  @JsonKey(name: 'role_name')
  final String? roleName;
  @JsonKey(name: 'state_id')
  final String? stateId;
  @JsonKey(name: 'district_id')
  final String? districtId;
  @JsonKey(name: 'state_name')
  final String? stateName;
  @JsonKey(name: 'district_name')
  final String? districtName;
  @JsonKey(name: 'pincode')
  final String? pincode;
  @JsonKey(name: 'profile_image')
  final String? profileImage;
  @JsonKey(name: 'aadhar_image')
  final String? aadharImage;
  @JsonKey(name: 'main_category', fromJson: _mainCategoryFromJson)
  final List<MainCategory> mainCategory;
  @JsonKey(name: 'categories', fromJson: _mentieCategoriesFromJson)
  final List<MentieCategories> categories;
  @JsonKey(name: 'sub_category_id')
  final String? subCategoryId;
  @JsonKey(name: 'gender_id')
  final String? genderId;
  @JsonKey(name: 'created_at')
  final String? createdAt;
  @JsonKey(name: 'updated_at')
  final String? updatedAt;
  @JsonKey(name: 'is_join')
  final String? isJoin;
  @JsonKey(name: 'mentor_status')
  final String? mentorStatus;

  const MentiesData({
    this.id,
    this.joinMentorshipId,
    this.name,
    this.mobileNo,
    this.email,
    this.designation,
    this.address,
    this.roleId,
    this.roleName,
    this.stateId,
    this.districtId,
    this.stateName,
    this.districtName,
    this.pincode,
    this.profileImage,
    this.aadharImage,
    this.mainCategory = const [],
    this.categories = const [],
    this.subCategoryId,
    this.genderId,
    this.createdAt,
    this.updatedAt,
    this.isJoin,
    this.mentorStatus,
  });

  factory MentiesData.fromJson(Map<String, dynamic> json) =>
      _$MentiesDataFromJson(json);

  Map<String, dynamic> toJson() => _$MentiesDataToJson(this);
}

// ---------------------------------------------------------------------------
// MainCategory
// ---------------------------------------------------------------------------

@JsonSerializable()
class MainCategory {
  @JsonKey(name: 'id')
  final String? id;
  @JsonKey(name: 'name')
  final String? name;

  const MainCategory({this.id, this.name});

  factory MainCategory.fromJson(Map<String, dynamic> json) =>
      _$MainCategoryFromJson(json);

  Map<String, dynamic> toJson() => _$MainCategoryToJson(this);
}

// ---------------------------------------------------------------------------
// MentieCategories
// ---------------------------------------------------------------------------

@JsonSerializable()
class MentieCategories {
  @JsonKey(name: 'id')
  final String? id;
  @JsonKey(name: 'name')
  final String? name;

  const MentieCategories({this.id, this.name});

  factory MentieCategories.fromJson(Map<String, dynamic> json) =>
      _$MentieCategoriesFromJson(json);

  Map<String, dynamic> toJson() => _$MentieCategoriesToJson(this);
}
