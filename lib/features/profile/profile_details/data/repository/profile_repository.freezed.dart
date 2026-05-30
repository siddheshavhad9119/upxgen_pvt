// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'profile_repository.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

StoryPostData _$StoryPostDataFromJson(Map<String, dynamic> json) {
  return _StoryPostData.fromJson(json);
}

/// @nodoc
mixin _$StoryPostData {
  @JsonKey(fromJson: _toStr)
  String get id => throw _privateConstructorUsedError;
  @JsonKey(name: 'user_id', fromJson: _toStr)
  String get user_id => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _toStr)
  String get user_name => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _toStr)
  String get profile_image => throw _privateConstructorUsedError;
  @JsonKey(name: 'description', fromJson: _toStr)
  String get post_description => throw _privateConstructorUsedError;
  @JsonKey(name: 'story_post_image', fromJson: _toStr)
  String get post_image => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _toStr)
  String get post_video => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _toStr)
  String get like_count => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _toStr)
  String get comment_count => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _toBool)
  bool get is_like => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _toBoolNull)
  bool? get save_status => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _toStrNull)
  String? get repost_id => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _toBool)
  bool get repost_status => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _toStr)
  String get created_at => throw _privateConstructorUsedError;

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
    @JsonKey(fromJson: _toStr) String id,
    @JsonKey(name: 'user_id', fromJson: _toStr) String user_id,
    @JsonKey(fromJson: _toStr) String user_name,
    @JsonKey(fromJson: _toStr) String profile_image,
    @JsonKey(name: 'description', fromJson: _toStr) String post_description,
    @JsonKey(name: 'story_post_image', fromJson: _toStr) String post_image,
    @JsonKey(fromJson: _toStr) String post_video,
    @JsonKey(fromJson: _toStr) String like_count,
    @JsonKey(fromJson: _toStr) String comment_count,
    @JsonKey(fromJson: _toBool) bool is_like,
    @JsonKey(fromJson: _toBoolNull) bool? save_status,
    @JsonKey(fromJson: _toStrNull) String? repost_id,
    @JsonKey(fromJson: _toBool) bool repost_status,
    @JsonKey(fromJson: _toStr) String created_at,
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
    Object? id = null,
    Object? user_id = null,
    Object? user_name = null,
    Object? profile_image = null,
    Object? post_description = null,
    Object? post_image = null,
    Object? post_video = null,
    Object? like_count = null,
    Object? comment_count = null,
    Object? is_like = null,
    Object? save_status = freezed,
    Object? repost_id = freezed,
    Object? repost_status = null,
    Object? created_at = null,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as String,
            user_id: null == user_id
                ? _value.user_id
                : user_id // ignore: cast_nullable_to_non_nullable
                      as String,
            user_name: null == user_name
                ? _value.user_name
                : user_name // ignore: cast_nullable_to_non_nullable
                      as String,
            profile_image: null == profile_image
                ? _value.profile_image
                : profile_image // ignore: cast_nullable_to_non_nullable
                      as String,
            post_description: null == post_description
                ? _value.post_description
                : post_description // ignore: cast_nullable_to_non_nullable
                      as String,
            post_image: null == post_image
                ? _value.post_image
                : post_image // ignore: cast_nullable_to_non_nullable
                      as String,
            post_video: null == post_video
                ? _value.post_video
                : post_video // ignore: cast_nullable_to_non_nullable
                      as String,
            like_count: null == like_count
                ? _value.like_count
                : like_count // ignore: cast_nullable_to_non_nullable
                      as String,
            comment_count: null == comment_count
                ? _value.comment_count
                : comment_count // ignore: cast_nullable_to_non_nullable
                      as String,
            is_like: null == is_like
                ? _value.is_like
                : is_like // ignore: cast_nullable_to_non_nullable
                      as bool,
            save_status: freezed == save_status
                ? _value.save_status
                : save_status // ignore: cast_nullable_to_non_nullable
                      as bool?,
            repost_id: freezed == repost_id
                ? _value.repost_id
                : repost_id // ignore: cast_nullable_to_non_nullable
                      as String?,
            repost_status: null == repost_status
                ? _value.repost_status
                : repost_status // ignore: cast_nullable_to_non_nullable
                      as bool,
            created_at: null == created_at
                ? _value.created_at
                : created_at // ignore: cast_nullable_to_non_nullable
                      as String,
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
    @JsonKey(fromJson: _toStr) String id,
    @JsonKey(name: 'user_id', fromJson: _toStr) String user_id,
    @JsonKey(fromJson: _toStr) String user_name,
    @JsonKey(fromJson: _toStr) String profile_image,
    @JsonKey(name: 'description', fromJson: _toStr) String post_description,
    @JsonKey(name: 'story_post_image', fromJson: _toStr) String post_image,
    @JsonKey(fromJson: _toStr) String post_video,
    @JsonKey(fromJson: _toStr) String like_count,
    @JsonKey(fromJson: _toStr) String comment_count,
    @JsonKey(fromJson: _toBool) bool is_like,
    @JsonKey(fromJson: _toBoolNull) bool? save_status,
    @JsonKey(fromJson: _toStrNull) String? repost_id,
    @JsonKey(fromJson: _toBool) bool repost_status,
    @JsonKey(fromJson: _toStr) String created_at,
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
    Object? id = null,
    Object? user_id = null,
    Object? user_name = null,
    Object? profile_image = null,
    Object? post_description = null,
    Object? post_image = null,
    Object? post_video = null,
    Object? like_count = null,
    Object? comment_count = null,
    Object? is_like = null,
    Object? save_status = freezed,
    Object? repost_id = freezed,
    Object? repost_status = null,
    Object? created_at = null,
  }) {
    return _then(
      _$StoryPostDataImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        user_id: null == user_id
            ? _value.user_id
            : user_id // ignore: cast_nullable_to_non_nullable
                  as String,
        user_name: null == user_name
            ? _value.user_name
            : user_name // ignore: cast_nullable_to_non_nullable
                  as String,
        profile_image: null == profile_image
            ? _value.profile_image
            : profile_image // ignore: cast_nullable_to_non_nullable
                  as String,
        post_description: null == post_description
            ? _value.post_description
            : post_description // ignore: cast_nullable_to_non_nullable
                  as String,
        post_image: null == post_image
            ? _value.post_image
            : post_image // ignore: cast_nullable_to_non_nullable
                  as String,
        post_video: null == post_video
            ? _value.post_video
            : post_video // ignore: cast_nullable_to_non_nullable
                  as String,
        like_count: null == like_count
            ? _value.like_count
            : like_count // ignore: cast_nullable_to_non_nullable
                  as String,
        comment_count: null == comment_count
            ? _value.comment_count
            : comment_count // ignore: cast_nullable_to_non_nullable
                  as String,
        is_like: null == is_like
            ? _value.is_like
            : is_like // ignore: cast_nullable_to_non_nullable
                  as bool,
        save_status: freezed == save_status
            ? _value.save_status
            : save_status // ignore: cast_nullable_to_non_nullable
                  as bool?,
        repost_id: freezed == repost_id
            ? _value.repost_id
            : repost_id // ignore: cast_nullable_to_non_nullable
                  as String?,
        repost_status: null == repost_status
            ? _value.repost_status
            : repost_status // ignore: cast_nullable_to_non_nullable
                  as bool,
        created_at: null == created_at
            ? _value.created_at
            : created_at // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$StoryPostDataImpl implements _StoryPostData {
  const _$StoryPostDataImpl({
    @JsonKey(fromJson: _toStr) this.id = '',
    @JsonKey(name: 'user_id', fromJson: _toStr) this.user_id = '',
    @JsonKey(fromJson: _toStr) this.user_name = '',
    @JsonKey(fromJson: _toStr) this.profile_image = '',
    @JsonKey(name: 'description', fromJson: _toStr) this.post_description = '',
    @JsonKey(name: 'story_post_image', fromJson: _toStr) this.post_image = '',
    @JsonKey(fromJson: _toStr) this.post_video = '',
    @JsonKey(fromJson: _toStr) this.like_count = '',
    @JsonKey(fromJson: _toStr) this.comment_count = '',
    @JsonKey(fromJson: _toBool) this.is_like = false,
    @JsonKey(fromJson: _toBoolNull) this.save_status,
    @JsonKey(fromJson: _toStrNull) this.repost_id,
    @JsonKey(fromJson: _toBool) this.repost_status = false,
    @JsonKey(fromJson: _toStr) this.created_at = '',
  });

  factory _$StoryPostDataImpl.fromJson(Map<String, dynamic> json) =>
      _$$StoryPostDataImplFromJson(json);

  @override
  @JsonKey(fromJson: _toStr)
  final String id;
  @override
  @JsonKey(name: 'user_id', fromJson: _toStr)
  final String user_id;
  @override
  @JsonKey(fromJson: _toStr)
  final String user_name;
  @override
  @JsonKey(fromJson: _toStr)
  final String profile_image;
  @override
  @JsonKey(name: 'description', fromJson: _toStr)
  final String post_description;
  @override
  @JsonKey(name: 'story_post_image', fromJson: _toStr)
  final String post_image;
  @override
  @JsonKey(fromJson: _toStr)
  final String post_video;
  @override
  @JsonKey(fromJson: _toStr)
  final String like_count;
  @override
  @JsonKey(fromJson: _toStr)
  final String comment_count;
  @override
  @JsonKey(fromJson: _toBool)
  final bool is_like;
  @override
  @JsonKey(fromJson: _toBoolNull)
  final bool? save_status;
  @override
  @JsonKey(fromJson: _toStrNull)
  final String? repost_id;
  @override
  @JsonKey(fromJson: _toBool)
  final bool repost_status;
  @override
  @JsonKey(fromJson: _toStr)
  final String created_at;

  @override
  String toString() {
    return 'StoryPostData(id: $id, user_id: $user_id, user_name: $user_name, profile_image: $profile_image, post_description: $post_description, post_image: $post_image, post_video: $post_video, like_count: $like_count, comment_count: $comment_count, is_like: $is_like, save_status: $save_status, repost_id: $repost_id, repost_status: $repost_status, created_at: $created_at)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$StoryPostDataImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.user_id, user_id) || other.user_id == user_id) &&
            (identical(other.user_name, user_name) ||
                other.user_name == user_name) &&
            (identical(other.profile_image, profile_image) ||
                other.profile_image == profile_image) &&
            (identical(other.post_description, post_description) ||
                other.post_description == post_description) &&
            (identical(other.post_image, post_image) ||
                other.post_image == post_image) &&
            (identical(other.post_video, post_video) ||
                other.post_video == post_video) &&
            (identical(other.like_count, like_count) ||
                other.like_count == like_count) &&
            (identical(other.comment_count, comment_count) ||
                other.comment_count == comment_count) &&
            (identical(other.is_like, is_like) || other.is_like == is_like) &&
            (identical(other.save_status, save_status) ||
                other.save_status == save_status) &&
            (identical(other.repost_id, repost_id) ||
                other.repost_id == repost_id) &&
            (identical(other.repost_status, repost_status) ||
                other.repost_status == repost_status) &&
            (identical(other.created_at, created_at) ||
                other.created_at == created_at));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    user_id,
    user_name,
    profile_image,
    post_description,
    post_image,
    post_video,
    like_count,
    comment_count,
    is_like,
    save_status,
    repost_id,
    repost_status,
    created_at,
  );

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
    @JsonKey(fromJson: _toStr) final String id,
    @JsonKey(name: 'user_id', fromJson: _toStr) final String user_id,
    @JsonKey(fromJson: _toStr) final String user_name,
    @JsonKey(fromJson: _toStr) final String profile_image,
    @JsonKey(name: 'description', fromJson: _toStr)
    final String post_description,
    @JsonKey(name: 'story_post_image', fromJson: _toStr)
    final String post_image,
    @JsonKey(fromJson: _toStr) final String post_video,
    @JsonKey(fromJson: _toStr) final String like_count,
    @JsonKey(fromJson: _toStr) final String comment_count,
    @JsonKey(fromJson: _toBool) final bool is_like,
    @JsonKey(fromJson: _toBoolNull) final bool? save_status,
    @JsonKey(fromJson: _toStrNull) final String? repost_id,
    @JsonKey(fromJson: _toBool) final bool repost_status,
    @JsonKey(fromJson: _toStr) final String created_at,
  }) = _$StoryPostDataImpl;

  factory _StoryPostData.fromJson(Map<String, dynamic> json) =
      _$StoryPostDataImpl.fromJson;

  @override
  @JsonKey(fromJson: _toStr)
  String get id;
  @override
  @JsonKey(name: 'user_id', fromJson: _toStr)
  String get user_id;
  @override
  @JsonKey(fromJson: _toStr)
  String get user_name;
  @override
  @JsonKey(fromJson: _toStr)
  String get profile_image;
  @override
  @JsonKey(name: 'description', fromJson: _toStr)
  String get post_description;
  @override
  @JsonKey(name: 'story_post_image', fromJson: _toStr)
  String get post_image;
  @override
  @JsonKey(fromJson: _toStr)
  String get post_video;
  @override
  @JsonKey(fromJson: _toStr)
  String get like_count;
  @override
  @JsonKey(fromJson: _toStr)
  String get comment_count;
  @override
  @JsonKey(fromJson: _toBool)
  bool get is_like;
  @override
  @JsonKey(fromJson: _toBoolNull)
  bool? get save_status;
  @override
  @JsonKey(fromJson: _toStrNull)
  String? get repost_id;
  @override
  @JsonKey(fromJson: _toBool)
  bool get repost_status;
  @override
  @JsonKey(fromJson: _toStr)
  String get created_at;

  /// Create a copy of StoryPostData
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$StoryPostDataImplCopyWith<_$StoryPostDataImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

