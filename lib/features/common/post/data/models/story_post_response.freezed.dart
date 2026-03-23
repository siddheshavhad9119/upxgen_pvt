// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'story_post_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

PostModel _$PostModelFromJson(Map<String, dynamic> json) {
  return _PostModel.fromJson(json);
}

/// @nodoc
mixin _$PostModel {
  String get user_name => throw _privateConstructorUsedError;
  String get comp_name => throw _privateConstructorUsedError;
  String get description => throw _privateConstructorUsedError;
  dynamic get imageUrl => throw _privateConstructorUsedError;

  /// Serializes this PostModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of PostModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $PostModelCopyWith<PostModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $PostModelCopyWith<$Res> {
  factory $PostModelCopyWith(PostModel value, $Res Function(PostModel) then) =
      _$PostModelCopyWithImpl<$Res, PostModel>;
  @useResult
  $Res call({
    String user_name,
    String comp_name,
    String description,
    dynamic imageUrl,
  });
}

/// @nodoc
class _$PostModelCopyWithImpl<$Res, $Val extends PostModel>
    implements $PostModelCopyWith<$Res> {
  _$PostModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of PostModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? user_name = null,
    Object? comp_name = null,
    Object? description = null,
    Object? imageUrl = freezed,
  }) {
    return _then(
      _value.copyWith(
            user_name: null == user_name
                ? _value.user_name
                : user_name // ignore: cast_nullable_to_non_nullable
                      as String,
            comp_name: null == comp_name
                ? _value.comp_name
                : comp_name // ignore: cast_nullable_to_non_nullable
                      as String,
            description: null == description
                ? _value.description
                : description // ignore: cast_nullable_to_non_nullable
                      as String,
            imageUrl: freezed == imageUrl
                ? _value.imageUrl
                : imageUrl // ignore: cast_nullable_to_non_nullable
                      as dynamic,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$PostModelImplCopyWith<$Res>
    implements $PostModelCopyWith<$Res> {
  factory _$$PostModelImplCopyWith(
    _$PostModelImpl value,
    $Res Function(_$PostModelImpl) then,
  ) = __$$PostModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String user_name,
    String comp_name,
    String description,
    dynamic imageUrl,
  });
}

/// @nodoc
class __$$PostModelImplCopyWithImpl<$Res>
    extends _$PostModelCopyWithImpl<$Res, _$PostModelImpl>
    implements _$$PostModelImplCopyWith<$Res> {
  __$$PostModelImplCopyWithImpl(
    _$PostModelImpl _value,
    $Res Function(_$PostModelImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of PostModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? user_name = null,
    Object? comp_name = null,
    Object? description = null,
    Object? imageUrl = freezed,
  }) {
    return _then(
      _$PostModelImpl(
        user_name: null == user_name
            ? _value.user_name
            : user_name // ignore: cast_nullable_to_non_nullable
                  as String,
        comp_name: null == comp_name
            ? _value.comp_name
            : comp_name // ignore: cast_nullable_to_non_nullable
                  as String,
        description: null == description
            ? _value.description
            : description // ignore: cast_nullable_to_non_nullable
                  as String,
        imageUrl: freezed == imageUrl
            ? _value.imageUrl
            : imageUrl // ignore: cast_nullable_to_non_nullable
                  as dynamic,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$PostModelImpl implements _PostModel {
  const _$PostModelImpl({
    this.user_name = '',
    this.comp_name = '',
    this.description = '',
    this.imageUrl,
  });

  factory _$PostModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$PostModelImplFromJson(json);

  @override
  @JsonKey()
  final String user_name;
  @override
  @JsonKey()
  final String comp_name;
  @override
  @JsonKey()
  final String description;
  @override
  final dynamic imageUrl;

  @override
  String toString() {
    return 'PostModel(user_name: $user_name, comp_name: $comp_name, description: $description, imageUrl: $imageUrl)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$PostModelImpl &&
            (identical(other.user_name, user_name) ||
                other.user_name == user_name) &&
            (identical(other.comp_name, comp_name) ||
                other.comp_name == comp_name) &&
            (identical(other.description, description) ||
                other.description == description) &&
            const DeepCollectionEquality().equals(other.imageUrl, imageUrl));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    user_name,
    comp_name,
    description,
    const DeepCollectionEquality().hash(imageUrl),
  );

  /// Create a copy of PostModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$PostModelImplCopyWith<_$PostModelImpl> get copyWith =>
      __$$PostModelImplCopyWithImpl<_$PostModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$PostModelImplToJson(this);
  }
}

abstract class _PostModel implements PostModel {
  const factory _PostModel({
    final String user_name,
    final String comp_name,
    final String description,
    final dynamic imageUrl,
  }) = _$PostModelImpl;

  factory _PostModel.fromJson(Map<String, dynamic> json) =
      _$PostModelImpl.fromJson;

  @override
  String get user_name;
  @override
  String get comp_name;
  @override
  String get description;
  @override
  dynamic get imageUrl;

  /// Create a copy of PostModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$PostModelImplCopyWith<_$PostModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

StoryPostResponse _$StoryPostResponseFromJson(Map<String, dynamic> json) {
  return _StoryPostResponse.fromJson(json);
}

/// @nodoc
mixin _$StoryPostResponse {
  String get code => throw _privateConstructorUsedError; // String — not Int
  String get status => throw _privateConstructorUsedError;
  String get message => throw _privateConstructorUsedError;
  String get link => throw _privateConstructorUsedError;
  String get type => throw _privateConstructorUsedError;
  String get story_post_id => throw _privateConstructorUsedError;
  int get like_count => throw _privateConstructorUsedError;
  bool get is_like => throw _privateConstructorUsedError;
  List<StoryPostData> get data => throw _privateConstructorUsedError;

  /// Serializes this StoryPostResponse to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of StoryPostResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $StoryPostResponseCopyWith<StoryPostResponse> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $StoryPostResponseCopyWith<$Res> {
  factory $StoryPostResponseCopyWith(
    StoryPostResponse value,
    $Res Function(StoryPostResponse) then,
  ) = _$StoryPostResponseCopyWithImpl<$Res, StoryPostResponse>;
  @useResult
  $Res call({
    String code,
    String status,
    String message,
    String link,
    String type,
    String story_post_id,
    int like_count,
    bool is_like,
    List<StoryPostData> data,
  });
}

/// @nodoc
class _$StoryPostResponseCopyWithImpl<$Res, $Val extends StoryPostResponse>
    implements $StoryPostResponseCopyWith<$Res> {
  _$StoryPostResponseCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of StoryPostResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? code = null,
    Object? status = null,
    Object? message = null,
    Object? link = null,
    Object? type = null,
    Object? story_post_id = null,
    Object? like_count = null,
    Object? is_like = null,
    Object? data = null,
  }) {
    return _then(
      _value.copyWith(
            code: null == code
                ? _value.code
                : code // ignore: cast_nullable_to_non_nullable
                      as String,
            status: null == status
                ? _value.status
                : status // ignore: cast_nullable_to_non_nullable
                      as String,
            message: null == message
                ? _value.message
                : message // ignore: cast_nullable_to_non_nullable
                      as String,
            link: null == link
                ? _value.link
                : link // ignore: cast_nullable_to_non_nullable
                      as String,
            type: null == type
                ? _value.type
                : type // ignore: cast_nullable_to_non_nullable
                      as String,
            story_post_id: null == story_post_id
                ? _value.story_post_id
                : story_post_id // ignore: cast_nullable_to_non_nullable
                      as String,
            like_count: null == like_count
                ? _value.like_count
                : like_count // ignore: cast_nullable_to_non_nullable
                      as int,
            is_like: null == is_like
                ? _value.is_like
                : is_like // ignore: cast_nullable_to_non_nullable
                      as bool,
            data: null == data
                ? _value.data
                : data // ignore: cast_nullable_to_non_nullable
                      as List<StoryPostData>,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$StoryPostResponseImplCopyWith<$Res>
    implements $StoryPostResponseCopyWith<$Res> {
  factory _$$StoryPostResponseImplCopyWith(
    _$StoryPostResponseImpl value,
    $Res Function(_$StoryPostResponseImpl) then,
  ) = __$$StoryPostResponseImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String code,
    String status,
    String message,
    String link,
    String type,
    String story_post_id,
    int like_count,
    bool is_like,
    List<StoryPostData> data,
  });
}

/// @nodoc
class __$$StoryPostResponseImplCopyWithImpl<$Res>
    extends _$StoryPostResponseCopyWithImpl<$Res, _$StoryPostResponseImpl>
    implements _$$StoryPostResponseImplCopyWith<$Res> {
  __$$StoryPostResponseImplCopyWithImpl(
    _$StoryPostResponseImpl _value,
    $Res Function(_$StoryPostResponseImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of StoryPostResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? code = null,
    Object? status = null,
    Object? message = null,
    Object? link = null,
    Object? type = null,
    Object? story_post_id = null,
    Object? like_count = null,
    Object? is_like = null,
    Object? data = null,
  }) {
    return _then(
      _$StoryPostResponseImpl(
        code: null == code
            ? _value.code
            : code // ignore: cast_nullable_to_non_nullable
                  as String,
        status: null == status
            ? _value.status
            : status // ignore: cast_nullable_to_non_nullable
                  as String,
        message: null == message
            ? _value.message
            : message // ignore: cast_nullable_to_non_nullable
                  as String,
        link: null == link
            ? _value.link
            : link // ignore: cast_nullable_to_non_nullable
                  as String,
        type: null == type
            ? _value.type
            : type // ignore: cast_nullable_to_non_nullable
                  as String,
        story_post_id: null == story_post_id
            ? _value.story_post_id
            : story_post_id // ignore: cast_nullable_to_non_nullable
                  as String,
        like_count: null == like_count
            ? _value.like_count
            : like_count // ignore: cast_nullable_to_non_nullable
                  as int,
        is_like: null == is_like
            ? _value.is_like
            : is_like // ignore: cast_nullable_to_non_nullable
                  as bool,
        data: null == data
            ? _value._data
            : data // ignore: cast_nullable_to_non_nullable
                  as List<StoryPostData>,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$StoryPostResponseImpl implements _StoryPostResponse {
  const _$StoryPostResponseImpl({
    this.code = '',
    this.status = '',
    this.message = '',
    this.link = '',
    this.type = '',
    this.story_post_id = '',
    this.like_count = 0,
    this.is_like = false,
    final List<StoryPostData> data = const [],
  }) : _data = data;

  factory _$StoryPostResponseImpl.fromJson(Map<String, dynamic> json) =>
      _$$StoryPostResponseImplFromJson(json);

  @override
  @JsonKey()
  final String code;
  // String — not Int
  @override
  @JsonKey()
  final String status;
  @override
  @JsonKey()
  final String message;
  @override
  @JsonKey()
  final String link;
  @override
  @JsonKey()
  final String type;
  @override
  @JsonKey()
  final String story_post_id;
  @override
  @JsonKey()
  final int like_count;
  @override
  @JsonKey()
  final bool is_like;
  final List<StoryPostData> _data;
  @override
  @JsonKey()
  List<StoryPostData> get data {
    if (_data is EqualUnmodifiableListView) return _data;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_data);
  }

  @override
  String toString() {
    return 'StoryPostResponse(code: $code, status: $status, message: $message, link: $link, type: $type, story_post_id: $story_post_id, like_count: $like_count, is_like: $is_like, data: $data)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$StoryPostResponseImpl &&
            (identical(other.code, code) || other.code == code) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.message, message) || other.message == message) &&
            (identical(other.link, link) || other.link == link) &&
            (identical(other.type, type) || other.type == type) &&
            (identical(other.story_post_id, story_post_id) ||
                other.story_post_id == story_post_id) &&
            (identical(other.like_count, like_count) ||
                other.like_count == like_count) &&
            (identical(other.is_like, is_like) || other.is_like == is_like) &&
            const DeepCollectionEquality().equals(other._data, _data));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    code,
    status,
    message,
    link,
    type,
    story_post_id,
    like_count,
    is_like,
    const DeepCollectionEquality().hash(_data),
  );

  /// Create a copy of StoryPostResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$StoryPostResponseImplCopyWith<_$StoryPostResponseImpl> get copyWith =>
      __$$StoryPostResponseImplCopyWithImpl<_$StoryPostResponseImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$StoryPostResponseImplToJson(this);
  }
}

abstract class _StoryPostResponse implements StoryPostResponse {
  const factory _StoryPostResponse({
    final String code,
    final String status,
    final String message,
    final String link,
    final String type,
    final String story_post_id,
    final int like_count,
    final bool is_like,
    final List<StoryPostData> data,
  }) = _$StoryPostResponseImpl;

  factory _StoryPostResponse.fromJson(Map<String, dynamic> json) =
      _$StoryPostResponseImpl.fromJson;

  @override
  String get code; // String — not Int
  @override
  String get status;
  @override
  String get message;
  @override
  String get link;
  @override
  String get type;
  @override
  String get story_post_id;
  @override
  int get like_count;
  @override
  bool get is_like;
  @override
  List<StoryPostData> get data;

  /// Create a copy of StoryPostResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$StoryPostResponseImplCopyWith<_$StoryPostResponseImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

StoryPostData _$StoryPostDataFromJson(Map<String, dynamic> json) {
  return _StoryPostData.fromJson(json);
}

/// @nodoc
mixin _$StoryPostData {
  String? get id => throw _privateConstructorUsedError;
  String? get user_id => throw _privateConstructorUsedError;
  String? get name => throw _privateConstructorUsedError;
  String? get story_post_image => throw _privateConstructorUsedError;
  String? get location => throw _privateConstructorUsedError;
  String? get company_name => throw _privateConstructorUsedError;
  String get description =>
      throw _privateConstructorUsedError; // non-nullable in Kotlin
  String? get role => throw _privateConstructorUsedError;
  String? get user_name => throw _privateConstructorUsedError;
  String? get profile_image => throw _privateConstructorUsedError;
  bool? get is_like => throw _privateConstructorUsedError; // var Boolean?
  bool? get save_status => throw _privateConstructorUsedError; // var Boolean?
  String? get like_count => throw _privateConstructorUsedError; // var String?
  String? get comment_count =>
      throw _privateConstructorUsedError; // var String?
  String get created_at =>
      throw _privateConstructorUsedError; // non-nullable in Kotlin
  bool? get repost_status => throw _privateConstructorUsedError;
  String? get repost_id => throw _privateConstructorUsedError;
  String? get repost_user_id => throw _privateConstructorUsedError;
  String? get repost_user_name => throw _privateConstructorUsedError;
  String? get repost_date => throw _privateConstructorUsedError;
  String? get repost_comment =>
      throw _privateConstructorUsedError; // UI-state field — var isExpanded: Boolean = false
  bool get isExpanded => throw _privateConstructorUsedError;

  /// Serializes this StoryPostData to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of StoryPostData
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $StoryPostDataCopyWith<StoryPostData> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $StoryPostDataCopyWith<$Res> {
  factory $StoryPostDataCopyWith(
    StoryPostData value,
    $Res Function(StoryPostData) then,
  ) = _$StoryPostDataCopyWithImpl<$Res, StoryPostData>;
  @useResult
  $Res call({
    String? id,
    String? user_id,
    String? name,
    String? story_post_image,
    String? location,
    String? company_name,
    String description,
    String? role,
    String? user_name,
    String? profile_image,
    bool? is_like,
    bool? save_status,
    String? like_count,
    String? comment_count,
    String created_at,
    bool? repost_status,
    String? repost_id,
    String? repost_user_id,
    String? repost_user_name,
    String? repost_date,
    String? repost_comment,
    bool isExpanded,
  });
}

/// @nodoc
class _$StoryPostDataCopyWithImpl<$Res, $Val extends StoryPostData>
    implements $StoryPostDataCopyWith<$Res> {
  _$StoryPostDataCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of StoryPostData
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? user_id = freezed,
    Object? name = freezed,
    Object? story_post_image = freezed,
    Object? location = freezed,
    Object? company_name = freezed,
    Object? description = null,
    Object? role = freezed,
    Object? user_name = freezed,
    Object? profile_image = freezed,
    Object? is_like = freezed,
    Object? save_status = freezed,
    Object? like_count = freezed,
    Object? comment_count = freezed,
    Object? created_at = null,
    Object? repost_status = freezed,
    Object? repost_id = freezed,
    Object? repost_user_id = freezed,
    Object? repost_user_name = freezed,
    Object? repost_date = freezed,
    Object? repost_comment = freezed,
    Object? isExpanded = null,
  }) {
    return _then(
      _value.copyWith(
            id: freezed == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as String?,
            user_id: freezed == user_id
                ? _value.user_id
                : user_id // ignore: cast_nullable_to_non_nullable
                      as String?,
            name: freezed == name
                ? _value.name
                : name // ignore: cast_nullable_to_non_nullable
                      as String?,
            story_post_image: freezed == story_post_image
                ? _value.story_post_image
                : story_post_image // ignore: cast_nullable_to_non_nullable
                      as String?,
            location: freezed == location
                ? _value.location
                : location // ignore: cast_nullable_to_non_nullable
                      as String?,
            company_name: freezed == company_name
                ? _value.company_name
                : company_name // ignore: cast_nullable_to_non_nullable
                      as String?,
            description: null == description
                ? _value.description
                : description // ignore: cast_nullable_to_non_nullable
                      as String,
            role: freezed == role
                ? _value.role
                : role // ignore: cast_nullable_to_non_nullable
                      as String?,
            user_name: freezed == user_name
                ? _value.user_name
                : user_name // ignore: cast_nullable_to_non_nullable
                      as String?,
            profile_image: freezed == profile_image
                ? _value.profile_image
                : profile_image // ignore: cast_nullable_to_non_nullable
                      as String?,
            is_like: freezed == is_like
                ? _value.is_like
                : is_like // ignore: cast_nullable_to_non_nullable
                      as bool?,
            save_status: freezed == save_status
                ? _value.save_status
                : save_status // ignore: cast_nullable_to_non_nullable
                      as bool?,
            like_count: freezed == like_count
                ? _value.like_count
                : like_count // ignore: cast_nullable_to_non_nullable
                      as String?,
            comment_count: freezed == comment_count
                ? _value.comment_count
                : comment_count // ignore: cast_nullable_to_non_nullable
                      as String?,
            created_at: null == created_at
                ? _value.created_at
                : created_at // ignore: cast_nullable_to_non_nullable
                      as String,
            repost_status: freezed == repost_status
                ? _value.repost_status
                : repost_status // ignore: cast_nullable_to_non_nullable
                      as bool?,
            repost_id: freezed == repost_id
                ? _value.repost_id
                : repost_id // ignore: cast_nullable_to_non_nullable
                      as String?,
            repost_user_id: freezed == repost_user_id
                ? _value.repost_user_id
                : repost_user_id // ignore: cast_nullable_to_non_nullable
                      as String?,
            repost_user_name: freezed == repost_user_name
                ? _value.repost_user_name
                : repost_user_name // ignore: cast_nullable_to_non_nullable
                      as String?,
            repost_date: freezed == repost_date
                ? _value.repost_date
                : repost_date // ignore: cast_nullable_to_non_nullable
                      as String?,
            repost_comment: freezed == repost_comment
                ? _value.repost_comment
                : repost_comment // ignore: cast_nullable_to_non_nullable
                      as String?,
            isExpanded: null == isExpanded
                ? _value.isExpanded
                : isExpanded // ignore: cast_nullable_to_non_nullable
                      as bool,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$StoryPostDataImplCopyWith<$Res>
    implements $StoryPostDataCopyWith<$Res> {
  factory _$$StoryPostDataImplCopyWith(
    _$StoryPostDataImpl value,
    $Res Function(_$StoryPostDataImpl) then,
  ) = __$$StoryPostDataImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String? id,
    String? user_id,
    String? name,
    String? story_post_image,
    String? location,
    String? company_name,
    String description,
    String? role,
    String? user_name,
    String? profile_image,
    bool? is_like,
    bool? save_status,
    String? like_count,
    String? comment_count,
    String created_at,
    bool? repost_status,
    String? repost_id,
    String? repost_user_id,
    String? repost_user_name,
    String? repost_date,
    String? repost_comment,
    bool isExpanded,
  });
}

/// @nodoc
class __$$StoryPostDataImplCopyWithImpl<$Res>
    extends _$StoryPostDataCopyWithImpl<$Res, _$StoryPostDataImpl>
    implements _$$StoryPostDataImplCopyWith<$Res> {
  __$$StoryPostDataImplCopyWithImpl(
    _$StoryPostDataImpl _value,
    $Res Function(_$StoryPostDataImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of StoryPostData
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? user_id = freezed,
    Object? name = freezed,
    Object? story_post_image = freezed,
    Object? location = freezed,
    Object? company_name = freezed,
    Object? description = null,
    Object? role = freezed,
    Object? user_name = freezed,
    Object? profile_image = freezed,
    Object? is_like = freezed,
    Object? save_status = freezed,
    Object? like_count = freezed,
    Object? comment_count = freezed,
    Object? created_at = null,
    Object? repost_status = freezed,
    Object? repost_id = freezed,
    Object? repost_user_id = freezed,
    Object? repost_user_name = freezed,
    Object? repost_date = freezed,
    Object? repost_comment = freezed,
    Object? isExpanded = null,
  }) {
    return _then(
      _$StoryPostDataImpl(
        id: freezed == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String?,
        user_id: freezed == user_id
            ? _value.user_id
            : user_id // ignore: cast_nullable_to_non_nullable
                  as String?,
        name: freezed == name
            ? _value.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String?,
        story_post_image: freezed == story_post_image
            ? _value.story_post_image
            : story_post_image // ignore: cast_nullable_to_non_nullable
                  as String?,
        location: freezed == location
            ? _value.location
            : location // ignore: cast_nullable_to_non_nullable
                  as String?,
        company_name: freezed == company_name
            ? _value.company_name
            : company_name // ignore: cast_nullable_to_non_nullable
                  as String?,
        description: null == description
            ? _value.description
            : description // ignore: cast_nullable_to_non_nullable
                  as String,
        role: freezed == role
            ? _value.role
            : role // ignore: cast_nullable_to_non_nullable
                  as String?,
        user_name: freezed == user_name
            ? _value.user_name
            : user_name // ignore: cast_nullable_to_non_nullable
                  as String?,
        profile_image: freezed == profile_image
            ? _value.profile_image
            : profile_image // ignore: cast_nullable_to_non_nullable
                  as String?,
        is_like: freezed == is_like
            ? _value.is_like
            : is_like // ignore: cast_nullable_to_non_nullable
                  as bool?,
        save_status: freezed == save_status
            ? _value.save_status
            : save_status // ignore: cast_nullable_to_non_nullable
                  as bool?,
        like_count: freezed == like_count
            ? _value.like_count
            : like_count // ignore: cast_nullable_to_non_nullable
                  as String?,
        comment_count: freezed == comment_count
            ? _value.comment_count
            : comment_count // ignore: cast_nullable_to_non_nullable
                  as String?,
        created_at: null == created_at
            ? _value.created_at
            : created_at // ignore: cast_nullable_to_non_nullable
                  as String,
        repost_status: freezed == repost_status
            ? _value.repost_status
            : repost_status // ignore: cast_nullable_to_non_nullable
                  as bool?,
        repost_id: freezed == repost_id
            ? _value.repost_id
            : repost_id // ignore: cast_nullable_to_non_nullable
                  as String?,
        repost_user_id: freezed == repost_user_id
            ? _value.repost_user_id
            : repost_user_id // ignore: cast_nullable_to_non_nullable
                  as String?,
        repost_user_name: freezed == repost_user_name
            ? _value.repost_user_name
            : repost_user_name // ignore: cast_nullable_to_non_nullable
                  as String?,
        repost_date: freezed == repost_date
            ? _value.repost_date
            : repost_date // ignore: cast_nullable_to_non_nullable
                  as String?,
        repost_comment: freezed == repost_comment
            ? _value.repost_comment
            : repost_comment // ignore: cast_nullable_to_non_nullable
                  as String?,
        isExpanded: null == isExpanded
            ? _value.isExpanded
            : isExpanded // ignore: cast_nullable_to_non_nullable
                  as bool,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$StoryPostDataImpl implements _StoryPostData {
  const _$StoryPostDataImpl({
    this.id,
    this.user_id,
    this.name,
    this.story_post_image,
    this.location,
    this.company_name,
    this.description = '',
    this.role,
    this.user_name,
    this.profile_image,
    this.is_like,
    this.save_status,
    this.like_count,
    this.comment_count,
    this.created_at = '',
    this.repost_status,
    this.repost_id,
    this.repost_user_id,
    this.repost_user_name,
    this.repost_date,
    this.repost_comment,
    this.isExpanded = false,
  });

  factory _$StoryPostDataImpl.fromJson(Map<String, dynamic> json) =>
      _$$StoryPostDataImplFromJson(json);

  @override
  final String? id;
  @override
  final String? user_id;
  @override
  final String? name;
  @override
  final String? story_post_image;
  @override
  final String? location;
  @override
  final String? company_name;
  @override
  @JsonKey()
  final String description;
  // non-nullable in Kotlin
  @override
  final String? role;
  @override
  final String? user_name;
  @override
  final String? profile_image;
  @override
  final bool? is_like;
  // var Boolean?
  @override
  final bool? save_status;
  // var Boolean?
  @override
  final String? like_count;
  // var String?
  @override
  final String? comment_count;
  // var String?
  @override
  @JsonKey()
  final String created_at;
  // non-nullable in Kotlin
  @override
  final bool? repost_status;
  @override
  final String? repost_id;
  @override
  final String? repost_user_id;
  @override
  final String? repost_user_name;
  @override
  final String? repost_date;
  @override
  final String? repost_comment;
  // UI-state field — var isExpanded: Boolean = false
  @override
  @JsonKey()
  final bool isExpanded;

  @override
  String toString() {
    return 'StoryPostData(id: $id, user_id: $user_id, name: $name, story_post_image: $story_post_image, location: $location, company_name: $company_name, description: $description, role: $role, user_name: $user_name, profile_image: $profile_image, is_like: $is_like, save_status: $save_status, like_count: $like_count, comment_count: $comment_count, created_at: $created_at, repost_status: $repost_status, repost_id: $repost_id, repost_user_id: $repost_user_id, repost_user_name: $repost_user_name, repost_date: $repost_date, repost_comment: $repost_comment, isExpanded: $isExpanded)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$StoryPostDataImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.user_id, user_id) || other.user_id == user_id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.story_post_image, story_post_image) ||
                other.story_post_image == story_post_image) &&
            (identical(other.location, location) ||
                other.location == location) &&
            (identical(other.company_name, company_name) ||
                other.company_name == company_name) &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.role, role) || other.role == role) &&
            (identical(other.user_name, user_name) ||
                other.user_name == user_name) &&
            (identical(other.profile_image, profile_image) ||
                other.profile_image == profile_image) &&
            (identical(other.is_like, is_like) || other.is_like == is_like) &&
            (identical(other.save_status, save_status) ||
                other.save_status == save_status) &&
            (identical(other.like_count, like_count) ||
                other.like_count == like_count) &&
            (identical(other.comment_count, comment_count) ||
                other.comment_count == comment_count) &&
            (identical(other.created_at, created_at) ||
                other.created_at == created_at) &&
            (identical(other.repost_status, repost_status) ||
                other.repost_status == repost_status) &&
            (identical(other.repost_id, repost_id) ||
                other.repost_id == repost_id) &&
            (identical(other.repost_user_id, repost_user_id) ||
                other.repost_user_id == repost_user_id) &&
            (identical(other.repost_user_name, repost_user_name) ||
                other.repost_user_name == repost_user_name) &&
            (identical(other.repost_date, repost_date) ||
                other.repost_date == repost_date) &&
            (identical(other.repost_comment, repost_comment) ||
                other.repost_comment == repost_comment) &&
            (identical(other.isExpanded, isExpanded) ||
                other.isExpanded == isExpanded));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hashAll([
    runtimeType,
    id,
    user_id,
    name,
    story_post_image,
    location,
    company_name,
    description,
    role,
    user_name,
    profile_image,
    is_like,
    save_status,
    like_count,
    comment_count,
    created_at,
    repost_status,
    repost_id,
    repost_user_id,
    repost_user_name,
    repost_date,
    repost_comment,
    isExpanded,
  ]);

  /// Create a copy of StoryPostData
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$StoryPostDataImplCopyWith<_$StoryPostDataImpl> get copyWith =>
      __$$StoryPostDataImplCopyWithImpl<_$StoryPostDataImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$StoryPostDataImplToJson(this);
  }
}

abstract class _StoryPostData implements StoryPostData {
  const factory _StoryPostData({
    final String? id,
    final String? user_id,
    final String? name,
    final String? story_post_image,
    final String? location,
    final String? company_name,
    final String description,
    final String? role,
    final String? user_name,
    final String? profile_image,
    final bool? is_like,
    final bool? save_status,
    final String? like_count,
    final String? comment_count,
    final String created_at,
    final bool? repost_status,
    final String? repost_id,
    final String? repost_user_id,
    final String? repost_user_name,
    final String? repost_date,
    final String? repost_comment,
    final bool isExpanded,
  }) = _$StoryPostDataImpl;

  factory _StoryPostData.fromJson(Map<String, dynamic> json) =
      _$StoryPostDataImpl.fromJson;

  @override
  String? get id;
  @override
  String? get user_id;
  @override
  String? get name;
  @override
  String? get story_post_image;
  @override
  String? get location;
  @override
  String? get company_name;
  @override
  String get description; // non-nullable in Kotlin
  @override
  String? get role;
  @override
  String? get user_name;
  @override
  String? get profile_image;
  @override
  bool? get is_like; // var Boolean?
  @override
  bool? get save_status; // var Boolean?
  @override
  String? get like_count; // var String?
  @override
  String? get comment_count; // var String?
  @override
  String get created_at; // non-nullable in Kotlin
  @override
  bool? get repost_status;
  @override
  String? get repost_id;
  @override
  String? get repost_user_id;
  @override
  String? get repost_user_name;
  @override
  String? get repost_date;
  @override
  String? get repost_comment; // UI-state field — var isExpanded: Boolean = false
  @override
  bool get isExpanded;

  /// Create a copy of StoryPostData
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$StoryPostDataImplCopyWith<_$StoryPostDataImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

StoryPostRequestBody _$StoryPostRequestBodyFromJson(Map<String, dynamic> json) {
  return _StoryPostRequestBody.fromJson(json);
}

/// @nodoc
mixin _$StoryPostRequestBody {
  String get token => throw _privateConstructorUsedError;
  String get user_id => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  String get location => throw _privateConstructorUsedError;
  String get company_name => throw _privateConstructorUsedError;
  String get role => throw _privateConstructorUsedError;
  String get description => throw _privateConstructorUsedError;
  String get story_post_image => throw _privateConstructorUsedError;

  /// Serializes this StoryPostRequestBody to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of StoryPostRequestBody
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $StoryPostRequestBodyCopyWith<StoryPostRequestBody> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $StoryPostRequestBodyCopyWith<$Res> {
  factory $StoryPostRequestBodyCopyWith(
    StoryPostRequestBody value,
    $Res Function(StoryPostRequestBody) then,
  ) = _$StoryPostRequestBodyCopyWithImpl<$Res, StoryPostRequestBody>;
  @useResult
  $Res call({
    String token,
    String user_id,
    String name,
    String location,
    String company_name,
    String role,
    String description,
    String story_post_image,
  });
}

/// @nodoc
class _$StoryPostRequestBodyCopyWithImpl<
  $Res,
  $Val extends StoryPostRequestBody
>
    implements $StoryPostRequestBodyCopyWith<$Res> {
  _$StoryPostRequestBodyCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of StoryPostRequestBody
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? token = null,
    Object? user_id = null,
    Object? name = null,
    Object? location = null,
    Object? company_name = null,
    Object? role = null,
    Object? description = null,
    Object? story_post_image = null,
  }) {
    return _then(
      _value.copyWith(
            token: null == token
                ? _value.token
                : token // ignore: cast_nullable_to_non_nullable
                      as String,
            user_id: null == user_id
                ? _value.user_id
                : user_id // ignore: cast_nullable_to_non_nullable
                      as String,
            name: null == name
                ? _value.name
                : name // ignore: cast_nullable_to_non_nullable
                      as String,
            location: null == location
                ? _value.location
                : location // ignore: cast_nullable_to_non_nullable
                      as String,
            company_name: null == company_name
                ? _value.company_name
                : company_name // ignore: cast_nullable_to_non_nullable
                      as String,
            role: null == role
                ? _value.role
                : role // ignore: cast_nullable_to_non_nullable
                      as String,
            description: null == description
                ? _value.description
                : description // ignore: cast_nullable_to_non_nullable
                      as String,
            story_post_image: null == story_post_image
                ? _value.story_post_image
                : story_post_image // ignore: cast_nullable_to_non_nullable
                      as String,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$StoryPostRequestBodyImplCopyWith<$Res>
    implements $StoryPostRequestBodyCopyWith<$Res> {
  factory _$$StoryPostRequestBodyImplCopyWith(
    _$StoryPostRequestBodyImpl value,
    $Res Function(_$StoryPostRequestBodyImpl) then,
  ) = __$$StoryPostRequestBodyImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String token,
    String user_id,
    String name,
    String location,
    String company_name,
    String role,
    String description,
    String story_post_image,
  });
}

/// @nodoc
class __$$StoryPostRequestBodyImplCopyWithImpl<$Res>
    extends _$StoryPostRequestBodyCopyWithImpl<$Res, _$StoryPostRequestBodyImpl>
    implements _$$StoryPostRequestBodyImplCopyWith<$Res> {
  __$$StoryPostRequestBodyImplCopyWithImpl(
    _$StoryPostRequestBodyImpl _value,
    $Res Function(_$StoryPostRequestBodyImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of StoryPostRequestBody
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? token = null,
    Object? user_id = null,
    Object? name = null,
    Object? location = null,
    Object? company_name = null,
    Object? role = null,
    Object? description = null,
    Object? story_post_image = null,
  }) {
    return _then(
      _$StoryPostRequestBodyImpl(
        token: null == token
            ? _value.token
            : token // ignore: cast_nullable_to_non_nullable
                  as String,
        user_id: null == user_id
            ? _value.user_id
            : user_id // ignore: cast_nullable_to_non_nullable
                  as String,
        name: null == name
            ? _value.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String,
        location: null == location
            ? _value.location
            : location // ignore: cast_nullable_to_non_nullable
                  as String,
        company_name: null == company_name
            ? _value.company_name
            : company_name // ignore: cast_nullable_to_non_nullable
                  as String,
        role: null == role
            ? _value.role
            : role // ignore: cast_nullable_to_non_nullable
                  as String,
        description: null == description
            ? _value.description
            : description // ignore: cast_nullable_to_non_nullable
                  as String,
        story_post_image: null == story_post_image
            ? _value.story_post_image
            : story_post_image // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$StoryPostRequestBodyImpl implements _StoryPostRequestBody {
  const _$StoryPostRequestBodyImpl({
    this.token = '',
    this.user_id = '',
    this.name = '',
    this.location = '',
    this.company_name = '',
    this.role = '',
    this.description = '',
    this.story_post_image = '',
  });

  factory _$StoryPostRequestBodyImpl.fromJson(Map<String, dynamic> json) =>
      _$$StoryPostRequestBodyImplFromJson(json);

  @override
  @JsonKey()
  final String token;
  @override
  @JsonKey()
  final String user_id;
  @override
  @JsonKey()
  final String name;
  @override
  @JsonKey()
  final String location;
  @override
  @JsonKey()
  final String company_name;
  @override
  @JsonKey()
  final String role;
  @override
  @JsonKey()
  final String description;
  @override
  @JsonKey()
  final String story_post_image;

  @override
  String toString() {
    return 'StoryPostRequestBody(token: $token, user_id: $user_id, name: $name, location: $location, company_name: $company_name, role: $role, description: $description, story_post_image: $story_post_image)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$StoryPostRequestBodyImpl &&
            (identical(other.token, token) || other.token == token) &&
            (identical(other.user_id, user_id) || other.user_id == user_id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.location, location) ||
                other.location == location) &&
            (identical(other.company_name, company_name) ||
                other.company_name == company_name) &&
            (identical(other.role, role) || other.role == role) &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.story_post_image, story_post_image) ||
                other.story_post_image == story_post_image));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    token,
    user_id,
    name,
    location,
    company_name,
    role,
    description,
    story_post_image,
  );

  /// Create a copy of StoryPostRequestBody
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$StoryPostRequestBodyImplCopyWith<_$StoryPostRequestBodyImpl>
  get copyWith =>
      __$$StoryPostRequestBodyImplCopyWithImpl<_$StoryPostRequestBodyImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$StoryPostRequestBodyImplToJson(this);
  }
}

abstract class _StoryPostRequestBody implements StoryPostRequestBody {
  const factory _StoryPostRequestBody({
    final String token,
    final String user_id,
    final String name,
    final String location,
    final String company_name,
    final String role,
    final String description,
    final String story_post_image,
  }) = _$StoryPostRequestBodyImpl;

  factory _StoryPostRequestBody.fromJson(Map<String, dynamic> json) =
      _$StoryPostRequestBodyImpl.fromJson;

  @override
  String get token;
  @override
  String get user_id;
  @override
  String get name;
  @override
  String get location;
  @override
  String get company_name;
  @override
  String get role;
  @override
  String get description;
  @override
  String get story_post_image;

  /// Create a copy of StoryPostRequestBody
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$StoryPostRequestBodyImplCopyWith<_$StoryPostRequestBodyImpl>
  get copyWith => throw _privateConstructorUsedError;
}

CommentResponse _$CommentResponseFromJson(Map<String, dynamic> json) {
  return _CommentResponse.fromJson(json);
}

/// @nodoc
mixin _$CommentResponse {
  int get code => throw _privateConstructorUsedError;
  String get status => throw _privateConstructorUsedError;
  List<Comment> get data => throw _privateConstructorUsedError;
  String get message => throw _privateConstructorUsedError;

  /// Serializes this CommentResponse to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of CommentResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $CommentResponseCopyWith<CommentResponse> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CommentResponseCopyWith<$Res> {
  factory $CommentResponseCopyWith(
    CommentResponse value,
    $Res Function(CommentResponse) then,
  ) = _$CommentResponseCopyWithImpl<$Res, CommentResponse>;
  @useResult
  $Res call({int code, String status, List<Comment> data, String message});
}

/// @nodoc
class _$CommentResponseCopyWithImpl<$Res, $Val extends CommentResponse>
    implements $CommentResponseCopyWith<$Res> {
  _$CommentResponseCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of CommentResponse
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
                      as List<Comment>,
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
abstract class _$$CommentResponseImplCopyWith<$Res>
    implements $CommentResponseCopyWith<$Res> {
  factory _$$CommentResponseImplCopyWith(
    _$CommentResponseImpl value,
    $Res Function(_$CommentResponseImpl) then,
  ) = __$$CommentResponseImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({int code, String status, List<Comment> data, String message});
}

/// @nodoc
class __$$CommentResponseImplCopyWithImpl<$Res>
    extends _$CommentResponseCopyWithImpl<$Res, _$CommentResponseImpl>
    implements _$$CommentResponseImplCopyWith<$Res> {
  __$$CommentResponseImplCopyWithImpl(
    _$CommentResponseImpl _value,
    $Res Function(_$CommentResponseImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of CommentResponse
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
      _$CommentResponseImpl(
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
                  as List<Comment>,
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
class _$CommentResponseImpl implements _CommentResponse {
  const _$CommentResponseImpl({
    this.code = 0,
    this.status = '',
    final List<Comment> data = const [],
    this.message = '',
  }) : _data = data;

  factory _$CommentResponseImpl.fromJson(Map<String, dynamic> json) =>
      _$$CommentResponseImplFromJson(json);

  @override
  @JsonKey()
  final int code;
  @override
  @JsonKey()
  final String status;
  final List<Comment> _data;
  @override
  @JsonKey()
  List<Comment> get data {
    if (_data is EqualUnmodifiableListView) return _data;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_data);
  }

  @override
  @JsonKey()
  final String message;

  @override
  String toString() {
    return 'CommentResponse(code: $code, status: $status, data: $data, message: $message)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CommentResponseImpl &&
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

  /// Create a copy of CommentResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$CommentResponseImplCopyWith<_$CommentResponseImpl> get copyWith =>
      __$$CommentResponseImplCopyWithImpl<_$CommentResponseImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$CommentResponseImplToJson(this);
  }
}

abstract class _CommentResponse implements CommentResponse {
  const factory _CommentResponse({
    final int code,
    final String status,
    final List<Comment> data,
    final String message,
  }) = _$CommentResponseImpl;

  factory _CommentResponse.fromJson(Map<String, dynamic> json) =
      _$CommentResponseImpl.fromJson;

  @override
  int get code;
  @override
  String get status;
  @override
  List<Comment> get data;
  @override
  String get message;

  /// Create a copy of CommentResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$CommentResponseImplCopyWith<_$CommentResponseImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

Comment _$CommentFromJson(Map<String, dynamic> json) {
  return _Comment.fromJson(json);
}

/// @nodoc
mixin _$Comment {
  String get id => throw _privateConstructorUsedError;
  String get commented_user_profile_image => throw _privateConstructorUsedError;
  String get story_post_user_id => throw _privateConstructorUsedError;
  String get story_post_id => throw _privateConstructorUsedError;
  String get comment => throw _privateConstructorUsedError;
  String get parent_comment_id => throw _privateConstructorUsedError;
  String get commented_user_name => throw _privateConstructorUsedError;
  String get story_post_name => throw _privateConstructorUsedError;
  String get story_post_added_by =>
      throw _privateConstructorUsedError; // Commented-out alternative (kept for reference):
  // bool is_like,
  String get is_like =>
      throw _privateConstructorUsedError; // active — String not Boolean
  String get like_count => throw _privateConstructorUsedError;
  String get comment_time => throw _privateConstructorUsedError;
  String get reply_count => throw _privateConstructorUsedError;
  String get repost_id => throw _privateConstructorUsedError;
  List<Reply> get replies => throw _privateConstructorUsedError;

  /// Serializes this Comment to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of Comment
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $CommentCopyWith<Comment> get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CommentCopyWith<$Res> {
  factory $CommentCopyWith(Comment value, $Res Function(Comment) then) =
      _$CommentCopyWithImpl<$Res, Comment>;
  @useResult
  $Res call({
    String id,
    String commented_user_profile_image,
    String story_post_user_id,
    String story_post_id,
    String comment,
    String parent_comment_id,
    String commented_user_name,
    String story_post_name,
    String story_post_added_by,
    String is_like,
    String like_count,
    String comment_time,
    String reply_count,
    String repost_id,
    List<Reply> replies,
  });
}

/// @nodoc
class _$CommentCopyWithImpl<$Res, $Val extends Comment>
    implements $CommentCopyWith<$Res> {
  _$CommentCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of Comment
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? commented_user_profile_image = null,
    Object? story_post_user_id = null,
    Object? story_post_id = null,
    Object? comment = null,
    Object? parent_comment_id = null,
    Object? commented_user_name = null,
    Object? story_post_name = null,
    Object? story_post_added_by = null,
    Object? is_like = null,
    Object? like_count = null,
    Object? comment_time = null,
    Object? reply_count = null,
    Object? repost_id = null,
    Object? replies = null,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as String,
            commented_user_profile_image: null == commented_user_profile_image
                ? _value.commented_user_profile_image
                : commented_user_profile_image // ignore: cast_nullable_to_non_nullable
                      as String,
            story_post_user_id: null == story_post_user_id
                ? _value.story_post_user_id
                : story_post_user_id // ignore: cast_nullable_to_non_nullable
                      as String,
            story_post_id: null == story_post_id
                ? _value.story_post_id
                : story_post_id // ignore: cast_nullable_to_non_nullable
                      as String,
            comment: null == comment
                ? _value.comment
                : comment // ignore: cast_nullable_to_non_nullable
                      as String,
            parent_comment_id: null == parent_comment_id
                ? _value.parent_comment_id
                : parent_comment_id // ignore: cast_nullable_to_non_nullable
                      as String,
            commented_user_name: null == commented_user_name
                ? _value.commented_user_name
                : commented_user_name // ignore: cast_nullable_to_non_nullable
                      as String,
            story_post_name: null == story_post_name
                ? _value.story_post_name
                : story_post_name // ignore: cast_nullable_to_non_nullable
                      as String,
            story_post_added_by: null == story_post_added_by
                ? _value.story_post_added_by
                : story_post_added_by // ignore: cast_nullable_to_non_nullable
                      as String,
            is_like: null == is_like
                ? _value.is_like
                : is_like // ignore: cast_nullable_to_non_nullable
                      as String,
            like_count: null == like_count
                ? _value.like_count
                : like_count // ignore: cast_nullable_to_non_nullable
                      as String,
            comment_time: null == comment_time
                ? _value.comment_time
                : comment_time // ignore: cast_nullable_to_non_nullable
                      as String,
            reply_count: null == reply_count
                ? _value.reply_count
                : reply_count // ignore: cast_nullable_to_non_nullable
                      as String,
            repost_id: null == repost_id
                ? _value.repost_id
                : repost_id // ignore: cast_nullable_to_non_nullable
                      as String,
            replies: null == replies
                ? _value.replies
                : replies // ignore: cast_nullable_to_non_nullable
                      as List<Reply>,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$CommentImplCopyWith<$Res> implements $CommentCopyWith<$Res> {
  factory _$$CommentImplCopyWith(
    _$CommentImpl value,
    $Res Function(_$CommentImpl) then,
  ) = __$$CommentImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    String commented_user_profile_image,
    String story_post_user_id,
    String story_post_id,
    String comment,
    String parent_comment_id,
    String commented_user_name,
    String story_post_name,
    String story_post_added_by,
    String is_like,
    String like_count,
    String comment_time,
    String reply_count,
    String repost_id,
    List<Reply> replies,
  });
}

/// @nodoc
class __$$CommentImplCopyWithImpl<$Res>
    extends _$CommentCopyWithImpl<$Res, _$CommentImpl>
    implements _$$CommentImplCopyWith<$Res> {
  __$$CommentImplCopyWithImpl(
    _$CommentImpl _value,
    $Res Function(_$CommentImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of Comment
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? commented_user_profile_image = null,
    Object? story_post_user_id = null,
    Object? story_post_id = null,
    Object? comment = null,
    Object? parent_comment_id = null,
    Object? commented_user_name = null,
    Object? story_post_name = null,
    Object? story_post_added_by = null,
    Object? is_like = null,
    Object? like_count = null,
    Object? comment_time = null,
    Object? reply_count = null,
    Object? repost_id = null,
    Object? replies = null,
  }) {
    return _then(
      _$CommentImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        commented_user_profile_image: null == commented_user_profile_image
            ? _value.commented_user_profile_image
            : commented_user_profile_image // ignore: cast_nullable_to_non_nullable
                  as String,
        story_post_user_id: null == story_post_user_id
            ? _value.story_post_user_id
            : story_post_user_id // ignore: cast_nullable_to_non_nullable
                  as String,
        story_post_id: null == story_post_id
            ? _value.story_post_id
            : story_post_id // ignore: cast_nullable_to_non_nullable
                  as String,
        comment: null == comment
            ? _value.comment
            : comment // ignore: cast_nullable_to_non_nullable
                  as String,
        parent_comment_id: null == parent_comment_id
            ? _value.parent_comment_id
            : parent_comment_id // ignore: cast_nullable_to_non_nullable
                  as String,
        commented_user_name: null == commented_user_name
            ? _value.commented_user_name
            : commented_user_name // ignore: cast_nullable_to_non_nullable
                  as String,
        story_post_name: null == story_post_name
            ? _value.story_post_name
            : story_post_name // ignore: cast_nullable_to_non_nullable
                  as String,
        story_post_added_by: null == story_post_added_by
            ? _value.story_post_added_by
            : story_post_added_by // ignore: cast_nullable_to_non_nullable
                  as String,
        is_like: null == is_like
            ? _value.is_like
            : is_like // ignore: cast_nullable_to_non_nullable
                  as String,
        like_count: null == like_count
            ? _value.like_count
            : like_count // ignore: cast_nullable_to_non_nullable
                  as String,
        comment_time: null == comment_time
            ? _value.comment_time
            : comment_time // ignore: cast_nullable_to_non_nullable
                  as String,
        reply_count: null == reply_count
            ? _value.reply_count
            : reply_count // ignore: cast_nullable_to_non_nullable
                  as String,
        repost_id: null == repost_id
            ? _value.repost_id
            : repost_id // ignore: cast_nullable_to_non_nullable
                  as String,
        replies: null == replies
            ? _value._replies
            : replies // ignore: cast_nullable_to_non_nullable
                  as List<Reply>,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$CommentImpl implements _Comment {
  const _$CommentImpl({
    this.id = '',
    this.commented_user_profile_image = '',
    this.story_post_user_id = '',
    this.story_post_id = '',
    this.comment = '',
    this.parent_comment_id = '',
    this.commented_user_name = '',
    this.story_post_name = '',
    this.story_post_added_by = '',
    this.is_like = '',
    this.like_count = '',
    this.comment_time = '',
    this.reply_count = '',
    this.repost_id = '',
    final List<Reply> replies = const [],
  }) : _replies = replies;

  factory _$CommentImpl.fromJson(Map<String, dynamic> json) =>
      _$$CommentImplFromJson(json);

  @override
  @JsonKey()
  final String id;
  @override
  @JsonKey()
  final String commented_user_profile_image;
  @override
  @JsonKey()
  final String story_post_user_id;
  @override
  @JsonKey()
  final String story_post_id;
  @override
  @JsonKey()
  final String comment;
  @override
  @JsonKey()
  final String parent_comment_id;
  @override
  @JsonKey()
  final String commented_user_name;
  @override
  @JsonKey()
  final String story_post_name;
  @override
  @JsonKey()
  final String story_post_added_by;
  // Commented-out alternative (kept for reference):
  // bool is_like,
  @override
  @JsonKey()
  final String is_like;
  // active — String not Boolean
  @override
  @JsonKey()
  final String like_count;
  @override
  @JsonKey()
  final String comment_time;
  @override
  @JsonKey()
  final String reply_count;
  @override
  @JsonKey()
  final String repost_id;
  final List<Reply> _replies;
  @override
  @JsonKey()
  List<Reply> get replies {
    if (_replies is EqualUnmodifiableListView) return _replies;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_replies);
  }

  @override
  String toString() {
    return 'Comment(id: $id, commented_user_profile_image: $commented_user_profile_image, story_post_user_id: $story_post_user_id, story_post_id: $story_post_id, comment: $comment, parent_comment_id: $parent_comment_id, commented_user_name: $commented_user_name, story_post_name: $story_post_name, story_post_added_by: $story_post_added_by, is_like: $is_like, like_count: $like_count, comment_time: $comment_time, reply_count: $reply_count, repost_id: $repost_id, replies: $replies)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CommentImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(
                  other.commented_user_profile_image,
                  commented_user_profile_image,
                ) ||
                other.commented_user_profile_image ==
                    commented_user_profile_image) &&
            (identical(other.story_post_user_id, story_post_user_id) ||
                other.story_post_user_id == story_post_user_id) &&
            (identical(other.story_post_id, story_post_id) ||
                other.story_post_id == story_post_id) &&
            (identical(other.comment, comment) || other.comment == comment) &&
            (identical(other.parent_comment_id, parent_comment_id) ||
                other.parent_comment_id == parent_comment_id) &&
            (identical(other.commented_user_name, commented_user_name) ||
                other.commented_user_name == commented_user_name) &&
            (identical(other.story_post_name, story_post_name) ||
                other.story_post_name == story_post_name) &&
            (identical(other.story_post_added_by, story_post_added_by) ||
                other.story_post_added_by == story_post_added_by) &&
            (identical(other.is_like, is_like) || other.is_like == is_like) &&
            (identical(other.like_count, like_count) ||
                other.like_count == like_count) &&
            (identical(other.comment_time, comment_time) ||
                other.comment_time == comment_time) &&
            (identical(other.reply_count, reply_count) ||
                other.reply_count == reply_count) &&
            (identical(other.repost_id, repost_id) ||
                other.repost_id == repost_id) &&
            const DeepCollectionEquality().equals(other._replies, _replies));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    commented_user_profile_image,
    story_post_user_id,
    story_post_id,
    comment,
    parent_comment_id,
    commented_user_name,
    story_post_name,
    story_post_added_by,
    is_like,
    like_count,
    comment_time,
    reply_count,
    repost_id,
    const DeepCollectionEquality().hash(_replies),
  );

  /// Create a copy of Comment
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$CommentImplCopyWith<_$CommentImpl> get copyWith =>
      __$$CommentImplCopyWithImpl<_$CommentImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$CommentImplToJson(this);
  }
}

abstract class _Comment implements Comment {
  const factory _Comment({
    final String id,
    final String commented_user_profile_image,
    final String story_post_user_id,
    final String story_post_id,
    final String comment,
    final String parent_comment_id,
    final String commented_user_name,
    final String story_post_name,
    final String story_post_added_by,
    final String is_like,
    final String like_count,
    final String comment_time,
    final String reply_count,
    final String repost_id,
    final List<Reply> replies,
  }) = _$CommentImpl;

  factory _Comment.fromJson(Map<String, dynamic> json) = _$CommentImpl.fromJson;

  @override
  String get id;
  @override
  String get commented_user_profile_image;
  @override
  String get story_post_user_id;
  @override
  String get story_post_id;
  @override
  String get comment;
  @override
  String get parent_comment_id;
  @override
  String get commented_user_name;
  @override
  String get story_post_name;
  @override
  String get story_post_added_by; // Commented-out alternative (kept for reference):
  // bool is_like,
  @override
  String get is_like; // active — String not Boolean
  @override
  String get like_count;
  @override
  String get comment_time;
  @override
  String get reply_count;
  @override
  String get repost_id;
  @override
  List<Reply> get replies;

  /// Create a copy of Comment
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$CommentImplCopyWith<_$CommentImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

Reply _$ReplyFromJson(Map<String, dynamic> json) {
  return _Reply.fromJson(json);
}

/// @nodoc
mixin _$Reply {
  String get id => throw _privateConstructorUsedError;
  String get story_post_user_id => throw _privateConstructorUsedError;
  String get story_post_id => throw _privateConstructorUsedError;
  String get comment => throw _privateConstructorUsedError;
  String get reply_time => throw _privateConstructorUsedError;
  String get parent_comment_id => throw _privateConstructorUsedError;
  String get commented_user_name => throw _privateConstructorUsedError;
  String get story_post_name => throw _privateConstructorUsedError;
  String get story_post_added_by => throw _privateConstructorUsedError;

  /// Serializes this Reply to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of Reply
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ReplyCopyWith<Reply> get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ReplyCopyWith<$Res> {
  factory $ReplyCopyWith(Reply value, $Res Function(Reply) then) =
      _$ReplyCopyWithImpl<$Res, Reply>;
  @useResult
  $Res call({
    String id,
    String story_post_user_id,
    String story_post_id,
    String comment,
    String reply_time,
    String parent_comment_id,
    String commented_user_name,
    String story_post_name,
    String story_post_added_by,
  });
}

/// @nodoc
class _$ReplyCopyWithImpl<$Res, $Val extends Reply>
    implements $ReplyCopyWith<$Res> {
  _$ReplyCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of Reply
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? story_post_user_id = null,
    Object? story_post_id = null,
    Object? comment = null,
    Object? reply_time = null,
    Object? parent_comment_id = null,
    Object? commented_user_name = null,
    Object? story_post_name = null,
    Object? story_post_added_by = null,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as String,
            story_post_user_id: null == story_post_user_id
                ? _value.story_post_user_id
                : story_post_user_id // ignore: cast_nullable_to_non_nullable
                      as String,
            story_post_id: null == story_post_id
                ? _value.story_post_id
                : story_post_id // ignore: cast_nullable_to_non_nullable
                      as String,
            comment: null == comment
                ? _value.comment
                : comment // ignore: cast_nullable_to_non_nullable
                      as String,
            reply_time: null == reply_time
                ? _value.reply_time
                : reply_time // ignore: cast_nullable_to_non_nullable
                      as String,
            parent_comment_id: null == parent_comment_id
                ? _value.parent_comment_id
                : parent_comment_id // ignore: cast_nullable_to_non_nullable
                      as String,
            commented_user_name: null == commented_user_name
                ? _value.commented_user_name
                : commented_user_name // ignore: cast_nullable_to_non_nullable
                      as String,
            story_post_name: null == story_post_name
                ? _value.story_post_name
                : story_post_name // ignore: cast_nullable_to_non_nullable
                      as String,
            story_post_added_by: null == story_post_added_by
                ? _value.story_post_added_by
                : story_post_added_by // ignore: cast_nullable_to_non_nullable
                      as String,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$ReplyImplCopyWith<$Res> implements $ReplyCopyWith<$Res> {
  factory _$$ReplyImplCopyWith(
    _$ReplyImpl value,
    $Res Function(_$ReplyImpl) then,
  ) = __$$ReplyImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    String story_post_user_id,
    String story_post_id,
    String comment,
    String reply_time,
    String parent_comment_id,
    String commented_user_name,
    String story_post_name,
    String story_post_added_by,
  });
}

/// @nodoc
class __$$ReplyImplCopyWithImpl<$Res>
    extends _$ReplyCopyWithImpl<$Res, _$ReplyImpl>
    implements _$$ReplyImplCopyWith<$Res> {
  __$$ReplyImplCopyWithImpl(
    _$ReplyImpl _value,
    $Res Function(_$ReplyImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of Reply
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? story_post_user_id = null,
    Object? story_post_id = null,
    Object? comment = null,
    Object? reply_time = null,
    Object? parent_comment_id = null,
    Object? commented_user_name = null,
    Object? story_post_name = null,
    Object? story_post_added_by = null,
  }) {
    return _then(
      _$ReplyImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        story_post_user_id: null == story_post_user_id
            ? _value.story_post_user_id
            : story_post_user_id // ignore: cast_nullable_to_non_nullable
                  as String,
        story_post_id: null == story_post_id
            ? _value.story_post_id
            : story_post_id // ignore: cast_nullable_to_non_nullable
                  as String,
        comment: null == comment
            ? _value.comment
            : comment // ignore: cast_nullable_to_non_nullable
                  as String,
        reply_time: null == reply_time
            ? _value.reply_time
            : reply_time // ignore: cast_nullable_to_non_nullable
                  as String,
        parent_comment_id: null == parent_comment_id
            ? _value.parent_comment_id
            : parent_comment_id // ignore: cast_nullable_to_non_nullable
                  as String,
        commented_user_name: null == commented_user_name
            ? _value.commented_user_name
            : commented_user_name // ignore: cast_nullable_to_non_nullable
                  as String,
        story_post_name: null == story_post_name
            ? _value.story_post_name
            : story_post_name // ignore: cast_nullable_to_non_nullable
                  as String,
        story_post_added_by: null == story_post_added_by
            ? _value.story_post_added_by
            : story_post_added_by // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$ReplyImpl implements _Reply {
  const _$ReplyImpl({
    this.id = '',
    this.story_post_user_id = '',
    this.story_post_id = '',
    this.comment = '',
    this.reply_time = '',
    this.parent_comment_id = '',
    this.commented_user_name = '',
    this.story_post_name = '',
    this.story_post_added_by = '',
  });

  factory _$ReplyImpl.fromJson(Map<String, dynamic> json) =>
      _$$ReplyImplFromJson(json);

  @override
  @JsonKey()
  final String id;
  @override
  @JsonKey()
  final String story_post_user_id;
  @override
  @JsonKey()
  final String story_post_id;
  @override
  @JsonKey()
  final String comment;
  @override
  @JsonKey()
  final String reply_time;
  @override
  @JsonKey()
  final String parent_comment_id;
  @override
  @JsonKey()
  final String commented_user_name;
  @override
  @JsonKey()
  final String story_post_name;
  @override
  @JsonKey()
  final String story_post_added_by;

  @override
  String toString() {
    return 'Reply(id: $id, story_post_user_id: $story_post_user_id, story_post_id: $story_post_id, comment: $comment, reply_time: $reply_time, parent_comment_id: $parent_comment_id, commented_user_name: $commented_user_name, story_post_name: $story_post_name, story_post_added_by: $story_post_added_by)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ReplyImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.story_post_user_id, story_post_user_id) ||
                other.story_post_user_id == story_post_user_id) &&
            (identical(other.story_post_id, story_post_id) ||
                other.story_post_id == story_post_id) &&
            (identical(other.comment, comment) || other.comment == comment) &&
            (identical(other.reply_time, reply_time) ||
                other.reply_time == reply_time) &&
            (identical(other.parent_comment_id, parent_comment_id) ||
                other.parent_comment_id == parent_comment_id) &&
            (identical(other.commented_user_name, commented_user_name) ||
                other.commented_user_name == commented_user_name) &&
            (identical(other.story_post_name, story_post_name) ||
                other.story_post_name == story_post_name) &&
            (identical(other.story_post_added_by, story_post_added_by) ||
                other.story_post_added_by == story_post_added_by));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    story_post_user_id,
    story_post_id,
    comment,
    reply_time,
    parent_comment_id,
    commented_user_name,
    story_post_name,
    story_post_added_by,
  );

  /// Create a copy of Reply
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ReplyImplCopyWith<_$ReplyImpl> get copyWith =>
      __$$ReplyImplCopyWithImpl<_$ReplyImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ReplyImplToJson(this);
  }
}

abstract class _Reply implements Reply {
  const factory _Reply({
    final String id,
    final String story_post_user_id,
    final String story_post_id,
    final String comment,
    final String reply_time,
    final String parent_comment_id,
    final String commented_user_name,
    final String story_post_name,
    final String story_post_added_by,
  }) = _$ReplyImpl;

  factory _Reply.fromJson(Map<String, dynamic> json) = _$ReplyImpl.fromJson;

  @override
  String get id;
  @override
  String get story_post_user_id;
  @override
  String get story_post_id;
  @override
  String get comment;
  @override
  String get reply_time;
  @override
  String get parent_comment_id;
  @override
  String get commented_user_name;
  @override
  String get story_post_name;
  @override
  String get story_post_added_by;

  /// Create a copy of Reply
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ReplyImplCopyWith<_$ReplyImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
