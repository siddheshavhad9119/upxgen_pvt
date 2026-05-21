// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'category_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$CategoryRequestImpl _$$CategoryRequestImplFromJson(
  Map<String, dynamic> json,
) => _$CategoryRequestImpl(
  main_category_ids:
      (json['main_category_ids'] as List<dynamic>?)
          ?.map((e) => (e as num).toInt())
          .toList() ??
      const [],
);

Map<String, dynamic> _$$CategoryRequestImplToJson(
  _$CategoryRequestImpl instance,
) => <String, dynamic>{'main_category_ids': instance.main_category_ids};

_$CategoryResponseImpl _$$CategoryResponseImplFromJson(
  Map<String, dynamic> json,
) => _$CategoryResponseImpl(
  code: (json['code'] as num?)?.toInt() ?? 0,
  status: json['status'] as String? ?? '',
  data:
      (json['data'] as List<dynamic>?)
          ?.map((e) => Category.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
  message: json['message'] as String? ?? '',
);

Map<String, dynamic> _$$CategoryResponseImplToJson(
  _$CategoryResponseImpl instance,
) => <String, dynamic>{
  'code': instance.code,
  'status': instance.status,
  'data': instance.data,
  'message': instance.message,
};

_$CategoryImpl _$$CategoryImplFromJson(Map<String, dynamic> json) =>
    _$CategoryImpl(
      id: (json['id'] as num?)?.toInt() ?? 0,
      category_name: json['category_name'] as String? ?? '',
      main_category_id: (json['main_category_id'] as num?)?.toInt(),
      main_category_name: json['main_category_name'] as String?,
      isSelected: json['isSelected'] as bool? ?? false,
      vacancies: (json['vacancies'] as num?)?.toInt() ?? 0,
    );

Map<String, dynamic> _$$CategoryImplToJson(_$CategoryImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'category_name': instance.category_name,
      'main_category_id': instance.main_category_id,
      'main_category_name': instance.main_category_name,
      'isSelected': instance.isSelected,
      'vacancies': instance.vacancies,
    };

_$SelectedCategoryImpl _$$SelectedCategoryImplFromJson(
  Map<String, dynamic> json,
) => _$SelectedCategoryImpl(
  category_id: (json['category_id'] as num?)?.toInt() ?? 0,
  vacancies: (json['vacancies'] as num?)?.toInt() ?? 0,
);

Map<String, dynamic> _$$SelectedCategoryImplToJson(
  _$SelectedCategoryImpl instance,
) => <String, dynamic>{
  'category_id': instance.category_id,
  'vacancies': instance.vacancies,
};

_$SelectedCategoryVacancyImpl _$$SelectedCategoryVacancyImplFromJson(
  Map<String, dynamic> json,
) => _$SelectedCategoryVacancyImpl(
  categoryId: (json['categoryId'] as num?)?.toInt() ?? 0,
  categoryName: json['categoryName'] as String? ?? '',
  vacancies: (json['vacancies'] as num?)?.toInt() ?? 0,
);

Map<String, dynamic> _$$SelectedCategoryVacancyImplToJson(
  _$SelectedCategoryVacancyImpl instance,
) => <String, dynamic>{
  'categoryId': instance.categoryId,
  'categoryName': instance.categoryName,
  'vacancies': instance.vacancies,
};
