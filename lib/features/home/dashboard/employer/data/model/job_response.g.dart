// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'job_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$JobResponseImpl _$$JobResponseImplFromJson(Map<String, dynamic> json) =>
    _$JobResponseImpl(
      code: json['code'] as String? ?? '',
      status: json['status'] as String? ?? '',
      message: json['message'] as String? ?? '',
      data:
          (json['data'] as List<dynamic>?)
              ?.map((e) => JobItem.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
    );

Map<String, dynamic> _$$JobResponseImplToJson(_$JobResponseImpl instance) =>
    <String, dynamic>{
      'code': instance.code,
      'status': instance.status,
      'message': instance.message,
      'data': instance.data,
    };

_$JobItemImpl _$$JobItemImplFromJson(Map<String, dynamic> json) =>
    _$JobItemImpl(
      id: json['id'] as String? ?? '',
      job_title: json['job_title'] as String? ?? '',
      job_id: json['job_id'] as String? ?? '',
      employer_id: json['employer_id'] as String? ?? '',
      employer_name: json['employer_name'] as String? ?? '',
      user_name: json['user_name'] as String? ?? '',
      title: json['title'] as String? ?? '',
      name: json['name'] as String? ?? '',
      mobile_no: json['mobile_no'] as String? ?? '',
      address: json['address'] as String? ?? '',
      skill: json['skill'] as String? ?? '',
      job_request_date: json['job_request_date'] as String? ?? '',
      apply_date: json['apply_date'] as String? ?? '',
      email: json['email'] as String? ?? '',
      profile_image: json['profile_image'] as String? ?? '',
      aadhar_image: json['aadhar_image'] as String? ?? '',
      company_name: json['company_name'] as String? ?? '',
      description: json['description'] as String? ?? '',
      empdata:
          (json['empdata'] as List<dynamic>?)
              ?.map((e) => EmployeeData.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
      available_status: json['available_status'] as String? ?? '',
      selected_status: json['selected_status'] as String? ?? '',
      designation: json['designation'] as String? ?? '',
      select_status: json['select_status'] as String? ?? '',
      location: json['location'] as String? ?? '',
      salary: json['salary'] as String? ?? '',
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
      applied_categories:
          (json['applied_categories'] as List<dynamic>?)
              ?.map((e) => ApplyCategory.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
    );

Map<String, dynamic> _$$JobItemImplToJson(_$JobItemImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'job_title': instance.job_title,
      'job_id': instance.job_id,
      'employer_id': instance.employer_id,
      'employer_name': instance.employer_name,
      'user_name': instance.user_name,
      'title': instance.title,
      'name': instance.name,
      'mobile_no': instance.mobile_no,
      'address': instance.address,
      'skill': instance.skill,
      'job_request_date': instance.job_request_date,
      'apply_date': instance.apply_date,
      'email': instance.email,
      'profile_image': instance.profile_image,
      'aadhar_image': instance.aadhar_image,
      'company_name': instance.company_name,
      'description': instance.description,
      'empdata': instance.empdata,
      'available_status': instance.available_status,
      'selected_status': instance.selected_status,
      'designation': instance.designation,
      'select_status': instance.select_status,
      'location': instance.location,
      'salary': instance.salary,
      'salary_type': instance.salary_type,
      'created_at': instance.created_at,
      'job_types': instance.job_types,
      'categories': instance.categories,
      'sub_categories': instance.sub_categories,
      'applied_categories': instance.applied_categories,
    };

_$EmployeeDataImpl _$$EmployeeDataImplFromJson(Map<String, dynamic> json) =>
    _$EmployeeDataImpl(
      job_request_id: json['job_request_id'] as String?,
      id: json['id'] as String?,
      job_id: json['job_id'] as String?,
      job_request_status: json['job_request_status'] as String?,
      job_request_date: json['job_request_date'] as String?,
      status_date: json['status_date'] as String?,
      user_id: json['user_id'] as String? ?? '',
      apply_id: json['apply_id'] as String? ?? '',
      address: json['address'] as String? ?? '',
      profile_image: json['profile_image'] as String? ?? '',
      designation: json['designation'] as String? ?? '',
      user_name: json['user_name'] as String? ?? '',
      mobile_no: json['mobile_no'] as String? ?? '',
      select_status: json['select_status'] as String?,
      employer_select_status: json['employer_select_status'] as String?,
      apply_status: json['apply_status'] as String?,
      apply_date: json['apply_date'] as String?,
    );

Map<String, dynamic> _$$EmployeeDataImplToJson(_$EmployeeDataImpl instance) =>
    <String, dynamic>{
      'job_request_id': instance.job_request_id,
      'id': instance.id,
      'job_id': instance.job_id,
      'job_request_status': instance.job_request_status,
      'job_request_date': instance.job_request_date,
      'status_date': instance.status_date,
      'user_id': instance.user_id,
      'apply_id': instance.apply_id,
      'address': instance.address,
      'profile_image': instance.profile_image,
      'designation': instance.designation,
      'user_name': instance.user_name,
      'mobile_no': instance.mobile_no,
      'select_status': instance.select_status,
      'employer_select_status': instance.employer_select_status,
      'apply_status': instance.apply_status,
      'apply_date': instance.apply_date,
    };

_$UpdateStatusRequestImpl _$$UpdateStatusRequestImplFromJson(
  Map<String, dynamic> json,
) => _$UpdateStatusRequestImpl(
  token: json['token'] as String? ?? '',
  employer_ids:
      (json['employer_ids'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList() ??
      const [],
  employee_id: json['employee_id'] as String? ?? '',
  job_ids:
      (json['job_ids'] as List<dynamic>?)?.map((e) => e as String).toList() ??
      const [],
  action:
      (json['action'] as List<dynamic>?)?.map((e) => e as String).toList() ??
      const [],
);

Map<String, dynamic> _$$UpdateStatusRequestImplToJson(
  _$UpdateStatusRequestImpl instance,
) => <String, dynamic>{
  'token': instance.token,
  'employer_ids': instance.employer_ids,
  'employee_id': instance.employee_id,
  'job_ids': instance.job_ids,
  'action': instance.action,
};

_$UpdateStatusResponseImpl _$$UpdateStatusResponseImplFromJson(
  Map<String, dynamic> json,
) => _$UpdateStatusResponseImpl(
  code: (json['code'] as num?)?.toInt() ?? 0,
  status: json['status'] as String? ?? '',
  message: json['message'] as String? ?? '',
);

Map<String, dynamic> _$$UpdateStatusResponseImplToJson(
  _$UpdateStatusResponseImpl instance,
) => <String, dynamic>{
  'code': instance.code,
  'status': instance.status,
  'message': instance.message,
};

_$JobTypeImpl _$$JobTypeImplFromJson(Map<String, dynamic> json) =>
    _$JobTypeImpl(
      job_type_ids: json['job_type_ids'] as String? ?? '',
      job_type_names: json['job_type_names'] as String? ?? '',
    );

Map<String, dynamic> _$$JobTypeImplToJson(_$JobTypeImpl instance) =>
    <String, dynamic>{
      'job_type_ids': instance.job_type_ids,
      'job_type_names': instance.job_type_names,
    };

_$CategoryImpl _$$CategoryImplFromJson(Map<String, dynamic> json) =>
    _$CategoryImpl(
      category_ids: json['category_ids'] as String? ?? '',
      category_names: json['category_names'] as String? ?? '',
      name: json['name'] as String? ?? '',
    );

Map<String, dynamic> _$$CategoryImplToJson(_$CategoryImpl instance) =>
    <String, dynamic>{
      'category_ids': instance.category_ids,
      'category_names': instance.category_names,
      'name': instance.name,
    };

_$SubCategoryImpl _$$SubCategoryImplFromJson(Map<String, dynamic> json) =>
    _$SubCategoryImpl(
      sub_category_ids: json['sub_category_ids'] as String? ?? '',
      sub_category_names: json['sub_category_names'] as String? ?? '',
      name: json['name'] as String? ?? '',
    );

Map<String, dynamic> _$$SubCategoryImplToJson(_$SubCategoryImpl instance) =>
    <String, dynamic>{
      'sub_category_ids': instance.sub_category_ids,
      'sub_category_names': instance.sub_category_names,
      'name': instance.name,
    };

_$ApplyCategoryImpl _$$ApplyCategoryImplFromJson(Map<String, dynamic> json) =>
    _$ApplyCategoryImpl(
      id: json['id'] as String? ?? '',
      name: json['name'] as String? ?? '',
    );

Map<String, dynamic> _$$ApplyCategoryImplToJson(_$ApplyCategoryImpl instance) =>
    <String, dynamic>{'id': instance.id, 'name': instance.name};

_$EmployeerRequestImpl _$$EmployeerRequestImplFromJson(
  Map<String, dynamic> json,
) => _$EmployeerRequestImpl(
  token: json['token'] as String? ?? '',
  user_id: json['user_id'] as String? ?? '',
  job_id: json['job_id'] as String? ?? '',
  employee_ids:
      (json['employee_ids'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList() ??
      const [],
);

Map<String, dynamic> _$$EmployeerRequestImplToJson(
  _$EmployeerRequestImpl instance,
) => <String, dynamic>{
  'token': instance.token,
  'user_id': instance.user_id,
  'job_id': instance.job_id,
  'employee_ids': instance.employee_ids,
};
