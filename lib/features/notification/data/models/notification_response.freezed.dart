// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'notification_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

NotificationResponse _$NotificationResponseFromJson(Map<String, dynamic> json) {
  return _NotificationResponse.fromJson(json);
}

/// @nodoc
mixin _$NotificationResponse {
  bool get status => throw _privateConstructorUsedError;
  String get message => throw _privateConstructorUsedError;
  String get code => throw _privateConstructorUsedError;
  int get count => throw _privateConstructorUsedError;
  List<NotificationData> get data => throw _privateConstructorUsedError;

  /// Serializes this NotificationResponse to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of NotificationResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $NotificationResponseCopyWith<NotificationResponse> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $NotificationResponseCopyWith<$Res> {
  factory $NotificationResponseCopyWith(
    NotificationResponse value,
    $Res Function(NotificationResponse) then,
  ) = _$NotificationResponseCopyWithImpl<$Res, NotificationResponse>;
  @useResult
  $Res call({
    bool status,
    String message,
    String code,
    int count,
    List<NotificationData> data,
  });
}

/// @nodoc
class _$NotificationResponseCopyWithImpl<
  $Res,
  $Val extends NotificationResponse
>
    implements $NotificationResponseCopyWith<$Res> {
  _$NotificationResponseCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of NotificationResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? status = null,
    Object? message = null,
    Object? code = null,
    Object? count = null,
    Object? data = null,
  }) {
    return _then(
      _value.copyWith(
            status: null == status
                ? _value.status
                : status // ignore: cast_nullable_to_non_nullable
                      as bool,
            message: null == message
                ? _value.message
                : message // ignore: cast_nullable_to_non_nullable
                      as String,
            code: null == code
                ? _value.code
                : code // ignore: cast_nullable_to_non_nullable
                      as String,
            count: null == count
                ? _value.count
                : count // ignore: cast_nullable_to_non_nullable
                      as int,
            data: null == data
                ? _value.data
                : data // ignore: cast_nullable_to_non_nullable
                      as List<NotificationData>,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$NotificationResponseImplCopyWith<$Res>
    implements $NotificationResponseCopyWith<$Res> {
  factory _$$NotificationResponseImplCopyWith(
    _$NotificationResponseImpl value,
    $Res Function(_$NotificationResponseImpl) then,
  ) = __$$NotificationResponseImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    bool status,
    String message,
    String code,
    int count,
    List<NotificationData> data,
  });
}

/// @nodoc
class __$$NotificationResponseImplCopyWithImpl<$Res>
    extends _$NotificationResponseCopyWithImpl<$Res, _$NotificationResponseImpl>
    implements _$$NotificationResponseImplCopyWith<$Res> {
  __$$NotificationResponseImplCopyWithImpl(
    _$NotificationResponseImpl _value,
    $Res Function(_$NotificationResponseImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of NotificationResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? status = null,
    Object? message = null,
    Object? code = null,
    Object? count = null,
    Object? data = null,
  }) {
    return _then(
      _$NotificationResponseImpl(
        status: null == status
            ? _value.status
            : status // ignore: cast_nullable_to_non_nullable
                  as bool,
        message: null == message
            ? _value.message
            : message // ignore: cast_nullable_to_non_nullable
                  as String,
        code: null == code
            ? _value.code
            : code // ignore: cast_nullable_to_non_nullable
                  as String,
        count: null == count
            ? _value.count
            : count // ignore: cast_nullable_to_non_nullable
                  as int,
        data: null == data
            ? _value._data
            : data // ignore: cast_nullable_to_non_nullable
                  as List<NotificationData>,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$NotificationResponseImpl implements _NotificationResponse {
  const _$NotificationResponseImpl({
    this.status = false,
    this.message = '',
    this.code = '',
    this.count = 0,
    final List<NotificationData> data = const [],
  }) : _data = data;

  factory _$NotificationResponseImpl.fromJson(Map<String, dynamic> json) =>
      _$$NotificationResponseImplFromJson(json);

  @override
  @JsonKey()
  final bool status;
  @override
  @JsonKey()
  final String message;
  @override
  @JsonKey()
  final String code;
  @override
  @JsonKey()
  final int count;
  final List<NotificationData> _data;
  @override
  @JsonKey()
  List<NotificationData> get data {
    if (_data is EqualUnmodifiableListView) return _data;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_data);
  }

  @override
  String toString() {
    return 'NotificationResponse(status: $status, message: $message, code: $code, count: $count, data: $data)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$NotificationResponseImpl &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.message, message) || other.message == message) &&
            (identical(other.code, code) || other.code == code) &&
            (identical(other.count, count) || other.count == count) &&
            const DeepCollectionEquality().equals(other._data, _data));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    status,
    message,
    code,
    count,
    const DeepCollectionEquality().hash(_data),
  );

  /// Create a copy of NotificationResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$NotificationResponseImplCopyWith<_$NotificationResponseImpl>
  get copyWith =>
      __$$NotificationResponseImplCopyWithImpl<_$NotificationResponseImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$NotificationResponseImplToJson(this);
  }
}

abstract class _NotificationResponse implements NotificationResponse {
  const factory _NotificationResponse({
    final bool status,
    final String message,
    final String code,
    final int count,
    final List<NotificationData> data,
  }) = _$NotificationResponseImpl;

  factory _NotificationResponse.fromJson(Map<String, dynamic> json) =
      _$NotificationResponseImpl.fromJson;

  @override
  bool get status;
  @override
  String get message;
  @override
  String get code;
  @override
  int get count;
  @override
  List<NotificationData> get data;

  /// Create a copy of NotificationResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$NotificationResponseImplCopyWith<_$NotificationResponseImpl>
  get copyWith => throw _privateConstructorUsedError;
}

NotificationData _$NotificationDataFromJson(Map<String, dynamic> json) {
  return _NotificationData.fromJson(json);
}

/// @nodoc
mixin _$NotificationData {
  String get user_id => throw _privateConstructorUsedError;
  String get id => throw _privateConstructorUsedError;
  String get jobId => throw _privateConstructorUsedError;
  String get job_id => throw _privateConstructorUsedError;
  String get title => throw _privateConstructorUsedError;
  String get message => throw _privateConstructorUsedError;
  String get notification_type => throw _privateConstructorUsedError;
  String get is_read => throw _privateConstructorUsedError;
  String get latitude => throw _privateConstructorUsedError;
  String get created_at => throw _privateConstructorUsedError;
  String get receiver_id => throw _privateConstructorUsedError;
  String get sender_id => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  String get profile_image => throw _privateConstructorUsedError;
  String get version_code => throw _privateConstructorUsedError;
  String get challenge_type => throw _privateConstructorUsedError;
  String get challenge_type_id => throw _privateConstructorUsedError;
  String get challenge_id => throw _privateConstructorUsedError;
  String get apply_challenge_id => throw _privateConstructorUsedError;
  String get community_id => throw _privateConstructorUsedError;
  String get sub_community_id => throw _privateConstructorUsedError;
  String get current_status => throw _privateConstructorUsedError;
  String get action => throw _privateConstructorUsedError;
  String get question => throw _privateConstructorUsedError;
  String get question_id => throw _privateConstructorUsedError;

  /// Serializes this NotificationData to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of NotificationData
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $NotificationDataCopyWith<NotificationData> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $NotificationDataCopyWith<$Res> {
  factory $NotificationDataCopyWith(
    NotificationData value,
    $Res Function(NotificationData) then,
  ) = _$NotificationDataCopyWithImpl<$Res, NotificationData>;
  @useResult
  $Res call({
    String user_id,
    String id,
    String jobId,
    String job_id,
    String title,
    String message,
    String notification_type,
    String is_read,
    String latitude,
    String created_at,
    String receiver_id,
    String sender_id,
    String name,
    String profile_image,
    String version_code,
    String challenge_type,
    String challenge_type_id,
    String challenge_id,
    String apply_challenge_id,
    String community_id,
    String sub_community_id,
    String current_status,
    String action,
    String question,
    String question_id,
  });
}

/// @nodoc
class _$NotificationDataCopyWithImpl<$Res, $Val extends NotificationData>
    implements $NotificationDataCopyWith<$Res> {
  _$NotificationDataCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of NotificationData
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? user_id = null,
    Object? id = null,
    Object? jobId = null,
    Object? job_id = null,
    Object? title = null,
    Object? message = null,
    Object? notification_type = null,
    Object? is_read = null,
    Object? latitude = null,
    Object? created_at = null,
    Object? receiver_id = null,
    Object? sender_id = null,
    Object? name = null,
    Object? profile_image = null,
    Object? version_code = null,
    Object? challenge_type = null,
    Object? challenge_type_id = null,
    Object? challenge_id = null,
    Object? apply_challenge_id = null,
    Object? community_id = null,
    Object? sub_community_id = null,
    Object? current_status = null,
    Object? action = null,
    Object? question = null,
    Object? question_id = null,
  }) {
    return _then(
      _value.copyWith(
            user_id: null == user_id
                ? _value.user_id
                : user_id // ignore: cast_nullable_to_non_nullable
                      as String,
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as String,
            jobId: null == jobId
                ? _value.jobId
                : jobId // ignore: cast_nullable_to_non_nullable
                      as String,
            job_id: null == job_id
                ? _value.job_id
                : job_id // ignore: cast_nullable_to_non_nullable
                      as String,
            title: null == title
                ? _value.title
                : title // ignore: cast_nullable_to_non_nullable
                      as String,
            message: null == message
                ? _value.message
                : message // ignore: cast_nullable_to_non_nullable
                      as String,
            notification_type: null == notification_type
                ? _value.notification_type
                : notification_type // ignore: cast_nullable_to_non_nullable
                      as String,
            is_read: null == is_read
                ? _value.is_read
                : is_read // ignore: cast_nullable_to_non_nullable
                      as String,
            latitude: null == latitude
                ? _value.latitude
                : latitude // ignore: cast_nullable_to_non_nullable
                      as String,
            created_at: null == created_at
                ? _value.created_at
                : created_at // ignore: cast_nullable_to_non_nullable
                      as String,
            receiver_id: null == receiver_id
                ? _value.receiver_id
                : receiver_id // ignore: cast_nullable_to_non_nullable
                      as String,
            sender_id: null == sender_id
                ? _value.sender_id
                : sender_id // ignore: cast_nullable_to_non_nullable
                      as String,
            name: null == name
                ? _value.name
                : name // ignore: cast_nullable_to_non_nullable
                      as String,
            profile_image: null == profile_image
                ? _value.profile_image
                : profile_image // ignore: cast_nullable_to_non_nullable
                      as String,
            version_code: null == version_code
                ? _value.version_code
                : version_code // ignore: cast_nullable_to_non_nullable
                      as String,
            challenge_type: null == challenge_type
                ? _value.challenge_type
                : challenge_type // ignore: cast_nullable_to_non_nullable
                      as String,
            challenge_type_id: null == challenge_type_id
                ? _value.challenge_type_id
                : challenge_type_id // ignore: cast_nullable_to_non_nullable
                      as String,
            challenge_id: null == challenge_id
                ? _value.challenge_id
                : challenge_id // ignore: cast_nullable_to_non_nullable
                      as String,
            apply_challenge_id: null == apply_challenge_id
                ? _value.apply_challenge_id
                : apply_challenge_id // ignore: cast_nullable_to_non_nullable
                      as String,
            community_id: null == community_id
                ? _value.community_id
                : community_id // ignore: cast_nullable_to_non_nullable
                      as String,
            sub_community_id: null == sub_community_id
                ? _value.sub_community_id
                : sub_community_id // ignore: cast_nullable_to_non_nullable
                      as String,
            current_status: null == current_status
                ? _value.current_status
                : current_status // ignore: cast_nullable_to_non_nullable
                      as String,
            action: null == action
                ? _value.action
                : action // ignore: cast_nullable_to_non_nullable
                      as String,
            question: null == question
                ? _value.question
                : question // ignore: cast_nullable_to_non_nullable
                      as String,
            question_id: null == question_id
                ? _value.question_id
                : question_id // ignore: cast_nullable_to_non_nullable
                      as String,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$NotificationDataImplCopyWith<$Res>
    implements $NotificationDataCopyWith<$Res> {
  factory _$$NotificationDataImplCopyWith(
    _$NotificationDataImpl value,
    $Res Function(_$NotificationDataImpl) then,
  ) = __$$NotificationDataImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String user_id,
    String id,
    String jobId,
    String job_id,
    String title,
    String message,
    String notification_type,
    String is_read,
    String latitude,
    String created_at,
    String receiver_id,
    String sender_id,
    String name,
    String profile_image,
    String version_code,
    String challenge_type,
    String challenge_type_id,
    String challenge_id,
    String apply_challenge_id,
    String community_id,
    String sub_community_id,
    String current_status,
    String action,
    String question,
    String question_id,
  });
}

/// @nodoc
class __$$NotificationDataImplCopyWithImpl<$Res>
    extends _$NotificationDataCopyWithImpl<$Res, _$NotificationDataImpl>
    implements _$$NotificationDataImplCopyWith<$Res> {
  __$$NotificationDataImplCopyWithImpl(
    _$NotificationDataImpl _value,
    $Res Function(_$NotificationDataImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of NotificationData
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? user_id = null,
    Object? id = null,
    Object? jobId = null,
    Object? job_id = null,
    Object? title = null,
    Object? message = null,
    Object? notification_type = null,
    Object? is_read = null,
    Object? latitude = null,
    Object? created_at = null,
    Object? receiver_id = null,
    Object? sender_id = null,
    Object? name = null,
    Object? profile_image = null,
    Object? version_code = null,
    Object? challenge_type = null,
    Object? challenge_type_id = null,
    Object? challenge_id = null,
    Object? apply_challenge_id = null,
    Object? community_id = null,
    Object? sub_community_id = null,
    Object? current_status = null,
    Object? action = null,
    Object? question = null,
    Object? question_id = null,
  }) {
    return _then(
      _$NotificationDataImpl(
        user_id: null == user_id
            ? _value.user_id
            : user_id // ignore: cast_nullable_to_non_nullable
                  as String,
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        jobId: null == jobId
            ? _value.jobId
            : jobId // ignore: cast_nullable_to_non_nullable
                  as String,
        job_id: null == job_id
            ? _value.job_id
            : job_id // ignore: cast_nullable_to_non_nullable
                  as String,
        title: null == title
            ? _value.title
            : title // ignore: cast_nullable_to_non_nullable
                  as String,
        message: null == message
            ? _value.message
            : message // ignore: cast_nullable_to_non_nullable
                  as String,
        notification_type: null == notification_type
            ? _value.notification_type
            : notification_type // ignore: cast_nullable_to_non_nullable
                  as String,
        is_read: null == is_read
            ? _value.is_read
            : is_read // ignore: cast_nullable_to_non_nullable
                  as String,
        latitude: null == latitude
            ? _value.latitude
            : latitude // ignore: cast_nullable_to_non_nullable
                  as String,
        created_at: null == created_at
            ? _value.created_at
            : created_at // ignore: cast_nullable_to_non_nullable
                  as String,
        receiver_id: null == receiver_id
            ? _value.receiver_id
            : receiver_id // ignore: cast_nullable_to_non_nullable
                  as String,
        sender_id: null == sender_id
            ? _value.sender_id
            : sender_id // ignore: cast_nullable_to_non_nullable
                  as String,
        name: null == name
            ? _value.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String,
        profile_image: null == profile_image
            ? _value.profile_image
            : profile_image // ignore: cast_nullable_to_non_nullable
                  as String,
        version_code: null == version_code
            ? _value.version_code
            : version_code // ignore: cast_nullable_to_non_nullable
                  as String,
        challenge_type: null == challenge_type
            ? _value.challenge_type
            : challenge_type // ignore: cast_nullable_to_non_nullable
                  as String,
        challenge_type_id: null == challenge_type_id
            ? _value.challenge_type_id
            : challenge_type_id // ignore: cast_nullable_to_non_nullable
                  as String,
        challenge_id: null == challenge_id
            ? _value.challenge_id
            : challenge_id // ignore: cast_nullable_to_non_nullable
                  as String,
        apply_challenge_id: null == apply_challenge_id
            ? _value.apply_challenge_id
            : apply_challenge_id // ignore: cast_nullable_to_non_nullable
                  as String,
        community_id: null == community_id
            ? _value.community_id
            : community_id // ignore: cast_nullable_to_non_nullable
                  as String,
        sub_community_id: null == sub_community_id
            ? _value.sub_community_id
            : sub_community_id // ignore: cast_nullable_to_non_nullable
                  as String,
        current_status: null == current_status
            ? _value.current_status
            : current_status // ignore: cast_nullable_to_non_nullable
                  as String,
        action: null == action
            ? _value.action
            : action // ignore: cast_nullable_to_non_nullable
                  as String,
        question: null == question
            ? _value.question
            : question // ignore: cast_nullable_to_non_nullable
                  as String,
        question_id: null == question_id
            ? _value.question_id
            : question_id // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$NotificationDataImpl implements _NotificationData {
  const _$NotificationDataImpl({
    this.user_id = '',
    this.id = '',
    this.jobId = '',
    this.job_id = '',
    this.title = '',
    this.message = '',
    this.notification_type = '',
    this.is_read = '',
    this.latitude = '',
    this.created_at = '',
    this.receiver_id = '',
    this.sender_id = '',
    this.name = '',
    this.profile_image = '',
    this.version_code = '',
    this.challenge_type = '',
    this.challenge_type_id = '',
    this.challenge_id = '',
    this.apply_challenge_id = '',
    this.community_id = '',
    this.sub_community_id = '',
    this.current_status = '',
    this.action = '',
    this.question = '',
    this.question_id = '',
  });

  factory _$NotificationDataImpl.fromJson(Map<String, dynamic> json) =>
      _$$NotificationDataImplFromJson(json);

  @override
  @JsonKey()
  final String user_id;
  @override
  @JsonKey()
  final String id;
  @override
  @JsonKey()
  final String jobId;
  @override
  @JsonKey()
  final String job_id;
  @override
  @JsonKey()
  final String title;
  @override
  @JsonKey()
  final String message;
  @override
  @JsonKey()
  final String notification_type;
  @override
  @JsonKey()
  final String is_read;
  @override
  @JsonKey()
  final String latitude;
  @override
  @JsonKey()
  final String created_at;
  @override
  @JsonKey()
  final String receiver_id;
  @override
  @JsonKey()
  final String sender_id;
  @override
  @JsonKey()
  final String name;
  @override
  @JsonKey()
  final String profile_image;
  @override
  @JsonKey()
  final String version_code;
  @override
  @JsonKey()
  final String challenge_type;
  @override
  @JsonKey()
  final String challenge_type_id;
  @override
  @JsonKey()
  final String challenge_id;
  @override
  @JsonKey()
  final String apply_challenge_id;
  @override
  @JsonKey()
  final String community_id;
  @override
  @JsonKey()
  final String sub_community_id;
  @override
  @JsonKey()
  final String current_status;
  @override
  @JsonKey()
  final String action;
  @override
  @JsonKey()
  final String question;
  @override
  @JsonKey()
  final String question_id;

  @override
  String toString() {
    return 'NotificationData(user_id: $user_id, id: $id, jobId: $jobId, job_id: $job_id, title: $title, message: $message, notification_type: $notification_type, is_read: $is_read, latitude: $latitude, created_at: $created_at, receiver_id: $receiver_id, sender_id: $sender_id, name: $name, profile_image: $profile_image, version_code: $version_code, challenge_type: $challenge_type, challenge_type_id: $challenge_type_id, challenge_id: $challenge_id, apply_challenge_id: $apply_challenge_id, community_id: $community_id, sub_community_id: $sub_community_id, current_status: $current_status, action: $action, question: $question, question_id: $question_id)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$NotificationDataImpl &&
            (identical(other.user_id, user_id) || other.user_id == user_id) &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.jobId, jobId) || other.jobId == jobId) &&
            (identical(other.job_id, job_id) || other.job_id == job_id) &&
            (identical(other.title, title) || other.title == title) &&
            (identical(other.message, message) || other.message == message) &&
            (identical(other.notification_type, notification_type) ||
                other.notification_type == notification_type) &&
            (identical(other.is_read, is_read) || other.is_read == is_read) &&
            (identical(other.latitude, latitude) ||
                other.latitude == latitude) &&
            (identical(other.created_at, created_at) ||
                other.created_at == created_at) &&
            (identical(other.receiver_id, receiver_id) ||
                other.receiver_id == receiver_id) &&
            (identical(other.sender_id, sender_id) ||
                other.sender_id == sender_id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.profile_image, profile_image) ||
                other.profile_image == profile_image) &&
            (identical(other.version_code, version_code) ||
                other.version_code == version_code) &&
            (identical(other.challenge_type, challenge_type) ||
                other.challenge_type == challenge_type) &&
            (identical(other.challenge_type_id, challenge_type_id) ||
                other.challenge_type_id == challenge_type_id) &&
            (identical(other.challenge_id, challenge_id) ||
                other.challenge_id == challenge_id) &&
            (identical(other.apply_challenge_id, apply_challenge_id) ||
                other.apply_challenge_id == apply_challenge_id) &&
            (identical(other.community_id, community_id) ||
                other.community_id == community_id) &&
            (identical(other.sub_community_id, sub_community_id) ||
                other.sub_community_id == sub_community_id) &&
            (identical(other.current_status, current_status) ||
                other.current_status == current_status) &&
            (identical(other.action, action) || other.action == action) &&
            (identical(other.question, question) ||
                other.question == question) &&
            (identical(other.question_id, question_id) ||
                other.question_id == question_id));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hashAll([
    runtimeType,
    user_id,
    id,
    jobId,
    job_id,
    title,
    message,
    notification_type,
    is_read,
    latitude,
    created_at,
    receiver_id,
    sender_id,
    name,
    profile_image,
    version_code,
    challenge_type,
    challenge_type_id,
    challenge_id,
    apply_challenge_id,
    community_id,
    sub_community_id,
    current_status,
    action,
    question,
    question_id,
  ]);

  /// Create a copy of NotificationData
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$NotificationDataImplCopyWith<_$NotificationDataImpl> get copyWith =>
      __$$NotificationDataImplCopyWithImpl<_$NotificationDataImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$NotificationDataImplToJson(this);
  }
}

abstract class _NotificationData implements NotificationData {
  const factory _NotificationData({
    final String user_id,
    final String id,
    final String jobId,
    final String job_id,
    final String title,
    final String message,
    final String notification_type,
    final String is_read,
    final String latitude,
    final String created_at,
    final String receiver_id,
    final String sender_id,
    final String name,
    final String profile_image,
    final String version_code,
    final String challenge_type,
    final String challenge_type_id,
    final String challenge_id,
    final String apply_challenge_id,
    final String community_id,
    final String sub_community_id,
    final String current_status,
    final String action,
    final String question,
    final String question_id,
  }) = _$NotificationDataImpl;

  factory _NotificationData.fromJson(Map<String, dynamic> json) =
      _$NotificationDataImpl.fromJson;

  @override
  String get user_id;
  @override
  String get id;
  @override
  String get jobId;
  @override
  String get job_id;
  @override
  String get title;
  @override
  String get message;
  @override
  String get notification_type;
  @override
  String get is_read;
  @override
  String get latitude;
  @override
  String get created_at;
  @override
  String get receiver_id;
  @override
  String get sender_id;
  @override
  String get name;
  @override
  String get profile_image;
  @override
  String get version_code;
  @override
  String get challenge_type;
  @override
  String get challenge_type_id;
  @override
  String get challenge_id;
  @override
  String get apply_challenge_id;
  @override
  String get community_id;
  @override
  String get sub_community_id;
  @override
  String get current_status;
  @override
  String get action;
  @override
  String get question;
  @override
  String get question_id;

  /// Create a copy of NotificationData
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$NotificationDataImplCopyWith<_$NotificationDataImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
