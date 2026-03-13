// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'challenge_flow_models.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

ChallengePostedBy _$ChallengePostedByFromJson(Map<String, dynamic> json) {
  return _ChallengePostedBy.fromJson(json);
}

/// @nodoc
mixin _$ChallengePostedBy {
  @JsonKey(name: 'user_id')
  String? get userId => throw _privateConstructorUsedError;
  String? get name => throw _privateConstructorUsedError;
  String? get email => throw _privateConstructorUsedError;
  String? get mobile => throw _privateConstructorUsedError;
  String? get image => throw _privateConstructorUsedError;
  @JsonKey(name: 'average_rating')
  String? get averageRating => throw _privateConstructorUsedError;

  /// Serializes this ChallengePostedBy to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of ChallengePostedBy
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ChallengePostedByCopyWith<ChallengePostedBy> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ChallengePostedByCopyWith<$Res> {
  factory $ChallengePostedByCopyWith(
    ChallengePostedBy value,
    $Res Function(ChallengePostedBy) then,
  ) = _$ChallengePostedByCopyWithImpl<$Res, ChallengePostedBy>;
  @useResult
  $Res call({
    @JsonKey(name: 'user_id') String? userId,
    String? name,
    String? email,
    String? mobile,
    String? image,
    @JsonKey(name: 'average_rating') String? averageRating,
  });
}

/// @nodoc
class _$ChallengePostedByCopyWithImpl<$Res, $Val extends ChallengePostedBy>
    implements $ChallengePostedByCopyWith<$Res> {
  _$ChallengePostedByCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ChallengePostedBy
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? userId = freezed,
    Object? name = freezed,
    Object? email = freezed,
    Object? mobile = freezed,
    Object? image = freezed,
    Object? averageRating = freezed,
  }) {
    return _then(
      _value.copyWith(
            userId: freezed == userId
                ? _value.userId
                : userId // ignore: cast_nullable_to_non_nullable
                      as String?,
            name: freezed == name
                ? _value.name
                : name // ignore: cast_nullable_to_non_nullable
                      as String?,
            email: freezed == email
                ? _value.email
                : email // ignore: cast_nullable_to_non_nullable
                      as String?,
            mobile: freezed == mobile
                ? _value.mobile
                : mobile // ignore: cast_nullable_to_non_nullable
                      as String?,
            image: freezed == image
                ? _value.image
                : image // ignore: cast_nullable_to_non_nullable
                      as String?,
            averageRating: freezed == averageRating
                ? _value.averageRating
                : averageRating // ignore: cast_nullable_to_non_nullable
                      as String?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$ChallengePostedByImplCopyWith<$Res>
    implements $ChallengePostedByCopyWith<$Res> {
  factory _$$ChallengePostedByImplCopyWith(
    _$ChallengePostedByImpl value,
    $Res Function(_$ChallengePostedByImpl) then,
  ) = __$$ChallengePostedByImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    @JsonKey(name: 'user_id') String? userId,
    String? name,
    String? email,
    String? mobile,
    String? image,
    @JsonKey(name: 'average_rating') String? averageRating,
  });
}

/// @nodoc
class __$$ChallengePostedByImplCopyWithImpl<$Res>
    extends _$ChallengePostedByCopyWithImpl<$Res, _$ChallengePostedByImpl>
    implements _$$ChallengePostedByImplCopyWith<$Res> {
  __$$ChallengePostedByImplCopyWithImpl(
    _$ChallengePostedByImpl _value,
    $Res Function(_$ChallengePostedByImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of ChallengePostedBy
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? userId = freezed,
    Object? name = freezed,
    Object? email = freezed,
    Object? mobile = freezed,
    Object? image = freezed,
    Object? averageRating = freezed,
  }) {
    return _then(
      _$ChallengePostedByImpl(
        userId: freezed == userId
            ? _value.userId
            : userId // ignore: cast_nullable_to_non_nullable
                  as String?,
        name: freezed == name
            ? _value.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String?,
        email: freezed == email
            ? _value.email
            : email // ignore: cast_nullable_to_non_nullable
                  as String?,
        mobile: freezed == mobile
            ? _value.mobile
            : mobile // ignore: cast_nullable_to_non_nullable
                  as String?,
        image: freezed == image
            ? _value.image
            : image // ignore: cast_nullable_to_non_nullable
                  as String?,
        averageRating: freezed == averageRating
            ? _value.averageRating
            : averageRating // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$ChallengePostedByImpl implements _ChallengePostedBy {
  const _$ChallengePostedByImpl({
    @JsonKey(name: 'user_id') this.userId,
    this.name,
    this.email,
    this.mobile,
    this.image,
    @JsonKey(name: 'average_rating') this.averageRating,
  });

  factory _$ChallengePostedByImpl.fromJson(Map<String, dynamic> json) =>
      _$$ChallengePostedByImplFromJson(json);

  @override
  @JsonKey(name: 'user_id')
  final String? userId;
  @override
  final String? name;
  @override
  final String? email;
  @override
  final String? mobile;
  @override
  final String? image;
  @override
  @JsonKey(name: 'average_rating')
  final String? averageRating;

  @override
  String toString() {
    return 'ChallengePostedBy(userId: $userId, name: $name, email: $email, mobile: $mobile, image: $image, averageRating: $averageRating)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ChallengePostedByImpl &&
            (identical(other.userId, userId) || other.userId == userId) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.email, email) || other.email == email) &&
            (identical(other.mobile, mobile) || other.mobile == mobile) &&
            (identical(other.image, image) || other.image == image) &&
            (identical(other.averageRating, averageRating) ||
                other.averageRating == averageRating));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    userId,
    name,
    email,
    mobile,
    image,
    averageRating,
  );

  /// Create a copy of ChallengePostedBy
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ChallengePostedByImplCopyWith<_$ChallengePostedByImpl> get copyWith =>
      __$$ChallengePostedByImplCopyWithImpl<_$ChallengePostedByImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$ChallengePostedByImplToJson(this);
  }
}

abstract class _ChallengePostedBy implements ChallengePostedBy {
  const factory _ChallengePostedBy({
    @JsonKey(name: 'user_id') final String? userId,
    final String? name,
    final String? email,
    final String? mobile,
    final String? image,
    @JsonKey(name: 'average_rating') final String? averageRating,
  }) = _$ChallengePostedByImpl;

  factory _ChallengePostedBy.fromJson(Map<String, dynamic> json) =
      _$ChallengePostedByImpl.fromJson;

  @override
  @JsonKey(name: 'user_id')
  String? get userId;
  @override
  String? get name;
  @override
  String? get email;
  @override
  String? get mobile;
  @override
  String? get image;
  @override
  @JsonKey(name: 'average_rating')
  String? get averageRating;

