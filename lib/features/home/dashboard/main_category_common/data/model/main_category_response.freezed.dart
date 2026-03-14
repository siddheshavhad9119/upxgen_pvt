// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'main_category_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

MainCategoryResponse _$MainCategoryResponseFromJson(Map<String, dynamic> json) {
  return _MainCategoryResponse.fromJson(json);
}

/// @nodoc
mixin _$MainCategoryResponse {
  int get code => throw _privateConstructorUsedError;
  String get status => throw _privateConstructorUsedError;
  List<MainCategory> get data => throw _privateConstructorUsedError;
  String get message => throw _privateConstructorUsedError;

  /// Serializes this MainCategoryResponse to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of MainCategoryResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $MainCategoryResponseCopyWith<MainCategoryResponse> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $MainCategoryResponseCopyWith<$Res> {
  factory $MainCategoryResponseCopyWith(
    MainCategoryResponse value,
    $Res Function(MainCategoryResponse) then,
  ) = _$MainCategoryResponseCopyWithImpl<$Res, MainCategoryResponse>;
  @useResult
  $Res call({int code, String status, List<MainCategory> data, String message});
}

/// @nodoc
class _$MainCategoryResponseCopyWithImpl<
  $Res,
  $Val extends MainCategoryResponse
>
    implements $MainCategoryResponseCopyWith<$Res> {
  _$MainCategoryResponseCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of MainCategoryResponse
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
                      as List<MainCategory>,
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
abstract class _$$MainCategoryResponseImplCopyWith<$Res>
    implements $MainCategoryResponseCopyWith<$Res> {
  factory _$$MainCategoryResponseImplCopyWith(
    _$MainCategoryResponseImpl value,
    $Res Function(_$MainCategoryResponseImpl) then,
  ) = __$$MainCategoryResponseImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({int code, String status, List<MainCategory> data, String message});
}

/// @nodoc
class __$$MainCategoryResponseImplCopyWithImpl<$Res>
    extends _$MainCategoryResponseCopyWithImpl<$Res, _$MainCategoryResponseImpl>
    implements _$$MainCategoryResponseImplCopyWith<$Res> {
  __$$MainCategoryResponseImplCopyWithImpl(
    _$MainCategoryResponseImpl _value,
    $Res Function(_$MainCategoryResponseImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of MainCategoryResponse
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
      _$MainCategoryResponseImpl(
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
                  as List<MainCategory>,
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
class _$MainCategoryResponseImpl implements _MainCategoryResponse {
  const _$MainCategoryResponseImpl({
    this.code = 0,
    this.status = '',
    final List<MainCategory> data = const [],
    this.message = '',
  }) : _data = data;

  factory _$MainCategoryResponseImpl.fromJson(Map<String, dynamic> json) =>
      _$$MainCategoryResponseImplFromJson(json);

  @override
  @JsonKey()
  final int code;
  @override
  @JsonKey()
  final String status;
  final List<MainCategory> _data;
  @override
  @JsonKey()
  List<MainCategory> get data {
    if (_data is EqualUnmodifiableListView) return _data;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_data);
  }

  @override
  @JsonKey()
  final String message;

  @override
  String toString() {
    return 'MainCategoryResponse(code: $code, status: $status, data: $data, message: $message)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$MainCategoryResponseImpl &&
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

  /// Create a copy of MainCategoryResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$MainCategoryResponseImplCopyWith<_$MainCategoryResponseImpl>
  get copyWith =>
      __$$MainCategoryResponseImplCopyWithImpl<_$MainCategoryResponseImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$MainCategoryResponseImplToJson(this);
  }
}

abstract class _MainCategoryResponse implements MainCategoryResponse {
  const factory _MainCategoryResponse({
    final int code,
    final String status,
    final List<MainCategory> data,
    final String message,
  }) = _$MainCategoryResponseImpl;

  factory _MainCategoryResponse.fromJson(Map<String, dynamic> json) =
      _$MainCategoryResponseImpl.fromJson;

  @override
  int get code;
  @override
  String get status;
  @override
  List<MainCategory> get data;
  @override
  String get message;

  /// Create a copy of MainCategoryResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$MainCategoryResponseImplCopyWith<_$MainCategoryResponseImpl>
  get copyWith => throw _privateConstructorUsedError;
}

MainCategory _$MainCategoryFromJson(Map<String, dynamic> json) {
  return _MainCategory.fromJson(json);
}

/// @nodoc
mixin _$MainCategory {
  int get id => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  int get main_category_id => throw _privateConstructorUsedError;
  String? get main_category_name =>
      throw _privateConstructorUsedError; // nullable — matches Kotlin String?
  String get image =>
      throw _privateConstructorUsedError; // UI-state field — not from server; default false (mirrors Kotlin)
  // var isSelected: Boolean = false
  bool get isSelected => throw _privateConstructorUsedError;

  /// Serializes this MainCategory to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of MainCategory
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $MainCategoryCopyWith<MainCategory> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $MainCategoryCopyWith<$Res> {
  factory $MainCategoryCopyWith(
    MainCategory value,
    $Res Function(MainCategory) then,
  ) = _$MainCategoryCopyWithImpl<$Res, MainCategory>;
  @useResult
  $Res call({
    int id,
    String name,
    int main_category_id,
    String? main_category_name,
    String image,
    bool isSelected,
  });
}

/// @nodoc
class _$MainCategoryCopyWithImpl<$Res, $Val extends MainCategory>
    implements $MainCategoryCopyWith<$Res> {
  _$MainCategoryCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of MainCategory
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? main_category_id = null,
    Object? main_category_name = freezed,
    Object? image = null,
    Object? isSelected = null,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as int,
            name: null == name
                ? _value.name
                : name // ignore: cast_nullable_to_non_nullable
                      as String,
            main_category_id: null == main_category_id
                ? _value.main_category_id
                : main_category_id // ignore: cast_nullable_to_non_nullable
                      as int,
            main_category_name: freezed == main_category_name
                ? _value.main_category_name
                : main_category_name // ignore: cast_nullable_to_non_nullable
                      as String?,
            image: null == image
                ? _value.image
                : image // ignore: cast_nullable_to_non_nullable
                      as String,
            isSelected: null == isSelected
                ? _value.isSelected
                : isSelected // ignore: cast_nullable_to_non_nullable
                      as bool,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$MainCategoryImplCopyWith<$Res>
    implements $MainCategoryCopyWith<$Res> {
  factory _$$MainCategoryImplCopyWith(
    _$MainCategoryImpl value,
    $Res Function(_$MainCategoryImpl) then,
  ) = __$$MainCategoryImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    int id,
    String name,
    int main_category_id,
    String? main_category_name,
    String image,
    bool isSelected,
  });
}

/// @nodoc
class __$$MainCategoryImplCopyWithImpl<$Res>
    extends _$MainCategoryCopyWithImpl<$Res, _$MainCategoryImpl>
    implements _$$MainCategoryImplCopyWith<$Res> {
  __$$MainCategoryImplCopyWithImpl(
    _$MainCategoryImpl _value,
    $Res Function(_$MainCategoryImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of MainCategory
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? main_category_id = null,
    Object? main_category_name = freezed,
    Object? image = null,
    Object? isSelected = null,
  }) {
    return _then(
      _$MainCategoryImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as int,
        name: null == name
            ? _value.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String,
        main_category_id: null == main_category_id
            ? _value.main_category_id
            : main_category_id // ignore: cast_nullable_to_non_nullable
                  as int,
        main_category_name: freezed == main_category_name
            ? _value.main_category_name
            : main_category_name // ignore: cast_nullable_to_non_nullable
                  as String?,
        image: null == image
            ? _value.image
            : image // ignore: cast_nullable_to_non_nullable
                  as String,
        isSelected: null == isSelected
            ? _value.isSelected
            : isSelected // ignore: cast_nullable_to_non_nullable
                  as bool,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$MainCategoryImpl implements _MainCategory {
  const _$MainCategoryImpl({
    this.id = 0,
    this.name = '',
    this.main_category_id = 0,
    this.main_category_name,
    this.image = '',
    this.isSelected = false,
  });

  factory _$MainCategoryImpl.fromJson(Map<String, dynamic> json) =>
      _$$MainCategoryImplFromJson(json);

  @override
  @JsonKey()
  final int id;
  @override
  @JsonKey()
  final String name;
  @override
  @JsonKey()
  final int main_category_id;
  @override
  final String? main_category_name;
  // nullable — matches Kotlin String?
  @override
  @JsonKey()
  final String image;
  // UI-state field — not from server; default false (mirrors Kotlin)
  // var isSelected: Boolean = false
  @override
  @JsonKey()
  final bool isSelected;

  @override
  String toString() {
    return 'MainCategory(id: $id, name: $name, main_category_id: $main_category_id, main_category_name: $main_category_name, image: $image, isSelected: $isSelected)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$MainCategoryImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.main_category_id, main_category_id) ||
                other.main_category_id == main_category_id) &&
            (identical(other.main_category_name, main_category_name) ||
                other.main_category_name == main_category_name) &&
            (identical(other.image, image) || other.image == image) &&
            (identical(other.isSelected, isSelected) ||
                other.isSelected == isSelected));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    name,
    main_category_id,
    main_category_name,
    image,
    isSelected,
  );

  /// Create a copy of MainCategory
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$MainCategoryImplCopyWith<_$MainCategoryImpl> get copyWith =>
      __$$MainCategoryImplCopyWithImpl<_$MainCategoryImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$MainCategoryImplToJson(this);
  }
}

abstract class _MainCategory implements MainCategory {
  const factory _MainCategory({
    final int id,
    final String name,
    final int main_category_id,
    final String? main_category_name,
    final String image,
    final bool isSelected,
  }) = _$MainCategoryImpl;

  factory _MainCategory.fromJson(Map<String, dynamic> json) =
      _$MainCategoryImpl.fromJson;

  @override
  int get id;
  @override
  String get name;
  @override
  int get main_category_id;
  @override
  String? get main_category_name; // nullable — matches Kotlin String?
  @override
  String get image; // UI-state field — not from server; default false (mirrors Kotlin)
  // var isSelected: Boolean = false
  @override
  bool get isSelected;

  /// Create a copy of MainCategory
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$MainCategoryImplCopyWith<_$MainCategoryImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
