// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'walkthrough_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

WalkthroughResponse _$WalkthroughResponseFromJson(Map<String, dynamic> json) {
  return _WalkthroughResponse.fromJson(json);
}

/// @nodoc
mixin _$WalkthroughResponse {
  int get code => throw _privateConstructorUsedError;
  bool get status => throw _privateConstructorUsedError;
  String get message => throw _privateConstructorUsedError;
  List<WalkthroughItem> get data => throw _privateConstructorUsedError;

  /// Serializes this WalkthroughResponse to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of WalkthroughResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $WalkthroughResponseCopyWith<WalkthroughResponse> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $WalkthroughResponseCopyWith<$Res> {
  factory $WalkthroughResponseCopyWith(
    WalkthroughResponse value,
    $Res Function(WalkthroughResponse) then,
  ) = _$WalkthroughResponseCopyWithImpl<$Res, WalkthroughResponse>;
  @useResult
  $Res call({
    int code,
    bool status,
    String message,
    List<WalkthroughItem> data,
  });
}

/// @nodoc
class _$WalkthroughResponseCopyWithImpl<$Res, $Val extends WalkthroughResponse>
    implements $WalkthroughResponseCopyWith<$Res> {
  _$WalkthroughResponseCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of WalkthroughResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? code = null,
    Object? status = null,
    Object? message = null,
    Object? data = null,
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
                      as bool,
            message: null == message
                ? _value.message
                : message // ignore: cast_nullable_to_non_nullable
                      as String,
            data: null == data
                ? _value.data
                : data // ignore: cast_nullable_to_non_nullable
                      as List<WalkthroughItem>,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$WalkthroughResponseImplCopyWith<$Res>
    implements $WalkthroughResponseCopyWith<$Res> {
  factory _$$WalkthroughResponseImplCopyWith(
    _$WalkthroughResponseImpl value,
    $Res Function(_$WalkthroughResponseImpl) then,
  ) = __$$WalkthroughResponseImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    int code,
    bool status,
    String message,
    List<WalkthroughItem> data,
  });
}

/// @nodoc
class __$$WalkthroughResponseImplCopyWithImpl<$Res>
    extends _$WalkthroughResponseCopyWithImpl<$Res, _$WalkthroughResponseImpl>
    implements _$$WalkthroughResponseImplCopyWith<$Res> {
  __$$WalkthroughResponseImplCopyWithImpl(
    _$WalkthroughResponseImpl _value,
    $Res Function(_$WalkthroughResponseImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of WalkthroughResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? code = null,
    Object? status = null,
    Object? message = null,
    Object? data = null,
  }) {
    return _then(
      _$WalkthroughResponseImpl(
        code: null == code
            ? _value.code
            : code // ignore: cast_nullable_to_non_nullable
                  as int,
        status: null == status
            ? _value.status
            : status // ignore: cast_nullable_to_non_nullable
                  as bool,
        message: null == message
            ? _value.message
            : message // ignore: cast_nullable_to_non_nullable
                  as String,
        data: null == data
            ? _value._data
            : data // ignore: cast_nullable_to_non_nullable
                  as List<WalkthroughItem>,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$WalkthroughResponseImpl implements _WalkthroughResponse {
  const _$WalkthroughResponseImpl({
    this.code = 0,
    this.status = false,
    this.message = '',
    final List<WalkthroughItem> data = const [],
  }) : _data = data;

  factory _$WalkthroughResponseImpl.fromJson(Map<String, dynamic> json) =>
      _$$WalkthroughResponseImplFromJson(json);

  @override
  @JsonKey()
  final int code;
  @override
  @JsonKey()
  final bool status;
  @override
  @JsonKey()
  final String message;
  final List<WalkthroughItem> _data;
  @override
  @JsonKey()
  List<WalkthroughItem> get data {
    if (_data is EqualUnmodifiableListView) return _data;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_data);
  }

  @override
  String toString() {
    return 'WalkthroughResponse(code: $code, status: $status, message: $message, data: $data)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$WalkthroughResponseImpl &&
            (identical(other.code, code) || other.code == code) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.message, message) || other.message == message) &&
            const DeepCollectionEquality().equals(other._data, _data));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    code,
    status,
    message,
    const DeepCollectionEquality().hash(_data),
  );

  /// Create a copy of WalkthroughResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$WalkthroughResponseImplCopyWith<_$WalkthroughResponseImpl> get copyWith =>
      __$$WalkthroughResponseImplCopyWithImpl<_$WalkthroughResponseImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$WalkthroughResponseImplToJson(this);
  }
}

abstract class _WalkthroughResponse implements WalkthroughResponse {
  const factory _WalkthroughResponse({
    final int code,
    final bool status,
    final String message,
    final List<WalkthroughItem> data,
  }) = _$WalkthroughResponseImpl;

  factory _WalkthroughResponse.fromJson(Map<String, dynamic> json) =
      _$WalkthroughResponseImpl.fromJson;

  @override
  int get code;
  @override
  bool get status;
  @override
  String get message;
  @override
  List<WalkthroughItem> get data;