  /// Create a copy of ChallengePostedBy
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ChallengePostedByImplCopyWith<_$ChallengePostedByImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

ChallengeFileDocument _$ChallengeFileDocumentFromJson(
  Map<String, dynamic> json,
) {
  return _ChallengeFileDocument.fromJson(json);
}

/// @nodoc
mixin _$ChallengeFileDocument {
  @JsonKey(name: 'document_id')
  String? get documentId => throw _privateConstructorUsedError;
  @JsonKey(name: 'file_name')
  String? get fileName => throw _privateConstructorUsedError;
  @JsonKey(name: 'file_url')
  String? get fileUrl => throw _privateConstructorUsedError;

  /// Serializes this ChallengeFileDocument to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of ChallengeFileDocument
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ChallengeFileDocumentCopyWith<ChallengeFileDocument> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ChallengeFileDocumentCopyWith<$Res> {
  factory $ChallengeFileDocumentCopyWith(
    ChallengeFileDocument value,
    $Res Function(ChallengeFileDocument) then,
  ) = _$ChallengeFileDocumentCopyWithImpl<$Res, ChallengeFileDocument>;
  @useResult
  $Res call({
    @JsonKey(name: 'document_id') String? documentId,
    @JsonKey(name: 'file_name') String? fileName,
    @JsonKey(name: 'file_url') String? fileUrl,
  });
}

/// @nodoc
class _$ChallengeFileDocumentCopyWithImpl<
  $Res,
  $Val extends ChallengeFileDocument
>
    implements $ChallengeFileDocumentCopyWith<$Res> {
  _$ChallengeFileDocumentCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ChallengeFileDocument
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? documentId = freezed,
    Object? fileName = freezed,
    Object? fileUrl = freezed,
  }) {
    return _then(
      _value.copyWith(
            documentId: freezed == documentId
                ? _value.documentId
                : documentId // ignore: cast_nullable_to_non_nullable
                      as String?,
            fileName: freezed == fileName
                ? _value.fileName
                : fileName // ignore: cast_nullable_to_non_nullable
                      as String?,
            fileUrl: freezed == fileUrl
                ? _value.fileUrl
                : fileUrl // ignore: cast_nullable_to_non_nullable
                      as String?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$ChallengeFileDocumentImplCopyWith<$Res>
    implements $ChallengeFileDocumentCopyWith<$Res> {
  factory _$$ChallengeFileDocumentImplCopyWith(
    _$ChallengeFileDocumentImpl value,
    $Res Function(_$ChallengeFileDocumentImpl) then,
  ) = __$$ChallengeFileDocumentImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    @JsonKey(name: 'document_id') String? documentId,
    @JsonKey(name: 'file_name') String? fileName,
    @JsonKey(name: 'file_url') String? fileUrl,
  });
}

/// @nodoc
class __$$ChallengeFileDocumentImplCopyWithImpl<$Res>
    extends
        _$ChallengeFileDocumentCopyWithImpl<$Res, _$ChallengeFileDocumentImpl>
    implements _$$ChallengeFileDocumentImplCopyWith<$Res> {
  __$$ChallengeFileDocumentImplCopyWithImpl(
    _$ChallengeFileDocumentImpl _value,
    $Res Function(_$ChallengeFileDocumentImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of ChallengeFileDocument
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? documentId = freezed,
    Object? fileName = freezed,
    Object? fileUrl = freezed,
  }) {
    return _then(
      _$ChallengeFileDocumentImpl(
        documentId: freezed == documentId
            ? _value.documentId
            : documentId // ignore: cast_nullable_to_non_nullable
                  as String?,
        fileName: freezed == fileName
            ? _value.fileName
            : fileName // ignore: cast_nullable_to_non_nullable
                  as String?,
        fileUrl: freezed == fileUrl
            ? _value.fileUrl
            : fileUrl // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$ChallengeFileDocumentImpl implements _ChallengeFileDocument {
  const _$ChallengeFileDocumentImpl({
    @JsonKey(name: 'document_id') this.documentId,
    @JsonKey(name: 'file_name') this.fileName,
    @JsonKey(name: 'file_url') this.fileUrl,
  });

  factory _$ChallengeFileDocumentImpl.fromJson(Map<String, dynamic> json) =>
      _$$ChallengeFileDocumentImplFromJson(json);

  @override
  @JsonKey(name: 'document_id')
  final String? documentId;
  @override
  @JsonKey(name: 'file_name')
  final String? fileName;
  @override
  @JsonKey(name: 'file_url')
  final String? fileUrl;

  @override
  String toString() {
    return 'ChallengeFileDocument(documentId: $documentId, fileName: $fileName, fileUrl: $fileUrl)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ChallengeFileDocumentImpl &&
            (identical(other.documentId, documentId) ||
                other.documentId == documentId) &&
            (identical(other.fileName, fileName) ||
                other.fileName == fileName) &&
            (identical(other.fileUrl, fileUrl) || other.fileUrl == fileUrl));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, documentId, fileName, fileUrl);

  /// Create a copy of ChallengeFileDocument
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ChallengeFileDocumentImplCopyWith<_$ChallengeFileDocumentImpl>
  get copyWith =>
      __$$ChallengeFileDocumentImplCopyWithImpl<_$ChallengeFileDocumentImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$ChallengeFileDocumentImplToJson(this);
  }
}

abstract class _ChallengeFileDocument implements ChallengeFileDocument {
  const factory _ChallengeFileDocument({
    @JsonKey(name: 'document_id') final String? documentId,
    @JsonKey(name: 'file_name') final String? fileName,
    @JsonKey(name: 'file_url') final String? fileUrl,
  }) = _$ChallengeFileDocumentImpl;

  factory _ChallengeFileDocument.fromJson(Map<String, dynamic> json) =
      _$ChallengeFileDocumentImpl.fromJson;

  @override
  @JsonKey(name: 'document_id')
  String? get documentId;
  @override
  @JsonKey(name: 'file_name')
  String? get fileName;
  @override
  @JsonKey(name: 'file_url')
  String? get fileUrl;

  /// Create a copy of ChallengeFileDocument
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ChallengeFileDocumentImplCopyWith<_$ChallengeFileDocumentImpl>
  get copyWith => throw _privateConstructorUsedError;
}

ChallengeApplicantDocument _$ChallengeApplicantDocumentFromJson(
  Map<String, dynamic> json,
) {
  return _ChallengeApplicantDocument.fromJson(json);
}

/// @nodoc
mixin _$ChallengeApplicantDocument {
  @JsonKey(name: 'document_id')
  String? get docId => throw _privateConstructorUsedError;
  @JsonKey(name: 'file_name')
  String? get fileName => throw _privateConstructorUsedError;
  @JsonKey(name: 'file_url')
  String? get fileUrl => throw _privateConstructorUsedError;

  /// Serializes this ChallengeApplicantDocument to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of ChallengeApplicantDocument
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ChallengeApplicantDocumentCopyWith<ChallengeApplicantDocument>
  get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ChallengeApplicantDocumentCopyWith<$Res> {
  factory $ChallengeApplicantDocumentCopyWith(
    ChallengeApplicantDocument value,
    $Res Function(ChallengeApplicantDocument) then,
  ) =
      _$ChallengeApplicantDocumentCopyWithImpl<
        $Res,
        ChallengeApplicantDocument
      >;
  @useResult
  $Res call({
    @JsonKey(name: 'document_id') String? docId,
    @JsonKey(name: 'file_name') String? fileName,
    @JsonKey(name: 'file_url') String? fileUrl,
  });
}

/// @nodoc
class _$ChallengeApplicantDocumentCopyWithImpl<
  $Res,
  $Val extends ChallengeApplicantDocument
>
    implements $ChallengeApplicantDocumentCopyWith<$Res> {
  _$ChallengeApplicantDocumentCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ChallengeApplicantDocument
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? docId = freezed,
    Object? fileName = freezed,
    Object? fileUrl = freezed,
  }) {
    return _then(
      _value.copyWith(
            docId: freezed == docId
                ? _value.docId
                : docId // ignore: cast_nullable_to_non_nullable
                      as String?,
            fileName: freezed == fileName
                ? _value.fileName
                : fileName // ignore: cast_nullable_to_non_nullable
                      as String?,
            fileUrl: freezed == fileUrl
                ? _value.fileUrl
                : fileUrl // ignore: cast_nullable_to_non_nullable
                      as String?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$ChallengeApplicantDocumentImplCopyWith<$Res>
    implements $ChallengeApplicantDocumentCopyWith<$Res> {
  factory _$$ChallengeApplicantDocumentImplCopyWith(
    _$ChallengeApplicantDocumentImpl value,
    $Res Function(_$ChallengeApplicantDocumentImpl) then,
  ) = __$$ChallengeApplicantDocumentImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    @JsonKey(name: 'document_id') String? docId,
    @JsonKey(name: 'file_name') String? fileName,
    @JsonKey(name: 'file_url') String? fileUrl,
  });
}

/// @nodoc
class __$$ChallengeApplicantDocumentImplCopyWithImpl<$Res>
    extends
        _$ChallengeApplicantDocumentCopyWithImpl<
          $Res,
          _$ChallengeApplicantDocumentImpl
        >
    implements _$$ChallengeApplicantDocumentImplCopyWith<$Res> {
  __$$ChallengeApplicantDocumentImplCopyWithImpl(
    _$ChallengeApplicantDocumentImpl _value,
    $Res Function(_$ChallengeApplicantDocumentImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of ChallengeApplicantDocument
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? docId = freezed,
    Object? fileName = freezed,
    Object? fileUrl = freezed,
  }) {
    return _then(
      _$ChallengeApplicantDocumentImpl(
        docId: freezed == docId
            ? _value.docId
            : docId // ignore: cast_nullable_to_non_nullable
                  as String?,
        fileName: freezed == fileName
            ? _value.fileName
            : fileName // ignore: cast_nullable_to_non_nullable
                  as String?,
        fileUrl: freezed == fileUrl
            ? _value.fileUrl
            : fileUrl // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$ChallengeApplicantDocumentImpl implements _ChallengeApplicantDocument {
  const _$ChallengeApplicantDocumentImpl({
    @JsonKey(name: 'document_id') this.docId,
    @JsonKey(name: 'file_name') this.fileName,
    @JsonKey(name: 'file_url') this.fileUrl,
  });

  factory _$ChallengeApplicantDocumentImpl.fromJson(
    Map<String, dynamic> json,
  ) => _$$ChallengeApplicantDocumentImplFromJson(json);

  @override
  @JsonKey(name: 'document_id')
  final String? docId;
  @override
  @JsonKey(name: 'file_name')
  final String? fileName;
  @override
  @JsonKey(name: 'file_url')
  final String? fileUrl;

  @override
  String toString() {
    return 'ChallengeApplicantDocument(docId: $docId, fileName: $fileName, fileUrl: $fileUrl)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ChallengeApplicantDocumentImpl &&
            (identical(other.docId, docId) || other.docId == docId) &&
            (identical(other.fileName, fileName) ||
                other.fileName == fileName) &&
            (identical(other.fileUrl, fileUrl) || other.fileUrl == fileUrl));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, docId, fileName, fileUrl);

  /// Create a copy of ChallengeApplicantDocument
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ChallengeApplicantDocumentImplCopyWith<_$ChallengeApplicantDocumentImpl>
  get copyWith =>
      __$$ChallengeApplicantDocumentImplCopyWithImpl<
        _$ChallengeApplicantDocumentImpl
      >(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ChallengeApplicantDocumentImplToJson(this);
  }
}

abstract class _ChallengeApplicantDocument
    implements ChallengeApplicantDocument {
  const factory _ChallengeApplicantDocument({
    @JsonKey(name: 'document_id') final String? docId,
    @JsonKey(name: 'file_name') final String? fileName,
    @JsonKey(name: 'file_url') final String? fileUrl,
  }) = _$ChallengeApplicantDocumentImpl;

  factory _ChallengeApplicantDocument.fromJson(Map<String, dynamic> json) =
      _$ChallengeApplicantDocumentImpl.fromJson;

  @override
  @JsonKey(name: 'document_id')
  String? get docId;
  @override
  @JsonKey(name: 'file_name')
  String? get fileName;
  @override
  @JsonKey(name: 'file_url')
  String? get fileUrl;

  /// Create a copy of ChallengeApplicantDocument
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ChallengeApplicantDocumentImplCopyWith<_$ChallengeApplicantDocumentImpl>
  get copyWith => throw _privateConstructorUsedError;
}

AppliedResponse _$AppliedResponseFromJson(Map<String, dynamic> json) {
  return _AppliedResponse.fromJson(json);
}

/// @nodoc
mixin _$AppliedResponse {
  int? get code => throw _privateConstructorUsedError;
  String? get status => throw _privateConstructorUsedError;
  String? get message => throw _privateConstructorUsedError;
  List<AppliedData> get data => throw _privateConstructorUsedError;

  /// Serializes this AppliedResponse to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of AppliedResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $AppliedResponseCopyWith<AppliedResponse> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $AppliedResponseCopyWith<$Res> {
  factory $AppliedResponseCopyWith(
    AppliedResponse value,
    $Res Function(AppliedResponse) then,
  ) = _$AppliedResponseCopyWithImpl<$Res, AppliedResponse>;
  @useResult
  $Res call({
    int? code,
    String? status,
    String? message,
    List<AppliedData> data,
  });
}

/// @nodoc
class _$AppliedResponseCopyWithImpl<$Res, $Val extends AppliedResponse>
    implements $AppliedResponseCopyWith<$Res> {
  _$AppliedResponseCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of AppliedResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? code = freezed,
    Object? status = freezed,
    Object? message = freezed,
    Object? data = null,
  }) {
    return _then(
      _value.copyWith(
            code: freezed == code
                ? _value.code
                : code // ignore: cast_nullable_to_non_nullable
                      as int?,
            status: freezed == status
                ? _value.status
                : status // ignore: cast_nullable_to_non_nullable
                      as String?,
            message: freezed == message
                ? _value.message
                : message // ignore: cast_nullable_to_non_nullable
                      as String?,
            data: null == data
                ? _value.data
                : data // ignore: cast_nullable_to_non_nullable
                      as List<AppliedData>,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$AppliedResponseImplCopyWith<$Res>
    implements $AppliedResponseCopyWith<$Res> {
  factory _$$AppliedResponseImplCopyWith(
    _$AppliedResponseImpl value,
    $Res Function(_$AppliedResponseImpl) then,
  ) = __$$AppliedResponseImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    int? code,
    String? status,
    String? message,
    List<AppliedData> data,
  });
}

/// @nodoc
class __$$AppliedResponseImplCopyWithImpl<$Res>
    extends _$AppliedResponseCopyWithImpl<$Res, _$AppliedResponseImpl>
    implements _$$AppliedResponseImplCopyWith<$Res> {
  __$$AppliedResponseImplCopyWithImpl(
    _$AppliedResponseImpl _value,
    $Res Function(_$AppliedResponseImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of AppliedResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? code = freezed,
    Object? status = freezed,
    Object? message = freezed,
    Object? data = null,
  }) {
    return _then(
      _$AppliedResponseImpl(
        code: freezed == code
            ? _value.code
            : code // ignore: cast_nullable_to_non_nullable
                  as int?,
        status: freezed == status
            ? _value.status
            : status // ignore: cast_nullable_to_non_nullable
                  as String?,
        message: freezed == message
            ? _value.message
            : message // ignore: cast_nullable_to_non_nullable
                  as String?,
        data: null == data
            ? _value._data
            : data // ignore: cast_nullable_to_non_nullable
                  as List<AppliedData>,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$AppliedResponseImpl implements _AppliedResponse {
  const _$AppliedResponseImpl({
    this.code,
    this.status,
    this.message,
    final List<AppliedData> data = const [],
  }) : _data = data;

  factory _$AppliedResponseImpl.fromJson(Map<String, dynamic> json) =>
      _$$AppliedResponseImplFromJson(json);

  @override
  final int? code;
  @override
  final String? status;
  @override
  final String? message;
  final List<AppliedData> _data;
  @override
  @JsonKey()
  List<AppliedData> get data {
    if (_data is EqualUnmodifiableListView) return _data;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_data);
  }

  @override
  String toString() {
    return 'AppliedResponse(code: $code, status: $status, message: $message, data: $data)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$AppliedResponseImpl &&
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

  /// Create a copy of AppliedResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$AppliedResponseImplCopyWith<_$AppliedResponseImpl> get copyWith =>
      __$$AppliedResponseImplCopyWithImpl<_$AppliedResponseImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$AppliedResponseImplToJson(this);
  }
}

abstract class _AppliedResponse implements AppliedResponse {
  const factory _AppliedResponse({
    final int? code,
    final String? status,
    final String? message,
    final List<AppliedData> data,
  }) = _$AppliedResponseImpl;

  factory _AppliedResponse.fromJson(Map<String, dynamic> json) =
      _$AppliedResponseImpl.fromJson;

  @override
  int? get code;
  @override
  String? get status;
  @override
  String? get message;
  @override
  List<AppliedData> get data;

  /// Create a copy of AppliedResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$AppliedResponseImplCopyWith<_$AppliedResponseImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

AppliedData _$AppliedDataFromJson(Map<String, dynamic> json) {
  return _AppliedData.fromJson(json);
}

/// @nodoc
mixin _$AppliedData {
  @JsonKey(name: 'challenge_id')
  String? get challengeId => throw _privateConstructorUsedError;
  @JsonKey(name: 'challenge_user_id')
  String? get challengeUserId => throw _privateConstructorUsedError;
  @JsonKey(name: 'challenge_user_image')
  String? get challengeUserImage => throw _privateConstructorUsedError;
  @JsonKey(name: 'challenge_user_name')
  String? get challengeUserName => throw _privateConstructorUsedError;
  @JsonKey(name: 'challenge_type')
  String? get challengeType => throw _privateConstructorUsedError;
  @JsonKey(name: 'challenge_type_id')
  String? get challengeTypeId => throw _privateConstructorUsedError;
  @JsonKey(name: 'challenge_title')
  String? get challengeTitle => throw _privateConstructorUsedError;
  @JsonKey(name: 'proposed_problem_statement')
  String? get proposedProblemStatement => throw _privateConstructorUsedError;
  @JsonKey(name: 'proposed_problem_description')
  String? get proposedProblemDescription => throw _privateConstructorUsedError;
  String? get reward => throw _privateConstructorUsedError;
  @JsonKey(name: 'start_date')
  String? get startDate => throw _privateConstructorUsedError;
  @JsonKey(name: 'end_date')
  String? get endDate => throw _privateConstructorUsedError;
  @JsonKey(name: 'apply_date')
  String? get applyDate => throw _privateConstructorUsedError;
  @JsonKey(name: 'edit_status')
  bool? get editStatus => throw _privateConstructorUsedError;
  @JsonKey(name: 'applied_status')
  String? get appliedStatus => throw _privateConstructorUsedError;
  List<ChallengeFileDocument> get documents =>
      throw _privateConstructorUsedError;
  @JsonKey(name: 'challenge_documents')
  List<ChallengeFileDocument> get challengeDocuments =>
      throw _privateConstructorUsedError;
  @JsonKey(name: 'applied_users')
  List<AppliedUser> get appliedUsers => throw _privateConstructorUsedError;
  @JsonKey(name: 'posted_by')
  List<ChallengePostedBy> get postedBy => throw _privateConstructorUsedError;

  /// Serializes this AppliedData to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of AppliedData
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $AppliedDataCopyWith<AppliedData> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $AppliedDataCopyWith<$Res> {
  factory $AppliedDataCopyWith(
    AppliedData value,
    $Res Function(AppliedData) then,
  ) = _$AppliedDataCopyWithImpl<$Res, AppliedData>;
  @useResult
  $Res call({
    @JsonKey(name: 'challenge_id') String? challengeId,
    @JsonKey(name: 'challenge_user_id') String? challengeUserId,
    @JsonKey(name: 'challenge_user_image') String? challengeUserImage,
    @JsonKey(name: 'challenge_user_name') String? challengeUserName,
    @JsonKey(name: 'challenge_type') String? challengeType,
    @JsonKey(name: 'challenge_type_id') String? challengeTypeId,
    @JsonKey(name: 'challenge_title') String? challengeTitle,
    @JsonKey(name: 'proposed_problem_statement')
    String? proposedProblemStatement,
    @JsonKey(name: 'proposed_problem_description')
    String? proposedProblemDescription,
    String? reward,
    @JsonKey(name: 'start_date') String? startDate,
    @JsonKey(name: 'end_date') String? endDate,
    @JsonKey(name: 'apply_date') String? applyDate,
    @JsonKey(name: 'edit_status') bool? editStatus,
    @JsonKey(name: 'applied_status') String? appliedStatus,
    List<ChallengeFileDocument> documents,
    @JsonKey(name: 'challenge_documents')
    List<ChallengeFileDocument> challengeDocuments,
    @JsonKey(name: 'applied_users') List<AppliedUser> appliedUsers,
    @JsonKey(name: 'posted_by') List<ChallengePostedBy> postedBy,
  });
}

/// @nodoc
class _$AppliedDataCopyWithImpl<$Res, $Val extends AppliedData>
    implements $AppliedDataCopyWith<$Res> {
  _$AppliedDataCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of AppliedData
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? challengeId = freezed,
    Object? challengeUserId = freezed,
    Object? challengeUserImage = freezed,
    Object? challengeUserName = freezed,
    Object? challengeType = freezed,
    Object? challengeTypeId = freezed,
    Object? challengeTitle = freezed,
    Object? proposedProblemStatement = freezed,
    Object? proposedProblemDescription = freezed,
    Object? reward = freezed,
    Object? startDate = freezed,
    Object? endDate = freezed,
    Object? applyDate = freezed,
    Object? editStatus = freezed,
    Object? appliedStatus = freezed,
    Object? documents = null,
    Object? challengeDocuments = null,
    Object? appliedUsers = null,
    Object? postedBy = null,
  }) {
    return _then(
      _value.copyWith(
            challengeId: freezed == challengeId
                ? _value.challengeId
                : challengeId // ignore: cast_nullable_to_non_nullable
                      as String?,
            challengeUserId: freezed == challengeUserId
                ? _value.challengeUserId
                : challengeUserId // ignore: cast_nullable_to_non_nullable
                      as String?,
            challengeUserImage: freezed == challengeUserImage
                ? _value.challengeUserImage
                : challengeUserImage // ignore: cast_nullable_to_non_nullable
                      as String?,
            challengeUserName: freezed == challengeUserName
                ? _value.challengeUserName
                : challengeUserName // ignore: cast_nullable_to_non_nullable
                      as String?,
            challengeType: freezed == challengeType
                ? _value.challengeType
                : challengeType // ignore: cast_nullable_to_non_nullable
                      as String?,
            challengeTypeId: freezed == challengeTypeId
                ? _value.challengeTypeId
                : challengeTypeId // ignore: cast_nullable_to_non_nullable
                      as String?,
            challengeTitle: freezed == challengeTitle
                ? _value.challengeTitle
                : challengeTitle // ignore: cast_nullable_to_non_nullable
                      as String?,
            proposedProblemStatement: freezed == proposedProblemStatement
                ? _value.proposedProblemStatement
                : proposedProblemStatement // ignore: cast_nullable_to_non_nullable
                      as String?,
            proposedProblemDescription: freezed == proposedProblemDescription
                ? _value.proposedProblemDescription
                : proposedProblemDescription // ignore: cast_nullable_to_non_nullable
                      as String?,
            reward: freezed == reward
                ? _value.reward
                : reward // ignore: cast_nullable_to_non_nullable
                      as String?,
            startDate: freezed == startDate
                ? _value.startDate
                : startDate // ignore: cast_nullable_to_non_nullable
                      as String?,
            endDate: freezed == endDate
                ? _value.endDate
                : endDate // ignore: cast_nullable_to_non_nullable
                      as String?,
            applyDate: freezed == applyDate
                ? _value.applyDate
                : applyDate // ignore: cast_nullable_to_non_nullable
                      as String?,
            editStatus: freezed == editStatus
                ? _value.editStatus
                : editStatus // ignore: cast_nullable_to_non_nullable
                      as bool?,
            appliedStatus: freezed == appliedStatus
                ? _value.appliedStatus
                : appliedStatus // ignore: cast_nullable_to_non_nullable
                      as String?,
            documents: null == documents
                ? _value.documents
                : documents // ignore: cast_nullable_to_non_nullable
                      as List<ChallengeFileDocument>,
            challengeDocuments: null == challengeDocuments
                ? _value.challengeDocuments
                : challengeDocuments // ignore: cast_nullable_to_non_nullable
                      as List<ChallengeFileDocument>,
            appliedUsers: null == appliedUsers
                ? _value.appliedUsers
                : appliedUsers // ignore: cast_nullable_to_non_nullable
                      as List<AppliedUser>,
            postedBy: null == postedBy
                ? _value.postedBy
                : postedBy // ignore: cast_nullable_to_non_nullable
                      as List<ChallengePostedBy>,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$AppliedDataImplCopyWith<$Res>
    implements $AppliedDataCopyWith<$Res> {
  factory _$$AppliedDataImplCopyWith(
    _$AppliedDataImpl value,
    $Res Function(_$AppliedDataImpl) then,
  ) = __$$AppliedDataImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    @JsonKey(name: 'challenge_id') String? challengeId,
    @JsonKey(name: 'challenge_user_id') String? challengeUserId,
    @JsonKey(name: 'challenge_user_image') String? challengeUserImage,
    @JsonKey(name: 'challenge_user_name') String? challengeUserName,
    @JsonKey(name: 'challenge_type') String? challengeType,
    @JsonKey(name: 'challenge_type_id') String? challengeTypeId,
    @JsonKey(name: 'challenge_title') String? challengeTitle,
    @JsonKey(name: 'proposed_problem_statement')
    String? proposedProblemStatement,
    @JsonKey(name: 'proposed_problem_description')
    String? proposedProblemDescription,
    String? reward,
    @JsonKey(name: 'start_date') String? startDate,
    @JsonKey(name: 'end_date') String? endDate,
    @JsonKey(name: 'apply_date') String? applyDate,
    @JsonKey(name: 'edit_status') bool? editStatus,
    @JsonKey(name: 'applied_status') String? appliedStatus,
    List<ChallengeFileDocument> documents,
    @JsonKey(name: 'challenge_documents')
    List<ChallengeFileDocument> challengeDocuments,
    @JsonKey(name: 'applied_users') List<AppliedUser> appliedUsers,
    @JsonKey(name: 'posted_by') List<ChallengePostedBy> postedBy,
  });
}

/// @nodoc
class __$$AppliedDataImplCopyWithImpl<$Res>
    extends _$AppliedDataCopyWithImpl<$Res, _$AppliedDataImpl>
    implements _$$AppliedDataImplCopyWith<$Res> {
  __$$AppliedDataImplCopyWithImpl(
    _$AppliedDataImpl _value,
    $Res Function(_$AppliedDataImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of AppliedData
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? challengeId = freezed,
    Object? challengeUserId = freezed,
    Object? challengeUserImage = freezed,
    Object? challengeUserName = freezed,
    Object? challengeType = freezed,
    Object? challengeTypeId = freezed,
    Object? challengeTitle = freezed,
    Object? proposedProblemStatement = freezed,
    Object? proposedProblemDescription = freezed,
    Object? reward = freezed,
    Object? startDate = freezed,
    Object? endDate = freezed,
    Object? applyDate = freezed,
    Object? editStatus = freezed,
    Object? appliedStatus = freezed,
    Object? documents = null,
    Object? challengeDocuments = null,
    Object? appliedUsers = null,
    Object? postedBy = null,
  }) {
    return _then(
      _$AppliedDataImpl(
        challengeId: freezed == challengeId
            ? _value.challengeId
            : challengeId // ignore: cast_nullable_to_non_nullable
                  as String?,
        challengeUserId: freezed == challengeUserId
            ? _value.challengeUserId
            : challengeUserId // ignore: cast_nullable_to_non_nullable
                  as String?,
        challengeUserImage: freezed == challengeUserImage
            ? _value.challengeUserImage
            : challengeUserImage // ignore: cast_nullable_to_non_nullable
                  as String?,
        challengeUserName: freezed == challengeUserName
            ? _value.challengeUserName
            : challengeUserName // ignore: cast_nullable_to_non_nullable
                  as String?,
        challengeType: freezed == challengeType
            ? _value.challengeType
            : challengeType // ignore: cast_nullable_to_non_nullable
                  as String?,
        challengeTypeId: freezed == challengeTypeId
            ? _value.challengeTypeId
            : challengeTypeId // ignore: cast_nullable_to_non_nullable
                  as String?,
        challengeTitle: freezed == challengeTitle
            ? _value.challengeTitle
            : challengeTitle // ignore: cast_nullable_to_non_nullable
                  as String?,
        proposedProblemStatement: freezed == proposedProblemStatement
            ? _value.proposedProblemStatement
            : proposedProblemStatement // ignore: cast_nullable_to_non_nullable
                  as String?,
        proposedProblemDescription: freezed == proposedProblemDescription
            ? _value.proposedProblemDescription
            : proposedProblemDescription // ignore: cast_nullable_to_non_nullable
                  as String?,
        reward: freezed == reward
            ? _value.reward
            : reward // ignore: cast_nullable_to_non_nullable
                  as String?,
        startDate: freezed == startDate
            ? _value.startDate
            : startDate // ignore: cast_nullable_to_non_nullable
                  as String?,
        endDate: freezed == endDate
            ? _value.endDate
            : endDate // ignore: cast_nullable_to_non_nullable
                  as String?,
        applyDate: freezed == applyDate
            ? _value.applyDate
            : applyDate // ignore: cast_nullable_to_non_nullable
                  as String?,
        editStatus: freezed == editStatus
            ? _value.editStatus
            : editStatus // ignore: cast_nullable_to_non_nullable
                  as bool?,
        appliedStatus: freezed == appliedStatus
            ? _value.appliedStatus
            : appliedStatus // ignore: cast_nullable_to_non_nullable
                  as String?,
        documents: null == documents
            ? _value._documents
            : documents // ignore: cast_nullable_to_non_nullable
                  as List<ChallengeFileDocument>,
        challengeDocuments: null == challengeDocuments
            ? _value._challengeDocuments
            : challengeDocuments // ignore: cast_nullable_to_non_nullable
                  as List<ChallengeFileDocument>,
        appliedUsers: null == appliedUsers
            ? _value._appliedUsers
            : appliedUsers // ignore: cast_nullable_to_non_nullable
                  as List<AppliedUser>,
        postedBy: null == postedBy
            ? _value._postedBy
            : postedBy // ignore: cast_nullable_to_non_nullable
                  as List<ChallengePostedBy>,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$AppliedDataImpl implements _AppliedData {
  const _$AppliedDataImpl({
    @JsonKey(name: 'challenge_id') this.challengeId,
    @JsonKey(name: 'challenge_user_id') this.challengeUserId,
    @JsonKey(name: 'challenge_user_image') this.challengeUserImage,
    @JsonKey(name: 'challenge_user_name') this.challengeUserName,
    @JsonKey(name: 'challenge_type') this.challengeType,
    @JsonKey(name: 'challenge_type_id') this.challengeTypeId,
    @JsonKey(name: 'challenge_title') this.challengeTitle,
    @JsonKey(name: 'proposed_problem_statement') this.proposedProblemStatement,
    @JsonKey(name: 'proposed_problem_description')
    this.proposedProblemDescription,
    this.reward,
    @JsonKey(name: 'start_date') this.startDate,
    @JsonKey(name: 'end_date') this.endDate,
    @JsonKey(name: 'apply_date') this.applyDate,
    @JsonKey(name: 'edit_status') this.editStatus,
    @JsonKey(name: 'applied_status') this.appliedStatus,
    final List<ChallengeFileDocument> documents = const [],
    @JsonKey(name: 'challenge_documents')
    final List<ChallengeFileDocument> challengeDocuments = const [],
    @JsonKey(name: 'applied_users')
    final List<AppliedUser> appliedUsers = const [],
    @JsonKey(name: 'posted_by')
    final List<ChallengePostedBy> postedBy = const [],
  }) : _documents = documents,
       _challengeDocuments = challengeDocuments,
       _appliedUsers = appliedUsers,
       _postedBy = postedBy;

  factory _$AppliedDataImpl.fromJson(Map<String, dynamic> json) =>
      _$$AppliedDataImplFromJson(json);

  @override
  @JsonKey(name: 'challenge_id')
  final String? challengeId;
  @override
  @JsonKey(name: 'challenge_user_id')
  final String? challengeUserId;
  @override
  @JsonKey(name: 'challenge_user_image')
  final String? challengeUserImage;
  @override
  @JsonKey(name: 'challenge_user_name')
  final String? challengeUserName;
  @override
  @JsonKey(name: 'challenge_type')
  final String? challengeType;
  @override
  @JsonKey(name: 'challenge_type_id')
  final String? challengeTypeId;
  @override
  @JsonKey(name: 'challenge_title')
  final String? challengeTitle;
  @override
  @JsonKey(name: 'proposed_problem_statement')
  final String? proposedProblemStatement;
  @override
  @JsonKey(name: 'proposed_problem_description')
  final String? proposedProblemDescription;
  @override
  final String? reward;
  @override
  @JsonKey(name: 'start_date')
  final String? startDate;
  @override
  @JsonKey(name: 'end_date')
  final String? endDate;
  @override
  @JsonKey(name: 'apply_date')
  final String? applyDate;
  @override
  @JsonKey(name: 'edit_status')
  final bool? editStatus;
  @override
  @JsonKey(name: 'applied_status')
  final String? appliedStatus;
  final List<ChallengeFileDocument> _documents;
  @override
  @JsonKey()
  List<ChallengeFileDocument> get documents {
    if (_documents is EqualUnmodifiableListView) return _documents;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_documents);
  }

  final List<ChallengeFileDocument> _challengeDocuments;
  @override
  @JsonKey(name: 'challenge_documents')
  List<ChallengeFileDocument> get challengeDocuments {
    if (_challengeDocuments is EqualUnmodifiableListView)
      return _challengeDocuments;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_challengeDocuments);
  }

  final List<AppliedUser> _appliedUsers;
  @override
  @JsonKey(name: 'applied_users')
  List<AppliedUser> get appliedUsers {
    if (_appliedUsers is EqualUnmodifiableListView) return _appliedUsers;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_appliedUsers);
  }

  final List<ChallengePostedBy> _postedBy;
  @override
  @JsonKey(name: 'posted_by')
  List<ChallengePostedBy> get postedBy {
    if (_postedBy is EqualUnmodifiableListView) return _postedBy;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_postedBy);
  }

  @override
  String toString() {
    return 'AppliedData(challengeId: $challengeId, challengeUserId: $challengeUserId, challengeUserImage: $challengeUserImage, challengeUserName: $challengeUserName, challengeType: $challengeType, challengeTypeId: $challengeTypeId, challengeTitle: $challengeTitle, proposedProblemStatement: $proposedProblemStatement, proposedProblemDescription: $proposedProblemDescription, reward: $reward, startDate: $startDate, endDate: $endDate, applyDate: $applyDate, editStatus: $editStatus, appliedStatus: $appliedStatus, documents: $documents, challengeDocuments: $challengeDocuments, appliedUsers: $appliedUsers, postedBy: $postedBy)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$AppliedDataImpl &&
            (identical(other.challengeId, challengeId) ||
                other.challengeId == challengeId) &&
            (identical(other.challengeUserId, challengeUserId) ||
                other.challengeUserId == challengeUserId) &&
            (identical(other.challengeUserImage, challengeUserImage) ||
                other.challengeUserImage == challengeUserImage) &&
            (identical(other.challengeUserName, challengeUserName) ||
                other.challengeUserName == challengeUserName) &&
            (identical(other.challengeType, challengeType) ||
                other.challengeType == challengeType) &&
            (identical(other.challengeTypeId, challengeTypeId) ||
                other.challengeTypeId == challengeTypeId) &&
            (identical(other.challengeTitle, challengeTitle) ||
                other.challengeTitle == challengeTitle) &&
            (identical(
                  other.proposedProblemStatement,
                  proposedProblemStatement,
                ) ||
                other.proposedProblemStatement == proposedProblemStatement) &&
            (identical(
                  other.proposedProblemDescription,
                  proposedProblemDescription,
                ) ||
                other.proposedProblemDescription ==
                    proposedProblemDescription) &&
            (identical(other.reward, reward) || other.reward == reward) &&
            (identical(other.startDate, startDate) ||
                other.startDate == startDate) &&
            (identical(other.endDate, endDate) || other.endDate == endDate) &&
            (identical(other.applyDate, applyDate) ||
                other.applyDate == applyDate) &&
            (identical(other.editStatus, editStatus) ||
                other.editStatus == editStatus) &&
            (identical(other.appliedStatus, appliedStatus) ||
                other.appliedStatus == appliedStatus) &&
            const DeepCollectionEquality().equals(
              other._documents,
              _documents,
            ) &&
            const DeepCollectionEquality().equals(
              other._challengeDocuments,
              _challengeDocuments,
            ) &&
            const DeepCollectionEquality().equals(
              other._appliedUsers,
              _appliedUsers,
            ) &&
            const DeepCollectionEquality().equals(other._postedBy, _postedBy));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hashAll([
    runtimeType,
    challengeId,
    challengeUserId,
    challengeUserImage,
    challengeUserName,
    challengeType,
    challengeTypeId,
    challengeTitle,
    proposedProblemStatement,
    proposedProblemDescription,
    reward,
    startDate,
    endDate,
    applyDate,
    editStatus,
    appliedStatus,
    const DeepCollectionEquality().hash(_documents),
    const DeepCollectionEquality().hash(_challengeDocuments),
    const DeepCollectionEquality().hash(_appliedUsers),
    const DeepCollectionEquality().hash(_postedBy),
  ]);

  /// Create a copy of AppliedData
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$AppliedDataImplCopyWith<_$AppliedDataImpl> get copyWith =>
      __$$AppliedDataImplCopyWithImpl<_$AppliedDataImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$AppliedDataImplToJson(this);
  }
}

abstract class _AppliedData implements AppliedData {
  const factory _AppliedData({
    @JsonKey(name: 'challenge_id') final String? challengeId,
    @JsonKey(name: 'challenge_user_id') final String? challengeUserId,
    @JsonKey(name: 'challenge_user_image') final String? challengeUserImage,
    @JsonKey(name: 'challenge_user_name') final String? challengeUserName,
    @JsonKey(name: 'challenge_type') final String? challengeType,
    @JsonKey(name: 'challenge_type_id') final String? challengeTypeId,
    @JsonKey(name: 'challenge_title') final String? challengeTitle,
    @JsonKey(name: 'proposed_problem_statement')
    final String? proposedProblemStatement,
    @JsonKey(name: 'proposed_problem_description')
    final String? proposedProblemDescription,
    final String? reward,
    @JsonKey(name: 'start_date') final String? startDate,
    @JsonKey(name: 'end_date') final String? endDate,
    @JsonKey(name: 'apply_date') final String? applyDate,
    @JsonKey(name: 'edit_status') final bool? editStatus,
    @JsonKey(name: 'applied_status') final String? appliedStatus,
    final List<ChallengeFileDocument> documents,
    @JsonKey(name: 'challenge_documents')
    final List<ChallengeFileDocument> challengeDocuments,
    @JsonKey(name: 'applied_users') final List<AppliedUser> appliedUsers,
    @JsonKey(name: 'posted_by') final List<ChallengePostedBy> postedBy,
  }) = _$AppliedDataImpl;

  factory _AppliedData.fromJson(Map<String, dynamic> json) =
      _$AppliedDataImpl.fromJson;

  @override
  @JsonKey(name: 'challenge_id')
  String? get challengeId;
  @override
  @JsonKey(name: 'challenge_user_id')
  String? get challengeUserId;
  @override
  @JsonKey(name: 'challenge_user_image')
  String? get challengeUserImage;
  @override
  @JsonKey(name: 'challenge_user_name')
  String? get challengeUserName;
  @override
  @JsonKey(name: 'challenge_type')
  String? get challengeType;
  @override
  @JsonKey(name: 'challenge_type_id')
  String? get challengeTypeId;
  @override
  @JsonKey(name: 'challenge_title')
  String? get challengeTitle;
  @override
  @JsonKey(name: 'proposed_problem_statement')
  String? get proposedProblemStatement;
  @override
  @JsonKey(name: 'proposed_problem_description')
  String? get proposedProblemDescription;
  @override
  String? get reward;
  @override
  @JsonKey(name: 'start_date')
  String? get startDate;
  @override
  @JsonKey(name: 'end_date')
  String? get endDate;
  @override
  @JsonKey(name: 'apply_date')
  String? get applyDate;
  @override
  @JsonKey(name: 'edit_status')
  bool? get editStatus;
  @override
  @JsonKey(name: 'applied_status')
  String? get appliedStatus;
  @override
  List<ChallengeFileDocument> get documents;
  @override
  @JsonKey(name: 'challenge_documents')
  List<ChallengeFileDocument> get challengeDocuments;
  @override
  @JsonKey(name: 'applied_users')
  List<AppliedUser> get appliedUsers;
  @override
  @JsonKey(name: 'posted_by')
  List<ChallengePostedBy> get postedBy;

  /// Create a copy of AppliedData
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$AppliedDataImplCopyWith<_$AppliedDataImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

AppliedUser _$AppliedUserFromJson(Map<String, dynamic> json) {
  return _AppliedUser.fromJson(json);
}

/// @nodoc
mixin _$AppliedUser {
  @JsonKey(name: 'apply_id')
  String? get applyId => throw _privateConstructorUsedError;
  @JsonKey(name: 'applicant_user_id')
  String? get applicantUserId => throw _privateConstructorUsedError;
  @JsonKey(name: 'challenge_id')
  String? get challengeId => throw _privateConstructorUsedError; // fields from posted package AppliedUsers
  @JsonKey(name: 'user_id')
  String? get userId => throw _privateConstructorUsedError;
  @JsonKey(name: 'user_name')
  String? get userName => throw _privateConstructorUsedError;
  @JsonKey(name: 'user_email')
  String? get userEmail => throw _privateConstructorUsedError;
  @JsonKey(name: 'user_mobile')
  String? get userMobile => throw _privateConstructorUsedError;
  @JsonKey(name: 'accepted_date')
  String? get acceptedDate => throw _privateConstructorUsedError; // fields from both packages
  @JsonKey(name: 'applicant_name')
  String? get applicantName => throw _privateConstructorUsedError;
  @JsonKey(name: 'applicant_email')
  String? get applicantEmail => throw _privateConstructorUsedError;
  String? get designation => throw _privateConstructorUsedError;
  @JsonKey(name: 'applicant_mobile')
  String? get applicantMobile => throw _privateConstructorUsedError;
  @JsonKey(name: 'user_image')
  String? get userImage => throw _privateConstructorUsedError;
  @JsonKey(name: 'apply_date')
  String? get applyDate => throw _privateConstructorUsedError;
  @JsonKey(name: 'proposed_problem_solution')
  String? get proposedProblemSolution => throw _privateConstructorUsedError;
  @JsonKey(name: 'proposed_problem_description')
  String? get proposedProblemDescription => throw _privateConstructorUsedError;
  @JsonKey(name: 'applied_status')
  String? get appliedStatus => throw _privateConstructorUsedError;
  @JsonKey(name: 'applicant_documents')
  List<ChallengeApplicantDocument> get applicantDocuments =>
      throw _privateConstructorUsedError;

  /// Serializes this AppliedUser to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of AppliedUser
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $AppliedUserCopyWith<AppliedUser> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $AppliedUserCopyWith<$Res> {
  factory $AppliedUserCopyWith(
    AppliedUser value,
    $Res Function(AppliedUser) then,
  ) = _$AppliedUserCopyWithImpl<$Res, AppliedUser>;
  @useResult
  $Res call({
    @JsonKey(name: 'apply_id') String? applyId,
    @JsonKey(name: 'applicant_user_id') String? applicantUserId,
    @JsonKey(name: 'challenge_id') String? challengeId,
    @JsonKey(name: 'user_id') String? userId,
    @JsonKey(name: 'user_name') String? userName,
    @JsonKey(name: 'user_email') String? userEmail,
    @JsonKey(name: 'user_mobile') String? userMobile,
    @JsonKey(name: 'accepted_date') String? acceptedDate,
    @JsonKey(name: 'applicant_name') String? applicantName,
    @JsonKey(name: 'applicant_email') String? applicantEmail,
    String? designation,
    @JsonKey(name: 'applicant_mobile') String? applicantMobile,
    @JsonKey(name: 'user_image') String? userImage,
    @JsonKey(name: 'apply_date') String? applyDate,
    @JsonKey(name: 'proposed_problem_solution') String? proposedProblemSolution,
    @JsonKey(name: 'proposed_problem_description')
    String? proposedProblemDescription,
    @JsonKey(name: 'applied_status') String? appliedStatus,
    @JsonKey(name: 'applicant_documents')
    List<ChallengeApplicantDocument> applicantDocuments,
  });
}

/// @nodoc
class _$AppliedUserCopyWithImpl<$Res, $Val extends AppliedUser>
    implements $AppliedUserCopyWith<$Res> {
  _$AppliedUserCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of AppliedUser
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? applyId = freezed,
    Object? applicantUserId = freezed,
    Object? challengeId = freezed,
    Object? userId = freezed,
    Object? userName = freezed,
    Object? userEmail = freezed,
    Object? userMobile = freezed,
    Object? acceptedDate = freezed,
    Object? applicantName = freezed,
    Object? applicantEmail = freezed,
    Object? designation = freezed,
    Object? applicantMobile = freezed,
    Object? userImage = freezed,
    Object? applyDate = freezed,
    Object? proposedProblemSolution = freezed,
    Object? proposedProblemDescription = freezed,
    Object? appliedStatus = freezed,
    Object? applicantDocuments = null,
  }) {
    return _then(
      _value.copyWith(
            applyId: freezed == applyId
                ? _value.applyId
                : applyId // ignore: cast_nullable_to_non_nullable
                      as String?,
            applicantUserId: freezed == applicantUserId
                ? _value.applicantUserId
                : applicantUserId // ignore: cast_nullable_to_non_nullable
                      as String?,
            challengeId: freezed == challengeId
                ? _value.challengeId
                : challengeId // ignore: cast_nullable_to_non_nullable
                      as String?,
            userId: freezed == userId
                ? _value.userId
                : userId // ignore: cast_nullable_to_non_nullable
                      as String?,
            userName: freezed == userName
                ? _value.userName
                : userName // ignore: cast_nullable_to_non_nullable
                      as String?,
            userEmail: freezed == userEmail
                ? _value.userEmail
                : userEmail // ignore: cast_nullable_to_non_nullable
                      as String?,
            userMobile: freezed == userMobile
                ? _value.userMobile
                : userMobile // ignore: cast_nullable_to_non_nullable
                      as String?,
            acceptedDate: freezed == acceptedDate
                ? _value.acceptedDate
                : acceptedDate // ignore: cast_nullable_to_non_nullable
                      as String?,
            applicantName: freezed == applicantName
                ? _value.applicantName
                : applicantName // ignore: cast_nullable_to_non_nullable
                      as String?,
            applicantEmail: freezed == applicantEmail
                ? _value.applicantEmail
                : applicantEmail // ignore: cast_nullable_to_non_nullable
                      as String?,
            designation: freezed == designation
                ? _value.designation
                : designation // ignore: cast_nullable_to_non_nullable
                      as String?,
            applicantMobile: freezed == applicantMobile
                ? _value.applicantMobile
                : applicantMobile // ignore: cast_nullable_to_non_nullable
                      as String?,
            userImage: freezed == userImage
                ? _value.userImage
                : userImage // ignore: cast_nullable_to_non_nullable
                      as String?,
            applyDate: freezed == applyDate
                ? _value.applyDate
                : applyDate // ignore: cast_nullable_to_non_nullable
                      as String?,
            proposedProblemSolution: freezed == proposedProblemSolution
                ? _value.proposedProblemSolution
                : proposedProblemSolution // ignore: cast_nullable_to_non_nullable
                      as String?,
            proposedProblemDescription: freezed == proposedProblemDescription
                ? _value.proposedProblemDescription
                : proposedProblemDescription // ignore: cast_nullable_to_non_nullable
                      as String?,
            appliedStatus: freezed == appliedStatus
                ? _value.appliedStatus
                : appliedStatus // ignore: cast_nullable_to_non_nullable
                      as String?,
            applicantDocuments: null == applicantDocuments
                ? _value.applicantDocuments
                : applicantDocuments // ignore: cast_nullable_to_non_nullable
                      as List<ChallengeApplicantDocument>,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$AppliedUserImplCopyWith<$Res>
    implements $AppliedUserCopyWith<$Res> {
  factory _$$AppliedUserImplCopyWith(
    _$AppliedUserImpl value,
    $Res Function(_$AppliedUserImpl) then,
  ) = __$$AppliedUserImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    @JsonKey(name: 'apply_id') String? applyId,
    @JsonKey(name: 'applicant_user_id') String? applicantUserId,
    @JsonKey(name: 'challenge_id') String? challengeId,
    @JsonKey(name: 'user_id') String? userId,
    @JsonKey(name: 'user_name') String? userName,
    @JsonKey(name: 'user_email') String? userEmail,
    @JsonKey(name: 'user_mobile') String? userMobile,
    @JsonKey(name: 'accepted_date') String? acceptedDate,
    @JsonKey(name: 'applicant_name') String? applicantName,
    @JsonKey(name: 'applicant_email') String? applicantEmail,
    String? designation,
    @JsonKey(name: 'applicant_mobile') String? applicantMobile,
    @JsonKey(name: 'user_image') String? userImage,
    @JsonKey(name: 'apply_date') String? applyDate,
    @JsonKey(name: 'proposed_problem_solution') String? proposedProblemSolution,
    @JsonKey(name: 'proposed_problem_description')
    String? proposedProblemDescription,
    @JsonKey(name: 'applied_status') String? appliedStatus,
    @JsonKey(name: 'applicant_documents')
    List<ChallengeApplicantDocument> applicantDocuments,
  });
}

/// @nodoc
class __$$AppliedUserImplCopyWithImpl<$Res>
    extends _$AppliedUserCopyWithImpl<$Res, _$AppliedUserImpl>
    implements _$$AppliedUserImplCopyWith<$Res> {
  __$$AppliedUserImplCopyWithImpl(
    _$AppliedUserImpl _value,
    $Res Function(_$AppliedUserImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of AppliedUser
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? applyId = freezed,
    Object? applicantUserId = freezed,
    Object? challengeId = freezed,
    Object? userId = freezed,
    Object? userName = freezed,
    Object? userEmail = freezed,
    Object? userMobile = freezed,
    Object? acceptedDate = freezed,
    Object? applicantName = freezed,
    Object? applicantEmail = freezed,
    Object? designation = freezed,
    Object? applicantMobile = freezed,
    Object? userImage = freezed,
    Object? applyDate = freezed,
    Object? proposedProblemSolution = freezed,
    Object? proposedProblemDescription = freezed,
    Object? appliedStatus = freezed,
    Object? applicantDocuments = null,
  }) {
    return _then(
      _$AppliedUserImpl(
        applyId: freezed == applyId
            ? _value.applyId
            : applyId // ignore: cast_nullable_to_non_nullable
                  as String?,
        applicantUserId: freezed == applicantUserId
            ? _value.applicantUserId
            : applicantUserId // ignore: cast_nullable_to_non_nullable
                  as String?,
        challengeId: freezed == challengeId
            ? _value.challengeId
            : challengeId // ignore: cast_nullable_to_non_nullable
                  as String?,
        userId: freezed == userId
            ? _value.userId
            : userId // ignore: cast_nullable_to_non_nullable
                  as String?,
        userName: freezed == userName
            ? _value.userName
            : userName // ignore: cast_nullable_to_non_nullable
                  as String?,
        userEmail: freezed == userEmail
            ? _value.userEmail
            : userEmail // ignore: cast_nullable_to_non_nullable
                  as String?,
        userMobile: freezed == userMobile
            ? _value.userMobile
            : userMobile // ignore: cast_nullable_to_non_nullable
                  as String?,
        acceptedDate: freezed == acceptedDate
            ? _value.acceptedDate
            : acceptedDate // ignore: cast_nullable_to_non_nullable
                  as String?,
        applicantName: freezed == applicantName
            ? _value.applicantName
            : applicantName // ignore: cast_nullable_to_non_nullable
                  as String?,
        applicantEmail: freezed == applicantEmail
            ? _value.applicantEmail
            : applicantEmail // ignore: cast_nullable_to_non_nullable
                  as String?,
        designation: freezed == designation
            ? _value.designation
            : designation // ignore: cast_nullable_to_non_nullable
                  as String?,
        applicantMobile: freezed == applicantMobile
            ? _value.applicantMobile
            : applicantMobile // ignore: cast_nullable_to_non_nullable
                  as String?,
        userImage: freezed == userImage
            ? _value.userImage
            : userImage // ignore: cast_nullable_to_non_nullable
                  as String?,
        applyDate: freezed == applyDate
            ? _value.applyDate
            : applyDate // ignore: cast_nullable_to_non_nullable
                  as String?,
        proposedProblemSolution: freezed == proposedProblemSolution
            ? _value.proposedProblemSolution
            : proposedProblemSolution // ignore: cast_nullable_to_non_nullable
                  as String?,
        proposedProblemDescription: freezed == proposedProblemDescription
            ? _value.proposedProblemDescription
            : proposedProblemDescription // ignore: cast_nullable_to_non_nullable
                  as String?,
        appliedStatus: freezed == appliedStatus
            ? _value.appliedStatus
            : appliedStatus // ignore: cast_nullable_to_non_nullable
                  as String?,
        applicantDocuments: null == applicantDocuments
            ? _value._applicantDocuments
            : applicantDocuments // ignore: cast_nullable_to_non_nullable
                  as List<ChallengeApplicantDocument>,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$AppliedUserImpl implements _AppliedUser {
  const _$AppliedUserImpl({
    @JsonKey(name: 'apply_id') this.applyId,
    @JsonKey(name: 'applicant_user_id') this.applicantUserId,
    @JsonKey(name: 'challenge_id') this.challengeId,
    @JsonKey(name: 'user_id') this.userId,
    @JsonKey(name: 'user_name') this.userName,
    @JsonKey(name: 'user_email') this.userEmail,
    @JsonKey(name: 'user_mobile') this.userMobile,
    @JsonKey(name: 'accepted_date') this.acceptedDate,
    @JsonKey(name: 'applicant_name') this.applicantName,
    @JsonKey(name: 'applicant_email') this.applicantEmail,
    this.designation,
    @JsonKey(name: 'applicant_mobile') this.applicantMobile,
    @JsonKey(name: 'user_image') this.userImage,
    @JsonKey(name: 'apply_date') this.applyDate,
    @JsonKey(name: 'proposed_problem_solution') this.proposedProblemSolution,
    @JsonKey(name: 'proposed_problem_description')
    this.proposedProblemDescription,
    @JsonKey(name: 'applied_status') this.appliedStatus,
    @JsonKey(name: 'applicant_documents')
    final List<ChallengeApplicantDocument> applicantDocuments = const [],
  }) : _applicantDocuments = applicantDocuments;

  factory _$AppliedUserImpl.fromJson(Map<String, dynamic> json) =>
      _$$AppliedUserImplFromJson(json);

  @override
  @JsonKey(name: 'apply_id')
  final String? applyId;
  @override
  @JsonKey(name: 'applicant_user_id')
  final String? applicantUserId;
  @override
  @JsonKey(name: 'challenge_id')
  final String? challengeId;
  // fields from posted package AppliedUsers
  @override
  @JsonKey(name: 'user_id')
  final String? userId;
  @override
  @JsonKey(name: 'user_name')
  final String? userName;
  @override
  @JsonKey(name: 'user_email')
  final String? userEmail;
  @override
  @JsonKey(name: 'user_mobile')
  final String? userMobile;
  @override
  @JsonKey(name: 'accepted_date')
  final String? acceptedDate;
  // fields from both packages
  @override
  @JsonKey(name: 'applicant_name')
  final String? applicantName;
  @override
  @JsonKey(name: 'applicant_email')
  final String? applicantEmail;
  @override
  final String? designation;
  @override
  @JsonKey(name: 'applicant_mobile')
  final String? applicantMobile;
  @override
  @JsonKey(name: 'user_image')
  final String? userImage;
  @override
  @JsonKey(name: 'apply_date')
  final String? applyDate;
  @override
  @JsonKey(name: 'proposed_problem_solution')
  final String? proposedProblemSolution;
  @override
  @JsonKey(name: 'proposed_problem_description')
  final String? proposedProblemDescription;
  @override
  @JsonKey(name: 'applied_status')
  final String? appliedStatus;
  final List<ChallengeApplicantDocument> _applicantDocuments;
  @override
  @JsonKey(name: 'applicant_documents')
  List<ChallengeApplicantDocument> get applicantDocuments {
    if (_applicantDocuments is EqualUnmodifiableListView)
      return _applicantDocuments;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_applicantDocuments);
  }

  @override
  String toString() {
    return 'AppliedUser(applyId: $applyId, applicantUserId: $applicantUserId, challengeId: $challengeId, userId: $userId, userName: $userName, userEmail: $userEmail, userMobile: $userMobile, acceptedDate: $acceptedDate, applicantName: $applicantName, applicantEmail: $applicantEmail, designation: $designation, applicantMobile: $applicantMobile, userImage: $userImage, applyDate: $applyDate, proposedProblemSolution: $proposedProblemSolution, proposedProblemDescription: $proposedProblemDescription, appliedStatus: $appliedStatus, applicantDocuments: $applicantDocuments)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$AppliedUserImpl &&
            (identical(other.applyId, applyId) || other.applyId == applyId) &&
            (identical(other.applicantUserId, applicantUserId) ||
                other.applicantUserId == applicantUserId) &&
            (identical(other.challengeId, challengeId) ||
                other.challengeId == challengeId) &&
            (identical(other.userId, userId) || other.userId == userId) &&
            (identical(other.userName, userName) ||
                other.userName == userName) &&
            (identical(other.userEmail, userEmail) ||
                other.userEmail == userEmail) &&
            (identical(other.userMobile, userMobile) ||
                other.userMobile == userMobile) &&
            (identical(other.acceptedDate, acceptedDate) ||
                other.acceptedDate == acceptedDate) &&
            (identical(other.applicantName, applicantName) ||
                other.applicantName == applicantName) &&
            (identical(other.applicantEmail, applicantEmail) ||
                other.applicantEmail == applicantEmail) &&
            (identical(other.designation, designation) ||
                other.designation == designation) &&
            (identical(other.applicantMobile, applicantMobile) ||
                other.applicantMobile == applicantMobile) &&
            (identical(other.userImage, userImage) ||
                other.userImage == userImage) &&
            (identical(other.applyDate, applyDate) ||
                other.applyDate == applyDate) &&
            (identical(
                  other.proposedProblemSolution,
                  proposedProblemSolution,
                ) ||
                other.proposedProblemSolution == proposedProblemSolution) &&
            (identical(
                  other.proposedProblemDescription,
                  proposedProblemDescription,
                ) ||
                other.proposedProblemDescription ==
                    proposedProblemDescription) &&
            (identical(other.appliedStatus, appliedStatus) ||
                other.appliedStatus == appliedStatus) &&
            const DeepCollectionEquality().equals(
              other._applicantDocuments,
              _applicantDocuments,
            ));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    applyId,
    applicantUserId,
    challengeId,
    userId,
    userName,
    userEmail,
    userMobile,
    acceptedDate,
    applicantName,
    applicantEmail,
    designation,
    applicantMobile,
    userImage,
    applyDate,
    proposedProblemSolution,
    proposedProblemDescription,
    appliedStatus,
    const DeepCollectionEquality().hash(_applicantDocuments),
  );

  /// Create a copy of AppliedUser
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$AppliedUserImplCopyWith<_$AppliedUserImpl> get copyWith =>
      __$$AppliedUserImplCopyWithImpl<_$AppliedUserImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$AppliedUserImplToJson(this);
  }
}

abstract class _AppliedUser implements AppliedUser {
  const factory _AppliedUser({
    @JsonKey(name: 'apply_id') final String? applyId,
    @JsonKey(name: 'applicant_user_id') final String? applicantUserId,
    @JsonKey(name: 'challenge_id') final String? challengeId,
    @JsonKey(name: 'user_id') final String? userId,
    @JsonKey(name: 'user_name') final String? userName,
    @JsonKey(name: 'user_email') final String? userEmail,
    @JsonKey(name: 'user_mobile') final String? userMobile,
    @JsonKey(name: 'accepted_date') final String? acceptedDate,
    @JsonKey(name: 'applicant_name') final String? applicantName,
    @JsonKey(name: 'applicant_email') final String? applicantEmail,
    final String? designation,
    @JsonKey(name: 'applicant_mobile') final String? applicantMobile,
    @JsonKey(name: 'user_image') final String? userImage,
    @JsonKey(name: 'apply_date') final String? applyDate,
    @JsonKey(name: 'proposed_problem_solution')
    final String? proposedProblemSolution,
    @JsonKey(name: 'proposed_problem_description')
    final String? proposedProblemDescription,
    @JsonKey(name: 'applied_status') final String? appliedStatus,
    @JsonKey(name: 'applicant_documents')
    final List<ChallengeApplicantDocument> applicantDocuments,
  }) = _$AppliedUserImpl;

  factory _AppliedUser.fromJson(Map<String, dynamic> json) =
      _$AppliedUserImpl.fromJson;

  @override
  @JsonKey(name: 'apply_id')
  String? get applyId;
  @override
  @JsonKey(name: 'applicant_user_id')
  String? get applicantUserId;
  @override
  @JsonKey(name: 'challenge_id')
  String? get challengeId; // fields from posted package AppliedUsers
  @override
  @JsonKey(name: 'user_id')
  String? get userId;
  @override
  @JsonKey(name: 'user_name')
  String? get userName;
  @override
  @JsonKey(name: 'user_email')
  String? get userEmail;
  @override
  @JsonKey(name: 'user_mobile')
  String? get userMobile;
  @override
  @JsonKey(name: 'accepted_date')
  String? get acceptedDate; // fields from both packages
  @override
  @JsonKey(name: 'applicant_name')
  String? get applicantName;
  @override
  @JsonKey(name: 'applicant_email')
  String? get applicantEmail;
  @override
  String? get designation;
  @override
  @JsonKey(name: 'applicant_mobile')
  String? get applicantMobile;
  @override
  @JsonKey(name: 'user_image')
  String? get userImage;
  @override
  @JsonKey(name: 'apply_date')
  String? get applyDate;
  @override
  @JsonKey(name: 'proposed_problem_solution')
  String? get proposedProblemSolution;
  @override
  @JsonKey(name: 'proposed_problem_description')
  String? get proposedProblemDescription;
  @override
  @JsonKey(name: 'applied_status')
  String? get appliedStatus;
  @override
  @JsonKey(name: 'applicant_documents')
  List<ChallengeApplicantDocument> get applicantDocuments;

  /// Create a copy of AppliedUser
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$AppliedUserImplCopyWith<_$AppliedUserImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

ApplicantResponse _$ApplicantResponseFromJson(Map<String, dynamic> json) {
  return _ApplicantResponse.fromJson(json);
}

/// @nodoc
mixin _$ApplicantResponse {
  int? get code => throw _privateConstructorUsedError;
  String? get status => throw _privateConstructorUsedError;
  String? get message => throw _privateConstructorUsedError;
  List<ApplicantData> get data => throw _privateConstructorUsedError;

  /// Serializes this ApplicantResponse to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of ApplicantResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ApplicantResponseCopyWith<ApplicantResponse> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ApplicantResponseCopyWith<$Res> {
  factory $ApplicantResponseCopyWith(
    ApplicantResponse value,
    $Res Function(ApplicantResponse) then,
  ) = _$ApplicantResponseCopyWithImpl<$Res, ApplicantResponse>;
  @useResult
  $Res call({
    int? code,
    String? status,
    String? message,
    List<ApplicantData> data,
  });
}

/// @nodoc
class _$ApplicantResponseCopyWithImpl<$Res, $Val extends ApplicantResponse>
    implements $ApplicantResponseCopyWith<$Res> {
  _$ApplicantResponseCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ApplicantResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? code = freezed,
    Object? status = freezed,
    Object? message = freezed,
    Object? data = null,
  }) {
    return _then(
      _value.copyWith(
            code: freezed == code
                ? _value.code
                : code // ignore: cast_nullable_to_non_nullable
                      as int?,
            status: freezed == status
                ? _value.status
                : status // ignore: cast_nullable_to_non_nullable
                      as String?,
            message: freezed == message
                ? _value.message
                : message // ignore: cast_nullable_to_non_nullable
                      as String?,
            data: null == data
                ? _value.data
                : data // ignore: cast_nullable_to_non_nullable
                      as List<ApplicantData>,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$ApplicantResponseImplCopyWith<$Res>
    implements $ApplicantResponseCopyWith<$Res> {
  factory _$$ApplicantResponseImplCopyWith(
    _$ApplicantResponseImpl value,
    $Res Function(_$ApplicantResponseImpl) then,
  ) = __$$ApplicantResponseImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    int? code,
    String? status,
    String? message,
    List<ApplicantData> data,
  });
}

/// @nodoc
class __$$ApplicantResponseImplCopyWithImpl<$Res>
    extends _$ApplicantResponseCopyWithImpl<$Res, _$ApplicantResponseImpl>
    implements _$$ApplicantResponseImplCopyWith<$Res> {
  __$$ApplicantResponseImplCopyWithImpl(
    _$ApplicantResponseImpl _value,
    $Res Function(_$ApplicantResponseImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of ApplicantResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? code = freezed,
    Object? status = freezed,
    Object? message = freezed,
    Object? data = null,
  }) {
    return _then(
      _$ApplicantResponseImpl(
        code: freezed == code
            ? _value.code
            : code // ignore: cast_nullable_to_non_nullable
                  as int?,
        status: freezed == status
            ? _value.status
            : status // ignore: cast_nullable_to_non_nullable
                  as String?,
        message: freezed == message
            ? _value.message
            : message // ignore: cast_nullable_to_non_nullable
                  as String?,
        data: null == data
            ? _value._data
            : data // ignore: cast_nullable_to_non_nullable
                  as List<ApplicantData>,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$ApplicantResponseImpl implements _ApplicantResponse {
  const _$ApplicantResponseImpl({
    this.code,
    this.status,
    this.message,
    final List<ApplicantData> data = const [],
  }) : _data = data;

  factory _$ApplicantResponseImpl.fromJson(Map<String, dynamic> json) =>
      _$$ApplicantResponseImplFromJson(json);

  @override
  final int? code;
  @override
  final String? status;
  @override
  final String? message;
  final List<ApplicantData> _data;
  @override
  @JsonKey()
  List<ApplicantData> get data {
    if (_data is EqualUnmodifiableListView) return _data;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_data);
  }

  @override
  String toString() {
    return 'ApplicantResponse(code: $code, status: $status, message: $message, data: $data)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ApplicantResponseImpl &&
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

  /// Create a copy of ApplicantResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ApplicantResponseImplCopyWith<_$ApplicantResponseImpl> get copyWith =>
      __$$ApplicantResponseImplCopyWithImpl<_$ApplicantResponseImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$ApplicantResponseImplToJson(this);
  }
}

abstract class _ApplicantResponse implements ApplicantResponse {
  const factory _ApplicantResponse({
    final int? code,
    final String? status,
    final String? message,
    final List<ApplicantData> data,
  }) = _$ApplicantResponseImpl;

  factory _ApplicantResponse.fromJson(Map<String, dynamic> json) =
      _$ApplicantResponseImpl.fromJson;

  @override
  int? get code;
  @override
  String? get status;
  @override
  String? get message;
  @override
  List<ApplicantData> get data;

  /// Create a copy of ApplicantResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ApplicantResponseImplCopyWith<_$ApplicantResponseImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

ApplicantData _$ApplicantDataFromJson(Map<String, dynamic> json) {
  return _ApplicantData.fromJson(json);
}

/// @nodoc
mixin _$ApplicantData {
  @JsonKey(name: 'apply_id')
  String? get applyId => throw _privateConstructorUsedError;
  @JsonKey(name: 'challenge_id')
  String? get challengeId => throw _privateConstructorUsedError;
  @JsonKey(name: 'applicant_user_id')
  String? get applicantUserId => throw _privateConstructorUsedError;
  @JsonKey(name: 'applicant_name')
  String? get applicantName => throw _privateConstructorUsedError;
  @JsonKey(name: 'average_rating')
  String? get averageRating => throw _privateConstructorUsedError;
  @JsonKey(name: 'applicant_email')
  String? get applicantEmail => throw _privateConstructorUsedError;
  @JsonKey(name: 'applicant_mobile')
  String? get applicantMobile => throw _privateConstructorUsedError;
  @JsonKey(name: 'user_image')
  String? get userImage => throw _privateConstructorUsedError;
  @JsonKey(name: 'applicant_profile_image')
  String? get applicantProfileImage => throw _privateConstructorUsedError;
  @JsonKey(name: 'apply_date')
  String? get applyDate => throw _privateConstructorUsedError;
  @JsonKey(name: 'proposed_problem_solution')
  String? get proposedProblemSolution => throw _privateConstructorUsedError;
  @JsonKey(name: 'proposed_problem_description')
  String? get proposedProblemDescription => throw _privateConstructorUsedError;
  @JsonKey(name: 'applied_status')
  String? get appliedStatus => throw _privateConstructorUsedError;
  @JsonKey(name: 'applicant_documents')
  List<ChallengeApplicantDocument> get applicantDocuments =>
      throw _privateConstructorUsedError;

  /// Serializes this ApplicantData to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of ApplicantData
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ApplicantDataCopyWith<ApplicantData> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ApplicantDataCopyWith<$Res> {
  factory $ApplicantDataCopyWith(
    ApplicantData value,
    $Res Function(ApplicantData) then,
  ) = _$ApplicantDataCopyWithImpl<$Res, ApplicantData>;
  @useResult
  $Res call({
    @JsonKey(name: 'apply_id') String? applyId,
    @JsonKey(name: 'challenge_id') String? challengeId,
    @JsonKey(name: 'applicant_user_id') String? applicantUserId,
    @JsonKey(name: 'applicant_name') String? applicantName,
    @JsonKey(name: 'average_rating') String? averageRating,
    @JsonKey(name: 'applicant_email') String? applicantEmail,
    @JsonKey(name: 'applicant_mobile') String? applicantMobile,
    @JsonKey(name: 'user_image') String? userImage,
    @JsonKey(name: 'applicant_profile_image') String? applicantProfileImage,
    @JsonKey(name: 'apply_date') String? applyDate,
    @JsonKey(name: 'proposed_problem_solution') String? proposedProblemSolution,
    @JsonKey(name: 'proposed_problem_description')
    String? proposedProblemDescription,
    @JsonKey(name: 'applied_status') String? appliedStatus,
    @JsonKey(name: 'applicant_documents')
    List<ChallengeApplicantDocument> applicantDocuments,
  });
}

/// @nodoc
class _$ApplicantDataCopyWithImpl<$Res, $Val extends ApplicantData>
    implements $ApplicantDataCopyWith<$Res> {
  _$ApplicantDataCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ApplicantData
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? applyId = freezed,
    Object? challengeId = freezed,
    Object? applicantUserId = freezed,
    Object? applicantName = freezed,
    Object? averageRating = freezed,
    Object? applicantEmail = freezed,
    Object? applicantMobile = freezed,
    Object? userImage = freezed,
    Object? applicantProfileImage = freezed,
    Object? applyDate = freezed,
    Object? proposedProblemSolution = freezed,
    Object? proposedProblemDescription = freezed,
    Object? appliedStatus = freezed,
    Object? applicantDocuments = null,
  }) {
    return _then(
      _value.copyWith(
            applyId: freezed == applyId
                ? _value.applyId
                : applyId // ignore: cast_nullable_to_non_nullable
                      as String?,
            challengeId: freezed == challengeId
                ? _value.challengeId
                : challengeId // ignore: cast_nullable_to_non_nullable
                      as String?,
            applicantUserId: freezed == applicantUserId
                ? _value.applicantUserId
                : applicantUserId // ignore: cast_nullable_to_non_nullable
                      as String?,
            applicantName: freezed == applicantName
                ? _value.applicantName
                : applicantName // ignore: cast_nullable_to_non_nullable
                      as String?,
            averageRating: freezed == averageRating
                ? _value.averageRating
                : averageRating // ignore: cast_nullable_to_non_nullable
                      as String?,
            applicantEmail: freezed == applicantEmail
                ? _value.applicantEmail
                : applicantEmail // ignore: cast_nullable_to_non_nullable
                      as String?,
            applicantMobile: freezed == applicantMobile
                ? _value.applicantMobile
                : applicantMobile // ignore: cast_nullable_to_non_nullable
                      as String?,
            userImage: freezed == userImage
                ? _value.userImage
                : userImage // ignore: cast_nullable_to_non_nullable
                      as String?,
            applicantProfileImage: freezed == applicantProfileImage
                ? _value.applicantProfileImage
                : applicantProfileImage // ignore: cast_nullable_to_non_nullable
                      as String?,
            applyDate: freezed == applyDate
                ? _value.applyDate
                : applyDate // ignore: cast_nullable_to_non_nullable
                      as String?,
            proposedProblemSolution: freezed == proposedProblemSolution
                ? _value.proposedProblemSolution
                : proposedProblemSolution // ignore: cast_nullable_to_non_nullable
                      as String?,
            proposedProblemDescription: freezed == proposedProblemDescription
                ? _value.proposedProblemDescription
                : proposedProblemDescription // ignore: cast_nullable_to_non_nullable
                      as String?,
            appliedStatus: freezed == appliedStatus
                ? _value.appliedStatus
                : appliedStatus // ignore: cast_nullable_to_non_nullable
                      as String?,
            applicantDocuments: null == applicantDocuments
                ? _value.applicantDocuments
                : applicantDocuments // ignore: cast_nullable_to_non_nullable
                      as List<ChallengeApplicantDocument>,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$ApplicantDataImplCopyWith<$Res>
    implements $ApplicantDataCopyWith<$Res> {
  factory _$$ApplicantDataImplCopyWith(
    _$ApplicantDataImpl value,
    $Res Function(_$ApplicantDataImpl) then,
  ) = __$$ApplicantDataImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    @JsonKey(name: 'apply_id') String? applyId,
    @JsonKey(name: 'challenge_id') String? challengeId,
    @JsonKey(name: 'applicant_user_id') String? applicantUserId,
    @JsonKey(name: 'applicant_name') String? applicantName,
    @JsonKey(name: 'average_rating') String? averageRating,
    @JsonKey(name: 'applicant_email') String? applicantEmail,
    @JsonKey(name: 'applicant_mobile') String? applicantMobile,
    @JsonKey(name: 'user_image') String? userImage,
    @JsonKey(name: 'applicant_profile_image') String? applicantProfileImage,
    @JsonKey(name: 'apply_date') String? applyDate,
    @JsonKey(name: 'proposed_problem_solution') String? proposedProblemSolution,
    @JsonKey(name: 'proposed_problem_description')
    String? proposedProblemDescription,
    @JsonKey(name: 'applied_status') String? appliedStatus,
    @JsonKey(name: 'applicant_documents')
    List<ChallengeApplicantDocument> applicantDocuments,
  });
}

/// @nodoc
class __$$ApplicantDataImplCopyWithImpl<$Res>
    extends _$ApplicantDataCopyWithImpl<$Res, _$ApplicantDataImpl>
    implements _$$ApplicantDataImplCopyWith<$Res> {
  __$$ApplicantDataImplCopyWithImpl(
    _$ApplicantDataImpl _value,
    $Res Function(_$ApplicantDataImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of ApplicantData
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? applyId = freezed,
    Object? challengeId = freezed,
    Object? applicantUserId = freezed,
    Object? applicantName = freezed,
    Object? averageRating = freezed,
    Object? applicantEmail = freezed,
    Object? applicantMobile = freezed,
    Object? userImage = freezed,
    Object? applicantProfileImage = freezed,
    Object? applyDate = freezed,
    Object? proposedProblemSolution = freezed,
    Object? proposedProblemDescription = freezed,
    Object? appliedStatus = freezed,
    Object? applicantDocuments = null,
  }) {
    return _then(
      _$ApplicantDataImpl(
        applyId: freezed == applyId
            ? _value.applyId
            : applyId // ignore: cast_nullable_to_non_nullable
                  as String?,
        challengeId: freezed == challengeId
            ? _value.challengeId
            : challengeId // ignore: cast_nullable_to_non_nullable
                  as String?,
        applicantUserId: freezed == applicantUserId
            ? _value.applicantUserId
            : applicantUserId // ignore: cast_nullable_to_non_nullable
                  as String?,
        applicantName: freezed == applicantName
            ? _value.applicantName
            : applicantName // ignore: cast_nullable_to_non_nullable
                  as String?,
        averageRating: freezed == averageRating
            ? _value.averageRating
            : averageRating // ignore: cast_nullable_to_non_nullable
                  as String?,
        applicantEmail: freezed == applicantEmail
            ? _value.applicantEmail
            : applicantEmail // ignore: cast_nullable_to_non_nullable
                  as String?,
        applicantMobile: freezed == applicantMobile
            ? _value.applicantMobile
            : applicantMobile // ignore: cast_nullable_to_non_nullable
                  as String?,
        userImage: freezed == userImage
            ? _value.userImage
            : userImage // ignore: cast_nullable_to_non_nullable
                  as String?,
        applicantProfileImage: freezed == applicantProfileImage
            ? _value.applicantProfileImage
            : applicantProfileImage // ignore: cast_nullable_to_non_nullable
                  as String?,
        applyDate: freezed == applyDate
            ? _value.applyDate
            : applyDate // ignore: cast_nullable_to_non_nullable
                  as String?,
        proposedProblemSolution: freezed == proposedProblemSolution
            ? _value.proposedProblemSolution
            : proposedProblemSolution // ignore: cast_nullable_to_non_nullable
                  as String?,
        proposedProblemDescription: freezed == proposedProblemDescription
            ? _value.proposedProblemDescription
            : proposedProblemDescription // ignore: cast_nullable_to_non_nullable
                  as String?,
        appliedStatus: freezed == appliedStatus
            ? _value.appliedStatus
            : appliedStatus // ignore: cast_nullable_to_non_nullable
                  as String?,
        applicantDocuments: null == applicantDocuments
            ? _value._applicantDocuments
            : applicantDocuments // ignore: cast_nullable_to_non_nullable
                  as List<ChallengeApplicantDocument>,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$ApplicantDataImpl implements _ApplicantData {
  const _$ApplicantDataImpl({
    @JsonKey(name: 'apply_id') this.applyId,
    @JsonKey(name: 'challenge_id') this.challengeId,
    @JsonKey(name: 'applicant_user_id') this.applicantUserId,
    @JsonKey(name: 'applicant_name') this.applicantName,
    @JsonKey(name: 'average_rating') this.averageRating,
    @JsonKey(name: 'applicant_email') this.applicantEmail,
    @JsonKey(name: 'applicant_mobile') this.applicantMobile,
    @JsonKey(name: 'user_image') this.userImage,
    @JsonKey(name: 'applicant_profile_image') this.applicantProfileImage,
    @JsonKey(name: 'apply_date') this.applyDate,
    @JsonKey(name: 'proposed_problem_solution') this.proposedProblemSolution,
    @JsonKey(name: 'proposed_problem_description')
    this.proposedProblemDescription,
    @JsonKey(name: 'applied_status') this.appliedStatus,
    @JsonKey(name: 'applicant_documents')
    final List<ChallengeApplicantDocument> applicantDocuments = const [],
  }) : _applicantDocuments = applicantDocuments;

  factory _$ApplicantDataImpl.fromJson(Map<String, dynamic> json) =>
      _$$ApplicantDataImplFromJson(json);

  @override
  @JsonKey(name: 'apply_id')
  final String? applyId;
  @override
  @JsonKey(name: 'challenge_id')
  final String? challengeId;
  @override
  @JsonKey(name: 'applicant_user_id')
  final String? applicantUserId;
  @override
  @JsonKey(name: 'applicant_name')
  final String? applicantName;
  @override
  @JsonKey(name: 'average_rating')
  final String? averageRating;
  @override
  @JsonKey(name: 'applicant_email')
  final String? applicantEmail;
  @override
  @JsonKey(name: 'applicant_mobile')
  final String? applicantMobile;
  @override
  @JsonKey(name: 'user_image')
  final String? userImage;
  @override
  @JsonKey(name: 'applicant_profile_image')
  final String? applicantProfileImage;
  @override
  @JsonKey(name: 'apply_date')
  final String? applyDate;
  @override
  @JsonKey(name: 'proposed_problem_solution')
  final String? proposedProblemSolution;
  @override
  @JsonKey(name: 'proposed_problem_description')
  final String? proposedProblemDescription;
  @override
  @JsonKey(name: 'applied_status')
  final String? appliedStatus;
  final List<ChallengeApplicantDocument> _applicantDocuments;
  @override
  @JsonKey(name: 'applicant_documents')
  List<ChallengeApplicantDocument> get applicantDocuments {
    if (_applicantDocuments is EqualUnmodifiableListView)
      return _applicantDocuments;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_applicantDocuments);
  }

  @override
  String toString() {
    return 'ApplicantData(applyId: $applyId, challengeId: $challengeId, applicantUserId: $applicantUserId, applicantName: $applicantName, averageRating: $averageRating, applicantEmail: $applicantEmail, applicantMobile: $applicantMobile, userImage: $userImage, applicantProfileImage: $applicantProfileImage, applyDate: $applyDate, proposedProblemSolution: $proposedProblemSolution, proposedProblemDescription: $proposedProblemDescription, appliedStatus: $appliedStatus, applicantDocuments: $applicantDocuments)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ApplicantDataImpl &&
            (identical(other.applyId, applyId) || other.applyId == applyId) &&
            (identical(other.challengeId, challengeId) ||
                other.challengeId == challengeId) &&
            (identical(other.applicantUserId, applicantUserId) ||
                other.applicantUserId == applicantUserId) &&
            (identical(other.applicantName, applicantName) ||
                other.applicantName == applicantName) &&
            (identical(other.averageRating, averageRating) ||
                other.averageRating == averageRating) &&
            (identical(other.applicantEmail, applicantEmail) ||
                other.applicantEmail == applicantEmail) &&
            (identical(other.applicantMobile, applicantMobile) ||
                other.applicantMobile == applicantMobile) &&
            (identical(other.userImage, userImage) ||
                other.userImage == userImage) &&
            (identical(other.applicantProfileImage, applicantProfileImage) ||
                other.applicantProfileImage == applicantProfileImage) &&
            (identical(other.applyDate, applyDate) ||
                other.applyDate == applyDate) &&
            (identical(
                  other.proposedProblemSolution,
                  proposedProblemSolution,
                ) ||
                other.proposedProblemSolution == proposedProblemSolution) &&
            (identical(
                  other.proposedProblemDescription,
                  proposedProblemDescription,
                ) ||
                other.proposedProblemDescription ==
                    proposedProblemDescription) &&
            (identical(other.appliedStatus, appliedStatus) ||
                other.appliedStatus == appliedStatus) &&
            const DeepCollectionEquality().equals(
              other._applicantDocuments,
              _applicantDocuments,
            ));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    applyId,
    challengeId,
    applicantUserId,
    applicantName,
    averageRating,
    applicantEmail,
    applicantMobile,
    userImage,
    applicantProfileImage,
    applyDate,
    proposedProblemSolution,
    proposedProblemDescription,
    appliedStatus,
    const DeepCollectionEquality().hash(_applicantDocuments),
  );

  /// Create a copy of ApplicantData
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ApplicantDataImplCopyWith<_$ApplicantDataImpl> get copyWith =>
      __$$ApplicantDataImplCopyWithImpl<_$ApplicantDataImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ApplicantDataImplToJson(this);
  }
}

abstract class _ApplicantData implements ApplicantData {
  const factory _ApplicantData({
    @JsonKey(name: 'apply_id') final String? applyId,
    @JsonKey(name: 'challenge_id') final String? challengeId,
    @JsonKey(name: 'applicant_user_id') final String? applicantUserId,
    @JsonKey(name: 'applicant_name') final String? applicantName,
    @JsonKey(name: 'average_rating') final String? averageRating,
    @JsonKey(name: 'applicant_email') final String? applicantEmail,
    @JsonKey(name: 'applicant_mobile') final String? applicantMobile,
    @JsonKey(name: 'user_image') final String? userImage,
    @JsonKey(name: 'applicant_profile_image')
    final String? applicantProfileImage,
    @JsonKey(name: 'apply_date') final String? applyDate,
    @JsonKey(name: 'proposed_problem_solution')
    final String? proposedProblemSolution,
    @JsonKey(name: 'proposed_problem_description')
    final String? proposedProblemDescription,
    @JsonKey(name: 'applied_status') final String? appliedStatus,
    @JsonKey(name: 'applicant_documents')
    final List<ChallengeApplicantDocument> applicantDocuments,
  }) = _$ApplicantDataImpl;

  factory _ApplicantData.fromJson(Map<String, dynamic> json) =
      _$ApplicantDataImpl.fromJson;

  @override
  @JsonKey(name: 'apply_id')
  String? get applyId;
  @override
  @JsonKey(name: 'challenge_id')
  String? get challengeId;
  @override
  @JsonKey(name: 'applicant_user_id')
  String? get applicantUserId;
  @override
  @JsonKey(name: 'applicant_name')
  String? get applicantName;
  @override
  @JsonKey(name: 'average_rating')
  String? get averageRating;
  @override
  @JsonKey(name: 'applicant_email')
  String? get applicantEmail;
  @override
  @JsonKey(name: 'applicant_mobile')
  String? get applicantMobile;
  @override
  @JsonKey(name: 'user_image')
  String? get userImage;
  @override
  @JsonKey(name: 'applicant_profile_image')
  String? get applicantProfileImage;
  @override
  @JsonKey(name: 'apply_date')
  String? get applyDate;
  @override
  @JsonKey(name: 'proposed_problem_solution')
  String? get proposedProblemSolution;
  @override
  @JsonKey(name: 'proposed_problem_description')
  String? get proposedProblemDescription;
  @override
  @JsonKey(name: 'applied_status')
  String? get appliedStatus;
  @override
  @JsonKey(name: 'applicant_documents')
  List<ChallengeApplicantDocument> get applicantDocuments;

  /// Create a copy of ApplicantData
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ApplicantDataImplCopyWith<_$ApplicantDataImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

OngoingChallengeResponse _$OngoingChallengeResponseFromJson(
  Map<String, dynamic> json,
) {
  return _OngoingChallengeResponse.fromJson(json);
}

/// @nodoc
mixin _$OngoingChallengeResponse {
  int? get code => throw _privateConstructorUsedError;
  String? get status => throw _privateConstructorUsedError;
  String? get message => throw _privateConstructorUsedError;
  List<OngoingChallengeData> get data => throw _privateConstructorUsedError;

  /// Serializes this OngoingChallengeResponse to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of OngoingChallengeResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $OngoingChallengeResponseCopyWith<OngoingChallengeResponse> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $OngoingChallengeResponseCopyWith<$Res> {
  factory $OngoingChallengeResponseCopyWith(
    OngoingChallengeResponse value,
    $Res Function(OngoingChallengeResponse) then,
  ) = _$OngoingChallengeResponseCopyWithImpl<$Res, OngoingChallengeResponse>;
  @useResult
  $Res call({
    int? code,
    String? status,
    String? message,
    List<OngoingChallengeData> data,
  });
}

/// @nodoc
class _$OngoingChallengeResponseCopyWithImpl<
  $Res,
  $Val extends OngoingChallengeResponse
>
    implements $OngoingChallengeResponseCopyWith<$Res> {
  _$OngoingChallengeResponseCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of OngoingChallengeResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? code = freezed,
    Object? status = freezed,
    Object? message = freezed,
    Object? data = null,
  }) {
    return _then(
      _value.copyWith(
            code: freezed == code
                ? _value.code
                : code // ignore: cast_nullable_to_non_nullable
                      as int?,
            status: freezed == status
                ? _value.status
                : status // ignore: cast_nullable_to_non_nullable
                      as String?,
            message: freezed == message
                ? _value.message
                : message // ignore: cast_nullable_to_non_nullable
                      as String?,
            data: null == data
                ? _value.data
                : data // ignore: cast_nullable_to_non_nullable
                      as List<OngoingChallengeData>,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$OngoingChallengeResponseImplCopyWith<$Res>
    implements $OngoingChallengeResponseCopyWith<$Res> {
  factory _$$OngoingChallengeResponseImplCopyWith(
    _$OngoingChallengeResponseImpl value,
    $Res Function(_$OngoingChallengeResponseImpl) then,
  ) = __$$OngoingChallengeResponseImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    int? code,
    String? status,
    String? message,
    List<OngoingChallengeData> data,
  });
}

/// @nodoc
class __$$OngoingChallengeResponseImplCopyWithImpl<$Res>
    extends
        _$OngoingChallengeResponseCopyWithImpl<
          $Res,
          _$OngoingChallengeResponseImpl
        >
    implements _$$OngoingChallengeResponseImplCopyWith<$Res> {
  __$$OngoingChallengeResponseImplCopyWithImpl(
    _$OngoingChallengeResponseImpl _value,
    $Res Function(_$OngoingChallengeResponseImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of OngoingChallengeResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? code = freezed,
    Object? status = freezed,
    Object? message = freezed,
    Object? data = null,
  }) {
    return _then(
      _$OngoingChallengeResponseImpl(
        code: freezed == code
            ? _value.code
            : code // ignore: cast_nullable_to_non_nullable
                  as int?,
        status: freezed == status
            ? _value.status
            : status // ignore: cast_nullable_to_non_nullable
                  as String?,
        message: freezed == message
            ? _value.message
            : message // ignore: cast_nullable_to_non_nullable
                  as String?,
        data: null == data
            ? _value._data
            : data // ignore: cast_nullable_to_non_nullable
                  as List<OngoingChallengeData>,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$OngoingChallengeResponseImpl implements _OngoingChallengeResponse {
  const _$OngoingChallengeResponseImpl({
    this.code,
    this.status,
    this.message,
    final List<OngoingChallengeData> data = const [],
  }) : _data = data;

  factory _$OngoingChallengeResponseImpl.fromJson(Map<String, dynamic> json) =>
      _$$OngoingChallengeResponseImplFromJson(json);

  @override
  final int? code;
  @override
  final String? status;
  @override
  final String? message;
  final List<OngoingChallengeData> _data;
  @override
  @JsonKey()
  List<OngoingChallengeData> get data {
    if (_data is EqualUnmodifiableListView) return _data;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_data);
  }

  @override
  String toString() {
    return 'OngoingChallengeResponse(code: $code, status: $status, message: $message, data: $data)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$OngoingChallengeResponseImpl &&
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

  /// Create a copy of OngoingChallengeResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$OngoingChallengeResponseImplCopyWith<_$OngoingChallengeResponseImpl>
  get copyWith =>
      __$$OngoingChallengeResponseImplCopyWithImpl<
        _$OngoingChallengeResponseImpl
      >(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$OngoingChallengeResponseImplToJson(this);
  }
}

abstract class _OngoingChallengeResponse implements OngoingChallengeResponse {
  const factory _OngoingChallengeResponse({
    final int? code,
    final String? status,
    final String? message,
    final List<OngoingChallengeData> data,
  }) = _$OngoingChallengeResponseImpl;

  factory _OngoingChallengeResponse.fromJson(Map<String, dynamic> json) =
      _$OngoingChallengeResponseImpl.fromJson;

  @override
  int? get code;
  @override
  String? get status;
  @override
  String? get message;
  @override
  List<OngoingChallengeData> get data;

  /// Create a copy of OngoingChallengeResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$OngoingChallengeResponseImplCopyWith<_$OngoingChallengeResponseImpl>
  get copyWith => throw _privateConstructorUsedError;
}

OngoingChallengeData _$OngoingChallengeDataFromJson(Map<String, dynamic> json) {
  return _OngoingChallengeData.fromJson(json);
}

/// @nodoc
mixin _$OngoingChallengeData {
  @JsonKey(name: 'challenge_id')
  String? get challengeId => throw _privateConstructorUsedError;
  @JsonKey(name: 'challenge_user_id')
  String? get challengeUserId => throw _privateConstructorUsedError;
  @JsonKey(name: 'challenge_user_name')
  String? get challengeUserName => throw _privateConstructorUsedError;
  @JsonKey(name: 'challenge_user_email')
  String? get challengeUserEmail => throw _privateConstructorUsedError;
  @JsonKey(name: 'challenge_user_mobile')
  String? get challengeUserMobile => throw _privateConstructorUsedError;
  @JsonKey(name: 'challenge_user_image')
  String? get challengeUserImage => throw _privateConstructorUsedError;
  @JsonKey(name: 'challenge_type')
  String? get challengeType => throw _privateConstructorUsedError;
  @JsonKey(name: 'challenge_title')
  String? get challengeTitle => throw _privateConstructorUsedError;
  @JsonKey(name: 'proposed_problem_statement')
  String? get proposedProblemStatement => throw _privateConstructorUsedError;
  @JsonKey(name: 'proposed_problem_description')
  String? get proposedProblemDescription => throw _privateConstructorUsedError;
  String? get reward => throw _privateConstructorUsedError;
  @JsonKey(name: 'start_date')
  String? get startDate => throw _privateConstructorUsedError;
  @JsonKey(name: 'end_date')
  String? get endDate => throw _privateConstructorUsedError;
  @JsonKey(name: 'challenge_documents')
  List<ChallengeFileDocument> get challengeDocuments =>
      throw _privateConstructorUsedError;
  @JsonKey(name: 'applicant_apply_info')
  List<ApplicantApplyInfo> get applicantApplyInfo =>
      throw _privateConstructorUsedError;
  @JsonKey(name: 'posted_by')
  List<ChallengePostedBy> get postedBy => throw _privateConstructorUsedError;

  /// Serializes this OngoingChallengeData to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of OngoingChallengeData
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $OngoingChallengeDataCopyWith<OngoingChallengeData> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $OngoingChallengeDataCopyWith<$Res> {
  factory $OngoingChallengeDataCopyWith(
    OngoingChallengeData value,
    $Res Function(OngoingChallengeData) then,
  ) = _$OngoingChallengeDataCopyWithImpl<$Res, OngoingChallengeData>;
  @useResult
  $Res call({
    @JsonKey(name: 'challenge_id') String? challengeId,
    @JsonKey(name: 'challenge_user_id') String? challengeUserId,
    @JsonKey(name: 'challenge_user_name') String? challengeUserName,
    @JsonKey(name: 'challenge_user_email') String? challengeUserEmail,
    @JsonKey(name: 'challenge_user_mobile') String? challengeUserMobile,
    @JsonKey(name: 'challenge_user_image') String? challengeUserImage,
    @JsonKey(name: 'challenge_type') String? challengeType,
    @JsonKey(name: 'challenge_title') String? challengeTitle,
    @JsonKey(name: 'proposed_problem_statement')
    String? proposedProblemStatement,
    @JsonKey(name: 'proposed_problem_description')
    String? proposedProblemDescription,
    String? reward,
    @JsonKey(name: 'start_date') String? startDate,
    @JsonKey(name: 'end_date') String? endDate,
    @JsonKey(name: 'challenge_documents')
    List<ChallengeFileDocument> challengeDocuments,
    @JsonKey(name: 'applicant_apply_info')
    List<ApplicantApplyInfo> applicantApplyInfo,
    @JsonKey(name: 'posted_by') List<ChallengePostedBy> postedBy,
  });
}

/// @nodoc
class _$OngoingChallengeDataCopyWithImpl<
  $Res,
  $Val extends OngoingChallengeData
>
    implements $OngoingChallengeDataCopyWith<$Res> {
  _$OngoingChallengeDataCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of OngoingChallengeData
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? challengeId = freezed,
    Object? challengeUserId = freezed,
    Object? challengeUserName = freezed,
    Object? challengeUserEmail = freezed,
    Object? challengeUserMobile = freezed,
    Object? challengeUserImage = freezed,
    Object? challengeType = freezed,
    Object? challengeTitle = freezed,
    Object? proposedProblemStatement = freezed,
    Object? proposedProblemDescription = freezed,
    Object? reward = freezed,
    Object? startDate = freezed,
    Object? endDate = freezed,
    Object? challengeDocuments = null,
    Object? applicantApplyInfo = null,
    Object? postedBy = null,
  }) {
    return _then(
      _value.copyWith(
            challengeId: freezed == challengeId
                ? _value.challengeId
                : challengeId // ignore: cast_nullable_to_non_nullable
                      as String?,
            challengeUserId: freezed == challengeUserId
                ? _value.challengeUserId
                : challengeUserId // ignore: cast_nullable_to_non_nullable
                      as String?,
            challengeUserName: freezed == challengeUserName
                ? _value.challengeUserName
                : challengeUserName // ignore: cast_nullable_to_non_nullable
                      as String?,
            challengeUserEmail: freezed == challengeUserEmail
                ? _value.challengeUserEmail
                : challengeUserEmail // ignore: cast_nullable_to_non_nullable
                      as String?,
            challengeUserMobile: freezed == challengeUserMobile
                ? _value.challengeUserMobile
                : challengeUserMobile // ignore: cast_nullable_to_non_nullable
                      as String?,
            challengeUserImage: freezed == challengeUserImage
                ? _value.challengeUserImage
                : challengeUserImage // ignore: cast_nullable_to_non_nullable
                      as String?,
            challengeType: freezed == challengeType
                ? _value.challengeType
                : challengeType // ignore: cast_nullable_to_non_nullable
                      as String?,
            challengeTitle: freezed == challengeTitle
                ? _value.challengeTitle
                : challengeTitle // ignore: cast_nullable_to_non_nullable
                      as String?,
            proposedProblemStatement: freezed == proposedProblemStatement
                ? _value.proposedProblemStatement
                : proposedProblemStatement // ignore: cast_nullable_to_non_nullable
                      as String?,
            proposedProblemDescription: freezed == proposedProblemDescription
                ? _value.proposedProblemDescription
                : proposedProblemDescription // ignore: cast_nullable_to_non_nullable
                      as String?,
            reward: freezed == reward
                ? _value.reward
                : reward // ignore: cast_nullable_to_non_nullable
                      as String?,
            startDate: freezed == startDate
                ? _value.startDate
                : startDate // ignore: cast_nullable_to_non_nullable
                      as String?,
            endDate: freezed == endDate
                ? _value.endDate
                : endDate // ignore: cast_nullable_to_non_nullable
                      as String?,
            challengeDocuments: null == challengeDocuments
                ? _value.challengeDocuments
                : challengeDocuments // ignore: cast_nullable_to_non_nullable
                      as List<ChallengeFileDocument>,
            applicantApplyInfo: null == applicantApplyInfo
                ? _value.applicantApplyInfo
                : applicantApplyInfo // ignore: cast_nullable_to_non_nullable
                      as List<ApplicantApplyInfo>,
            postedBy: null == postedBy
                ? _value.postedBy
                : postedBy // ignore: cast_nullable_to_non_nullable
                      as List<ChallengePostedBy>,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$OngoingChallengeDataImplCopyWith<$Res>
    implements $OngoingChallengeDataCopyWith<$Res> {
  factory _$$OngoingChallengeDataImplCopyWith(
    _$OngoingChallengeDataImpl value,
    $Res Function(_$OngoingChallengeDataImpl) then,
  ) = __$$OngoingChallengeDataImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    @JsonKey(name: 'challenge_id') String? challengeId,
    @JsonKey(name: 'challenge_user_id') String? challengeUserId,
    @JsonKey(name: 'challenge_user_name') String? challengeUserName,
    @JsonKey(name: 'challenge_user_email') String? challengeUserEmail,
    @JsonKey(name: 'challenge_user_mobile') String? challengeUserMobile,
    @JsonKey(name: 'challenge_user_image') String? challengeUserImage,
    @JsonKey(name: 'challenge_type') String? challengeType,
    @JsonKey(name: 'challenge_title') String? challengeTitle,
    @JsonKey(name: 'proposed_problem_statement')
    String? proposedProblemStatement,
    @JsonKey(name: 'proposed_problem_description')
    String? proposedProblemDescription,
    String? reward,
    @JsonKey(name: 'start_date') String? startDate,
    @JsonKey(name: 'end_date') String? endDate,
    @JsonKey(name: 'challenge_documents')
    List<ChallengeFileDocument> challengeDocuments,
    @JsonKey(name: 'applicant_apply_info')
    List<ApplicantApplyInfo> applicantApplyInfo,
    @JsonKey(name: 'posted_by') List<ChallengePostedBy> postedBy,
  });
}

/// @nodoc
class __$$OngoingChallengeDataImplCopyWithImpl<$Res>
    extends _$OngoingChallengeDataCopyWithImpl<$Res, _$OngoingChallengeDataImpl>
    implements _$$OngoingChallengeDataImplCopyWith<$Res> {
  __$$OngoingChallengeDataImplCopyWithImpl(
    _$OngoingChallengeDataImpl _value,
    $Res Function(_$OngoingChallengeDataImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of OngoingChallengeData
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? challengeId = freezed,
    Object? challengeUserId = freezed,
    Object? challengeUserName = freezed,
    Object? challengeUserEmail = freezed,
    Object? challengeUserMobile = freezed,
    Object? challengeUserImage = freezed,
    Object? challengeType = freezed,
    Object? challengeTitle = freezed,
    Object? proposedProblemStatement = freezed,
    Object? proposedProblemDescription = freezed,
    Object? reward = freezed,
    Object? startDate = freezed,
    Object? endDate = freezed,
    Object? challengeDocuments = null,
    Object? applicantApplyInfo = null,
    Object? postedBy = null,
  }) {
    return _then(
      _$OngoingChallengeDataImpl(
        challengeId: freezed == challengeId
            ? _value.challengeId
            : challengeId // ignore: cast_nullable_to_non_nullable
                  as String?,
        challengeUserId: freezed == challengeUserId
            ? _value.challengeUserId
            : challengeUserId // ignore: cast_nullable_to_non_nullable
                  as String?,
        challengeUserName: freezed == challengeUserName
            ? _value.challengeUserName
            : challengeUserName // ignore: cast_nullable_to_non_nullable
                  as String?,
        challengeUserEmail: freezed == challengeUserEmail
            ? _value.challengeUserEmail
            : challengeUserEmail // ignore: cast_nullable_to_non_nullable
                  as String?,
        challengeUserMobile: freezed == challengeUserMobile
            ? _value.challengeUserMobile
            : challengeUserMobile // ignore: cast_nullable_to_non_nullable
                  as String?,
        challengeUserImage: freezed == challengeUserImage
            ? _value.challengeUserImage
            : challengeUserImage // ignore: cast_nullable_to_non_nullable
                  as String?,
        challengeType: freezed == challengeType
            ? _value.challengeType
            : challengeType // ignore: cast_nullable_to_non_nullable
                  as String?,
        challengeTitle: freezed == challengeTitle
            ? _value.challengeTitle
            : challengeTitle // ignore: cast_nullable_to_non_nullable
                  as String?,
        proposedProblemStatement: freezed == proposedProblemStatement
            ? _value.proposedProblemStatement
            : proposedProblemStatement // ignore: cast_nullable_to_non_nullable
                  as String?,
        proposedProblemDescription: freezed == proposedProblemDescription
            ? _value.proposedProblemDescription
            : proposedProblemDescription // ignore: cast_nullable_to_non_nullable
                  as String?,
        reward: freezed == reward
            ? _value.reward
            : reward // ignore: cast_nullable_to_non_nullable
                  as String?,
        startDate: freezed == startDate
            ? _value.startDate
            : startDate // ignore: cast_nullable_to_non_nullable
                  as String?,
        endDate: freezed == endDate
            ? _value.endDate
            : endDate // ignore: cast_nullable_to_non_nullable
                  as String?,
        challengeDocuments: null == challengeDocuments
            ? _value._challengeDocuments
            : challengeDocuments // ignore: cast_nullable_to_non_nullable
                  as List<ChallengeFileDocument>,
        applicantApplyInfo: null == applicantApplyInfo
            ? _value._applicantApplyInfo
            : applicantApplyInfo // ignore: cast_nullable_to_non_nullable
                  as List<ApplicantApplyInfo>,
        postedBy: null == postedBy
            ? _value._postedBy
            : postedBy // ignore: cast_nullable_to_non_nullable
                  as List<ChallengePostedBy>,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$OngoingChallengeDataImpl implements _OngoingChallengeData {
  const _$OngoingChallengeDataImpl({
    @JsonKey(name: 'challenge_id') this.challengeId,
    @JsonKey(name: 'challenge_user_id') this.challengeUserId,
    @JsonKey(name: 'challenge_user_name') this.challengeUserName,
    @JsonKey(name: 'challenge_user_email') this.challengeUserEmail,
    @JsonKey(name: 'challenge_user_mobile') this.challengeUserMobile,
    @JsonKey(name: 'challenge_user_image') this.challengeUserImage,
    @JsonKey(name: 'challenge_type') this.challengeType,
    @JsonKey(name: 'challenge_title') this.challengeTitle,
    @JsonKey(name: 'proposed_problem_statement') this.proposedProblemStatement,
    @JsonKey(name: 'proposed_problem_description')
    this.proposedProblemDescription,
    this.reward,
    @JsonKey(name: 'start_date') this.startDate,
    @JsonKey(name: 'end_date') this.endDate,
    @JsonKey(name: 'challenge_documents')
    final List<ChallengeFileDocument> challengeDocuments = const [],
    @JsonKey(name: 'applicant_apply_info')
    final List<ApplicantApplyInfo> applicantApplyInfo = const [],
    @JsonKey(name: 'posted_by')
    final List<ChallengePostedBy> postedBy = const [],
  }) : _challengeDocuments = challengeDocuments,
       _applicantApplyInfo = applicantApplyInfo,
       _postedBy = postedBy;

  factory _$OngoingChallengeDataImpl.fromJson(Map<String, dynamic> json) =>
      _$$OngoingChallengeDataImplFromJson(json);

  @override
  @JsonKey(name: 'challenge_id')
  final String? challengeId;
  @override
  @JsonKey(name: 'challenge_user_id')
  final String? challengeUserId;
  @override
  @JsonKey(name: 'challenge_user_name')
  final String? challengeUserName;
  @override
  @JsonKey(name: 'challenge_user_email')
  final String? challengeUserEmail;
  @override
  @JsonKey(name: 'challenge_user_mobile')
  final String? challengeUserMobile;
  @override
  @JsonKey(name: 'challenge_user_image')
  final String? challengeUserImage;
  @override
  @JsonKey(name: 'challenge_type')
  final String? challengeType;
  @override
  @JsonKey(name: 'challenge_title')
  final String? challengeTitle;
  @override
  @JsonKey(name: 'proposed_problem_statement')
  final String? proposedProblemStatement;
  @override
  @JsonKey(name: 'proposed_problem_description')
  final String? proposedProblemDescription;
  @override
  final String? reward;
  @override
  @JsonKey(name: 'start_date')
  final String? startDate;
  @override
  @JsonKey(name: 'end_date')
  final String? endDate;
  final List<ChallengeFileDocument> _challengeDocuments;
  @override
  @JsonKey(name: 'challenge_documents')
  List<ChallengeFileDocument> get challengeDocuments {
    if (_challengeDocuments is EqualUnmodifiableListView)
      return _challengeDocuments;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_challengeDocuments);
  }

  final List<ApplicantApplyInfo> _applicantApplyInfo;
  @override
  @JsonKey(name: 'applicant_apply_info')
  List<ApplicantApplyInfo> get applicantApplyInfo {
    if (_applicantApplyInfo is EqualUnmodifiableListView)
      return _applicantApplyInfo;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_applicantApplyInfo);
  }

  final List<ChallengePostedBy> _postedBy;
  @override
  @JsonKey(name: 'posted_by')
  List<ChallengePostedBy> get postedBy {
    if (_postedBy is EqualUnmodifiableListView) return _postedBy;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_postedBy);
  }

  @override
  String toString() {
    return 'OngoingChallengeData(challengeId: $challengeId, challengeUserId: $challengeUserId, challengeUserName: $challengeUserName, challengeUserEmail: $challengeUserEmail, challengeUserMobile: $challengeUserMobile, challengeUserImage: $challengeUserImage, challengeType: $challengeType, challengeTitle: $challengeTitle, proposedProblemStatement: $proposedProblemStatement, proposedProblemDescription: $proposedProblemDescription, reward: $reward, startDate: $startDate, endDate: $endDate, challengeDocuments: $challengeDocuments, applicantApplyInfo: $applicantApplyInfo, postedBy: $postedBy)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$OngoingChallengeDataImpl &&
            (identical(other.challengeId, challengeId) ||
                other.challengeId == challengeId) &&
            (identical(other.challengeUserId, challengeUserId) ||
                other.challengeUserId == challengeUserId) &&
            (identical(other.challengeUserName, challengeUserName) ||
                other.challengeUserName == challengeUserName) &&
            (identical(other.challengeUserEmail, challengeUserEmail) ||
                other.challengeUserEmail == challengeUserEmail) &&
            (identical(other.challengeUserMobile, challengeUserMobile) ||
                other.challengeUserMobile == challengeUserMobile) &&
            (identical(other.challengeUserImage, challengeUserImage) ||
                other.challengeUserImage == challengeUserImage) &&
            (identical(other.challengeType, challengeType) ||
                other.challengeType == challengeType) &&
            (identical(other.challengeTitle, challengeTitle) ||
                other.challengeTitle == challengeTitle) &&
            (identical(
                  other.proposedProblemStatement,
                  proposedProblemStatement,
                ) ||
                other.proposedProblemStatement == proposedProblemStatement) &&
            (identical(
                  other.proposedProblemDescription,
                  proposedProblemDescription,
                ) ||
                other.proposedProblemDescription ==
                    proposedProblemDescription) &&
            (identical(other.reward, reward) || other.reward == reward) &&
            (identical(other.startDate, startDate) ||
                other.startDate == startDate) &&
            (identical(other.endDate, endDate) || other.endDate == endDate) &&
            const DeepCollectionEquality().equals(
              other._challengeDocuments,
              _challengeDocuments,
            ) &&
            const DeepCollectionEquality().equals(
              other._applicantApplyInfo,
              _applicantApplyInfo,
            ) &&
            const DeepCollectionEquality().equals(other._postedBy, _postedBy));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    challengeId,
    challengeUserId,
    challengeUserName,
    challengeUserEmail,
    challengeUserMobile,
    challengeUserImage,
    challengeType,
    challengeTitle,
    proposedProblemStatement,
    proposedProblemDescription,
    reward,
    startDate,
    endDate,
    const DeepCollectionEquality().hash(_challengeDocuments),
    const DeepCollectionEquality().hash(_applicantApplyInfo),
    const DeepCollectionEquality().hash(_postedBy),
  );

  /// Create a copy of OngoingChallengeData
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$OngoingChallengeDataImplCopyWith<_$OngoingChallengeDataImpl>
  get copyWith =>
      __$$OngoingChallengeDataImplCopyWithImpl<_$OngoingChallengeDataImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$OngoingChallengeDataImplToJson(this);
  }
}

abstract class _OngoingChallengeData implements OngoingChallengeData {
  const factory _OngoingChallengeData({
    @JsonKey(name: 'challenge_id') final String? challengeId,
    @JsonKey(name: 'challenge_user_id') final String? challengeUserId,
    @JsonKey(name: 'challenge_user_name') final String? challengeUserName,
    @JsonKey(name: 'challenge_user_email') final String? challengeUserEmail,
    @JsonKey(name: 'challenge_user_mobile') final String? challengeUserMobile,
    @JsonKey(name: 'challenge_user_image') final String? challengeUserImage,
    @JsonKey(name: 'challenge_type') final String? challengeType,
    @JsonKey(name: 'challenge_title') final String? challengeTitle,
    @JsonKey(name: 'proposed_problem_statement')
    final String? proposedProblemStatement,
    @JsonKey(name: 'proposed_problem_description')
    final String? proposedProblemDescription,
    final String? reward,
    @JsonKey(name: 'start_date') final String? startDate,
    @JsonKey(name: 'end_date') final String? endDate,
    @JsonKey(name: 'challenge_documents')
    final List<ChallengeFileDocument> challengeDocuments,
    @JsonKey(name: 'applicant_apply_info')
    final List<ApplicantApplyInfo> applicantApplyInfo,
    @JsonKey(name: 'posted_by') final List<ChallengePostedBy> postedBy,
  }) = _$OngoingChallengeDataImpl;

  factory _OngoingChallengeData.fromJson(Map<String, dynamic> json) =
      _$OngoingChallengeDataImpl.fromJson;

  @override
  @JsonKey(name: 'challenge_id')
  String? get challengeId;
  @override
  @JsonKey(name: 'challenge_user_id')
  String? get challengeUserId;
  @override
  @JsonKey(name: 'challenge_user_name')
  String? get challengeUserName;
  @override
  @JsonKey(name: 'challenge_user_email')
  String? get challengeUserEmail;
  @override
  @JsonKey(name: 'challenge_user_mobile')
  String? get challengeUserMobile;
  @override
  @JsonKey(name: 'challenge_user_image')
  String? get challengeUserImage;
  @override
  @JsonKey(name: 'challenge_type')
  String? get challengeType;
  @override
  @JsonKey(name: 'challenge_title')
  String? get challengeTitle;
  @override
  @JsonKey(name: 'proposed_problem_statement')
  String? get proposedProblemStatement;
  @override
  @JsonKey(name: 'proposed_problem_description')
  String? get proposedProblemDescription;
  @override
  String? get reward;
  @override
  @JsonKey(name: 'start_date')
  String? get startDate;
  @override
  @JsonKey(name: 'end_date')
  String? get endDate;
  @override
  @JsonKey(name: 'challenge_documents')
  List<ChallengeFileDocument> get challengeDocuments;
  @override
  @JsonKey(name: 'applicant_apply_info')
  List<ApplicantApplyInfo> get applicantApplyInfo;
  @override
  @JsonKey(name: 'posted_by')
  List<ChallengePostedBy> get postedBy;

  /// Create a copy of OngoingChallengeData
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$OngoingChallengeDataImplCopyWith<_$OngoingChallengeDataImpl>
  get copyWith => throw _privateConstructorUsedError;
}

ApplicantApplyInfo _$ApplicantApplyInfoFromJson(Map<String, dynamic> json) {
  return _ApplicantApplyInfo.fromJson(json);
}

/// @nodoc
mixin _$ApplicantApplyInfo {
  @JsonKey(name: 'apply_id')
  String? get applyId => throw _privateConstructorUsedError;
  @JsonKey(name: 'challenge_id')
  String? get challengeId => throw _privateConstructorUsedError;
  @JsonKey(name: 'applicant_user_id')
  String? get applicantUserId => throw _privateConstructorUsedError;
  @JsonKey(name: 'applicant_name')
  String? get applicantName => throw _privateConstructorUsedError;
  @JsonKey(name: 'applicant_email')
  String? get applicantEmail => throw _privateConstructorUsedError;
  @JsonKey(name: 'applicant_mobile')
  String? get applicantMobile => throw _privateConstructorUsedError;
  @JsonKey(name: 'applicant_profile_image')
  String? get applicantProfileImage => throw _privateConstructorUsedError;
  @JsonKey(name: 'apply_date')
  String? get applyDate => throw _privateConstructorUsedError;
  @JsonKey(name: 'proposed_problem_solution')
  String? get proposedProblemSolution => throw _privateConstructorUsedError;
  @JsonKey(name: 'proposed_problem_description')
  String? get proposedProblemDescription => throw _privateConstructorUsedError;
  @JsonKey(name: 'applied_status')
  String? get appliedStatus => throw _privateConstructorUsedError;
  String? get designation => throw _privateConstructorUsedError;
  @JsonKey(name: 'applicant_documents')
  List<ChallengeApplicantDocument> get applicantDocuments =>
      throw _privateConstructorUsedError;

  /// Serializes this ApplicantApplyInfo to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of ApplicantApplyInfo
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ApplicantApplyInfoCopyWith<ApplicantApplyInfo> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ApplicantApplyInfoCopyWith<$Res> {
  factory $ApplicantApplyInfoCopyWith(
    ApplicantApplyInfo value,
    $Res Function(ApplicantApplyInfo) then,
  ) = _$ApplicantApplyInfoCopyWithImpl<$Res, ApplicantApplyInfo>;
  @useResult
  $Res call({
    @JsonKey(name: 'apply_id') String? applyId,
    @JsonKey(name: 'challenge_id') String? challengeId,
    @JsonKey(name: 'applicant_user_id') String? applicantUserId,
    @JsonKey(name: 'applicant_name') String? applicantName,
    @JsonKey(name: 'applicant_email') String? applicantEmail,
    @JsonKey(name: 'applicant_mobile') String? applicantMobile,
    @JsonKey(name: 'applicant_profile_image') String? applicantProfileImage,
    @JsonKey(name: 'apply_date') String? applyDate,
    @JsonKey(name: 'proposed_problem_solution') String? proposedProblemSolution,
    @JsonKey(name: 'proposed_problem_description')
    String? proposedProblemDescription,
    @JsonKey(name: 'applied_status') String? appliedStatus,
    String? designation,
    @JsonKey(name: 'applicant_documents')
    List<ChallengeApplicantDocument> applicantDocuments,
  });
}

/// @nodoc
class _$ApplicantApplyInfoCopyWithImpl<$Res, $Val extends ApplicantApplyInfo>
    implements $ApplicantApplyInfoCopyWith<$Res> {
  _$ApplicantApplyInfoCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ApplicantApplyInfo
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? applyId = freezed,
    Object? challengeId = freezed,
    Object? applicantUserId = freezed,
    Object? applicantName = freezed,
    Object? applicantEmail = freezed,
    Object? applicantMobile = freezed,
    Object? applicantProfileImage = freezed,
    Object? applyDate = freezed,
    Object? proposedProblemSolution = freezed,
    Object? proposedProblemDescription = freezed,
    Object? appliedStatus = freezed,
    Object? designation = freezed,
    Object? applicantDocuments = null,
  }) {
    return _then(
      _value.copyWith(
            applyId: freezed == applyId
                ? _value.applyId
                : applyId // ignore: cast_nullable_to_non_nullable
                      as String?,
            challengeId: freezed == challengeId
                ? _value.challengeId
                : challengeId // ignore: cast_nullable_to_non_nullable
                      as String?,
            applicantUserId: freezed == applicantUserId
                ? _value.applicantUserId
                : applicantUserId // ignore: cast_nullable_to_non_nullable
                      as String?,
            applicantName: freezed == applicantName
                ? _value.applicantName
                : applicantName // ignore: cast_nullable_to_non_nullable
                      as String?,
            applicantEmail: freezed == applicantEmail
                ? _value.applicantEmail
                : applicantEmail // ignore: cast_nullable_to_non_nullable
                      as String?,
            applicantMobile: freezed == applicantMobile
                ? _value.applicantMobile
                : applicantMobile // ignore: cast_nullable_to_non_nullable
                      as String?,
            applicantProfileImage: freezed == applicantProfileImage
                ? _value.applicantProfileImage
                : applicantProfileImage // ignore: cast_nullable_to_non_nullable
                      as String?,
            applyDate: freezed == applyDate
                ? _value.applyDate
                : applyDate // ignore: cast_nullable_to_non_nullable
                      as String?,
            proposedProblemSolution: freezed == proposedProblemSolution
                ? _value.proposedProblemSolution
                : proposedProblemSolution // ignore: cast_nullable_to_non_nullable
                      as String?,
            proposedProblemDescription: freezed == proposedProblemDescription
                ? _value.proposedProblemDescription
                : proposedProblemDescription // ignore: cast_nullable_to_non_nullable
                      as String?,
            appliedStatus: freezed == appliedStatus
                ? _value.appliedStatus
                : appliedStatus // ignore: cast_nullable_to_non_nullable
                      as String?,
            designation: freezed == designation
                ? _value.designation
                : designation // ignore: cast_nullable_to_non_nullable
                      as String?,
            applicantDocuments: null == applicantDocuments
                ? _value.applicantDocuments
                : applicantDocuments // ignore: cast_nullable_to_non_nullable
                      as List<ChallengeApplicantDocument>,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$ApplicantApplyInfoImplCopyWith<$Res>
    implements $ApplicantApplyInfoCopyWith<$Res> {
  factory _$$ApplicantApplyInfoImplCopyWith(
    _$ApplicantApplyInfoImpl value,
    $Res Function(_$ApplicantApplyInfoImpl) then,
  ) = __$$ApplicantApplyInfoImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    @JsonKey(name: 'apply_id') String? applyId,
    @JsonKey(name: 'challenge_id') String? challengeId,
    @JsonKey(name: 'applicant_user_id') String? applicantUserId,
    @JsonKey(name: 'applicant_name') String? applicantName,
    @JsonKey(name: 'applicant_email') String? applicantEmail,
    @JsonKey(name: 'applicant_mobile') String? applicantMobile,
    @JsonKey(name: 'applicant_profile_image') String? applicantProfileImage,
    @JsonKey(name: 'apply_date') String? applyDate,
    @JsonKey(name: 'proposed_problem_solution') String? proposedProblemSolution,
    @JsonKey(name: 'proposed_problem_description')
    String? proposedProblemDescription,
    @JsonKey(name: 'applied_status') String? appliedStatus,
    String? designation,
    @JsonKey(name: 'applicant_documents')
    List<ChallengeApplicantDocument> applicantDocuments,
  });
}

/// @nodoc
class __$$ApplicantApplyInfoImplCopyWithImpl<$Res>
    extends _$ApplicantApplyInfoCopyWithImpl<$Res, _$ApplicantApplyInfoImpl>
    implements _$$ApplicantApplyInfoImplCopyWith<$Res> {
  __$$ApplicantApplyInfoImplCopyWithImpl(
    _$ApplicantApplyInfoImpl _value,
    $Res Function(_$ApplicantApplyInfoImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of ApplicantApplyInfo
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? applyId = freezed,
    Object? challengeId = freezed,
    Object? applicantUserId = freezed,
    Object? applicantName = freezed,
    Object? applicantEmail = freezed,
    Object? applicantMobile = freezed,
    Object? applicantProfileImage = freezed,
    Object? applyDate = freezed,
    Object? proposedProblemSolution = freezed,
    Object? proposedProblemDescription = freezed,
    Object? appliedStatus = freezed,
    Object? designation = freezed,
    Object? applicantDocuments = null,
  }) {
    return _then(
      _$ApplicantApplyInfoImpl(
        applyId: freezed == applyId
            ? _value.applyId
            : applyId // ignore: cast_nullable_to_non_nullable
                  as String?,
        challengeId: freezed == challengeId
            ? _value.challengeId
            : challengeId // ignore: cast_nullable_to_non_nullable
                  as String?,
        applicantUserId: freezed == applicantUserId
            ? _value.applicantUserId
            : applicantUserId // ignore: cast_nullable_to_non_nullable
                  as String?,
        applicantName: freezed == applicantName
            ? _value.applicantName
            : applicantName // ignore: cast_nullable_to_non_nullable
                  as String?,
        applicantEmail: freezed == applicantEmail
            ? _value.applicantEmail
            : applicantEmail // ignore: cast_nullable_to_non_nullable
                  as String?,
        applicantMobile: freezed == applicantMobile
            ? _value.applicantMobile
            : applicantMobile // ignore: cast_nullable_to_non_nullable
                  as String?,
        applicantProfileImage: freezed == applicantProfileImage
            ? _value.applicantProfileImage
            : applicantProfileImage // ignore: cast_nullable_to_non_nullable
                  as String?,
        applyDate: freezed == applyDate
            ? _value.applyDate
            : applyDate // ignore: cast_nullable_to_non_nullable
                  as String?,
        proposedProblemSolution: freezed == proposedProblemSolution
            ? _value.proposedProblemSolution
            : proposedProblemSolution // ignore: cast_nullable_to_non_nullable
                  as String?,
        proposedProblemDescription: freezed == proposedProblemDescription
            ? _value.proposedProblemDescription
            : proposedProblemDescription // ignore: cast_nullable_to_non_nullable
                  as String?,
        appliedStatus: freezed == appliedStatus
            ? _value.appliedStatus
            : appliedStatus // ignore: cast_nullable_to_non_nullable
                  as String?,
        designation: freezed == designation
            ? _value.designation
            : designation // ignore: cast_nullable_to_non_nullable
                  as String?,
        applicantDocuments: null == applicantDocuments
            ? _value._applicantDocuments
            : applicantDocuments // ignore: cast_nullable_to_non_nullable
                  as List<ChallengeApplicantDocument>,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$ApplicantApplyInfoImpl implements _ApplicantApplyInfo {
  const _$ApplicantApplyInfoImpl({
    @JsonKey(name: 'apply_id') this.applyId,
    @JsonKey(name: 'challenge_id') this.challengeId,
    @JsonKey(name: 'applicant_user_id') this.applicantUserId,
    @JsonKey(name: 'applicant_name') this.applicantName,
    @JsonKey(name: 'applicant_email') this.applicantEmail,
    @JsonKey(name: 'applicant_mobile') this.applicantMobile,
    @JsonKey(name: 'applicant_profile_image') this.applicantProfileImage,
    @JsonKey(name: 'apply_date') this.applyDate,
    @JsonKey(name: 'proposed_problem_solution') this.proposedProblemSolution,
    @JsonKey(name: 'proposed_problem_description')
    this.proposedProblemDescription,
    @JsonKey(name: 'applied_status') this.appliedStatus,
    this.designation,
    @JsonKey(name: 'applicant_documents')
    final List<ChallengeApplicantDocument> applicantDocuments = const [],
  }) : _applicantDocuments = applicantDocuments;

  factory _$ApplicantApplyInfoImpl.fromJson(Map<String, dynamic> json) =>
      _$$ApplicantApplyInfoImplFromJson(json);

  @override
  @JsonKey(name: 'apply_id')
  final String? applyId;
  @override
  @JsonKey(name: 'challenge_id')
  final String? challengeId;
  @override
  @JsonKey(name: 'applicant_user_id')
  final String? applicantUserId;
  @override
  @JsonKey(name: 'applicant_name')
  final String? applicantName;
  @override
  @JsonKey(name: 'applicant_email')
  final String? applicantEmail;
  @override
  @JsonKey(name: 'applicant_mobile')
  final String? applicantMobile;
  @override
  @JsonKey(name: 'applicant_profile_image')
  final String? applicantProfileImage;
  @override
  @JsonKey(name: 'apply_date')
  final String? applyDate;
  @override
  @JsonKey(name: 'proposed_problem_solution')
  final String? proposedProblemSolution;
  @override
  @JsonKey(name: 'proposed_problem_description')
  final String? proposedProblemDescription;
  @override
  @JsonKey(name: 'applied_status')
  final String? appliedStatus;
  @override
  final String? designation;
  final List<ChallengeApplicantDocument> _applicantDocuments;
  @override
  @JsonKey(name: 'applicant_documents')
  List<ChallengeApplicantDocument> get applicantDocuments {
    if (_applicantDocuments is EqualUnmodifiableListView)
      return _applicantDocuments;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_applicantDocuments);
  }

  @override
  String toString() {
    return 'ApplicantApplyInfo(applyId: $applyId, challengeId: $challengeId, applicantUserId: $applicantUserId, applicantName: $applicantName, applicantEmail: $applicantEmail, applicantMobile: $applicantMobile, applicantProfileImage: $applicantProfileImage, applyDate: $applyDate, proposedProblemSolution: $proposedProblemSolution, proposedProblemDescription: $proposedProblemDescription, appliedStatus: $appliedStatus, designation: $designation, applicantDocuments: $applicantDocuments)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ApplicantApplyInfoImpl &&
            (identical(other.applyId, applyId) || other.applyId == applyId) &&
            (identical(other.challengeId, challengeId) ||
                other.challengeId == challengeId) &&
            (identical(other.applicantUserId, applicantUserId) ||
                other.applicantUserId == applicantUserId) &&
            (identical(other.applicantName, applicantName) ||
                other.applicantName == applicantName) &&
            (identical(other.applicantEmail, applicantEmail) ||
                other.applicantEmail == applicantEmail) &&
            (identical(other.applicantMobile, applicantMobile) ||
                other.applicantMobile == applicantMobile) &&
            (identical(other.applicantProfileImage, applicantProfileImage) ||
                other.applicantProfileImage == applicantProfileImage) &&
            (identical(other.applyDate, applyDate) ||
                other.applyDate == applyDate) &&
            (identical(
                  other.proposedProblemSolution,
                  proposedProblemSolution,
                ) ||
                other.proposedProblemSolution == proposedProblemSolution) &&
            (identical(
                  other.proposedProblemDescription,
                  proposedProblemDescription,
                ) ||
                other.proposedProblemDescription ==
                    proposedProblemDescription) &&
            (identical(other.appliedStatus, appliedStatus) ||
                other.appliedStatus == appliedStatus) &&
            (identical(other.designation, designation) ||
                other.designation == designation) &&
            const DeepCollectionEquality().equals(
              other._applicantDocuments,
              _applicantDocuments,
            ));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    applyId,
    challengeId,
    applicantUserId,
    applicantName,
    applicantEmail,
    applicantMobile,
    applicantProfileImage,
    applyDate,
    proposedProblemSolution,
    proposedProblemDescription,
    appliedStatus,
    designation,
    const DeepCollectionEquality().hash(_applicantDocuments),
  );

  /// Create a copy of ApplicantApplyInfo
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ApplicantApplyInfoImplCopyWith<_$ApplicantApplyInfoImpl> get copyWith =>
      __$$ApplicantApplyInfoImplCopyWithImpl<_$ApplicantApplyInfoImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$ApplicantApplyInfoImplToJson(this);
  }
}

abstract class _ApplicantApplyInfo implements ApplicantApplyInfo {
  const factory _ApplicantApplyInfo({
    @JsonKey(name: 'apply_id') final String? applyId,
    @JsonKey(name: 'challenge_id') final String? challengeId,
    @JsonKey(name: 'applicant_user_id') final String? applicantUserId,
    @JsonKey(name: 'applicant_name') final String? applicantName,
    @JsonKey(name: 'applicant_email') final String? applicantEmail,
    @JsonKey(name: 'applicant_mobile') final String? applicantMobile,
    @JsonKey(name: 'applicant_profile_image')
    final String? applicantProfileImage,
    @JsonKey(name: 'apply_date') final String? applyDate,
    @JsonKey(name: 'proposed_problem_solution')
    final String? proposedProblemSolution,
    @JsonKey(name: 'proposed_problem_description')
    final String? proposedProblemDescription,
    @JsonKey(name: 'applied_status') final String? appliedStatus,
    final String? designation,
    @JsonKey(name: 'applicant_documents')
    final List<ChallengeApplicantDocument> applicantDocuments,
  }) = _$ApplicantApplyInfoImpl;

  factory _ApplicantApplyInfo.fromJson(Map<String, dynamic> json) =
      _$ApplicantApplyInfoImpl.fromJson;

  @override
  @JsonKey(name: 'apply_id')
  String? get applyId;
  @override
  @JsonKey(name: 'challenge_id')
  String? get challengeId;
  @override
  @JsonKey(name: 'applicant_user_id')
  String? get applicantUserId;
  @override
  @JsonKey(name: 'applicant_name')
  String? get applicantName;
  @override
  @JsonKey(name: 'applicant_email')
  String? get applicantEmail;
  @override
  @JsonKey(name: 'applicant_mobile')
  String? get applicantMobile;
  @override
  @JsonKey(name: 'applicant_profile_image')
  String? get applicantProfileImage;
  @override
  @JsonKey(name: 'apply_date')
  String? get applyDate;
  @override
  @JsonKey(name: 'proposed_problem_solution')
  String? get proposedProblemSolution;
  @override
  @JsonKey(name: 'proposed_problem_description')
  String? get proposedProblemDescription;
  @override
  @JsonKey(name: 'applied_status')
  String? get appliedStatus;
  @override
  String? get designation;
  @override
  @JsonKey(name: 'applicant_documents')
  List<ChallengeApplicantDocument> get applicantDocuments;

  /// Create a copy of ApplicantApplyInfo
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ApplicantApplyInfoImplCopyWith<_$ApplicantApplyInfoImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

ClosedChallengeResponse _$ClosedChallengeResponseFromJson(
  Map<String, dynamic> json,
) {
  return _ClosedChallengeResponse.fromJson(json);
}

/// @nodoc
mixin _$ClosedChallengeResponse {
  int? get code => throw _privateConstructorUsedError;
  String? get status => throw _privateConstructorUsedError;
  String? get message => throw _privateConstructorUsedError;
  List<ClosedChallengeData> get data => throw _privateConstructorUsedError;

  /// Serializes this ClosedChallengeResponse to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of ClosedChallengeResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ClosedChallengeResponseCopyWith<ClosedChallengeResponse> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ClosedChallengeResponseCopyWith<$Res> {
  factory $ClosedChallengeResponseCopyWith(
    ClosedChallengeResponse value,
    $Res Function(ClosedChallengeResponse) then,
  ) = _$ClosedChallengeResponseCopyWithImpl<$Res, ClosedChallengeResponse>;
  @useResult
  $Res call({
    int? code,
    String? status,
    String? message,
    List<ClosedChallengeData> data,
  });
}

/// @nodoc
class _$ClosedChallengeResponseCopyWithImpl<
  $Res,
  $Val extends ClosedChallengeResponse
>
    implements $ClosedChallengeResponseCopyWith<$Res> {
  _$ClosedChallengeResponseCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ClosedChallengeResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? code = freezed,
    Object? status = freezed,
    Object? message = freezed,
    Object? data = null,
  }) {
    return _then(
      _value.copyWith(
            code: freezed == code
                ? _value.code
                : code // ignore: cast_nullable_to_non_nullable
                      as int?,
            status: freezed == status
                ? _value.status
                : status // ignore: cast_nullable_to_non_nullable
                      as String?,
            message: freezed == message
                ? _value.message
                : message // ignore: cast_nullable_to_non_nullable
                      as String?,
            data: null == data
                ? _value.data
                : data // ignore: cast_nullable_to_non_nullable
                      as List<ClosedChallengeData>,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$ClosedChallengeResponseImplCopyWith<$Res>
    implements $ClosedChallengeResponseCopyWith<$Res> {
  factory _$$ClosedChallengeResponseImplCopyWith(
    _$ClosedChallengeResponseImpl value,
    $Res Function(_$ClosedChallengeResponseImpl) then,
  ) = __$$ClosedChallengeResponseImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    int? code,
    String? status,
    String? message,
    List<ClosedChallengeData> data,
  });
}

/// @nodoc
class __$$ClosedChallengeResponseImplCopyWithImpl<$Res>
    extends
        _$ClosedChallengeResponseCopyWithImpl<
          $Res,
          _$ClosedChallengeResponseImpl
        >
    implements _$$ClosedChallengeResponseImplCopyWith<$Res> {
  __$$ClosedChallengeResponseImplCopyWithImpl(
    _$ClosedChallengeResponseImpl _value,
    $Res Function(_$ClosedChallengeResponseImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of ClosedChallengeResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? code = freezed,
    Object? status = freezed,
    Object? message = freezed,
    Object? data = null,
  }) {
    return _then(
      _$ClosedChallengeResponseImpl(
        code: freezed == code
            ? _value.code
            : code // ignore: cast_nullable_to_non_nullable
                  as int?,
        status: freezed == status
            ? _value.status
            : status // ignore: cast_nullable_to_non_nullable
                  as String?,
        message: freezed == message
            ? _value.message
            : message // ignore: cast_nullable_to_non_nullable
                  as String?,
        data: null == data
            ? _value._data
            : data // ignore: cast_nullable_to_non_nullable
                  as List<ClosedChallengeData>,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$ClosedChallengeResponseImpl implements _ClosedChallengeResponse {
  const _$ClosedChallengeResponseImpl({
    this.code,
    this.status,
    this.message,
    final List<ClosedChallengeData> data = const [],
  }) : _data = data;

  factory _$ClosedChallengeResponseImpl.fromJson(Map<String, dynamic> json) =>
      _$$ClosedChallengeResponseImplFromJson(json);

  @override
  final int? code;
  @override
  final String? status;
  @override
  final String? message;
  final List<ClosedChallengeData> _data;
  @override
  @JsonKey()
  List<ClosedChallengeData> get data {
    if (_data is EqualUnmodifiableListView) return _data;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_data);
  }

  @override
  String toString() {
    return 'ClosedChallengeResponse(code: $code, status: $status, message: $message, data: $data)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ClosedChallengeResponseImpl &&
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

  /// Create a copy of ClosedChallengeResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ClosedChallengeResponseImplCopyWith<_$ClosedChallengeResponseImpl>
  get copyWith =>
      __$$ClosedChallengeResponseImplCopyWithImpl<
        _$ClosedChallengeResponseImpl
      >(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ClosedChallengeResponseImplToJson(this);
  }
}

abstract class _ClosedChallengeResponse implements ClosedChallengeResponse {
  const factory _ClosedChallengeResponse({
    final int? code,
    final String? status,
    final String? message,
    final List<ClosedChallengeData> data,
  }) = _$ClosedChallengeResponseImpl;

  factory _ClosedChallengeResponse.fromJson(Map<String, dynamic> json) =
      _$ClosedChallengeResponseImpl.fromJson;

  @override
  int? get code;
  @override
  String? get status;
  @override
  String? get message;
  @override
  List<ClosedChallengeData> get data;

  /// Create a copy of ClosedChallengeResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ClosedChallengeResponseImplCopyWith<_$ClosedChallengeResponseImpl>
  get copyWith => throw _privateConstructorUsedError;
}

ClosedChallengeData _$ClosedChallengeDataFromJson(Map<String, dynamic> json) {
  return _ClosedChallengeData.fromJson(json);
}

/// @nodoc
mixin _$ClosedChallengeData {
  @JsonKey(name: 'challenge_id')
  String? get challengeId => throw _privateConstructorUsedError;
  @JsonKey(name: 'challenge_user_id')
  String? get challengeUserId => throw _privateConstructorUsedError;
  @JsonKey(name: 'challenge_user_name')
  String? get challengeUserName => throw _privateConstructorUsedError;
  @JsonKey(name: 'challenge_type')
  String? get challengeType => throw _privateConstructorUsedError;
  @JsonKey(name: 'challenge_title')
  String? get challengeTitle => throw _privateConstructorUsedError;
  @JsonKey(name: 'user_image')
  String? get userImage => throw _privateConstructorUsedError;
  @JsonKey(name: 'proposed_problem_statement')
  String? get proposedProblemStatement => throw _privateConstructorUsedError;
  @JsonKey(name: 'proposed_problem_description')
  String? get proposedProblemDescription => throw _privateConstructorUsedError;
  String? get reward => throw _privateConstructorUsedError;
  @JsonKey(name: 'start_date')
  String? get startDate => throw _privateConstructorUsedError;
  @JsonKey(name: 'end_date')
  String? get endDate => throw _privateConstructorUsedError;
  @JsonKey(name: 'close_date')
  String? get closeDate => throw _privateConstructorUsedError;
  @JsonKey(name: 'challenge_rating')
  String? get challengeRating => throw _privateConstructorUsedError;
  @JsonKey(name: 'challenge_comment')
  String? get challengeComment => throw _privateConstructorUsedError;
  @JsonKey(name: 'challenge_documents')
  List<ChallengeFileDocument> get challengeDocuments =>
      throw _privateConstructorUsedError;
  @JsonKey(name: 'applied_users')
  List<ClosedAppliedUser> get appliedUsers =>
      throw _privateConstructorUsedError;

  /// Serializes this ClosedChallengeData to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of ClosedChallengeData
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ClosedChallengeDataCopyWith<ClosedChallengeData> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ClosedChallengeDataCopyWith<$Res> {
  factory $ClosedChallengeDataCopyWith(
    ClosedChallengeData value,
    $Res Function(ClosedChallengeData) then,
  ) = _$ClosedChallengeDataCopyWithImpl<$Res, ClosedChallengeData>;
  @useResult
  $Res call({
    @JsonKey(name: 'challenge_id') String? challengeId,
    @JsonKey(name: 'challenge_user_id') String? challengeUserId,
    @JsonKey(name: 'challenge_user_name') String? challengeUserName,
    @JsonKey(name: 'challenge_type') String? challengeType,
    @JsonKey(name: 'challenge_title') String? challengeTitle,
    @JsonKey(name: 'user_image') String? userImage,
    @JsonKey(name: 'proposed_problem_statement')
    String? proposedProblemStatement,
    @JsonKey(name: 'proposed_problem_description')
    String? proposedProblemDescription,
    String? reward,
    @JsonKey(name: 'start_date') String? startDate,
    @JsonKey(name: 'end_date') String? endDate,
    @JsonKey(name: 'close_date') String? closeDate,
    @JsonKey(name: 'challenge_rating') String? challengeRating,
    @JsonKey(name: 'challenge_comment') String? challengeComment,
    @JsonKey(name: 'challenge_documents')
    List<ChallengeFileDocument> challengeDocuments,
    @JsonKey(name: 'applied_users') List<ClosedAppliedUser> appliedUsers,
  });
}

/// @nodoc
class _$ClosedChallengeDataCopyWithImpl<$Res, $Val extends ClosedChallengeData>
    implements $ClosedChallengeDataCopyWith<$Res> {
  _$ClosedChallengeDataCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ClosedChallengeData
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? challengeId = freezed,
    Object? challengeUserId = freezed,
    Object? challengeUserName = freezed,
    Object? challengeType = freezed,
    Object? challengeTitle = freezed,
    Object? userImage = freezed,
    Object? proposedProblemStatement = freezed,
    Object? proposedProblemDescription = freezed,
    Object? reward = freezed,
    Object? startDate = freezed,
    Object? endDate = freezed,
    Object? closeDate = freezed,
    Object? challengeRating = freezed,
    Object? challengeComment = freezed,
    Object? challengeDocuments = null,
    Object? appliedUsers = null,
  }) {
    return _then(
      _value.copyWith(
            challengeId: freezed == challengeId
                ? _value.challengeId
                : challengeId // ignore: cast_nullable_to_non_nullable
                      as String?,
            challengeUserId: freezed == challengeUserId
                ? _value.challengeUserId
                : challengeUserId // ignore: cast_nullable_to_non_nullable
                      as String?,
            challengeUserName: freezed == challengeUserName
                ? _value.challengeUserName
                : challengeUserName // ignore: cast_nullable_to_non_nullable
                      as String?,
            challengeType: freezed == challengeType
                ? _value.challengeType
                : challengeType // ignore: cast_nullable_to_non_nullable
                      as String?,
            challengeTitle: freezed == challengeTitle
                ? _value.challengeTitle
                : challengeTitle // ignore: cast_nullable_to_non_nullable
                      as String?,
            userImage: freezed == userImage
                ? _value.userImage
                : userImage // ignore: cast_nullable_to_non_nullable
                      as String?,
            proposedProblemStatement: freezed == proposedProblemStatement
                ? _value.proposedProblemStatement
                : proposedProblemStatement // ignore: cast_nullable_to_non_nullable
                      as String?,
            proposedProblemDescription: freezed == proposedProblemDescription
                ? _value.proposedProblemDescription
                : proposedProblemDescription // ignore: cast_nullable_to_non_nullable
                      as String?,
            reward: freezed == reward
                ? _value.reward
                : reward // ignore: cast_nullable_to_non_nullable
                      as String?,
            startDate: freezed == startDate
                ? _value.startDate
                : startDate // ignore: cast_nullable_to_non_nullable
                      as String?,
            endDate: freezed == endDate
                ? _value.endDate
                : endDate // ignore: cast_nullable_to_non_nullable
                      as String?,
            closeDate: freezed == closeDate
                ? _value.closeDate
                : closeDate // ignore: cast_nullable_to_non_nullable
                      as String?,
            challengeRating: freezed == challengeRating
                ? _value.challengeRating
                : challengeRating // ignore: cast_nullable_to_non_nullable
                      as String?,
            challengeComment: freezed == challengeComment
                ? _value.challengeComment
                : challengeComment // ignore: cast_nullable_to_non_nullable
                      as String?,
            challengeDocuments: null == challengeDocuments
                ? _value.challengeDocuments
                : challengeDocuments // ignore: cast_nullable_to_non_nullable
                      as List<ChallengeFileDocument>,
            appliedUsers: null == appliedUsers
                ? _value.appliedUsers
                : appliedUsers // ignore: cast_nullable_to_non_nullable
                      as List<ClosedAppliedUser>,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$ClosedChallengeDataImplCopyWith<$Res>
    implements $ClosedChallengeDataCopyWith<$Res> {
  factory _$$ClosedChallengeDataImplCopyWith(
    _$ClosedChallengeDataImpl value,
    $Res Function(_$ClosedChallengeDataImpl) then,
  ) = __$$ClosedChallengeDataImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    @JsonKey(name: 'challenge_id') String? challengeId,
    @JsonKey(name: 'challenge_user_id') String? challengeUserId,
    @JsonKey(name: 'challenge_user_name') String? challengeUserName,
    @JsonKey(name: 'challenge_type') String? challengeType,
    @JsonKey(name: 'challenge_title') String? challengeTitle,
    @JsonKey(name: 'user_image') String? userImage,
    @JsonKey(name: 'proposed_problem_statement')
    String? proposedProblemStatement,
    @JsonKey(name: 'proposed_problem_description')
    String? proposedProblemDescription,
    String? reward,
    @JsonKey(name: 'start_date') String? startDate,
    @JsonKey(name: 'end_date') String? endDate,
    @JsonKey(name: 'close_date') String? closeDate,
    @JsonKey(name: 'challenge_rating') String? challengeRating,
    @JsonKey(name: 'challenge_comment') String? challengeComment,
    @JsonKey(name: 'challenge_documents')
    List<ChallengeFileDocument> challengeDocuments,
    @JsonKey(name: 'applied_users') List<ClosedAppliedUser> appliedUsers,
  });
}

/// @nodoc
class __$$ClosedChallengeDataImplCopyWithImpl<$Res>
    extends _$ClosedChallengeDataCopyWithImpl<$Res, _$ClosedChallengeDataImpl>
    implements _$$ClosedChallengeDataImplCopyWith<$Res> {
  __$$ClosedChallengeDataImplCopyWithImpl(
    _$ClosedChallengeDataImpl _value,
    $Res Function(_$ClosedChallengeDataImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of ClosedChallengeData
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? challengeId = freezed,
    Object? challengeUserId = freezed,
    Object? challengeUserName = freezed,
    Object? challengeType = freezed,
    Object? challengeTitle = freezed,
    Object? userImage = freezed,
    Object? proposedProblemStatement = freezed,
    Object? proposedProblemDescription = freezed,
    Object? reward = freezed,
    Object? startDate = freezed,
    Object? endDate = freezed,
    Object? closeDate = freezed,
    Object? challengeRating = freezed,
    Object? challengeComment = freezed,
    Object? challengeDocuments = null,
    Object? appliedUsers = null,
  }) {
    return _then(
      _$ClosedChallengeDataImpl(
        challengeId: freezed == challengeId
            ? _value.challengeId
            : challengeId // ignore: cast_nullable_to_non_nullable
                  as String?,
        challengeUserId: freezed == challengeUserId
            ? _value.challengeUserId
            : challengeUserId // ignore: cast_nullable_to_non_nullable
                  as String?,
        challengeUserName: freezed == challengeUserName
            ? _value.challengeUserName
            : challengeUserName // ignore: cast_nullable_to_non_nullable
                  as String?,
        challengeType: freezed == challengeType
            ? _value.challengeType
            : challengeType // ignore: cast_nullable_to_non_nullable
                  as String?,
        challengeTitle: freezed == challengeTitle
            ? _value.challengeTitle
            : challengeTitle // ignore: cast_nullable_to_non_nullable
                  as String?,
        userImage: freezed == userImage
            ? _value.userImage
            : userImage // ignore: cast_nullable_to_non_nullable
                  as String?,
        proposedProblemStatement: freezed == proposedProblemStatement
            ? _value.proposedProblemStatement
            : proposedProblemStatement // ignore: cast_nullable_to_non_nullable
                  as String?,
        proposedProblemDescription: freezed == proposedProblemDescription
            ? _value.proposedProblemDescription
            : proposedProblemDescription // ignore: cast_nullable_to_non_nullable
                  as String?,
        reward: freezed == reward
            ? _value.reward
            : reward // ignore: cast_nullable_to_non_nullable
                  as String?,
        startDate: freezed == startDate
            ? _value.startDate
            : startDate // ignore: cast_nullable_to_non_nullable
                  as String?,
        endDate: freezed == endDate
            ? _value.endDate
            : endDate // ignore: cast_nullable_to_non_nullable
                  as String?,
        closeDate: freezed == closeDate
            ? _value.closeDate
            : closeDate // ignore: cast_nullable_to_non_nullable
                  as String?,
        challengeRating: freezed == challengeRating
            ? _value.challengeRating
            : challengeRating // ignore: cast_nullable_to_non_nullable
                  as String?,
        challengeComment: freezed == challengeComment
            ? _value.challengeComment
            : challengeComment // ignore: cast_nullable_to_non_nullable
                  as String?,
        challengeDocuments: null == challengeDocuments
            ? _value._challengeDocuments
            : challengeDocuments // ignore: cast_nullable_to_non_nullable
                  as List<ChallengeFileDocument>,
        appliedUsers: null == appliedUsers
            ? _value._appliedUsers
            : appliedUsers // ignore: cast_nullable_to_non_nullable
                  as List<ClosedAppliedUser>,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$ClosedChallengeDataImpl implements _ClosedChallengeData {
  const _$ClosedChallengeDataImpl({
    @JsonKey(name: 'challenge_id') this.challengeId,
    @JsonKey(name: 'challenge_user_id') this.challengeUserId,
    @JsonKey(name: 'challenge_user_name') this.challengeUserName,
    @JsonKey(name: 'challenge_type') this.challengeType,
    @JsonKey(name: 'challenge_title') this.challengeTitle,
    @JsonKey(name: 'user_image') this.userImage,
    @JsonKey(name: 'proposed_problem_statement') this.proposedProblemStatement,
    @JsonKey(name: 'proposed_problem_description')
    this.proposedProblemDescription,
    this.reward,
    @JsonKey(name: 'start_date') this.startDate,
    @JsonKey(name: 'end_date') this.endDate,
    @JsonKey(name: 'close_date') this.closeDate,
    @JsonKey(name: 'challenge_rating') this.challengeRating,
    @JsonKey(name: 'challenge_comment') this.challengeComment,
    @JsonKey(name: 'challenge_documents')
    final List<ChallengeFileDocument> challengeDocuments = const [],
    @JsonKey(name: 'applied_users')
    final List<ClosedAppliedUser> appliedUsers = const [],
  }) : _challengeDocuments = challengeDocuments,
       _appliedUsers = appliedUsers;

  factory _$ClosedChallengeDataImpl.fromJson(Map<String, dynamic> json) =>
      _$$ClosedChallengeDataImplFromJson(json);

  @override
  @JsonKey(name: 'challenge_id')
  final String? challengeId;
  @override
  @JsonKey(name: 'challenge_user_id')
  final String? challengeUserId;
  @override
  @JsonKey(name: 'challenge_user_name')
  final String? challengeUserName;
  @override
  @JsonKey(name: 'challenge_type')
  final String? challengeType;
  @override
  @JsonKey(name: 'challenge_title')
  final String? challengeTitle;
  @override
  @JsonKey(name: 'user_image')
  final String? userImage;
  @override
  @JsonKey(name: 'proposed_problem_statement')
  final String? proposedProblemStatement;
  @override
  @JsonKey(name: 'proposed_problem_description')
  final String? proposedProblemDescription;
  @override
  final String? reward;
  @override
  @JsonKey(name: 'start_date')
  final String? startDate;
  @override
  @JsonKey(name: 'end_date')
  final String? endDate;
  @override
  @JsonKey(name: 'close_date')
  final String? closeDate;
  @override
  @JsonKey(name: 'challenge_rating')
  final String? challengeRating;
  @override
  @JsonKey(name: 'challenge_comment')
  final String? challengeComment;
  final List<ChallengeFileDocument> _challengeDocuments;
  @override
  @JsonKey(name: 'challenge_documents')
  List<ChallengeFileDocument> get challengeDocuments {
    if (_challengeDocuments is EqualUnmodifiableListView)
      return _challengeDocuments;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_challengeDocuments);
  }

  final List<ClosedAppliedUser> _appliedUsers;
  @override
  @JsonKey(name: 'applied_users')
  List<ClosedAppliedUser> get appliedUsers {
    if (_appliedUsers is EqualUnmodifiableListView) return _appliedUsers;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_appliedUsers);
  }

  @override
  String toString() {
    return 'ClosedChallengeData(challengeId: $challengeId, challengeUserId: $challengeUserId, challengeUserName: $challengeUserName, challengeType: $challengeType, challengeTitle: $challengeTitle, userImage: $userImage, proposedProblemStatement: $proposedProblemStatement, proposedProblemDescription: $proposedProblemDescription, reward: $reward, startDate: $startDate, endDate: $endDate, closeDate: $closeDate, challengeRating: $challengeRating, challengeComment: $challengeComment, challengeDocuments: $challengeDocuments, appliedUsers: $appliedUsers)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ClosedChallengeDataImpl &&
            (identical(other.challengeId, challengeId) ||
                other.challengeId == challengeId) &&
            (identical(other.challengeUserId, challengeUserId) ||
                other.challengeUserId == challengeUserId) &&
            (identical(other.challengeUserName, challengeUserName) ||
                other.challengeUserName == challengeUserName) &&
            (identical(other.challengeType, challengeType) ||
                other.challengeType == challengeType) &&
            (identical(other.challengeTitle, challengeTitle) ||
                other.challengeTitle == challengeTitle) &&
            (identical(other.userImage, userImage) ||
                other.userImage == userImage) &&
            (identical(
                  other.proposedProblemStatement,
                  proposedProblemStatement,
                ) ||
                other.proposedProblemStatement == proposedProblemStatement) &&
            (identical(
                  other.proposedProblemDescription,
                  proposedProblemDescription,
                ) ||
                other.proposedProblemDescription ==
                    proposedProblemDescription) &&
            (identical(other.reward, reward) || other.reward == reward) &&
            (identical(other.startDate, startDate) ||
                other.startDate == startDate) &&
            (identical(other.endDate, endDate) || other.endDate == endDate) &&
            (identical(other.closeDate, closeDate) ||
                other.closeDate == closeDate) &&
            (identical(other.challengeRating, challengeRating) ||
                other.challengeRating == challengeRating) &&
            (identical(other.challengeComment, challengeComment) ||
                other.challengeComment == challengeComment) &&
            const DeepCollectionEquality().equals(
              other._challengeDocuments,
              _challengeDocuments,
            ) &&
            const DeepCollectionEquality().equals(
              other._appliedUsers,
              _appliedUsers,
            ));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    challengeId,
    challengeUserId,
    challengeUserName,
    challengeType,
    challengeTitle,
    userImage,
    proposedProblemStatement,
    proposedProblemDescription,
    reward,
    startDate,
    endDate,
    closeDate,
    challengeRating,
    challengeComment,
    const DeepCollectionEquality().hash(_challengeDocuments),
    const DeepCollectionEquality().hash(_appliedUsers),
  );

  /// Create a copy of ClosedChallengeData
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ClosedChallengeDataImplCopyWith<_$ClosedChallengeDataImpl> get copyWith =>
      __$$ClosedChallengeDataImplCopyWithImpl<_$ClosedChallengeDataImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$ClosedChallengeDataImplToJson(this);
  }
}

abstract class _ClosedChallengeData implements ClosedChallengeData {
  const factory _ClosedChallengeData({
    @JsonKey(name: 'challenge_id') final String? challengeId,
    @JsonKey(name: 'challenge_user_id') final String? challengeUserId,
    @JsonKey(name: 'challenge_user_name') final String? challengeUserName,
    @JsonKey(name: 'challenge_type') final String? challengeType,
    @JsonKey(name: 'challenge_title') final String? challengeTitle,
    @JsonKey(name: 'user_image') final String? userImage,
    @JsonKey(name: 'proposed_problem_statement')
    final String? proposedProblemStatement,
    @JsonKey(name: 'proposed_problem_description')
    final String? proposedProblemDescription,
    final String? reward,
    @JsonKey(name: 'start_date') final String? startDate,
    @JsonKey(name: 'end_date') final String? endDate,
    @JsonKey(name: 'close_date') final String? closeDate,
    @JsonKey(name: 'challenge_rating') final String? challengeRating,
    @JsonKey(name: 'challenge_comment') final String? challengeComment,
    @JsonKey(name: 'challenge_documents')
    final List<ChallengeFileDocument> challengeDocuments,
    @JsonKey(name: 'applied_users') final List<ClosedAppliedUser> appliedUsers,
  }) = _$ClosedChallengeDataImpl;

  factory _ClosedChallengeData.fromJson(Map<String, dynamic> json) =
      _$ClosedChallengeDataImpl.fromJson;

  @override
  @JsonKey(name: 'challenge_id')
  String? get challengeId;
  @override
  @JsonKey(name: 'challenge_user_id')
  String? get challengeUserId;
  @override
  @JsonKey(name: 'challenge_user_name')
  String? get challengeUserName;
  @override
  @JsonKey(name: 'challenge_type')
  String? get challengeType;
  @override
  @JsonKey(name: 'challenge_title')
  String? get challengeTitle;
  @override
  @JsonKey(name: 'user_image')
  String? get userImage;
  @override
  @JsonKey(name: 'proposed_problem_statement')
  String? get proposedProblemStatement;
  @override
  @JsonKey(name: 'proposed_problem_description')
  String? get proposedProblemDescription;
  @override
  String? get reward;
  @override
  @JsonKey(name: 'start_date')
  String? get startDate;
  @override
  @JsonKey(name: 'end_date')
  String? get endDate;
  @override
  @JsonKey(name: 'close_date')
  String? get closeDate;
  @override
  @JsonKey(name: 'challenge_rating')
  String? get challengeRating;
  @override
  @JsonKey(name: 'challenge_comment')
  String? get challengeComment;
  @override
  @JsonKey(name: 'challenge_documents')
  List<ChallengeFileDocument> get challengeDocuments;
  @override
  @JsonKey(name: 'applied_users')
  List<ClosedAppliedUser> get appliedUsers;

  /// Create a copy of ClosedChallengeData
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ClosedChallengeDataImplCopyWith<_$ClosedChallengeDataImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

ClosedAppliedUser _$ClosedAppliedUserFromJson(Map<String, dynamic> json) {
  return _ClosedAppliedUser.fromJson(json);
}

/// @nodoc
mixin _$ClosedAppliedUser {
  @JsonKey(name: 'apply_id')
  String? get applyId => throw _privateConstructorUsedError;
  @JsonKey(name: 'challenge_id')
  String? get challengeId => throw _privateConstructorUsedError;
  @JsonKey(name: 'applicant_user_id')
  String? get applicantUserId => throw _privateConstructorUsedError;
  @JsonKey(name: 'applicant_name')
  String? get applicantName => throw _privateConstructorUsedError;
  @JsonKey(name: 'applicant_email')
  String? get applicantEmail => throw _privateConstructorUsedError;
  @JsonKey(name: 'applicant_mobile')
  String? get applicantMobile => throw _privateConstructorUsedError;
  @JsonKey(name: 'user_image')
  String? get userImage => throw _privateConstructorUsedError;
  @JsonKey(name: 'apply_date')
  String? get applyDate => throw _privateConstructorUsedError;
  @JsonKey(name: 'proposed_problem_solution')
  String? get proposedProblemSolution => throw _privateConstructorUsedError;
  @JsonKey(name: 'proposed_problem_description')
  String? get proposedProblemDescription => throw _privateConstructorUsedError;
  @JsonKey(name: 'applied_status')
  String? get appliedStatus => throw _privateConstructorUsedError;
  @JsonKey(name: 'applicant_rating')
  String? get applicantRating => throw _privateConstructorUsedError;
  @JsonKey(name: 'applicant_comment')
  String? get applicantComment => throw _privateConstructorUsedError;
  @JsonKey(name: 'applicant_documents')
  List<ChallengeApplicantDocument> get applicantDocuments =>
      throw _privateConstructorUsedError;

  /// Serializes this ClosedAppliedUser to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of ClosedAppliedUser
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ClosedAppliedUserCopyWith<ClosedAppliedUser> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ClosedAppliedUserCopyWith<$Res> {
  factory $ClosedAppliedUserCopyWith(
    ClosedAppliedUser value,
    $Res Function(ClosedAppliedUser) then,
  ) = _$ClosedAppliedUserCopyWithImpl<$Res, ClosedAppliedUser>;
  @useResult
  $Res call({
    @JsonKey(name: 'apply_id') String? applyId,
    @JsonKey(name: 'challenge_id') String? challengeId,
    @JsonKey(name: 'applicant_user_id') String? applicantUserId,
    @JsonKey(name: 'applicant_name') String? applicantName,
    @JsonKey(name: 'applicant_email') String? applicantEmail,
    @JsonKey(name: 'applicant_mobile') String? applicantMobile,
    @JsonKey(name: 'user_image') String? userImage,
    @JsonKey(name: 'apply_date') String? applyDate,
    @JsonKey(name: 'proposed_problem_solution') String? proposedProblemSolution,
    @JsonKey(name: 'proposed_problem_description')
    String? proposedProblemDescription,
    @JsonKey(name: 'applied_status') String? appliedStatus,
    @JsonKey(name: 'applicant_rating') String? applicantRating,
    @JsonKey(name: 'applicant_comment') String? applicantComment,
    @JsonKey(name: 'applicant_documents')
    List<ChallengeApplicantDocument> applicantDocuments,
  });
}

/// @nodoc
class _$ClosedAppliedUserCopyWithImpl<$Res, $Val extends ClosedAppliedUser>
    implements $ClosedAppliedUserCopyWith<$Res> {
  _$ClosedAppliedUserCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ClosedAppliedUser
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? applyId = freezed,
    Object? challengeId = freezed,
    Object? applicantUserId = freezed,
    Object? applicantName = freezed,
    Object? applicantEmail = freezed,
    Object? applicantMobile = freezed,
    Object? userImage = freezed,
    Object? applyDate = freezed,
    Object? proposedProblemSolution = freezed,
    Object? proposedProblemDescription = freezed,
    Object? appliedStatus = freezed,
    Object? applicantRating = freezed,
    Object? applicantComment = freezed,
    Object? applicantDocuments = null,
  }) {
    return _then(
      _value.copyWith(
            applyId: freezed == applyId
                ? _value.applyId
                : applyId // ignore: cast_nullable_to_non_nullable
                      as String?,
            challengeId: freezed == challengeId
                ? _value.challengeId
                : challengeId // ignore: cast_nullable_to_non_nullable
                      as String?,
            applicantUserId: freezed == applicantUserId
                ? _value.applicantUserId
                : applicantUserId // ignore: cast_nullable_to_non_nullable
                      as String?,
            applicantName: freezed == applicantName
                ? _value.applicantName
                : applicantName // ignore: cast_nullable_to_non_nullable
                      as String?,
            applicantEmail: freezed == applicantEmail
                ? _value.applicantEmail
                : applicantEmail // ignore: cast_nullable_to_non_nullable
                      as String?,
            applicantMobile: freezed == applicantMobile
                ? _value.applicantMobile
                : applicantMobile // ignore: cast_nullable_to_non_nullable
                      as String?,
            userImage: freezed == userImage
                ? _value.userImage
                : userImage // ignore: cast_nullable_to_non_nullable
                      as String?,
            applyDate: freezed == applyDate
                ? _value.applyDate
                : applyDate // ignore: cast_nullable_to_non_nullable
                      as String?,
            proposedProblemSolution: freezed == proposedProblemSolution
                ? _value.proposedProblemSolution
                : proposedProblemSolution // ignore: cast_nullable_to_non_nullable
                      as String?,
            proposedProblemDescription: freezed == proposedProblemDescription
                ? _value.proposedProblemDescription
                : proposedProblemDescription // ignore: cast_nullable_to_non_nullable
                      as String?,
            appliedStatus: freezed == appliedStatus
                ? _value.appliedStatus
                : appliedStatus // ignore: cast_nullable_to_non_nullable
                      as String?,
            applicantRating: freezed == applicantRating
                ? _value.applicantRating
                : applicantRating // ignore: cast_nullable_to_non_nullable
                      as String?,
            applicantComment: freezed == applicantComment
                ? _value.applicantComment
                : applicantComment // ignore: cast_nullable_to_non_nullable
                      as String?,
            applicantDocuments: null == applicantDocuments
                ? _value.applicantDocuments
                : applicantDocuments // ignore: cast_nullable_to_non_nullable
                      as List<ChallengeApplicantDocument>,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$ClosedAppliedUserImplCopyWith<$Res>
    implements $ClosedAppliedUserCopyWith<$Res> {
  factory _$$ClosedAppliedUserImplCopyWith(
    _$ClosedAppliedUserImpl value,
    $Res Function(_$ClosedAppliedUserImpl) then,
  ) = __$$ClosedAppliedUserImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    @JsonKey(name: 'apply_id') String? applyId,
    @JsonKey(name: 'challenge_id') String? challengeId,
    @JsonKey(name: 'applicant_user_id') String? applicantUserId,
    @JsonKey(name: 'applicant_name') String? applicantName,
    @JsonKey(name: 'applicant_email') String? applicantEmail,
    @JsonKey(name: 'applicant_mobile') String? applicantMobile,
    @JsonKey(name: 'user_image') String? userImage,
    @JsonKey(name: 'apply_date') String? applyDate,
    @JsonKey(name: 'proposed_problem_solution') String? proposedProblemSolution,
    @JsonKey(name: 'proposed_problem_description')
    String? proposedProblemDescription,
    @JsonKey(name: 'applied_status') String? appliedStatus,
    @JsonKey(name: 'applicant_rating') String? applicantRating,
    @JsonKey(name: 'applicant_comment') String? applicantComment,
    @JsonKey(name: 'applicant_documents')
    List<ChallengeApplicantDocument> applicantDocuments,
  });
}

/// @nodoc
class __$$ClosedAppliedUserImplCopyWithImpl<$Res>
    extends _$ClosedAppliedUserCopyWithImpl<$Res, _$ClosedAppliedUserImpl>
    implements _$$ClosedAppliedUserImplCopyWith<$Res> {
  __$$ClosedAppliedUserImplCopyWithImpl(
    _$ClosedAppliedUserImpl _value,
    $Res Function(_$ClosedAppliedUserImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of ClosedAppliedUser
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? applyId = freezed,
    Object? challengeId = freezed,
    Object? applicantUserId = freezed,
    Object? applicantName = freezed,
    Object? applicantEmail = freezed,
    Object? applicantMobile = freezed,
    Object? userImage = freezed,
    Object? applyDate = freezed,
    Object? proposedProblemSolution = freezed,
    Object? proposedProblemDescription = freezed,
    Object? appliedStatus = freezed,
    Object? applicantRating = freezed,
    Object? applicantComment = freezed,
    Object? applicantDocuments = null,
  }) {
    return _then(
      _$ClosedAppliedUserImpl(
        applyId: freezed == applyId
            ? _value.applyId
            : applyId // ignore: cast_nullable_to_non_nullable
                  as String?,
        challengeId: freezed == challengeId
            ? _value.challengeId
            : challengeId // ignore: cast_nullable_to_non_nullable
                  as String?,
        applicantUserId: freezed == applicantUserId
            ? _value.applicantUserId
            : applicantUserId // ignore: cast_nullable_to_non_nullable
                  as String?,
        applicantName: freezed == applicantName
            ? _value.applicantName
            : applicantName // ignore: cast_nullable_to_non_nullable
                  as String?,
        applicantEmail: freezed == applicantEmail
            ? _value.applicantEmail
            : applicantEmail // ignore: cast_nullable_to_non_nullable
                  as String?,
        applicantMobile: freezed == applicantMobile
            ? _value.applicantMobile
            : applicantMobile // ignore: cast_nullable_to_non_nullable
                  as String?,
        userImage: freezed == userImage
            ? _value.userImage
            : userImage // ignore: cast_nullable_to_non_nullable
                  as String?,
        applyDate: freezed == applyDate
            ? _value.applyDate
            : applyDate // ignore: cast_nullable_to_non_nullable
                  as String?,
        proposedProblemSolution: freezed == proposedProblemSolution
            ? _value.proposedProblemSolution
            : proposedProblemSolution // ignore: cast_nullable_to_non_nullable
                  as String?,
        proposedProblemDescription: freezed == proposedProblemDescription
            ? _value.proposedProblemDescription
            : proposedProblemDescription // ignore: cast_nullable_to_non_nullable
                  as String?,
        appliedStatus: freezed == appliedStatus
            ? _value.appliedStatus
            : appliedStatus // ignore: cast_nullable_to_non_nullable
                  as String?,
        applicantRating: freezed == applicantRating
            ? _value.applicantRating
            : applicantRating // ignore: cast_nullable_to_non_nullable
                  as String?,
        applicantComment: freezed == applicantComment
            ? _value.applicantComment
            : applicantComment // ignore: cast_nullable_to_non_nullable
                  as String?,
        applicantDocuments: null == applicantDocuments
            ? _value._applicantDocuments
            : applicantDocuments // ignore: cast_nullable_to_non_nullable
                  as List<ChallengeApplicantDocument>,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$ClosedAppliedUserImpl implements _ClosedAppliedUser {
  const _$ClosedAppliedUserImpl({
    @JsonKey(name: 'apply_id') this.applyId,
    @JsonKey(name: 'challenge_id') this.challengeId,
    @JsonKey(name: 'applicant_user_id') this.applicantUserId,
    @JsonKey(name: 'applicant_name') this.applicantName,
    @JsonKey(name: 'applicant_email') this.applicantEmail,
    @JsonKey(name: 'applicant_mobile') this.applicantMobile,
    @JsonKey(name: 'user_image') this.userImage,
    @JsonKey(name: 'apply_date') this.applyDate,
    @JsonKey(name: 'proposed_problem_solution') this.proposedProblemSolution,
    @JsonKey(name: 'proposed_problem_description')
    this.proposedProblemDescription,
    @JsonKey(name: 'applied_status') this.appliedStatus,
    @JsonKey(name: 'applicant_rating') this.applicantRating,
    @JsonKey(name: 'applicant_comment') this.applicantComment,
    @JsonKey(name: 'applicant_documents')
    final List<ChallengeApplicantDocument> applicantDocuments = const [],
  }) : _applicantDocuments = applicantDocuments;

  factory _$ClosedAppliedUserImpl.fromJson(Map<String, dynamic> json) =>
      _$$ClosedAppliedUserImplFromJson(json);

  @override
  @JsonKey(name: 'apply_id')
  final String? applyId;
  @override
  @JsonKey(name: 'challenge_id')
  final String? challengeId;
  @override
  @JsonKey(name: 'applicant_user_id')
  final String? applicantUserId;
  @override
  @JsonKey(name: 'applicant_name')
  final String? applicantName;
  @override
  @JsonKey(name: 'applicant_email')
  final String? applicantEmail;
  @override
  @JsonKey(name: 'applicant_mobile')
  final String? applicantMobile;
  @override
  @JsonKey(name: 'user_image')
  final String? userImage;
  @override
  @JsonKey(name: 'apply_date')
  final String? applyDate;
  @override
  @JsonKey(name: 'proposed_problem_solution')
  final String? proposedProblemSolution;
  @override
  @JsonKey(name: 'proposed_problem_description')
  final String? proposedProblemDescription;
  @override
  @JsonKey(name: 'applied_status')
  final String? appliedStatus;
  @override
  @JsonKey(name: 'applicant_rating')
  final String? applicantRating;
  @override
  @JsonKey(name: 'applicant_comment')
  final String? applicantComment;
  final List<ChallengeApplicantDocument> _applicantDocuments;
  @override
  @JsonKey(name: 'applicant_documents')
  List<ChallengeApplicantDocument> get applicantDocuments {
    if (_applicantDocuments is EqualUnmodifiableListView)
      return _applicantDocuments;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_applicantDocuments);
  }

  @override
  String toString() {
    return 'ClosedAppliedUser(applyId: $applyId, challengeId: $challengeId, applicantUserId: $applicantUserId, applicantName: $applicantName, applicantEmail: $applicantEmail, applicantMobile: $applicantMobile, userImage: $userImage, applyDate: $applyDate, proposedProblemSolution: $proposedProblemSolution, proposedProblemDescription: $proposedProblemDescription, appliedStatus: $appliedStatus, applicantRating: $applicantRating, applicantComment: $applicantComment, applicantDocuments: $applicantDocuments)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ClosedAppliedUserImpl &&
            (identical(other.applyId, applyId) || other.applyId == applyId) &&
            (identical(other.challengeId, challengeId) ||
                other.challengeId == challengeId) &&
            (identical(other.applicantUserId, applicantUserId) ||
                other.applicantUserId == applicantUserId) &&
            (identical(other.applicantName, applicantName) ||
                other.applicantName == applicantName) &&
            (identical(other.applicantEmail, applicantEmail) ||
                other.applicantEmail == applicantEmail) &&
            (identical(other.applicantMobile, applicantMobile) ||
                other.applicantMobile == applicantMobile) &&
            (identical(other.userImage, userImage) ||
                other.userImage == userImage) &&
            (identical(other.applyDate, applyDate) ||
                other.applyDate == applyDate) &&
            (identical(
                  other.proposedProblemSolution,
                  proposedProblemSolution,
                ) ||
                other.proposedProblemSolution == proposedProblemSolution) &&
            (identical(
                  other.proposedProblemDescription,
                  proposedProblemDescription,
                ) ||
                other.proposedProblemDescription ==
                    proposedProblemDescription) &&
            (identical(other.appliedStatus, appliedStatus) ||
                other.appliedStatus == appliedStatus) &&
            (identical(other.applicantRating, applicantRating) ||
                other.applicantRating == applicantRating) &&
            (identical(other.applicantComment, applicantComment) ||
                other.applicantComment == applicantComment) &&
            const DeepCollectionEquality().equals(
              other._applicantDocuments,
              _applicantDocuments,
            ));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    applyId,
    challengeId,
    applicantUserId,
    applicantName,
    applicantEmail,
    applicantMobile,
    userImage,
    applyDate,
    proposedProblemSolution,
    proposedProblemDescription,
    appliedStatus,
    applicantRating,
    applicantComment,
    const DeepCollectionEquality().hash(_applicantDocuments),
  );

  /// Create a copy of ClosedAppliedUser
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ClosedAppliedUserImplCopyWith<_$ClosedAppliedUserImpl> get copyWith =>
      __$$ClosedAppliedUserImplCopyWithImpl<_$ClosedAppliedUserImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$ClosedAppliedUserImplToJson(this);
  }
}

abstract class _ClosedAppliedUser implements ClosedAppliedUser {
  const factory _ClosedAppliedUser({
    @JsonKey(name: 'apply_id') final String? applyId,
    @JsonKey(name: 'challenge_id') final String? challengeId,
    @JsonKey(name: 'applicant_user_id') final String? applicantUserId,
    @JsonKey(name: 'applicant_name') final String? applicantName,
    @JsonKey(name: 'applicant_email') final String? applicantEmail,
    @JsonKey(name: 'applicant_mobile') final String? applicantMobile,
    @JsonKey(name: 'user_image') final String? userImage,
    @JsonKey(name: 'apply_date') final String? applyDate,
    @JsonKey(name: 'proposed_problem_solution')
    final String? proposedProblemSolution,
    @JsonKey(name: 'proposed_problem_description')
    final String? proposedProblemDescription,
    @JsonKey(name: 'applied_status') final String? appliedStatus,
    @JsonKey(name: 'applicant_rating') final String? applicantRating,
    @JsonKey(name: 'applicant_comment') final String? applicantComment,
    @JsonKey(name: 'applicant_documents')
    final List<ChallengeApplicantDocument> applicantDocuments,
  }) = _$ClosedAppliedUserImpl;

  factory _ClosedAppliedUser.fromJson(Map<String, dynamic> json) =
      _$ClosedAppliedUserImpl.fromJson;

  @override
  @JsonKey(name: 'apply_id')
  String? get applyId;
  @override
  @JsonKey(name: 'challenge_id')
  String? get challengeId;
  @override
  @JsonKey(name: 'applicant_user_id')
  String? get applicantUserId;
  @override
  @JsonKey(name: 'applicant_name')
  String? get applicantName;
  @override
  @JsonKey(name: 'applicant_email')
  String? get applicantEmail;
  @override
  @JsonKey(name: 'applicant_mobile')
  String? get applicantMobile;
  @override
  @JsonKey(name: 'user_image')
  String? get userImage;
  @override
  @JsonKey(name: 'apply_date')
  String? get applyDate;
  @override
  @JsonKey(name: 'proposed_problem_solution')
  String? get proposedProblemSolution;
  @override
  @JsonKey(name: 'proposed_problem_description')
  String? get proposedProblemDescription;
  @override
  @JsonKey(name: 'applied_status')
  String? get appliedStatus;
  @override
  @JsonKey(name: 'applicant_rating')
  String? get applicantRating;
  @override
  @JsonKey(name: 'applicant_comment')
  String? get applicantComment;
  @override
  @JsonKey(name: 'applicant_documents')
  List<ChallengeApplicantDocument> get applicantDocuments;

  /// Create a copy of ClosedAppliedUser
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ClosedAppliedUserImplCopyWith<_$ClosedAppliedUserImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