StoryPostResponse _$StoryPostResponseFromJson(Map<String, dynamic> json) {
  return _StoryPostResponse.fromJson(json);
}

/// @nodoc
mixin _$StoryPostResponse {
  @JsonKey(fromJson: _toStr)
  String get code => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _toStr)
  String get status => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _toStr)
  String get message => throw _privateConstructorUsedError;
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
    @JsonKey(fromJson: _toStr) String code,
    @JsonKey(fromJson: _toStr) String status,
    @JsonKey(fromJson: _toStr) String message,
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
    @JsonKey(fromJson: _toStr) String code,
    @JsonKey(fromJson: _toStr) String status,
    @JsonKey(fromJson: _toStr) String message,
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
    @JsonKey(fromJson: _toStr) this.code = '',
    @JsonKey(fromJson: _toStr) this.status = '',
    @JsonKey(fromJson: _toStr) this.message = '',
    final List<StoryPostData> data = const [],
  }) : _data = data;

  factory _$StoryPostResponseImpl.fromJson(Map<String, dynamic> json) =>
      _$$StoryPostResponseImplFromJson(json);

  @override
  @JsonKey(fromJson: _toStr)
  final String code;
  @override
  @JsonKey(fromJson: _toStr)
  final String status;
  @override
  @JsonKey(fromJson: _toStr)
  final String message;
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
    return 'StoryPostResponse(code: $code, status: $status, message: $message, data: $data)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$StoryPostResponseImpl &&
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
    @JsonKey(fromJson: _toStr) final String code,
    @JsonKey(fromJson: _toStr) final String status,
    @JsonKey(fromJson: _toStr) final String message,
    final List<StoryPostData> data,
  }) = _$StoryPostResponseImpl;

  factory _StoryPostResponse.fromJson(Map<String, dynamic> json) =
      _$StoryPostResponseImpl.fromJson;

  @override
  @JsonKey(fromJson: _toStr)
  String get code;
  @override
  @JsonKey(fromJson: _toStr)
  String get status;
  @override
  @JsonKey(fromJson: _toStr)
  String get message;
  @override
  List<StoryPostData> get data;

  /// Create a copy of StoryPostResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$StoryPostResponseImplCopyWith<_$StoryPostResponseImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

