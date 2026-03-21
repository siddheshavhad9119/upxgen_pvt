// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'category_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

CategoryRequest _$CategoryRequestFromJson(Map<String, dynamic> json) {
  return _CategoryRequest.fromJson(json);
}

/// @nodoc
mixin _$CategoryRequest {
  List<int> get main_category_ids => throw _privateConstructorUsedError;

  /// Serializes this CategoryRequest to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of CategoryRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $CategoryRequestCopyWith<CategoryRequest> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CategoryRequestCopyWith<$Res> {
  factory $CategoryRequestCopyWith(
    CategoryRequest value,
    $Res Function(CategoryRequest) then,
  ) = _$CategoryRequestCopyWithImpl<$Res, CategoryRequest>;
  @useResult
  $Res call({List<int> main_category_ids});
}

/// @nodoc
class _$CategoryRequestCopyWithImpl<$Res, $Val extends CategoryRequest>
    implements $CategoryRequestCopyWith<$Res> {
  _$CategoryRequestCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of CategoryRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? main_category_ids = null}) {
    return _then(
      _value.copyWith(
            main_category_ids: null == main_category_ids
                ? _value.main_category_ids
                : main_category_ids // ignore: cast_nullable_to_non_nullable
                      as List<int>,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$CategoryRequestImplCopyWith<$Res>
    implements $CategoryRequestCopyWith<$Res> {
  factory _$$CategoryRequestImplCopyWith(
    _$CategoryRequestImpl value,
    $Res Function(_$CategoryRequestImpl) then,
  ) = __$$CategoryRequestImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({List<int> main_category_ids});
}

/// @nodoc
class __$$CategoryRequestImplCopyWithImpl<$Res>
    extends _$CategoryRequestCopyWithImpl<$Res, _$CategoryRequestImpl>
    implements _$$CategoryRequestImplCopyWith<$Res> {
  __$$CategoryRequestImplCopyWithImpl(
    _$CategoryRequestImpl _value,
    $Res Function(_$CategoryRequestImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of CategoryRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? main_category_ids = null}) {
    return _then(
      _$CategoryRequestImpl(
        main_category_ids: null == main_category_ids
            ? _value._main_category_ids
            : main_category_ids // ignore: cast_nullable_to_non_nullable
                  as List<int>,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$CategoryRequestImpl implements _CategoryRequest {
  const _$CategoryRequestImpl({final List<int> main_category_ids = const []})
    : _main_category_ids = main_category_ids;

  factory _$CategoryRequestImpl.fromJson(Map<String, dynamic> json) =>
      _$$CategoryRequestImplFromJson(json);

  final List<int> _main_category_ids;
  @override
  @JsonKey()
  List<int> get main_category_ids {
    if (_main_category_ids is EqualUnmodifiableListView)
      return _main_category_ids;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_main_category_ids);
  }

  @override
  String toString() {
    return 'CategoryRequest(main_category_ids: $main_category_ids)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CategoryRequestImpl &&
            const DeepCollectionEquality().equals(
              other._main_category_ids,
              _main_category_ids,
            ));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    const DeepCollectionEquality().hash(_main_category_ids),
  );

  /// Create a copy of CategoryRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$CategoryRequestImplCopyWith<_$CategoryRequestImpl> get copyWith =>
      __$$CategoryRequestImplCopyWithImpl<_$CategoryRequestImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$CategoryRequestImplToJson(this);
  }
}

abstract class _CategoryRequest implements CategoryRequest {
  const factory _CategoryRequest({final List<int> main_category_ids}) =
      _$CategoryRequestImpl;

  factory _CategoryRequest.fromJson(Map<String, dynamic> json) =
      _$CategoryRequestImpl.fromJson;

  @override
  List<int> get main_category_ids;

  /// Create a copy of CategoryRequest
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$CategoryRequestImplCopyWith<_$CategoryRequestImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

CategoryResponse _$CategoryResponseFromJson(Map<String, dynamic> json) {
  return _CategoryResponse.fromJson(json);
}

/// @nodoc
mixin _$CategoryResponse {
  int get code => throw _privateConstructorUsedError;
  String get status => throw _privateConstructorUsedError;
  List<Category> get data => throw _privateConstructorUsedError;
  String get message => throw _privateConstructorUsedError;

  /// Serializes this CategoryResponse to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of CategoryResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $CategoryResponseCopyWith<CategoryResponse> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CategoryResponseCopyWith<$Res> {
  factory $CategoryResponseCopyWith(
    CategoryResponse value,
    $Res Function(CategoryResponse) then,
  ) = _$CategoryResponseCopyWithImpl<$Res, CategoryResponse>;
  @useResult
  $Res call({int code, String status, List<Category> data, String message});
}

/// @nodoc
class _$CategoryResponseCopyWithImpl<$Res, $Val extends CategoryResponse>
    implements $CategoryResponseCopyWith<$Res> {
  _$CategoryResponseCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of CategoryResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? code = null,
    Object? status = null,
    Object? data = null,
    Object? message = null,
  }) {
    return _then(
      _value.copyWith(
            code: null == code
                ? _value.code
                : code // ignore: cast_nullable_to_non_nullable
                      as int,
            status: null == status
                ? _value.status
                : status // ignore: cast_nullable_to_non_nullable
                      as String,
            data: null == data
                ? _value.data
                : data // ignore: cast_nullable_to_non_nullable
                      as List<Category>,
            message: null == message
                ? _value.message
                : message // ignore: cast_nullable_to_non_nullable
                      as String,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$CategoryResponseImplCopyWith<$Res>
    implements $CategoryResponseCopyWith<$Res> {
  factory _$$CategoryResponseImplCopyWith(
    _$CategoryResponseImpl value,
    $Res Function(_$CategoryResponseImpl) then,
  ) = __$$CategoryResponseImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({int code, String status, List<Category> data, String message});
}

/// @nodoc
class __$$CategoryResponseImplCopyWithImpl<$Res>
    extends _$CategoryResponseCopyWithImpl<$Res, _$CategoryResponseImpl>
    implements _$$CategoryResponseImplCopyWith<$Res> {
  __$$CategoryResponseImplCopyWithImpl(
    _$CategoryResponseImpl _value,
    $Res Function(_$CategoryResponseImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of CategoryResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? code = null,
    Object? status = null,
    Object? data = null,
    Object? message = null,
  }) {
    return _then(
      _$CategoryResponseImpl(
        code: null == code
            ? _value.code
            : code // ignore: cast_nullable_to_non_nullable
                  as int,
        status: null == status
            ? _value.status
            : status // ignore: cast_nullable_to_non_nullable
                  as String,
        data: null == data
            ? _value._data
            : data // ignore: cast_nullable_to_non_nullable
                  as List<Category>,
        message: null == message
            ? _value.message
            : message // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$CategoryResponseImpl implements _CategoryResponse {
  const _$CategoryResponseImpl({
    this.code = 0,
    this.status = '',
    final List<Category> data = const [],
    this.message = '',
  }) : _data = data;

  factory _$CategoryResponseImpl.fromJson(Map<String, dynamic> json) =>
      _$$CategoryResponseImplFromJson(json);

  @override
  @JsonKey()
  final int code;
  @override
  @JsonKey()
  final String status;
  final List<Category> _data;
  @override
  @JsonKey()
  List<Category> get data {
    if (_data is EqualUnmodifiableListView) return _data;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_data);
  }

  @override
  @JsonKey()
  final String message;

  @override
  String toString() {
    return 'CategoryResponse(code: $code, status: $status, data: $data, message: $message)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CategoryResponseImpl &&
            (identical(other.code, code) || other.code == code) &&
            (identical(other.status, status) || other.status == status) &&
            const DeepCollectionEquality().equals(other._data, _data) &&
            (identical(other.message, message) || other.message == message));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    code,
    status,
    const DeepCollectionEquality().hash(_data),
    message,
  );

  /// Create a copy of CategoryResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$CategoryResponseImplCopyWith<_$CategoryResponseImpl> get copyWith =>
      __$$CategoryResponseImplCopyWithImpl<_$CategoryResponseImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$CategoryResponseImplToJson(this);
  }
}

abstract class _CategoryResponse implements CategoryResponse {
  const factory _CategoryResponse({
    final int code,
    final String status,
    final List<Category> data,
    final String message,
  }) = _$CategoryResponseImpl;

  factory _CategoryResponse.fromJson(Map<String, dynamic> json) =
      _$CategoryResponseImpl.fromJson;

  @override
  int get code;
  @override
  String get status;
  @override
  List<Category> get data;
  @override
  String get message;

  /// Create a copy of CategoryResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$CategoryResponseImplCopyWith<_$CategoryResponseImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

Category _$CategoryFromJson(Map<String, dynamic> json) {
  return _Category.fromJson(json);
}

/// @nodoc
mixin _$Category {
  int get id => throw _privateConstructorUsedError;
  String get category_name => throw _privateConstructorUsedError;
  int? get main_category_id =>
      throw _privateConstructorUsedError; // nullable — matches Kotlin Int? = null
  String? get main_category_name =>
      throw _privateConstructorUsedError; // nullable — matches Kotlin String? = null
  // UI-state fields — var in Kotlin
  bool get isSelected =>
      throw _privateConstructorUsedError; // var isSelected: Boolean = false
  int get vacancies => throw _privateConstructorUsedError;

  /// Serializes this Category to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of Category
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $CategoryCopyWith<Category> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CategoryCopyWith<$Res> {
  factory $CategoryCopyWith(Category value, $Res Function(Category) then) =
      _$CategoryCopyWithImpl<$Res, Category>;
  @useResult
  $Res call({
    int id,
    String category_name,
    int? main_category_id,
    String? main_category_name,
    bool isSelected,
    int vacancies,
  });
}

/// @nodoc
class _$CategoryCopyWithImpl<$Res, $Val extends Category>
    implements $CategoryCopyWith<$Res> {
  _$CategoryCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of Category
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? category_name = null,
    Object? main_category_id = freezed,
    Object? main_category_name = freezed,
    Object? isSelected = null,
    Object? vacancies = null,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as int,
            category_name: null == category_name
                ? _value.category_name
                : category_name // ignore: cast_nullable_to_non_nullable
                      as String,
            main_category_id: freezed == main_category_id
                ? _value.main_category_id
                : main_category_id // ignore: cast_nullable_to_non_nullable
                      as int?,
            main_category_name: freezed == main_category_name
                ? _value.main_category_name
                : main_category_name // ignore: cast_nullable_to_non_nullable
                      as String?,
            isSelected: null == isSelected
                ? _value.isSelected
                : isSelected // ignore: cast_nullable_to_non_nullable
                      as bool,
            vacancies: null == vacancies
                ? _value.vacancies
                : vacancies // ignore: cast_nullable_to_non_nullable
                      as int,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$CategoryImplCopyWith<$Res>
    implements $CategoryCopyWith<$Res> {
  factory _$$CategoryImplCopyWith(
    _$CategoryImpl value,
    $Res Function(_$CategoryImpl) then,
  ) = __$$CategoryImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    int id,
    String category_name,
    int? main_category_id,
    String? main_category_name,
    bool isSelected,
    int vacancies,
  });
}

/// @nodoc
class __$$CategoryImplCopyWithImpl<$Res>
    extends _$CategoryCopyWithImpl<$Res, _$CategoryImpl>
    implements _$$CategoryImplCopyWith<$Res> {
  __$$CategoryImplCopyWithImpl(
    _$CategoryImpl _value,
    $Res Function(_$CategoryImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of Category
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? category_name = null,
    Object? main_category_id = freezed,
    Object? main_category_name = freezed,
    Object? isSelected = null,
    Object? vacancies = null,
  }) {
    return _then(
      _$CategoryImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as int,
        category_name: null == category_name
            ? _value.category_name
            : category_name // ignore: cast_nullable_to_non_nullable
                  as String,
        main_category_id: freezed == main_category_id
            ? _value.main_category_id
            : main_category_id // ignore: cast_nullable_to_non_nullable
                  as int?,
        main_category_name: freezed == main_category_name
            ? _value.main_category_name
            : main_category_name // ignore: cast_nullable_to_non_nullable
                  as String?,
        isSelected: null == isSelected
            ? _value.isSelected
            : isSelected // ignore: cast_nullable_to_non_nullable
                  as bool,
        vacancies: null == vacancies
            ? _value.vacancies
            : vacancies // ignore: cast_nullable_to_non_nullable
                  as int,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$CategoryImpl implements _Category {
  const _$CategoryImpl({
    this.id = 0,
    this.category_name = '',
    this.main_category_id,
    this.main_category_name,
    this.isSelected = false,
    this.vacancies = 0,
  });

  factory _$CategoryImpl.fromJson(Map<String, dynamic> json) =>
      _$$CategoryImplFromJson(json);

  @override
  @JsonKey()
  final int id;
  @override
  @JsonKey()
  final String category_name;
  @override
  final int? main_category_id;
  // nullable — matches Kotlin Int? = null
  @override
  final String? main_category_name;
  // nullable — matches Kotlin String? = null
  // UI-state fields — var in Kotlin
  @override
  @JsonKey()
  final bool isSelected;
  // var isSelected: Boolean = false
  @override
  @JsonKey()
  final int vacancies;

  @override
  String toString() {
    return 'Category(id: $id, category_name: $category_name, main_category_id: $main_category_id, main_category_name: $main_category_name, isSelected: $isSelected, vacancies: $vacancies)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CategoryImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.category_name, category_name) ||
                other.category_name == category_name) &&
            (identical(other.main_category_id, main_category_id) ||
                other.main_category_id == main_category_id) &&
            (identical(other.main_category_name, main_category_name) ||
                other.main_category_name == main_category_name) &&
            (identical(other.isSelected, isSelected) ||
                other.isSelected == isSelected) &&
            (identical(other.vacancies, vacancies) ||
                other.vacancies == vacancies));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    category_name,
    main_category_id,
    main_category_name,
    isSelected,
    vacancies,
  );

  /// Create a copy of Category
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$CategoryImplCopyWith<_$CategoryImpl> get copyWith =>
      __$$CategoryImplCopyWithImpl<_$CategoryImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$CategoryImplToJson(this);
  }
}

abstract class _Category implements Category {
  const factory _Category({
    final int id,
    final String category_name,
    final int? main_category_id,
    final String? main_category_name,
    final bool isSelected,
    final int vacancies,
  }) = _$CategoryImpl;

  factory _Category.fromJson(Map<String, dynamic> json) =
      _$CategoryImpl.fromJson;

  @override
  int get id;
  @override
  String get category_name;
  @override
  int? get main_category_id; // nullable — matches Kotlin Int? = null
  @override
  String? get main_category_name; // nullable — matches Kotlin String? = null
  // UI-state fields — var in Kotlin
  @override
  bool get isSelected; // var isSelected: Boolean = false
  @override
  int get vacancies;

  /// Create a copy of Category
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$CategoryImplCopyWith<_$CategoryImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

SelectedCategory _$SelectedCategoryFromJson(Map<String, dynamic> json) {
  return _SelectedCategory.fromJson(json);
}

/// @nodoc
mixin _$SelectedCategory {
  int get category_id => throw _privateConstructorUsedError;
  int get vacancies => throw _privateConstructorUsedError;

  /// Serializes this SelectedCategory to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of SelectedCategory
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $SelectedCategoryCopyWith<SelectedCategory> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $SelectedCategoryCopyWith<$Res> {
  factory $SelectedCategoryCopyWith(
    SelectedCategory value,
    $Res Function(SelectedCategory) then,
  ) = _$SelectedCategoryCopyWithImpl<$Res, SelectedCategory>;
  @useResult
  $Res call({int category_id, int vacancies});
}

/// @nodoc
class _$SelectedCategoryCopyWithImpl<$Res, $Val extends SelectedCategory>
    implements $SelectedCategoryCopyWith<$Res> {
  _$SelectedCategoryCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of SelectedCategory
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? category_id = null, Object? vacancies = null}) {
    return _then(
      _value.copyWith(
            category_id: null == category_id
                ? _value.category_id
                : category_id // ignore: cast_nullable_to_non_nullable
                      as int,
            vacancies: null == vacancies
                ? _value.vacancies
                : vacancies // ignore: cast_nullable_to_non_nullable
                      as int,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$SelectedCategoryImplCopyWith<$Res>
    implements $SelectedCategoryCopyWith<$Res> {
  factory _$$SelectedCategoryImplCopyWith(
    _$SelectedCategoryImpl value,
    $Res Function(_$SelectedCategoryImpl) then,
  ) = __$$SelectedCategoryImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({int category_id, int vacancies});
}

/// @nodoc
class __$$SelectedCategoryImplCopyWithImpl<$Res>
    extends _$SelectedCategoryCopyWithImpl<$Res, _$SelectedCategoryImpl>
    implements _$$SelectedCategoryImplCopyWith<$Res> {
  __$$SelectedCategoryImplCopyWithImpl(
    _$SelectedCategoryImpl _value,
    $Res Function(_$SelectedCategoryImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of SelectedCategory
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? category_id = null, Object? vacancies = null}) {
    return _then(
      _$SelectedCategoryImpl(
        category_id: null == category_id
            ? _value.category_id
            : category_id // ignore: cast_nullable_to_non_nullable
                  as int,
        vacancies: null == vacancies
            ? _value.vacancies
            : vacancies // ignore: cast_nullable_to_non_nullable
                  as int,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$SelectedCategoryImpl implements _SelectedCategory {
  const _$SelectedCategoryImpl({this.category_id = 0, this.vacancies = 0});

  factory _$SelectedCategoryImpl.fromJson(Map<String, dynamic> json) =>
      _$$SelectedCategoryImplFromJson(json);

  @override
  @JsonKey()
  final int category_id;
  @override
  @JsonKey()
  final int vacancies;

  @override
  String toString() {
    return 'SelectedCategory(category_id: $category_id, vacancies: $vacancies)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SelectedCategoryImpl &&
            (identical(other.category_id, category_id) ||
                other.category_id == category_id) &&
            (identical(other.vacancies, vacancies) ||
                other.vacancies == vacancies));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, category_id, vacancies);

  /// Create a copy of SelectedCategory
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$SelectedCategoryImplCopyWith<_$SelectedCategoryImpl> get copyWith =>
      __$$SelectedCategoryImplCopyWithImpl<_$SelectedCategoryImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$SelectedCategoryImplToJson(this);
  }
}

abstract class _SelectedCategory implements SelectedCategory {
  const factory _SelectedCategory({
    final int category_id,
    final int vacancies,
  }) = _$SelectedCategoryImpl;

  factory _SelectedCategory.fromJson(Map<String, dynamic> json) =
      _$SelectedCategoryImpl.fromJson;

  @override
  int get category_id;
  @override
  int get vacancies;

  /// Create a copy of SelectedCategory
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$SelectedCategoryImplCopyWith<_$SelectedCategoryImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

SelectedCategoryVacancy _$SelectedCategoryVacancyFromJson(
  Map<String, dynamic> json,
) {
  return _SelectedCategoryVacancy.fromJson(json);
}

/// @nodoc
mixin _$SelectedCategoryVacancy {
  int get categoryId => throw _privateConstructorUsedError;
  String get categoryName => throw _privateConstructorUsedError;
  int get vacancies => throw _privateConstructorUsedError;

  /// Serializes this SelectedCategoryVacancy to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of SelectedCategoryVacancy
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $SelectedCategoryVacancyCopyWith<SelectedCategoryVacancy> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $SelectedCategoryVacancyCopyWith<$Res> {
  factory $SelectedCategoryVacancyCopyWith(
    SelectedCategoryVacancy value,
    $Res Function(SelectedCategoryVacancy) then,
  ) = _$SelectedCategoryVacancyCopyWithImpl<$Res, SelectedCategoryVacancy>;
  @useResult
  $Res call({int categoryId, String categoryName, int vacancies});
}

/// @nodoc
class _$SelectedCategoryVacancyCopyWithImpl<
  $Res,
  $Val extends SelectedCategoryVacancy
>
    implements $SelectedCategoryVacancyCopyWith<$Res> {
  _$SelectedCategoryVacancyCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of SelectedCategoryVacancy
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? categoryId = null,
    Object? categoryName = null,
    Object? vacancies = null,
  }) {
    return _then(
      _value.copyWith(
            categoryId: null == categoryId
                ? _value.categoryId
                : categoryId // ignore: cast_nullable_to_non_nullable
                      as int,
            categoryName: null == categoryName
                ? _value.categoryName
                : categoryName // ignore: cast_nullable_to_non_nullable
                      as String,
            vacancies: null == vacancies
                ? _value.vacancies
                : vacancies // ignore: cast_nullable_to_non_nullable
                      as int,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$SelectedCategoryVacancyImplCopyWith<$Res>
    implements $SelectedCategoryVacancyCopyWith<$Res> {
  factory _$$SelectedCategoryVacancyImplCopyWith(
    _$SelectedCategoryVacancyImpl value,
    $Res Function(_$SelectedCategoryVacancyImpl) then,
  ) = __$$SelectedCategoryVacancyImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({int categoryId, String categoryName, int vacancies});
}

/// @nodoc
class __$$SelectedCategoryVacancyImplCopyWithImpl<$Res>
    extends
        _$SelectedCategoryVacancyCopyWithImpl<
          $Res,
          _$SelectedCategoryVacancyImpl
        >
    implements _$$SelectedCategoryVacancyImplCopyWith<$Res> {
  __$$SelectedCategoryVacancyImplCopyWithImpl(
    _$SelectedCategoryVacancyImpl _value,
    $Res Function(_$SelectedCategoryVacancyImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of SelectedCategoryVacancy
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? categoryId = null,
    Object? categoryName = null,
    Object? vacancies = null,
  }) {
    return _then(
      _$SelectedCategoryVacancyImpl(
        categoryId: null == categoryId
            ? _value.categoryId
            : categoryId // ignore: cast_nullable_to_non_nullable
                  as int,
        categoryName: null == categoryName
            ? _value.categoryName
            : categoryName // ignore: cast_nullable_to_non_nullable
                  as String,
        vacancies: null == vacancies
            ? _value.vacancies
            : vacancies // ignore: cast_nullable_to_non_nullable
                  as int,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$SelectedCategoryVacancyImpl implements _SelectedCategoryVacancy {
  const _$SelectedCategoryVacancyImpl({
    this.categoryId = 0,
    this.categoryName = '',
    this.vacancies = 0,
  });

  factory _$SelectedCategoryVacancyImpl.fromJson(Map<String, dynamic> json) =>
      _$$SelectedCategoryVacancyImplFromJson(json);

  @override
  @JsonKey()
  final int categoryId;
  @override
  @JsonKey()
  final String categoryName;
  @override
  @JsonKey()
  final int vacancies;

  @override
  String toString() {
    return 'SelectedCategoryVacancy(categoryId: $categoryId, categoryName: $categoryName, vacancies: $vacancies)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SelectedCategoryVacancyImpl &&
            (identical(other.categoryId, categoryId) ||
                other.categoryId == categoryId) &&
            (identical(other.categoryName, categoryName) ||
                other.categoryName == categoryName) &&
            (identical(other.vacancies, vacancies) ||
                other.vacancies == vacancies));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, categoryId, categoryName, vacancies);

  /// Create a copy of SelectedCategoryVacancy
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$SelectedCategoryVacancyImplCopyWith<_$SelectedCategoryVacancyImpl>
  get copyWith =>
      __$$SelectedCategoryVacancyImplCopyWithImpl<
        _$SelectedCategoryVacancyImpl
      >(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$SelectedCategoryVacancyImplToJson(this);
  }
}

abstract class _SelectedCategoryVacancy implements SelectedCategoryVacancy {
  const factory _SelectedCategoryVacancy({
    final int categoryId,
    final String categoryName,
    final int vacancies,
  }) = _$SelectedCategoryVacancyImpl;

  factory _SelectedCategoryVacancy.fromJson(Map<String, dynamic> json) =
      _$SelectedCategoryVacancyImpl.fromJson;

  @override
  int get categoryId;
  @override
  String get categoryName;
  @override
  int get vacancies;

  /// Create a copy of SelectedCategoryVacancy
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$SelectedCategoryVacancyImplCopyWith<_$SelectedCategoryVacancyImpl>
  get copyWith => throw _privateConstructorUsedError;
}
