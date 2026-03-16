// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'got_job_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$GotJobResponseImpl _$$GotJobResponseImplFromJson(Map<String, dynamic> json) =>
    _$GotJobResponseImpl(
      code: (json['code'] as num?)?.toInt() ?? 0,
      status: json['status'] as String? ?? '',
      message: json['message'] as String? ?? '',
      data:
          (json['data'] as List<dynamic>?)
              ?.map((e) => Job.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
    );

Map<String, dynamic> _$$GotJobResponseImplToJson(
  _$GotJobResponseImpl instance,
) => <String, dynamic>{
  'code': instance.code,
  'status': instance.status,
  'message': instance.message,
  'data': instance.data,
};

_$JobImpl _$$JobImplFromJson(Map<String, dynamic> json) => _$JobImpl(
  id: json['id'] as String? ?? '',
  title: json['title'] as String? ?? '',
  description: json['description'] as String? ?? '',
  location: json['location'] as String? ?? '',
  created_date: json['created_date'] as String? ?? '',
  profile_image: json['profile_image'] as String? ?? '',
  employee_name: json['employee_name'] as String? ?? '',
  address: json['address'] as String? ?? '',
  designation: json['designation'] as String? ?? '',
  job_title: json['job_title'] as String? ?? '',
  aadhar_no: json['aadhar_no'] as String? ?? '',
  company_name: json['company_name'] as String? ?? '',
  image: json['image'] as String?,
  save_status: json['save_status'] as bool?,
  salary_range: json['salary_range'] as String? ?? '',
  salary: json['salary'] as String? ?? '',
  salary_amount: json['salary_amount'] as String? ?? '',
  salary_type: json['salary_type'] as String? ?? '',
  recently_added: json['recently_added'] as bool? ?? false,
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
);

Map<String, dynamic> _$$JobImplToJson(_$JobImpl instance) => <String, dynamic>{
  'id': instance.id,
  'title': instance.title,
  'description': instance.description,
  'location': instance.location,
  'created_date': instance.created_date,
  'profile_image': instance.profile_image,
  'employee_name': instance.employee_name,
  'address': instance.address,
  'designation': instance.designation,
  'job_title': instance.job_title,
  'aadhar_no': instance.aadhar_no,
  'company_name': instance.company_name,
  'image': instance.image,
  'save_status': instance.save_status,
  'salary_range': instance.salary_range,
  'salary': instance.salary,
  'salary_amount': instance.salary_amount,
  'salary_type': instance.salary_type,
  'recently_added': instance.recently_added,
  'job_types': instance.job_types,
  'categories': instance.categories,
  'sub_categories': instance.sub_categories,
};

_$JobTypeImpl _$$JobTypeImplFromJson(Map<String, dynamic> json) =>
    _$JobTypeImpl(
      job_type_ids: (json['job_type_ids'] as num?)?.toInt() ?? 0,
      job_type_names: json['job_type_names'] as String? ?? '',
    );

Map<String, dynamic> _$$JobTypeImplToJson(_$JobTypeImpl instance) =>
    <String, dynamic>{
      'job_type_ids': instance.job_type_ids,
      'job_type_names': instance.job_type_names,
    };

_$CategoryImpl _$$CategoryImplFromJson(Map<String, dynamic> json) =>
    _$CategoryImpl(
      category_ids: (json['category_ids'] as num?)?.toInt() ?? 0,
      category_names: json['category_names'] as String? ?? '',
    );

Map<String, dynamic> _$$CategoryImplToJson(_$CategoryImpl instance) =>
    <String, dynamic>{
      'category_ids': instance.category_ids,
      'category_names': instance.category_names,
    };

_$SubCategoryImpl _$$SubCategoryImplFromJson(Map<String, dynamic> json) =>
    _$SubCategoryImpl(
      sub_category_ids: (json['sub_category_ids'] as num?)?.toInt() ?? 0,
      sub_category_names: json['sub_category_names'] as String? ?? '',
    );

Map<String, dynamic> _$$SubCategoryImplToJson(_$SubCategoryImpl instance) =>
    <String, dynamic>{
      'sub_category_ids': instance.sub_category_ids,
      'sub_category_names': instance.sub_category_names,
    };
