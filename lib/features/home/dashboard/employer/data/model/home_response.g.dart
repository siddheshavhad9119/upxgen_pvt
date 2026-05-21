// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'home_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$HomeResponseImpl _$$HomeResponseImplFromJson(Map<String, dynamic> json) =>
    _$HomeResponseImpl(
      code: (json['code'] as num?)?.toInt() ?? 0,
      status: json['status'] as String? ?? '',
      data:
          (json['data'] as List<dynamic>?)
              ?.map((e) => HomeMainData.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
      message: json['message'] as String? ?? '',
    );

Map<String, dynamic> _$$HomeResponseImplToJson(_$HomeResponseImpl instance) =>
    <String, dynamic>{
      'code': instance.code,
      'status': instance.status,
      'data': instance.data,
      'message': instance.message,
    };

_$HomeMainDataImpl _$$HomeMainDataImplFromJson(
  Map<String, dynamic> json,
) => _$HomeMainDataImpl(
  available_employee_status: json['available_employee_status'] as String? ?? '',
  job_post_status: json['job_post_status'] as String? ?? '',
  community_status: json['community_status'] as String? ?? '',
  section_data:
      (json['section_data'] as List<dynamic>?)
          ?.map((e) => SectionData.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
  available_employees_data:
      (json['available_employees_data'] as List<dynamic>?)
          ?.map((e) => EmployeeData.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
  employer_jobs_data:
      (json['employer_jobs_data'] as List<dynamic>?)
          ?.map((e) => JobData.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
  skills_data:
      (json['skills_data'] as List<dynamic>?)
          ?.map((e) => SkillData.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
  ads_data:
      (json['ads_data'] as List<dynamic>?)
          ?.map((e) => AdsData.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
  quiz_data:
      (json['quiz_data'] as List<dynamic>?)
          ?.map((e) => QuizData.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
  reels_data:
      (json['reels_data'] as List<dynamic>?)
          ?.map((e) => ReelsData.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
  e_learn_data:
      (json['e_learn_data'] as List<dynamic>?)
          ?.map((e) => ELearnData.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
  community_data:
      (json['community_data'] as List<dynamic>?)
          ?.map((e) => CommunityData.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
  challenge_types_data:
      (json['challenge_types_data'] as List<dynamic>?)
          ?.map((e) => ChallenegeTypeData.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
  mentor_data:
      (json['mentor_data'] as List<dynamic>?)
          ?.map((e) => MentorData.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
);

Map<String, dynamic> _$$HomeMainDataImplToJson(_$HomeMainDataImpl instance) =>
    <String, dynamic>{
      'available_employee_status': instance.available_employee_status,
      'job_post_status': instance.job_post_status,
      'community_status': instance.community_status,
      'section_data': instance.section_data,
      'available_employees_data': instance.available_employees_data,
      'employer_jobs_data': instance.employer_jobs_data,
      'skills_data': instance.skills_data,
      'ads_data': instance.ads_data,
      'quiz_data': instance.quiz_data,
      'reels_data': instance.reels_data,
      'e_learn_data': instance.e_learn_data,
      'community_data': instance.community_data,
      'challenge_types_data': instance.challenge_types_data,
      'mentor_data': instance.mentor_data,
    };

_$SectionDataImpl _$$SectionDataImplFromJson(Map<String, dynamic> json) =>
    _$SectionDataImpl(
      id: json['id'] == null
          ? ''
          : const _StringConverter().fromJson(json['id']),
      section_id: json['section_id'] == null
          ? ''
          : const _StringConverter().fromJson(json['section_id']),
      main_category_id: json['main_category_id'] == null
          ? ''
          : const _StringConverter().fromJson(json['main_category_id']),
      section_name: json['section_name'] as String? ?? '',
      section_status: json['section_status'] as String? ?? '',
      main_category_name: json['main_category_name'] as String? ?? '',
      categories_data:
          (json['categories_data'] as List<dynamic>?)
              ?.map((e) => CategoryData.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
    );

Map<String, dynamic> _$$SectionDataImplToJson(_$SectionDataImpl instance) =>
    <String, dynamic>{
      'id': const _StringConverter().toJson(instance.id),
      'section_id': const _StringConverter().toJson(instance.section_id),
      'main_category_id': const _StringConverter().toJson(
        instance.main_category_id,
      ),
      'section_name': instance.section_name,
      'section_status': instance.section_status,
      'main_category_name': instance.main_category_name,
      'categories_data': instance.categories_data,
    };

_$CategoryDataImpl _$$CategoryDataImplFromJson(Map<String, dynamic> json) =>
    _$CategoryDataImpl(
      main_category_id: json['main_category_id'] == null
          ? ''
          : const _StringConverter().fromJson(json['main_category_id']),
      category_id: json['category_id'] == null
          ? ''
          : const _StringConverter().fromJson(json['category_id']),
      category_name: json['category_name'] as String? ?? '',
      image: json['image'] as String? ?? '',
    );

Map<String, dynamic> _$$CategoryDataImplToJson(_$CategoryDataImpl instance) =>
    <String, dynamic>{
      'main_category_id': const _StringConverter().toJson(
        instance.main_category_id,
      ),
      'category_id': const _StringConverter().toJson(instance.category_id),
      'category_name': instance.category_name,
      'image': instance.image,
    };

_$EmployeeDataImpl _$$EmployeeDataImplFromJson(Map<String, dynamic> json) =>
    _$EmployeeDataImpl(
      user_id: json['user_id'] as String? ?? '',
      user_name: json['user_name'] as String? ?? '',
      designation: json['designation'] as String? ?? '',
      address: json['address'] as String? ?? '',
      profile_image: json['profile_image'] as String? ?? '',
      main_category_id: json['main_category_id'] as String? ?? '',
      main_category_name: json['main_category_name'] as String? ?? '',
      id: json['id'] as String? ?? '',
      available_status: json['available_status'] as String? ?? '',
      selected_status: json['selected_status'] as String? ?? '',
      mobile_no: json['mobile_no'] as String? ?? '',
      email: json['email'] as String? ?? '',
      skill: json['skill'] as String? ?? '',
      image: json['image'] as String? ?? '',
      job_request_date: json['job_request_date'] as String? ?? '',
      job_request_id: json['job_request_id'] as String? ?? '',
      title: json['title'] as String? ?? '',
      description: json['description'] as String? ?? '',
      location: json['location'] as String? ?? '',
      name: json['name'] as String? ?? '',
      company_name: json['company_name'] as String? ?? '',
      salary_amount: json['salary_amount'] as String? ?? '',
      salary: json['salary'] as String? ?? '',
      salary_type: json['salary_type'] as String? ?? '',
      created_at: json['created_at'] as String? ?? '',
      job_types:
          (json['job_types'] as List<dynamic>?)
              ?.map((e) => JobTypes.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
      categories:
          (json['categories'] as List<dynamic>?)
              ?.map((e) => Categories.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
      sub_categories:
          (json['sub_categories'] as List<dynamic>?)
              ?.map((e) => SubCategories.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
      job_title: json['job_title'] as String? ?? '',
      job_id: json['job_id'] as String? ?? '',
      empdata:
          (json['empdata'] as List<dynamic>?)
              ?.map((e) => EmpDatas.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
    );

Map<String, dynamic> _$$EmployeeDataImplToJson(_$EmployeeDataImpl instance) =>
    <String, dynamic>{
      'user_id': instance.user_id,
      'user_name': instance.user_name,
      'designation': instance.designation,
      'address': instance.address,
      'profile_image': instance.profile_image,
      'main_category_id': instance.main_category_id,
      'main_category_name': instance.main_category_name,
      'id': instance.id,
      'available_status': instance.available_status,
      'selected_status': instance.selected_status,
      'mobile_no': instance.mobile_no,
      'email': instance.email,
      'skill': instance.skill,
      'image': instance.image,
      'job_request_date': instance.job_request_date,
      'job_request_id': instance.job_request_id,
      'title': instance.title,
      'description': instance.description,
      'location': instance.location,
      'name': instance.name,
      'company_name': instance.company_name,
      'salary_amount': instance.salary_amount,
      'salary': instance.salary,
      'salary_type': instance.salary_type,
      'created_at': instance.created_at,
      'job_types': instance.job_types,
      'categories': instance.categories,
      'sub_categories': instance.sub_categories,
      'job_title': instance.job_title,
      'job_id': instance.job_id,
      'empdata': instance.empdata,
    };

_$EmpDatasImpl _$$EmpDatasImplFromJson(Map<String, dynamic> json) =>
    _$EmpDatasImpl(
      job_request_id: json['job_request_id'] as String?,
      job_id: json['job_id'] as String?,
      job_request_status: json['job_request_status'] as String?,
      job_request_date: json['job_request_date'] as String?,
      status_date: json['status_date'] as String?,
      user_id: json['user_id'] as String? ?? '',
      user_name: json['user_name'] as String? ?? '',
      mobile_no: json['mobile_no'] as String? ?? '',
      email: json['email'] as String? ?? '',
      select_status: json['select_status'] as String?,
      apply_status: json['apply_status'] as String?,
      apply_date: json['apply_date'] as String?,
    );

Map<String, dynamic> _$$EmpDatasImplToJson(_$EmpDatasImpl instance) =>
    <String, dynamic>{
      'job_request_id': instance.job_request_id,
      'job_id': instance.job_id,
      'job_request_status': instance.job_request_status,
      'job_request_date': instance.job_request_date,
      'status_date': instance.status_date,
      'user_id': instance.user_id,
      'user_name': instance.user_name,
      'mobile_no': instance.mobile_no,
      'email': instance.email,
      'select_status': instance.select_status,
      'apply_status': instance.apply_status,
      'apply_date': instance.apply_date,
    };

_$JobTypesImpl _$$JobTypesImplFromJson(Map<String, dynamic> json) =>
    _$JobTypesImpl(
      job_type_ids: json['job_type_ids'] == null
          ? ''
          : const _StringConverter().fromJson(json['job_type_ids']),
      job_type_names: json['job_type_names'] as String? ?? '',
    );

Map<String, dynamic> _$$JobTypesImplToJson(_$JobTypesImpl instance) =>
    <String, dynamic>{
      'job_type_ids': const _StringConverter().toJson(instance.job_type_ids),
      'job_type_names': instance.job_type_names,
    };

_$CategoriesImpl _$$CategoriesImplFromJson(Map<String, dynamic> json) =>
    _$CategoriesImpl(
      category_ids: json['category_ids'] == null
          ? ''
          : const _StringConverter().fromJson(json['category_ids']),
      category_names: json['category_names'] as String? ?? '',
      vacancies: json['vacancies'] == null
          ? ''
          : const _StringConverter().fromJson(json['vacancies']),
      name: json['name'] as String? ?? '',
    );

Map<String, dynamic> _$$CategoriesImplToJson(_$CategoriesImpl instance) =>
    <String, dynamic>{
      'category_ids': const _StringConverter().toJson(instance.category_ids),
      'category_names': instance.category_names,
      'vacancies': const _StringConverter().toJson(instance.vacancies),
      'name': instance.name,
    };

_$SubCategoriesImpl _$$SubCategoriesImplFromJson(Map<String, dynamic> json) =>
    _$SubCategoriesImpl(
      sub_category_ids: json['sub_category_ids'] == null
          ? ''
          : const _StringConverter().fromJson(json['sub_category_ids']),
      sub_category_names: json['sub_category_names'] as String? ?? '',
      name: json['name'] as String? ?? '',
      vacancies: json['vacancies'] == null
          ? ''
          : const _StringConverter().fromJson(json['vacancies']),
    );

Map<String, dynamic> _$$SubCategoriesImplToJson(_$SubCategoriesImpl instance) =>
    <String, dynamic>{
      'sub_category_ids': const _StringConverter().toJson(
        instance.sub_category_ids,
      ),
      'sub_category_names': instance.sub_category_names,
      'name': instance.name,
      'vacancies': const _StringConverter().toJson(instance.vacancies),
    };

_$JobDataImpl _$$JobDataImplFromJson(Map<String, dynamic> json) =>
    _$JobDataImpl(
      id: json['id'] as String? ?? '',
      title: json['title'] as String? ?? '',
      description: json['description'] as String? ?? '',
      location: json['location'] as String? ?? '',
      company_name: json['company_name'] as String? ?? '',
      salary: json['salary'] == null
          ? ''
          : const _StringConverter().fromJson(json['salary']),
      main_category_id: json['main_category_id'] as String? ?? '',
      main_category_name: json['main_category_name'] as String? ?? '',
      user_id: json['user_id'] as String? ?? '',
      available_status: json['available_status'] as String? ?? '',
      selected_status: json['selected_status'] as String? ?? '',
      user_name: json['user_name'] as String? ?? '',
      mobile_no: json['mobile_no'] as String? ?? '',
      email: json['email'] as String? ?? '',
      skill: json['skill'] as String? ?? '',
      designation: json['designation'] as String? ?? '',
      address: json['address'] as String? ?? '',
      profile_image: json['profile_image'] == null
          ? ''
          : const _StringConverter().fromJson(json['profile_image']),
      image: json['image'] as String? ?? '',
      job_request_date: json['job_request_date'] as String? ?? '',
      job_request_id: json['job_request_id'] as String? ?? '',
      name: json['name'] as String? ?? '',
      salary_amount: json['salary_amount'] == null
          ? ''
          : const _StringConverter().fromJson(json['salary_amount']),
      salary_type: json['salary_type'] as String? ?? '',
      created_at: json['created_at'] as String? ?? '',
      job_types:
          (json['job_types'] as List<dynamic>?)
              ?.map((e) => JobType.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
      categories:
          (json['categories'] as List<dynamic>?)
              ?.map((e) => Category.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
      sub_categories:
          (json['sub_categories'] as List<dynamic>?)
              ?.map((e) => SubCategory.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
      job_title: json['job_title'] as String? ?? '',
      job_id: json['job_id'] as String? ?? '',
      empdata:
          (json['empdata'] as List<dynamic>?)
              ?.map((e) => EmpData.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
    );

Map<String, dynamic> _$$JobDataImplToJson(_$JobDataImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'description': instance.description,
      'location': instance.location,
      'company_name': instance.company_name,
      'salary': const _StringConverter().toJson(instance.salary),
      'main_category_id': instance.main_category_id,
      'main_category_name': instance.main_category_name,
      'user_id': instance.user_id,
      'available_status': instance.available_status,
      'selected_status': instance.selected_status,
      'user_name': instance.user_name,
      'mobile_no': instance.mobile_no,
      'email': instance.email,
      'skill': instance.skill,
      'designation': instance.designation,
      'address': instance.address,
      'profile_image': const _StringConverter().toJson(instance.profile_image),
      'image': instance.image,
      'job_request_date': instance.job_request_date,
      'job_request_id': instance.job_request_id,
      'name': instance.name,
      'salary_amount': const _StringConverter().toJson(instance.salary_amount),
      'salary_type': instance.salary_type,
      'created_at': instance.created_at,
      'job_types': instance.job_types,
      'categories': instance.categories,
      'sub_categories': instance.sub_categories,
      'job_title': instance.job_title,
      'job_id': instance.job_id,
      'empdata': instance.empdata,
    };

_$JobTypeImpl _$$JobTypeImplFromJson(Map<String, dynamic> json) =>
    _$JobTypeImpl(
      job_type_ids: json['job_type_ids'] == null
          ? ''
          : const _StringConverter().fromJson(json['job_type_ids']),
      job_type_names: json['job_type_names'] as String? ?? '',
    );

Map<String, dynamic> _$$JobTypeImplToJson(_$JobTypeImpl instance) =>
    <String, dynamic>{
      'job_type_ids': const _StringConverter().toJson(instance.job_type_ids),
      'job_type_names': instance.job_type_names,
    };

_$CategoryImpl _$$CategoryImplFromJson(Map<String, dynamic> json) =>
    _$CategoryImpl(
      category_ids: json['category_ids'] == null
          ? ''
          : const _StringConverter().fromJson(json['category_ids']),
      category_names: json['category_names'] as String? ?? '',
      vacancies: json['vacancies'] == null
          ? ''
          : const _StringConverter().fromJson(json['vacancies']),
      name: json['name'] as String? ?? '',
    );

Map<String, dynamic> _$$CategoryImplToJson(_$CategoryImpl instance) =>
    <String, dynamic>{
      'category_ids': const _StringConverter().toJson(instance.category_ids),
      'category_names': instance.category_names,
      'vacancies': const _StringConverter().toJson(instance.vacancies),
      'name': instance.name,
    };

_$SubCategoryImpl _$$SubCategoryImplFromJson(Map<String, dynamic> json) =>
    _$SubCategoryImpl(
      sub_category_ids: json['sub_category_ids'] == null
          ? ''
          : const _StringConverter().fromJson(json['sub_category_ids']),
      sub_category_names: json['sub_category_names'] as String? ?? '',
      name: json['name'] as String? ?? '',
    );

Map<String, dynamic> _$$SubCategoryImplToJson(_$SubCategoryImpl instance) =>
    <String, dynamic>{
      'sub_category_ids': const _StringConverter().toJson(
        instance.sub_category_ids,
      ),
      'sub_category_names': instance.sub_category_names,
      'name': instance.name,
    };

_$EmpDataImpl _$$EmpDataImplFromJson(Map<String, dynamic> json) =>
    _$EmpDataImpl(
      job_request_id: json['job_request_id'] as String?,
      job_id: json['job_id'] as String?,
      job_request_status: json['job_request_status'] as String?,
      job_request_date: json['job_request_date'] as String?,
      status_date: json['status_date'] as String?,
      user_id: json['user_id'] as String? ?? '',
      user_name: json['user_name'] as String? ?? '',
      mobile_no: json['mobile_no'] as String? ?? '',
      email: json['email'] as String? ?? '',
      select_status: json['select_status'] as String?,
      apply_status: json['apply_status'] as String?,
      apply_date: json['apply_date'] as String?,
    );

Map<String, dynamic> _$$EmpDataImplToJson(_$EmpDataImpl instance) =>
    <String, dynamic>{
      'job_request_id': instance.job_request_id,
      'job_id': instance.job_id,
      'job_request_status': instance.job_request_status,
      'job_request_date': instance.job_request_date,
      'status_date': instance.status_date,
      'user_id': instance.user_id,
      'user_name': instance.user_name,
      'mobile_no': instance.mobile_no,
      'email': instance.email,
      'select_status': instance.select_status,
      'apply_status': instance.apply_status,
      'apply_date': instance.apply_date,
    };

_$SkillDataImpl _$$SkillDataImplFromJson(Map<String, dynamic> json) =>
    _$SkillDataImpl(
      id: json['id'] == null
          ? ''
          : const _StringConverter().fromJson(json['id']),
      training_partner_name: json['training_partner_name'] as String? ?? '',
      training_center_name: json['training_center_name'] as String? ?? '',
      training_center_address: json['training_center_address'] as String? ?? '',
      district: json['district'] as String? ?? '',
      state: json['state'] as String? ?? '',
      sector_name: json['sector_name'] as String? ?? '',
      sector: json['sector'] as String? ?? '',
      skill_image: json['skill_image'] as String? ?? '',
    );

Map<String, dynamic> _$$SkillDataImplToJson(_$SkillDataImpl instance) =>
    <String, dynamic>{
      'id': const _StringConverter().toJson(instance.id),
      'training_partner_name': instance.training_partner_name,
      'training_center_name': instance.training_center_name,
      'training_center_address': instance.training_center_address,
      'district': instance.district,
      'state': instance.state,
      'sector_name': instance.sector_name,
      'sector': instance.sector,
      'skill_image': instance.skill_image,
    };

_$AdsDataImpl _$$AdsDataImplFromJson(Map<String, dynamic> json) =>
    _$AdsDataImpl(
      id: json['id'] == null
          ? ''
          : const _StringConverter().fromJson(json['id']),
      section_name: json['section_name'] as String? ?? '',
      name: json['name'] as String? ?? '',
      image: json['image'] as String? ?? '',
      url: json['url'] as String? ?? '',
      status: json['status'] as String? ?? '',
    );

Map<String, dynamic> _$$AdsDataImplToJson(_$AdsDataImpl instance) =>
    <String, dynamic>{
      'id': const _StringConverter().toJson(instance.id),
      'section_name': instance.section_name,
      'name': instance.name,
      'image': instance.image,
      'url': instance.url,
      'status': instance.status,
    };

_$QuizDataImpl _$$QuizDataImplFromJson(Map<String, dynamic> json) =>
    _$QuizDataImpl(
      id: json['id'] as String? ?? '',
      title: json['title'] as String? ?? '',
      image: json['image'] as String? ?? '',
      url: json['url'] as String? ?? '',
    );

Map<String, dynamic> _$$QuizDataImplToJson(_$QuizDataImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'image': instance.image,
      'url': instance.url,
    };

_$ReelsDataImpl _$$ReelsDataImplFromJson(Map<String, dynamic> json) =>
    _$ReelsDataImpl(
      id: json['id'] == null
          ? ''
          : const _StringConverter().fromJson(json['id']),
      thumbnail: json['thumbnail'] as String? ?? '',
      title: json['title'] as String? ?? '',
      videoLow: json['videoLow'] as String? ?? '',
      videoHigh: json['videoHigh'] as String? ?? '',
      video: json['video'] as String? ?? '',
      status: json['status'] as String? ?? '',
    );

Map<String, dynamic> _$$ReelsDataImplToJson(_$ReelsDataImpl instance) =>
    <String, dynamic>{
      'id': const _StringConverter().toJson(instance.id),
      'thumbnail': instance.thumbnail,
      'title': instance.title,
      'videoLow': instance.videoLow,
      'videoHigh': instance.videoHigh,
      'video': instance.video,
      'status': instance.status,
    };

_$ELearnDataImpl _$$ELearnDataImplFromJson(Map<String, dynamic> json) =>
    _$ELearnDataImpl(
      id: json['id'] == null
          ? ''
          : const _StringConverter().fromJson(json['id']),
      e_learn_category_name: json['e_learn_category_name'] as String? ?? '',
      title: json['title'] as String? ?? '',
      video_url: json['video_url'] as String? ?? '',
      status: json['status'] as String? ?? '',
    );

Map<String, dynamic> _$$ELearnDataImplToJson(_$ELearnDataImpl instance) =>
    <String, dynamic>{
      'id': const _StringConverter().toJson(instance.id),
      'e_learn_category_name': instance.e_learn_category_name,
      'title': instance.title,
      'video_url': instance.video_url,
      'status': instance.status,
    };

_$ELearnVideoResponseImpl _$$ELearnVideoResponseImplFromJson(
  Map<String, dynamic> json,
) => _$ELearnVideoResponseImpl(
  code: (json['code'] as num?)?.toInt(),
  status: json['status'] as String?,
  message: json['message'] as String?,
  data:
      (json['data'] as List<dynamic>?)
          ?.map((e) => ShortsVideoData.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
);

Map<String, dynamic> _$$ELearnVideoResponseImplToJson(
  _$ELearnVideoResponseImpl instance,
) => <String, dynamic>{
  'code': instance.code,
  'status': instance.status,
  'message': instance.message,
  'data': instance.data,
};

_$ELearnVideoDataImpl _$$ELearnVideoDataImplFromJson(
  Map<String, dynamic> json,
) => _$ELearnVideoDataImpl(
  categoryId: json['category_id'] as String?,
  categoryName: json['category_name'] as String?,
  shorts:
      (json['shorts'] as List<dynamic>?)
          ?.map((e) => ShortsVideoData.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
);

Map<String, dynamic> _$$ELearnVideoDataImplToJson(
  _$ELearnVideoDataImpl instance,
) => <String, dynamic>{
  'category_id': instance.categoryId,
  'category_name': instance.categoryName,
  'shorts': instance.shorts,
};

_$ShortsVideoDataImpl _$$ShortsVideoDataImplFromJson(
  Map<String, dynamic> json,
) => _$ShortsVideoDataImpl(
  id: json['id'] as String?,
  title: json['title'] as String?,
  videoUrl: json['video_url'] as String?,
  status: json['status'] as String?,
);

Map<String, dynamic> _$$ShortsVideoDataImplToJson(
  _$ShortsVideoDataImpl instance,
) => <String, dynamic>{
  'id': instance.id,
  'title': instance.title,
  'video_url': instance.videoUrl,
  'status': instance.status,
};

_$CommunityDataImpl _$$CommunityDataImplFromJson(Map<String, dynamic> json) =>
    _$CommunityDataImpl(
      id: json['id'] as String? ?? '',
      title: json['title'] as String? ?? '',
      description: json['description'] as String? ?? '',
      image: json['image'] as String? ?? '',
      is_active: json['is_active'] as String? ?? '',
      join_count: (json['join_count'] as num?)?.toInt() ?? 0,
      is_community_join: (json['is_community_join'] as num?)?.toInt() ?? 0,
    );

Map<String, dynamic> _$$CommunityDataImplToJson(_$CommunityDataImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'description': instance.description,
      'image': instance.image,
      'is_active': instance.is_active,
      'join_count': instance.join_count,
      'is_community_join': instance.is_community_join,
    };

_$ChallenegeTypeDataImpl _$$ChallenegeTypeDataImplFromJson(
  Map<String, dynamic> json,
) => _$ChallenegeTypeDataImpl(
  id: json['id'] as String? ?? '',
  title: json['title'] as String? ?? '',
  challenge_image: json['challenge_image'] as String? ?? '',
  description: json['description'] as String? ?? '',
);

Map<String, dynamic> _$$ChallenegeTypeDataImplToJson(
  _$ChallenegeTypeDataImpl instance,
) => <String, dynamic>{
  'id': instance.id,
  'title': instance.title,
  'challenge_image': instance.challenge_image,
  'description': instance.description,
};

_$MentorDataImpl _$$MentorDataImplFromJson(
  Map<String, dynamic> json,
) => _$MentorDataImpl(
  id: json['id'] == null ? '' : const _StringConverter().fromJson(json['id']),
  name: json['name'] as String?,
  mobileNo: json['mobile_no'] as String?,
  email: json['email'] as String?,
  address: json['address'] as String?,
  roleId: json['role_id'] == null
      ? ''
      : const _StringConverter().fromJson(json['role_id']),
  roleName: json['role_name'] as String?,
  stateId: json['state_id'] == null
      ? ''
      : const _StringConverter().fromJson(json['state_id']),
  districtId: json['district_id'] == null
      ? ''
      : const _StringConverter().fromJson(json['district_id']),
  stateName: json['state_name'] as String?,
  districtName: json['district_name'] as String?,
  pincode: json['pincode'] == null
      ? ''
      : const _StringConverter().fromJson(json['pincode']),
  profileImage: json['profile_image'] as String?,
  aadharImage: json['aadhar_image'] as String?,
  designation: json['designation'] as String?,
  mentorCompanyName: json['mentor_company_name'] as String?,
  mentorSkill: json['mentor_skill'] as String?,
  mentorExperience: json['mentor_experience'] as String?,
  aboutMe: json['about_me'] as String?,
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
  subCategoryId: json['sub_category_id'] == null
      ? ''
      : const _StringConverter().fromJson(json['sub_category_id']),
  genderId: json['gender_id'] == null
      ? ''
      : const _StringConverter().fromJson(json['gender_id']),
  createdAt: json['created_at'] as String?,
  updatedAt: json['updated_at'] as String?,
);

Map<String, dynamic> _$$MentorDataImplToJson(
  _$MentorDataImpl instance,
) => <String, dynamic>{
  'id': const _StringConverter().toJson(instance.id),
  'name': instance.name,
  'mobile_no': instance.mobileNo,
  'email': instance.email,
  'address': instance.address,
  'role_id': const _StringConverter().toJson(instance.roleId),
  'role_name': instance.roleName,
  'state_id': const _StringConverter().toJson(instance.stateId),
  'district_id': const _StringConverter().toJson(instance.districtId),
  'state_name': instance.stateName,
  'district_name': instance.districtName,
  'pincode': const _StringConverter().toJson(instance.pincode),
  'profile_image': instance.profileImage,
  'aadhar_image': instance.aadharImage,
  'designation': instance.designation,
  'mentor_company_name': instance.mentorCompanyName,
  'mentor_skill': instance.mentorSkill,
  'mentor_experience': instance.mentorExperience,
  'about_me': instance.aboutMe,
  'mentor_document': instance.mentorDocument,
  'mentor_main_category': instance.mentorMainCategory,
  'category_id': instance.categoryId,
  'sub_category_id': const _StringConverter().toJson(instance.subCategoryId),
  'gender_id': const _StringConverter().toJson(instance.genderId),
  'created_at': instance.createdAt,
  'updated_at': instance.updatedAt,
};

_$MentorMainCategoryImpl _$$MentorMainCategoryImplFromJson(
  Map<String, dynamic> json,
) => _$MentorMainCategoryImpl(
  id: json['id'] as String?,
  name: json['name'] as String?,
);

Map<String, dynamic> _$$MentorMainCategoryImplToJson(
  _$MentorMainCategoryImpl instance,
) => <String, dynamic>{'id': instance.id, 'name': instance.name};
