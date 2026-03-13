// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'mentor_models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MentorResponse _$MentorResponseFromJson(Map<String, dynamic> json) =>
    MentorResponse(
      code: (json['code'] as num).toInt(),
      status: json['status'] as String,
      message: json['message'] as String,
      data: (json['data'] as List<dynamic>)
          .map((e) => MentorDatas.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$MentorResponseToJson(MentorResponse instance) =>
    <String, dynamic>{
      'code': instance.code,
      'status': instance.status,
      'message': instance.message,
      'data': instance.data,
    };

MentorDatas _$MentorDatasFromJson(Map<String, dynamic> json) => MentorDatas(
  id: json['id'] as String?,
  name: json['name'] as String?,
  mobileNo: json['mobile_no'] as String?,
  email: json['email'] as String?,
  address: json['address'] as String?,
  roleId: json['role_id'] as String?,
  roleName: json['role_name'] as String?,
  stateId: json['state_id'] as String?,
  districtId: json['district_id'] as String?,
  stateName: json['state_name'] as String?,
  districtName: json['district_name'] as String?,
  pincode: json['pincode'] as String?,
  profileImage: json['profile_image'] as String?,
  aadharImage: json['aadhar_image'] as String?,
  designation: json['designation'] as String?,
  mentorCompanyName: json['mentor_company_name'] as String?,
  mentorSkill: json['mentor_skill'] as String?,
  totalMenteesCount: json['total_mentees_count'] as String?,
  mentorExperience: json['mentor_experience'] as String?,
  mentorEducation: json['mentor_education'] as String?,
  aboutMe: json['about_me'] as String?,
  mentorSpecialization: json['mentor_specialization'] as String?,
  averageRating: json['average_rating'] as String?,
  mentorDocument: json['mentor_document'] as String?,
  mentorMainCategory:
      (json['mentor_main_category'] as List<dynamic>?)
          ?.map((e) => MentorMainCategorys.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
  categoryId:
      (json['category_id'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList() ??
      const [],
  subCategoryId: json['sub_category_id'] as String?,
  genderId: json['gender_id'] as String?,
  createdAt: json['created_at'] as String?,
  updatedAt: json['updated_at'] as String?,
  isJoin: json['is_join'] as String?,
  mentorStatus: json['mentor_status'] as String?,
  isMentorRating: json['is_mentor_rating'] as String?,
);

Map<String, dynamic> _$MentorDatasToJson(MentorDatas instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'mobile_no': instance.mobileNo,
      'email': instance.email,
      'address': instance.address,
      'role_id': instance.roleId,
      'role_name': instance.roleName,
      'state_id': instance.stateId,
      'district_id': instance.districtId,
      'state_name': instance.stateName,
      'district_name': instance.districtName,
      'pincode': instance.pincode,
      'profile_image': instance.profileImage,
      'aadhar_image': instance.aadharImage,
      'designation': instance.designation,
      'mentor_company_name': instance.mentorCompanyName,
      'mentor_skill': instance.mentorSkill,
      'total_mentees_count': instance.totalMenteesCount,
      'mentor_experience': instance.mentorExperience,
      'mentor_education': instance.mentorEducation,
      'about_me': instance.aboutMe,
      'mentor_specialization': instance.mentorSpecialization,
      'average_rating': instance.averageRating,
      'mentor_document': instance.mentorDocument,
      'mentor_main_category': instance.mentorMainCategory,
      'category_id': instance.categoryId,
      'sub_category_id': instance.subCategoryId,
      'gender_id': instance.genderId,
      'created_at': instance.createdAt,
      'updated_at': instance.updatedAt,
      'is_join': instance.isJoin,
      'mentor_status': instance.mentorStatus,
      'is_mentor_rating': instance.isMentorRating,
    };

MentorMainCategorys _$MentorMainCategorysFromJson(Map<String, dynamic> json) =>
    MentorMainCategorys(
      id: json['id'] as String?,
      name: json['name'] as String?,
    );

Map<String, dynamic> _$MentorMainCategorysToJson(
  MentorMainCategorys instance,
) => <String, dynamic>{'id': instance.id, 'name': instance.name};

MentorRequest _$MentorRequestFromJson(Map<String, dynamic> json) =>
    MentorRequest(
      key: json['key'] as String?,
      iv: json['iv'] as String?,
      userId: json['user_id'] as String?,
      mentorId: json['mentor_id'] as String?,
    );

Map<String, dynamic> _$MentorRequestToJson(MentorRequest instance) =>
    <String, dynamic>{
      'key': instance.key,
      'iv': instance.iv,
      'user_id': instance.userId,
      'mentor_id': instance.mentorId,
    };

MentorRatingResponse _$MentorRatingResponseFromJson(
  Map<String, dynamic> json,
) => MentorRatingResponse(
  code: (json['code'] as num?)?.toInt(),
  status: json['status'] as String?,
  message: json['message'] as String?,
  data:
      (json['data'] as List<dynamic>?)
          ?.map((e) => RatingData.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
);

Map<String, dynamic> _$MentorRatingResponseToJson(
  MentorRatingResponse instance,
) => <String, dynamic>{
  'code': instance.code,
  'status': instance.status,
  'message': instance.message,
  'data': instance.data,
};

RatingData _$RatingDataFromJson(Map<String, dynamic> json) => RatingData(
  mentorId: json['mentor_id'] as String?,
  mentorName: json['mentor_name'] as String?,
  mentorEmail: json['mentor_email'] as String?,
  mentorMobile: json['mentor_mobile'] as String?,
  mentorProfileImage: json['mentor_profile_image'] as String?,
  userRatings:
      (json['user_ratings'] as List<dynamic>?)
          ?.map((e) => UserRatings.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
);

Map<String, dynamic> _$RatingDataToJson(RatingData instance) =>
    <String, dynamic>{
      'mentor_id': instance.mentorId,
      'mentor_name': instance.mentorName,
      'mentor_email': instance.mentorEmail,
      'mentor_mobile': instance.mentorMobile,
      'mentor_profile_image': instance.mentorProfileImage,
      'user_ratings': instance.userRatings,
    };

UserRatings _$UserRatingsFromJson(Map<String, dynamic> json) => UserRatings(
  userId: json['user_id'] as String?,
  name: json['name'] as String?,
  email: json['email'] as String?,
  mobileNo: json['mobile_no'] as String?,
  profileImage: json['profile_image'] as String?,
  rating: json['rating'] as String?,
  ratingDate: json['rating_date'] as String?,
  comment: json['comment'] as String?,
);

Map<String, dynamic> _$UserRatingsToJson(UserRatings instance) =>
    <String, dynamic>{
      'user_id': instance.userId,
      'name': instance.name,
      'email': instance.email,
      'mobile_no': instance.mobileNo,
      'profile_image': instance.profileImage,
      'rating': instance.rating,
      'rating_date': instance.ratingDate,
      'comment': instance.comment,
    };

MentorHomeResponse _$MentorHomeResponseFromJson(Map<String, dynamic> json) =>
    MentorHomeResponse(
      code: (json['code'] as num).toInt(),
      status: json['status'] as String,
      message: json['message'] as String,
      data: (json['data'] as List<dynamic>)
          .map((e) => MentorHomeMainData.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$MentorHomeResponseToJson(MentorHomeResponse instance) =>
    <String, dynamic>{
      'code': instance.code,
      'status': instance.status,
      'message': instance.message,
      'data': instance.data,
    };

MentorHomeMainData _$MentorHomeMainDataFromJson(Map<String, dynamic> json) =>
    MentorHomeMainData(
      availableJobStatus: json['available_job_status'] as String?,
      gotJobStatus: json['got_job_status'] as String?,
      communityStatus: json['community_status'] as String?,
      mentorData:
          (json['mentor_data'] as List<dynamic>?)
              ?.map((e) => MenteesData.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
      newMentorData:
          (json['new_mentor_data'] as List<dynamic>?)
              ?.map((e) => MentorData.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
    );

Map<String, dynamic> _$MentorHomeMainDataToJson(MentorHomeMainData instance) =>
    <String, dynamic>{
      'available_job_status': instance.availableJobStatus,
      'got_job_status': instance.gotJobStatus,
      'community_status': instance.communityStatus,
      'mentor_data': instance.mentorData,
      'new_mentor_data': instance.newMentorData,
    };

MenteesData _$MenteesDataFromJson(Map<String, dynamic> json) => MenteesData(
  joinMentorshipId: json['join_mentorship_id'] as String?,
  userId: json['user_id'] as String?,
  id: json['id'] as String?,
  name: json['name'] as String?,
  mobileNo: json['mobile_no'] as String?,
  email: json['email'] as String?,
  address: json['address'] as String?,
  roleId: json['role_id'] as String?,
  roleName: json['role_name'] as String?,
  stateId: json['state_id'] as String?,
  districtId: json['district_id'] as String?,
  stateName: json['state_name'] as String?,
  districtName: json['district_name'] as String?,
  pincode: json['pincode'] as String?,
  profileImage: json['profile_image'] as String?,
  aadharImage: json['aadhar_image'] as String?,
  designation: json['designation'] as String?,
  mentorCompanyName: json['mentor_company_name'] as String?,
  mentorSkill: json['mentor_skill'] as String?,
  mentorExperience: json['mentor_experience'] as String?,
  aboutMe: json['about_me'] as String?,
  averageRating: json['average_rating'] as String?,
  mentorDocument: json['mentor_document'] as String?,
  mentorMainCategory:
      (json['mentor_main_category'] as List<dynamic>?)
          ?.map((e) => MentorMainCategory.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
  categoryId:
      (json['category_id'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList() ??
      const [],
  subCategoryId:
      (json['sub_category_id'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList() ??
      const [],
  genderId: json['gender_id'] as String?,
  createdAt: json['created_at'] as String?,
  updatedAt: json['updated_at'] as String?,
  mentorStatus: json['mentor_status'] as String?,
  isJoin: (json['is_join'] as num?)?.toInt(),
);

Map<String, dynamic> _$MenteesDataToJson(MenteesData instance) =>
    <String, dynamic>{
      'join_mentorship_id': instance.joinMentorshipId,
      'user_id': instance.userId,
      'id': instance.id,
      'name': instance.name,
      'mobile_no': instance.mobileNo,
      'email': instance.email,
      'address': instance.address,
      'role_id': instance.roleId,
      'role_name': instance.roleName,
      'state_id': instance.stateId,
      'district_id': instance.districtId,
      'state_name': instance.stateName,
      'district_name': instance.districtName,
      'pincode': instance.pincode,
      'profile_image': instance.profileImage,
      'aadhar_image': instance.aadharImage,
      'designation': instance.designation,
      'mentor_company_name': instance.mentorCompanyName,
      'mentor_skill': instance.mentorSkill,
      'mentor_experience': instance.mentorExperience,
      'about_me': instance.aboutMe,
      'average_rating': instance.averageRating,
      'mentor_document': instance.mentorDocument,
      'mentor_main_category': instance.mentorMainCategory,
      'category_id': instance.categoryId,
      'sub_category_id': instance.subCategoryId,
      'gender_id': instance.genderId,
      'created_at': instance.createdAt,
      'updated_at': instance.updatedAt,
      'mentor_status': instance.mentorStatus,
      'is_join': instance.isJoin,
    };

MentorData _$MentorDataFromJson(Map<String, dynamic> json) => MentorData(
  id: json['id'] as String?,
  name: json['name'] as String?,
  mobileNo: json['mobile_no'] as String?,
  email: json['email'] as String?,
  address: json['address'] as String?,
  roleId: json['role_id'] as String?,
  roleName: json['role_name'] as String?,
  stateId: json['state_id'] as String?,
  districtId: json['district_id'] as String?,
  stateName: json['state_name'] as String?,
  districtName: json['district_name'] as String?,
  pincode: json['pincode'] as String?,
  profileImage: json['profile_image'] as String?,
  aadharImage: json['aadhar_image'] as String?,
  designation: json['designation'] as String?,
  mentorCompanyName: json['mentor_company_name'] as String?,
  mentorSkill: json['mentor_skill'] as String?,
  mentorExperience: json['mentor_experience'] as String?,
  mentorEducation: json['mentor_education'] as String?,
  aboutMe: json['about_me'] as String?,
  averageRating: json['average_rating'] as String?,
  mentorDocument: json['mentor_document'] as String?,
  mentorSpecialization: json['mentor_specialization'] as String?,
  totalMenteesCount: json['total_mentees_count'] as String?,
  mentorMainCategory:
      (json['mentor_main_category'] as List<dynamic>?)
          ?.map((e) => MentorMainCategory.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
  categoryId:
      (json['category_id'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList() ??
      const [],
  subCategoryId:
      (json['sub_category_id'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList() ??
      const [],
  genderId: json['gender_id'] as String?,
  createdAt: json['created_at'] as String?,
  updatedAt: json['updated_at'] as String?,
  isJoin: (json['is_join'] as num?)?.toInt(),
);

Map<String, dynamic> _$MentorDataToJson(MentorData instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'mobile_no': instance.mobileNo,
      'email': instance.email,
      'address': instance.address,
      'role_id': instance.roleId,
      'role_name': instance.roleName,
      'state_id': instance.stateId,
      'district_id': instance.districtId,
      'state_name': instance.stateName,
      'district_name': instance.districtName,
      'pincode': instance.pincode,
      'profile_image': instance.profileImage,
      'aadhar_image': instance.aadharImage,
      'designation': instance.designation,
      'mentor_company_name': instance.mentorCompanyName,
      'mentor_skill': instance.mentorSkill,
      'mentor_experience': instance.mentorExperience,
      'mentor_education': instance.mentorEducation,
      'about_me': instance.aboutMe,
      'average_rating': instance.averageRating,
      'mentor_document': instance.mentorDocument,
      'mentor_specialization': instance.mentorSpecialization,
      'total_mentees_count': instance.totalMenteesCount,
      'mentor_main_category': instance.mentorMainCategory,
      'category_id': instance.categoryId,
      'sub_category_id': instance.subCategoryId,
      'gender_id': instance.genderId,
      'created_at': instance.createdAt,
      'updated_at': instance.updatedAt,
      'is_join': instance.isJoin,
    };

MentorMainCategory _$MentorMainCategoryFromJson(Map<String, dynamic> json) =>
    MentorMainCategory(
      id: json['id'] as String?,
      name: json['name'] as String?,
    );

Map<String, dynamic> _$MentorMainCategoryToJson(MentorMainCategory instance) =>
    <String, dynamic>{'id': instance.id, 'name': instance.name};

MentiesResponse _$MentiesResponseFromJson(Map<String, dynamic> json) =>
    MentiesResponse(
      code: (json['code'] as num?)?.toInt(),
      status: json['status'] as String?,
      message: json['message'] as String?,
      data:
          (json['data'] as List<dynamic>?)
              ?.map((e) => MentiesData.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
    );

Map<String, dynamic> _$MentiesResponseToJson(MentiesResponse instance) =>
    <String, dynamic>{
      'code': instance.code,
      'status': instance.status,
      'message': instance.message,
      'data': instance.data,
    };

MentiesData _$MentiesDataFromJson(Map<String, dynamic> json) => MentiesData(
  id: json['id'] as String?,
  joinMentorshipId: json['join_mentorship_id'] as String?,
  name: json['name'] as String?,
  mobileNo: json['mobile_no'] as String?,
  email: json['email'] as String?,
  designation: json['designation'] as String?,
  address: json['address'] as String?,
  roleId: json['role_id'] as String?,
  roleName: json['role_name'] as String?,
  stateId: json['state_id'] as String?,
  districtId: json['district_id'] as String?,
  stateName: json['state_name'] as String?,
  districtName: json['district_name'] as String?,
  pincode: json['pincode'] as String?,
  profileImage: json['profile_image'] as String?,
  aadharImage: json['aadhar_image'] as String?,
  mainCategory:
      (json['main_category'] as List<dynamic>?)
          ?.map((e) => MainCategory.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
  categories:
      (json['categories'] as List<dynamic>?)
          ?.map((e) => MentieCategories.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
  subCategoryId: json['sub_category_id'],
  genderId: json['gender_id'] as String?,
  createdAt: json['created_at'] as String?,
  updatedAt: json['updated_at'] as String?,
  isJoin: json['is_join'] as String?,
  mentorStatus: json['mentor_status'] as String?,
);

Map<String, dynamic> _$MentiesDataToJson(MentiesData instance) =>
    <String, dynamic>{
      'id': instance.id,
      'join_mentorship_id': instance.joinMentorshipId,
      'name': instance.name,
      'mobile_no': instance.mobileNo,
      'email': instance.email,
      'designation': instance.designation,
      'address': instance.address,
      'role_id': instance.roleId,
      'role_name': instance.roleName,
      'state_id': instance.stateId,
      'district_id': instance.districtId,
      'state_name': instance.stateName,
      'district_name': instance.districtName,
      'pincode': instance.pincode,
      'profile_image': instance.profileImage,
      'aadhar_image': instance.aadharImage,
      'main_category': instance.mainCategory,
      'categories': instance.categories,
      'sub_category_id': instance.subCategoryId,
      'gender_id': instance.genderId,
      'created_at': instance.createdAt,
      'updated_at': instance.updatedAt,
      'is_join': instance.isJoin,
      'mentor_status': instance.mentorStatus,
    };

MainCategory _$MainCategoryFromJson(Map<String, dynamic> json) =>
    MainCategory(id: json['id'] as String?, name: json['name'] as String?);

Map<String, dynamic> _$MainCategoryToJson(MainCategory instance) =>
    <String, dynamic>{'id': instance.id, 'name': instance.name};

MentieCategories _$MentieCategoriesFromJson(Map<String, dynamic> json) =>
    MentieCategories(id: json['id'] as String?, name: json['name'] as String?);

Map<String, dynamic> _$MentieCategoriesToJson(MentieCategories instance) =>
    <String, dynamic>{'id': instance.id, 'name': instance.name};