NetworkData _$NetworkDataFromJson(Map<String, dynamic> json) {
  return _NetworkData.fromJson(json);
}

/// @nodoc
mixin _$NetworkData {
  @JsonKey(fromJson: _toStrNull)
  String? get network_connection_id => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _toStrNull)
  String? get connected_user_id => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _toStrNull)
  String? get connected_user_name => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _toStrNull)
  String? get connected_user_designation => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _toStrNull)
  String? get connected_user_company_name => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _toStrNull)
  String? get profile_image => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _toStrNull)
  String? get designation => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _toStrNull)
  String? get block_status => throw _privateConstructorUsedError;

  /// Serializes this NetworkData to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of NetworkData
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $NetworkDataCopyWith<NetworkData> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $NetworkDataCopyWith<$Res> {
  factory $NetworkDataCopyWith(
    NetworkData value,
    $Res Function(NetworkData) then,
  ) = _$NetworkDataCopyWithImpl<$Res, NetworkData>;
  @useResult
  $Res call({
    @JsonKey(fromJson: _toStrNull) String? network_connection_id,
    @JsonKey(fromJson: _toStrNull) String? connected_user_id,
    @JsonKey(fromJson: _toStrNull) String? connected_user_name,
    @JsonKey(fromJson: _toStrNull) String? connected_user_designation,
    @JsonKey(fromJson: _toStrNull) String? connected_user_company_name,
    @JsonKey(fromJson: _toStrNull) String? profile_image,
    @JsonKey(fromJson: _toStrNull) String? designation,
    @JsonKey(fromJson: _toStrNull) String? block_status,
  });
}

