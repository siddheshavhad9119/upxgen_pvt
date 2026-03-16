// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'district_api_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

DistrictApiResponse _$DistrictApiResponseFromJson(Map<String, dynamic> json) {
  return _DistrictApiResponse.fromJson(json);
}

/// @nodoc
mixin _$DistrictApiResponse {
  List<DistrictData> get data => throw _privateConstructorUsedError;
  String get status => throw _privateConstructorUsedError;
  String get code => throw _privateConstructorUsedError;

  /// Serializes this DistrictApiResponse to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of DistrictApiResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $DistrictApiResponseCopyWith<DistrictApiResponse> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $DistrictApiResponseCopyWith<$Res> {
  factory $DistrictApiResponseCopyWith(
    DistrictApiResponse value,
    $Res Function(DistrictApiResponse) then,
  ) = _$DistrictApiResponseCopyWithImpl<$Res, DistrictApiResponse>;
  @useResult
  $Res call({List<DistrictData> data, String status, String code});
}

/// @nodoc
class _$DistrictApiResponseCopyWithImpl<$Res, $Val extends DistrictApiResponse>
    implements $DistrictApiResponseCopyWith<$Res> {
  _$DistrictApiResponseCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of DistrictApiResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? data = null, Object? status = null, Object? code = null}) {
    return _then(
      _value.copyWith(
            data: null == data
                ? _value.data
                : data // ignore: cast_nullable_to_non_nullable
                      as List<DistrictData>,
            status: null == status
                ? _value.status
                : status // ignore: cast_nullable_to_non_nullable
                      as String,
            code: null == code
                ? _value.code
                : code // ignore: cast_nullable_to_non_nullable
                      as String,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$DistrictApiResponseImplCopyWith<$Res>
    implements $DistrictApiResponseCopyWith<$Res> {
  factory _$$DistrictApiResponseImplCopyWith(
    _$DistrictApiResponseImpl value,
    $Res Function(_$DistrictApiResponseImpl) then,
  ) = __$$DistrictApiResponseImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({List<DistrictData> data, String status, String code});
}

/// @nodoc
class __$$DistrictApiResponseImplCopyWithImpl<$Res>
    extends _$DistrictApiResponseCopyWithImpl<$Res, _$DistrictApiResponseImpl>
    implements _$$DistrictApiResponseImplCopyWith<$Res> {
  __$$DistrictApiResponseImplCopyWithImpl(
    _$DistrictApiResponseImpl _value,
    $Res Function(_$DistrictApiResponseImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of DistrictApiResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? data = null, Object? status = null, Object? code = null}) {
    return _then(
      _$DistrictApiResponseImpl(
        data: null == data
            ? _value._data
            : data // ignore: cast_nullable_to_non_nullable
                  as List<DistrictData>,
        status: null == status
            ? _value.status
            : status // ignore: cast_nullable_to_non_nullable
                  as String,
        code: null == code
            ? _value.code
            : code // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$DistrictApiResponseImpl implements _DistrictApiResponse {
  const _$DistrictApiResponseImpl({
    final List<DistrictData> data = const [],
    this.status = '',
    this.code = '',
  }) : _data = data;

  factory _$DistrictApiResponseImpl.fromJson(Map<String, dynamic> json) =>
      _$$DistrictApiResponseImplFromJson(json);

  final List<DistrictData> _data;
  @override
  @JsonKey()
  List<DistrictData> get data {
    if (_data is EqualUnmodifiableListView) return _data;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_data);
  }

  @override
  @JsonKey()
  final String status;
  @override
  @JsonKey()
  final String code;

  @override
  String toString() {
    return 'DistrictApiResponse(data: $data, status: $status, code: $code)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$DistrictApiResponseImpl &&
            const DeepCollectionEquality().equals(other._data, _data) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.code, code) || other.code == code));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    const DeepCollectionEquality().hash(_data),
    status,
    code,
  );

  /// Create a copy of DistrictApiResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$DistrictApiResponseImplCopyWith<_$DistrictApiResponseImpl> get copyWith =>
      __$$DistrictApiResponseImplCopyWithImpl<_$DistrictApiResponseImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$DistrictApiResponseImplToJson(this);
  }
}

abstract class _DistrictApiResponse implements DistrictApiResponse {
  const factory _DistrictApiResponse({
    final List<DistrictData> data,
    final String status,
    final String code,
  }) = _$DistrictApiResponseImpl;

  factory _DistrictApiResponse.fromJson(Map<String, dynamic> json) =
      _$DistrictApiResponseImpl.fromJson;

  @override
  List<DistrictData> get data;
  @override
  String get status;
  @override
  String get code;

  /// Create a copy of DistrictApiResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$DistrictApiResponseImplCopyWith<_$DistrictApiResponseImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

DistrictData _$DistrictDataFromJson(Map<String, dynamic> json) {
  return _DistrictData.fromJson(json);
}

/// @nodoc
mixin _$DistrictData {
  int get id => throw _privateConstructorUsedError;
  String get district => throw _privateConstructorUsedError;
  String get district_name =>
      throw _privateConstructorUsedError; // UI-state field — not from server; default false (mirrors Kotlin)
  // var isSelected: Boolean = false
  bool get isSelected => throw _privateConstructorUsedError;

  /// Serializes this DistrictData to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of DistrictData
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $DistrictDataCopyWith<DistrictData> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $DistrictDataCopyWith<$Res> {
  factory $DistrictDataCopyWith(
    DistrictData value,
    $Res Function(DistrictData) then,
  ) = _$DistrictDataCopyWithImpl<$Res, DistrictData>;
  @useResult
  $Res call({int id, String district, String district_name, bool isSelected});
}

/// @nodoc
class _$DistrictDataCopyWithImpl<$Res, $Val extends DistrictData>
    implements $DistrictDataCopyWith<$Res> {
  _$DistrictDataCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of DistrictData
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? district = null,
    Object? district_name = null,
    Object? isSelected = null,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as int,
            district: null == district
                ? _value.district
                : district // ignore: cast_nullable_to_non_nullable
                      as String,
            district_name: null == district_name
                ? _value.district_name
                : district_name // ignore: cast_nullable_to_non_nullable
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
abstract class _$$DistrictDataImplCopyWith<$Res>
    implements $DistrictDataCopyWith<$Res> {
  factory _$$DistrictDataImplCopyWith(
    _$DistrictDataImpl value,
    $Res Function(_$DistrictDataImpl) then,
  ) = __$$DistrictDataImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({int id, String district, String district_name, bool isSelected});
}

/// @nodoc
class __$$DistrictDataImplCopyWithImpl<$Res>
    extends _$DistrictDataCopyWithImpl<$Res, _$DistrictDataImpl>
    implements _$$DistrictDataImplCopyWith<$Res> {
  __$$DistrictDataImplCopyWithImpl(
    _$DistrictDataImpl _value,
    $Res Function(_$DistrictDataImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of DistrictData
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? district = null,
    Object? district_name = null,
    Object? isSelected = null,
  }) {
    return _then(
      _$DistrictDataImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as int,
        district: null == district
            ? _value.district
            : district // ignore: cast_nullable_to_non_nullable
                  as String,
        district_name: null == district_name
            ? _value.district_name
            : district_name // ignore: cast_nullable_to_non_nullable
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
class _$DistrictDataImpl implements _DistrictData {
  const _$DistrictDataImpl({
    this.id = 0,
    this.district = '',
    this.district_name = '',
    this.isSelected = false,
  });

  factory _$DistrictDataImpl.fromJson(Map<String, dynamic> json) =>
      _$$DistrictDataImplFromJson(json);

  @override
  @JsonKey()
  final int id;
  @override
  @JsonKey()
  final String district;
  @override
  @JsonKey()
  final String district_name;
  // UI-state field — not from server; default false (mirrors Kotlin)
  // var isSelected: Boolean = false
  @override
  @JsonKey()
  final bool isSelected;

  @override
  String toString() {
    return 'DistrictData(id: $id, district: $district, district_name: $district_name, isSelected: $isSelected)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$DistrictDataImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.district, district) ||
                other.district == district) &&
            (identical(other.district_name, district_name) ||
                other.district_name == district_name) &&
            (identical(other.isSelected, isSelected) ||
                other.isSelected == isSelected));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, id, district, district_name, isSelected);

  /// Create a copy of DistrictData
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$DistrictDataImplCopyWith<_$DistrictDataImpl> get copyWith =>
      __$$DistrictDataImplCopyWithImpl<_$DistrictDataImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$DistrictDataImplToJson(this);
  }
}

abstract class _DistrictData implements DistrictData {
  const factory _DistrictData({
    final int id,
    final String district,
    final String district_name,
    final bool isSelected,
  }) = _$DistrictDataImpl;

  factory _DistrictData.fromJson(Map<String, dynamic> json) =
      _$DistrictDataImpl.fromJson;

  @override
  int get id;
  @override
  String get district;
  @override
  String get district_name; // UI-state field — not from server; default false (mirrors Kotlin)
  // var isSelected: Boolean = false
  @override
  bool get isSelected;

  /// Create a copy of DistrictData
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$DistrictDataImplCopyWith<_$DistrictDataImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