  /// Create a copy of WalkthroughResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$WalkthroughResponseImplCopyWith<_$WalkthroughResponseImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

WalkthroughItem _$WalkthroughItemFromJson(Map<String, dynamic> json) {
  return _WalkthroughItem.fromJson(json);
}

/// @nodoc
mixin _$WalkthroughItem {
  String get id => throw _privateConstructorUsedError;
  String get title => throw _privateConstructorUsedError;
  String get image => throw _privateConstructorUsedError;
  String get description => throw _privateConstructorUsedError;
  String get language => throw _privateConstructorUsedError;

  /// Serializes this WalkthroughItem to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of WalkthroughItem
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $WalkthroughItemCopyWith<WalkthroughItem> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $WalkthroughItemCopyWith<$Res> {
  factory $WalkthroughItemCopyWith(
    WalkthroughItem value,
    $Res Function(WalkthroughItem) then,
  ) = _$WalkthroughItemCopyWithImpl<$Res, WalkthroughItem>;
  @useResult
  $Res call({
    String id,
    String title,
    String image,
    String description,
    String language,
  });
}

/// @nodoc
class _$WalkthroughItemCopyWithImpl<$Res, $Val extends WalkthroughItem>
    implements $WalkthroughItemCopyWith<$Res> {
  _$WalkthroughItemCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of WalkthroughItem
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? title = null,
    Object? image = null,
    Object? description = null,
    Object? language = null,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as String,
            title: null == title
                ? _value.title
                : title // ignore: cast_nullable_to_non_nullable
                      as String,
            image: null == image
                ? _value.image
                : image // ignore: cast_nullable_to_non_nullable
                      as String,
            description: null == description
                ? _value.description
                : description // ignore: cast_nullable_to_non_nullable
                      as String,
            language: null == language
                ? _value.language
                : language // ignore: cast_nullable_to_non_nullable
                      as String,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$WalkthroughItemImplCopyWith<$Res>
    implements $WalkthroughItemCopyWith<$Res> {
  factory _$$WalkthroughItemImplCopyWith(
    _$WalkthroughItemImpl value,
    $Res Function(_$WalkthroughItemImpl) then,
  ) = __$$WalkthroughItemImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    String title,
    String image,
    String description,
    String language,
  });
}

/// @nodoc
class __$$WalkthroughItemImplCopyWithImpl<$Res>
    extends _$WalkthroughItemCopyWithImpl<$Res, _$WalkthroughItemImpl>
    implements _$$WalkthroughItemImplCopyWith<$Res> {
  __$$WalkthroughItemImplCopyWithImpl(
    _$WalkthroughItemImpl _value,
    $Res Function(_$WalkthroughItemImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of WalkthroughItem
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? title = null,
    Object? image = null,
    Object? description = null,
    Object? language = null,
  }) {
    return _then(
      _$WalkthroughItemImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        title: null == title
            ? _value.title
            : title // ignore: cast_nullable_to_non_nullable
                  as String,
        image: null == image
            ? _value.image
            : image // ignore: cast_nullable_to_non_nullable
                  as String,
        description: null == description
            ? _value.description
            : description // ignore: cast_nullable_to_non_nullable
                  as String,
        language: null == language
            ? _value.language
            : language // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$WalkthroughItemImpl implements _WalkthroughItem {
  const _$WalkthroughItemImpl({
    this.id = '',
    this.title = '',
    this.image = '',
    this.description = '',
    this.language = '',
  });

  factory _$WalkthroughItemImpl.fromJson(Map<String, dynamic> json) =>
      _$$WalkthroughItemImplFromJson(json);

  @override
  @JsonKey()
  final String id;
  @override
  @JsonKey()
  final String title;
  @override
  @JsonKey()
  final String image;
  @override
  @JsonKey()
  final String description;
  @override
  @JsonKey()
  final String language;

  @override
  String toString() {
    return 'WalkthroughItem(id: $id, title: $title, image: $image, description: $description, language: $language)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$WalkthroughItemImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.title, title) || other.title == title) &&
            (identical(other.image, image) || other.image == image) &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.language, language) ||
                other.language == language));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, id, title, image, description, language);

  /// Create a copy of WalkthroughItem
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$WalkthroughItemImplCopyWith<_$WalkthroughItemImpl> get copyWith =>
      __$$WalkthroughItemImplCopyWithImpl<_$WalkthroughItemImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$WalkthroughItemImplToJson(this);
  }
}

abstract class _WalkthroughItem implements WalkthroughItem {
  const factory _WalkthroughItem({
    final String id,
    final String title,
    final String image,
    final String description,
    final String language,
  }) = _$WalkthroughItemImpl;

  factory _WalkthroughItem.fromJson(Map<String, dynamic> json) =
      _$WalkthroughItemImpl.fromJson;

  @override
  String get id;
  @override
  String get title;
  @override
  String get image;
  @override
  String get description;
  @override
  String get language;

  /// Create a copy of WalkthroughItem
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$WalkthroughItemImplCopyWith<_$WalkthroughItemImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