/// @nodoc
class _$NetworkDataCopyWithImpl<$Res, $Val extends NetworkData>
    implements $NetworkDataCopyWith<$Res> {
  _$NetworkDataCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of NetworkData
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? network_connection_id = freezed,
    Object? connected_user_id = freezed,
    Object? connected_user_name = freezed,
    Object? connected_user_designation = freezed,
    Object? connected_user_company_name = freezed,
    Object? profile_image = freezed,
    Object? designation = freezed,
    Object? block_status = freezed,
  }) {
    return _then(
      _value.copyWith(
            network_connection_id: freezed == network_connection_id
                ? _value.network_connection_id
                : network_connection_id // ignore: cast_nullable_to_non_nullable
                      as String?,
            connected_user_id: freezed == connected_user_id
                ? _value.connected_user_id
                : connected_user_id // ignore: cast_nullable_to_non_nullable
                      as String?,
            connected_user_name: freezed == connected_user_name
                ? _value.connected_user_name
                : connected_user_name // ignore: cast_nullable_to_non_nullable
                      as String?,
            connected_user_designation: freezed == connected_user_designation
                ? _value.connected_user_designation
                : connected_user_designation // ignore: cast_nullable_to_non_nullable
                      as String?,
            connected_user_company_name: freezed == connected_user_company_name
                ? _value.connected_user_company_name
                : connected_user_company_name // ignore: cast_nullable_to_non_nullable
                      as String?,
            profile_image: freezed == profile_image
                ? _value.profile_image
                : profile_image // ignore: cast_nullable_to_non_nullable
                      as String?,
            designation: freezed == designation
                ? _value.designation
                : designation // ignore: cast_nullable_to_non_nullable
                      as String?,
            block_status: freezed == block_status
                ? _value.block_status
                : block_status // ignore: cast_nullable_to_non_nullable
                      as String?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$NetworkDataImplCopyWith<$Res>
    implements $NetworkDataCopyWith<$Res> {
  factory _$$NetworkDataImplCopyWith(
    _$NetworkDataImpl value,
    $Res Function(_$NetworkDataImpl) then,
  ) = __$$NetworkDataImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    @JsonKey(fromJson: _toStrNull) String? network_connection_id,
    @JsonKey(fromJson: _toStrNull) String? connected_user_id,
    @JsonKey(fromJson: _toStrNull) String? connected_user_name,
    @JsonKey(fromJson: _toStrNull) String? connected_user_designation,
    @JsonKey(fromJson: _toStrNull) String? connected_user_company_name,
    @JsonKey(fromJson: _toStrNull) String? profile_image,
    @JsonKey(fromJson: _toStrNull) String? designation,
    @JsonKey(fromJson: _toStrNull) String? block_status,
  });
}

/// @nodoc
class __$$NetworkDataImplCopyWithImpl<$Res>
    extends _$NetworkDataCopyWithImpl<$Res, _$NetworkDataImpl>
    implements _$$NetworkDataImplCopyWith<$Res> {
  __$$NetworkDataImplCopyWithImpl(
    _$NetworkDataImpl _value,
    $Res Function(_$NetworkDataImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of NetworkData
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? network_connection_id = freezed,
    Object? connected_user_id = freezed,
    Object? connected_user_name = freezed,
    Object? connected_user_designation = freezed,
    Object? connected_user_company_name = freezed,
    Object? profile_image = freezed,
    Object? designation = freezed,
    Object? block_status = freezed,
  }) {
    return _then(
      _$NetworkDataImpl(
        network_connection_id: freezed == network_connection_id
            ? _value.network_connection_id
            : network_connection_id // ignore: cast_nullable_to_non_nullable
                  as String?,
        connected_user_id: freezed == connected_user_id
            ? _value.connected_user_id
            : connected_user_id // ignore: cast_nullable_to_non_nullable
                  as String?,
        connected_user_name: freezed == connected_user_name
            ? _value.connected_user_name
            : connected_user_name // ignore: cast_nullable_to_non_nullable
                  as String?,
        connected_user_designation: freezed == connected_user_designation
            ? _value.connected_user_designation
            : connected_user_designation // ignore: cast_nullable_to_non_nullable
                  as String?,
        connected_user_company_name: freezed == connected_user_company_name
            ? _value.connected_user_company_name
            : connected_user_company_name // ignore: cast_nullable_to_non_nullable
                  as String?,
        profile_image: freezed == profile_image
            ? _value.profile_image
            : profile_image // ignore: cast_nullable_to_non_nullable
                  as String?,
        designation: freezed == designation
            ? _value.designation
            : designation // ignore: cast_nullable_to_non_nullable
                  as String?,
        block_status: freezed == block_status
            ? _value.block_status
            : block_status // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$NetworkDataImpl implements _NetworkData {
  const _$NetworkDataImpl({
    @JsonKey(fromJson: _toStrNull) this.network_connection_id,
    @JsonKey(fromJson: _toStrNull) this.connected_user_id,
    @JsonKey(fromJson: _toStrNull) this.connected_user_name,
    @JsonKey(fromJson: _toStrNull) this.connected_user_designation,
    @JsonKey(fromJson: _toStrNull) this.connected_user_company_name,
    @JsonKey(fromJson: _toStrNull) this.profile_image,
    @JsonKey(fromJson: _toStrNull) this.designation,
    @JsonKey(fromJson: _toStrNull) this.block_status,
  });

  factory _$NetworkDataImpl.fromJson(Map<String, dynamic> json) =>
      _$$NetworkDataImplFromJson(json);

  @override
  @JsonKey(fromJson: _toStrNull)
  final String? network_connection_id;
  @override
  @JsonKey(fromJson: _toStrNull)
  final String? connected_user_id;
  @override
  @JsonKey(fromJson: _toStrNull)
  final String? connected_user_name;
  @override
  @JsonKey(fromJson: _toStrNull)
  final String? connected_user_designation;
  @override
  @JsonKey(fromJson: _toStrNull)
  final String? connected_user_company_name;
  @override
  @JsonKey(fromJson: _toStrNull)
  final String? profile_image;
  @override
  @JsonKey(fromJson: _toStrNull)
  final String? designation;
  @override
  @JsonKey(fromJson: _toStrNull)
  final String? block_status;

  @override
  String toString() {
    return 'NetworkData(network_connection_id: $network_connection_id, connected_user_id: $connected_user_id, connected_user_name: $connected_user_name, connected_user_designation: $connected_user_designation, connected_user_company_name: $connected_user_company_name, profile_image: $profile_image, designation: $designation, block_status: $block_status)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$NetworkDataImpl &&
            (identical(other.network_connection_id, network_connection_id) ||
                other.network_connection_id == network_connection_id) &&
            (identical(other.connected_user_id, connected_user_id) ||
                other.connected_user_id == connected_user_id) &&
            (identical(other.connected_user_name, connected_user_name) ||
                other.connected_user_name == connected_user_name) &&
            (identical(
                  other.connected_user_designation,
                  connected_user_designation,
                ) ||
                other.connected_user_designation ==
                    connected_user_designation) &&
            (identical(
                  other.connected_user_company_name,
                  connected_user_company_name,
                ) ||
                other.connected_user_company_name ==
                    connected_user_company_name) &&
            (identical(other.profile_image, profile_image) ||
                other.profile_image == profile_image) &&
            (identical(other.designation, designation) ||
                other.designation == designation) &&
            (identical(other.block_status, block_status) ||
                other.block_status == block_status));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    network_connection_id,
    connected_user_id,
    connected_user_name,
    connected_user_designation,
    connected_user_company_name,
    profile_image,
    designation,
    block_status,
  );

  /// Create a copy of NetworkData
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$NetworkDataImplCopyWith<_$NetworkDataImpl> get copyWith =>
      __$$NetworkDataImplCopyWithImpl<_$NetworkDataImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$NetworkDataImplToJson(this);
  }
}

abstract class _NetworkData implements NetworkData {
  const factory _NetworkData({
    @JsonKey(fromJson: _toStrNull) final String? network_connection_id,
    @JsonKey(fromJson: _toStrNull) final String? connected_user_id,
    @JsonKey(fromJson: _toStrNull) final String? connected_user_name,
    @JsonKey(fromJson: _toStrNull) final String? connected_user_designation,
    @JsonKey(fromJson: _toStrNull) final String? connected_user_company_name,
    @JsonKey(fromJson: _toStrNull) final String? profile_image,
    @JsonKey(fromJson: _toStrNull) final String? designation,
    @JsonKey(fromJson: _toStrNull) final String? block_status,
  }) = _$NetworkDataImpl;

  factory _NetworkData.fromJson(Map<String, dynamic> json) =
      _$NetworkDataImpl.fromJson;

  @override
  @JsonKey(fromJson: _toStrNull)
  String? get network_connection_id;
  @override
  @JsonKey(fromJson: _toStrNull)
  String? get connected_user_id;
  @override
  @JsonKey(fromJson: _toStrNull)
  String? get connected_user_name;
  @override
  @JsonKey(fromJson: _toStrNull)
  String? get connected_user_designation;
  @override
  @JsonKey(fromJson: _toStrNull)
  String? get connected_user_company_name;
  @override
  @JsonKey(fromJson: _toStrNull)
  String? get profile_image;
  @override
  @JsonKey(fromJson: _toStrNull)
  String? get designation;
  @override
  @JsonKey(fromJson: _toStrNull)
  String? get block_status;

  /// Create a copy of NetworkData
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$NetworkDataImplCopyWith<_$NetworkDataImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

NetworkResponse _$NetworkResponseFromJson(Map<String, dynamic> json) {
  return _NetworkResponse.fromJson(json);
}

/// @nodoc
mixin _$NetworkResponse {
  @JsonKey(fromJson: _toStr)
  String get code => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _toStr)
  String get status => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _toStr)
  String get message => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _toStr)
  String get count => throw _privateConstructorUsedError;
  List<NetworkData> get data => throw _privateConstructorUsedError;

  /// Serializes this NetworkResponse to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of NetworkResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $NetworkResponseCopyWith<NetworkResponse> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $NetworkResponseCopyWith<$Res> {
  factory $NetworkResponseCopyWith(
    NetworkResponse value,
    $Res Function(NetworkResponse) then,
  ) = _$NetworkResponseCopyWithImpl<$Res, NetworkResponse>;
  @useResult
  $Res call({
    @JsonKey(fromJson: _toStr) String code,
    @JsonKey(fromJson: _toStr) String status,
    @JsonKey(fromJson: _toStr) String message,
    @JsonKey(fromJson: _toStr) String count,
    List<NetworkData> data,
  });
}

/// @nodoc
class _$NetworkResponseCopyWithImpl<$Res, $Val extends NetworkResponse>
    implements $NetworkResponseCopyWith<$Res> {
  _$NetworkResponseCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of NetworkResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? code = null,
    Object? status = null,
    Object? message = null,
    Object? count = null,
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
            count: null == count
                ? _value.count
                : count // ignore: cast_nullable_to_non_nullable
                      as String,
            data: null == data
                ? _value.data
                : data // ignore: cast_nullable_to_non_nullable
                      as List<NetworkData>,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$NetworkResponseImplCopyWith<$Res>
    implements $NetworkResponseCopyWith<$Res> {
  factory _$$NetworkResponseImplCopyWith(
    _$NetworkResponseImpl value,
    $Res Function(_$NetworkResponseImpl) then,
  ) = __$$NetworkResponseImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    @JsonKey(fromJson: _toStr) String code,
    @JsonKey(fromJson: _toStr) String status,
    @JsonKey(fromJson: _toStr) String message,
    @JsonKey(fromJson: _toStr) String count,
    List<NetworkData> data,
  });
}

/// @nodoc
class __$$NetworkResponseImplCopyWithImpl<$Res>
    extends _$NetworkResponseCopyWithImpl<$Res, _$NetworkResponseImpl>
    implements _$$NetworkResponseImplCopyWith<$Res> {
  __$$NetworkResponseImplCopyWithImpl(
    _$NetworkResponseImpl _value,
    $Res Function(_$NetworkResponseImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of NetworkResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? code = null,
    Object? status = null,
    Object? message = null,
    Object? count = null,
    Object? data = null,
  }) {
    return _then(
      _$NetworkResponseImpl(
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
        count: null == count
            ? _value.count
            : count // ignore: cast_nullable_to_non_nullable
                  as String,
        data: null == data
            ? _value._data
            : data // ignore: cast_nullable_to_non_nullable
                  as List<NetworkData>,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$NetworkResponseImpl implements _NetworkResponse {
  const _$NetworkResponseImpl({
    @JsonKey(fromJson: _toStr) this.code = '',
    @JsonKey(fromJson: _toStr) this.status = '',
    @JsonKey(fromJson: _toStr) this.message = '',
    @JsonKey(fromJson: _toStr) this.count = '',
    final List<NetworkData> data = const [],
  }) : _data = data;

  factory _$NetworkResponseImpl.fromJson(Map<String, dynamic> json) =>
      _$$NetworkResponseImplFromJson(json);

  @override
  @JsonKey(fromJson: _toStr)
  final String code;
  @override
  @JsonKey(fromJson: _toStr)
  final String status;
  @override
  @JsonKey(fromJson: _toStr)
  final String message;
  @override
  @JsonKey(fromJson: _toStr)
  final String count;
  final List<NetworkData> _data;
  @override
  @JsonKey()
  List<NetworkData> get data {
    if (_data is EqualUnmodifiableListView) return _data;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_data);
  }

  @override
  String toString() {
    return 'NetworkResponse(code: $code, status: $status, message: $message, count: $count, data: $data)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$NetworkResponseImpl &&
            (identical(other.code, code) || other.code == code) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.message, message) || other.message == message) &&
            (identical(other.count, count) || other.count == count) &&
            const DeepCollectionEquality().equals(other._data, _data));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    code,
    status,
    message,
    count,
    const DeepCollectionEquality().hash(_data),
  );

  /// Create a copy of NetworkResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$NetworkResponseImplCopyWith<_$NetworkResponseImpl> get copyWith =>
      __$$NetworkResponseImplCopyWithImpl<_$NetworkResponseImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$NetworkResponseImplToJson(this);
  }
}

abstract class _NetworkResponse implements NetworkResponse {
  const factory _NetworkResponse({
    @JsonKey(fromJson: _toStr) final String code,
    @JsonKey(fromJson: _toStr) final String status,
    @JsonKey(fromJson: _toStr) final String message,
    @JsonKey(fromJson: _toStr) final String count,
    final List<NetworkData> data,
  }) = _$NetworkResponseImpl;

  factory _NetworkResponse.fromJson(Map<String, dynamic> json) =
      _$NetworkResponseImpl.fromJson;

  @override
  @JsonKey(fromJson: _toStr)
  String get code;
  @override
  @JsonKey(fromJson: _toStr)
  String get status;
  @override
  @JsonKey(fromJson: _toStr)
  String get message;
  @override
  @JsonKey(fromJson: _toStr)
  String get count;
  @override
  List<NetworkData> get data;

  /// Create a copy of NetworkResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$NetworkResponseImplCopyWith<_$NetworkResponseImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
