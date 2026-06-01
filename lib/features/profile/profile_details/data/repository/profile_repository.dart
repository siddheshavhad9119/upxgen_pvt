// lib/features/profile/profile_details/data/repository/profile_repository.dart

import 'dart:io';
import 'package:dio/dio.dart';
import 'package:flutter/cupertino.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:upxgen/core/encryption/AES_util.dart';
import 'package:upxgen/core/network/dio_client.dart';
import 'package:upxgen/features/profile/profile_details/data/model/profile_response.dart';

part 'profile_repository.g.dart';
part 'profile_repository.freezed.dart';

// =============================================================================
// TYPE CONVERTERS — handles int/double/String/null from API safely
// =============================================================================

String _toStr(dynamic v) => v?.toString() ?? '';
String? _toStrNull(dynamic v) => v?.toString();

bool _toBool(dynamic v) {
  if (v == null) return false;
  if (v is bool) return v;
  if (v is int) return v != 0;
  return v.toString() == 'true' || v.toString() == '1';
}

bool? _toBoolNull(dynamic v) {
  if (v == null) return null;
  if (v is bool) return v;
  if (v is int) return v != 0;
  return v.toString() == 'true' || v.toString() == '1';
}

// =============================================================================
// StoryPostData  — POST tab + SAVE POST tab
// Every String field gets fromJson: _toStr  (handles int/null from API)
// Every bool  field gets fromJson: _toBool  (handles int/null from API)
// =============================================================================

@freezed
class StoryPostData with _$StoryPostData {
  const factory StoryPostData({
    @JsonKey(fromJson: _toStr) @Default('') String id,

    @JsonKey(name: 'user_id', fromJson: _toStr) @Default('') String user_id,

    @JsonKey(fromJson: _toStr) @Default('') String user_name,

    @JsonKey(fromJson: _toStr) @Default('') String profile_image,

    @JsonKey(name: 'description', fromJson: _toStr)
    @Default('')
    String post_description,

    @JsonKey(name: 'story_post_image', fromJson: _toStr)
    @Default('')
    String post_image,

    @JsonKey(fromJson: _toStr) @Default('') String post_video,

    @JsonKey(fromJson: _toStr) @Default('') String like_count,

    @JsonKey(fromJson: _toStr) @Default('') String comment_count,

    @JsonKey(fromJson: _toBool) @Default(false) bool is_like,

    @JsonKey(fromJson: _toBoolNull) bool? save_status,

    @JsonKey(fromJson: _toStrNull) String? repost_id,

    @JsonKey(fromJson: _toBool) @Default(false) bool repost_status,

    @JsonKey(fromJson: _toStr) @Default('') String created_at,
  }) = _StoryPostData;

  factory StoryPostData.fromJson(Map<String, dynamic> json) =>
      _$StoryPostDataFromJson(json);
}

// Wrapper — code can arrive as int from API
@freezed
class StoryPostResponse with _$StoryPostResponse {
  const factory StoryPostResponse({
    @JsonKey(fromJson: _toStr) @Default('') String code,
    @JsonKey(fromJson: _toStr) @Default('') String status,
    @JsonKey(fromJson: _toStr) @Default('') String message,
    @Default([]) List<StoryPostData> data,
  }) = _StoryPostResponse;

  factory StoryPostResponse.fromJson(Map<String, dynamic> json) =>
      _$StoryPostResponseFromJson(json);
}

// =============================================================================
// NetworkData  — CONNECTIONS tab
// All fields are String? — protect with _toStrNull
// =============================================================================

@freezed
class NetworkData with _$NetworkData {
  const factory NetworkData({
    @JsonKey(fromJson: _toStrNull) String? network_connection_id,
    @JsonKey(fromJson: _toStrNull) String? connected_user_id,
    @JsonKey(fromJson: _toStrNull) String? connected_user_name,
    @JsonKey(fromJson: _toStrNull) String? connected_user_designation,
    @JsonKey(fromJson: _toStrNull) String? connected_user_company_name,
    @JsonKey(fromJson: _toStrNull) String? profile_image,
    @JsonKey(fromJson: _toStrNull) String? designation,
    @JsonKey(fromJson: _toStrNull) String? block_status,
  }) = _NetworkData;

  factory NetworkData.fromJson(Map<String, dynamic> json) =>
      _$NetworkDataFromJson(json);
}

@freezed
class NetworkResponse with _$NetworkResponse {
  const factory NetworkResponse({
    @JsonKey(fromJson: _toStr) @Default('') String code,
    @JsonKey(fromJson: _toStr) @Default('') String status,
    @JsonKey(fromJson: _toStr) @Default('') String message,
    @JsonKey(fromJson: _toStr) @Default('') String count,
    @Default([]) List<NetworkData> data,
  }) = _NetworkResponse;

  factory NetworkResponse.fromJson(Map<String, dynamic> json) =>
      _$NetworkResponseFromJson(json);
}

// =============================================================================
// ProfileRepository
// =============================================================================

class ProfileRepository {
  ProfileRepository(this._dio);

  final Dio _dio;

  // ── Endpoints ──────────────────────────────────────────────────────────────
  static const String _getProfileEndpoint = 'UserProfileController/get_profile';
  static const String _checkProfileCompletionEndpoint =
      'UserProfileController/check_profile_completion';
  static const String _profileCompletionEndpoint =
      'UserProfileController/profile_completion';
  static const String _getProfileGenerateDataEndpoint =
      'UserProfileController/get_profile_generate_data';
  static const String _storyPostUserDataEndpoint =
      'ContentController/story_post_user_data';
  static const String _multipartEditProfileEndpoint =
      'UserProfileController/multipart_edit_profile';
  static const String _profileGenerate1Endpoint =
      'UserProfileController/profile_generate1';
  static const String _profileGenerate2Endpoint =
      'UserProfileController/profile_generate2';
  static const String _newEditUserPersonalDetailsEndpoint =
      'UserProfileController/new_edit_user_personal_details';

  // ── Tab endpoints ──────────────────────────────────────────────────────────
  static const String _myPostListEndpoint =
      'ContentController/get_user_story_post_list';
  static const String _savePostListEndpoint =
      'ContentController/save_story_post_list';
  static const String _myConnectionListEndpoint =
      'SocialGraphController/new_my_connection_list';

  // ---------------------------------------------------------------------------
  // Get profile
  // ---------------------------------------------------------------------------
  Future<ProfileResponse> getProfile({required String userId}) async {
    final response = await _dio.get<Map<String, dynamic>>(
      _getProfileEndpoint,
      queryParameters: {'user_id': userId},
    );
    return ProfileResponse.fromJson(response.data!);
  }

  // ---------------------------------------------------------------------------
  // Generate profile check
  // ---------------------------------------------------------------------------
  Future<ProfileResponse> generateProfileCheck({required String userId}) async {
    final response = await _dio.get<Map<String, dynamic>>(
      _checkProfileCompletionEndpoint,
      queryParameters: {'user_id': userId},
    );
    return ProfileResponse.fromJson(response.data!);
  }

  // ---------------------------------------------------------------------------
  // Profile percent
  // ---------------------------------------------------------------------------
  Future<ProfileResponse> profilePercent({required String userId}) async {
    final response = await _dio.get<Map<String, dynamic>>(
      _profileCompletionEndpoint,
      queryParameters: {'user_id': userId},
    );
    return ProfileResponse.fromJson(response.data!);
  }

  // ---------------------------------------------------------------------------
  // Get generate profile
  // ---------------------------------------------------------------------------
  Future<ProfileResponse> getGenerateProfile({required String userId}) async {
    final response = await _dio.get<Map<String, dynamic>>(
      _getProfileGenerateDataEndpoint,
      queryParameters: {'user_id': userId},
    );
    return ProfileResponse.fromJson(response.data!);
  }

  // ---------------------------------------------------------------------------
  // Get user datas
  // ---------------------------------------------------------------------------
  Future<ProfileResponse> getUserDatas({required String userId}) async {
    final response = await _dio.get<Map<String, dynamic>>(
      _storyPostUserDataEndpoint,
      queryParameters: {'user_id': userId},
    );
    return ProfileResponse.fromJson(response.data!);
  }

  // ---------------------------------------------------------------------------
  // Edit profile (@Multipart)
  // ---------------------------------------------------------------------------
  Future<ProfileResponse> editProfile({
    required String userId,
    required String mobileNo,
    required String email,
    required String address,
    required String pincode,
    required String skill,
    required String companyDescription,
    required String cinNo,
    required String state,
    required String district,
    required String genderId,
    required String educationId,
    required String currentYearId,
    required String workExperienceId,
    required String empCompanyName,
    required String universityName,
    required String collegeName,
    required String mainCategoryId,
    required List<int> categoryIds,
    required String role,
    File? aadharImageFile,
  }) async {
    final fields = <String, dynamic>{
      'user_id': userId,
      'mobile_no': mobileNo,
      'email': email,
      'address': address,
      'pincode': pincode,
      'skill': skill,
      'company_description': companyDescription,
      'cin_no': cinNo,
      'state': state,
      'district': district,
      'gender_id': genderId,
      'education_id': educationId,
      'current_year_id': currentYearId,
      'work_experience_id': workExperienceId,
      'emp_company_name': empCompanyName,
      'university_name': universityName,
      'college_name': collegeName,
      'main_category_id': mainCategoryId,
      'role': role,
    };

    final formData = FormData.fromMap(fields);

    for (final id in categoryIds) {
      formData.fields.add(MapEntry('category_id[]', id.toString()));
    }

    if (aadharImageFile != null) {
      formData.files.add(
        MapEntry(
          'aadhar_image',
          await MultipartFile.fromFile(
            aadharImageFile.path,
            filename: aadharImageFile.path.split('/').last,
          ),
        ),
      );
    }

    final response = await _dio.post<Map<String, dynamic>>(
      _multipartEditProfileEndpoint,
      data: formData,
      options: Options(contentType: 'multipart/form-data'),
    );
    return ProfileResponse.fromJson(response.data!);
  }

  // ---------------------------------------------------------------------------
  // Generate profile 1
  // ---------------------------------------------------------------------------
  Future<ProfileResponse1> generateProfile1({
    required PrfileRequest1 profileRequest1,
  }) async {
    final response = await _dio.post<Map<String, dynamic>>(
      _profileGenerate1Endpoint,
      data: profileRequest1.toJson(),
    );
    return ProfileResponse1.fromJson(response.data!);
  }

  // ---------------------------------------------------------------------------
  // Generate profile 2
  // ---------------------------------------------------------------------------
  Future<ProfileResponse1> generateProfile2({
    required PrfileRequest2 profileRequest2,
  }) async {
    final response = await _dio.post<Map<String, dynamic>>(
      _profileGenerate2Endpoint,
      data: profileRequest2.toJson(),
    );
    return ProfileResponse1.fromJson(response.data!);
  }

  // ---------------------------------------------------------------------------
  // Edit personal details (@Multipart with optional image)
  // ---------------------------------------------------------------------------
  Future<ProfileResponse> editPersonalDetails({
    required String token,
    required String name,
    required String roleId,
    required String designation,
    required String companyName,
    required String userId,
    File? profileImageFile,
  }) async {
    final formData = FormData.fromMap({
      'name': name,
      'role_id': roleId,
      'designation': designation,
      'company_name': companyName,
      'user_id': userId,
    });

    if (profileImageFile != null) {
      formData.files.add(
        MapEntry(
          'profile_image',
          await MultipartFile.fromFile(
            profileImageFile.path,
            filename: profileImageFile.path.split('/').last,
          ),
        ),
      );
    }

    final response = await _dio.post<Map<String, dynamic>>(
      _newEditUserPersonalDetailsEndpoint,
      data: formData,
      options: Options(
        contentType: 'multipart/form-data',
        headers: {'Authorization': token},
      ),
    );
    return ProfileResponse.fromJson(response.data!);
  }

  // ---------------------------------------------------------------------------
  // My Post List — Tab 1
  // ---------------------------------------------------------------------------
  Future<StoryPostResponse> getMyPostList({required String userId}) async {
    final response = await _dio.get<Map<String, dynamic>>(
      _myPostListEndpoint,
      queryParameters: {'user_id': userId},
    );
    return StoryPostResponse.fromJson(response.data!);
  }

  // ---------------------------------------------------------------------------
  // Save Post List — Tab 2
  // ---------------------------------------------------------------------------
  Future<StoryPostResponse> getSavePostList({required String userId}) async {
    final response = await _dio.get<Map<String, dynamic>>(
      _savePostListEndpoint,
      queryParameters: {'user_id': userId},
    );
    return StoryPostResponse.fromJson(response.data!);
  }

  // ---------------------------------------------------------------------------
  // My Connections List — Tab 3
  // ---------------------------------------------------------------------------
  // Future<NetworkResponse> getMyConnectionList({
  //   required String encryptionKey,
  //   required String encryptionIv,
  //   required String encryptedUserId,
  //   required String encryptedKeyword,
  // }) async {
  //   final response = await _dio.get<Map<String, dynamic>>(
  //     _myConnectionListEndpoint,
  //     queryParameters: {
  //       'key': encryptionKey,
  //       'iv': encryptionIv,
  //       'user_id': encryptedUserId,
  //       'keyword': encryptedKeyword,
  //     },
  //   );
  //   return NetworkResponse.fromJson(response.data!);
  // }
  Future<NetworkResponse> getMyConnectionList({
    required String encryptionKey,
    required String encryptionIv,
    required String encryptedUserId,
    required String encryptedKeyword,
  }) async {
    final response = await _dio.get<Map<String, dynamic>>(
      _myConnectionListEndpoint,
      queryParameters: {
        'key':     encryptionKey,
        'iv':      encryptionIv,
        'user_id': encryptedUserId,
        'keyword': encryptedKeyword,
      },
    );

    final raw = response.data ?? {};

    // ── Decrypt helper ────────────────────────────────────
    String dec(dynamic v) {
      final s = v?.toString() ?? '';
      if (s.isEmpty) return '';
      try {
        return AESUtil.decrypt(
          base64Encrypted: s,
          base64Key: encryptionKey,
          base64Iv:  encryptionIv,
        );
      } catch (_) {
        return s; // not encrypted — return as-is
      }
    }

    // ── Decrypt each item in data list ───────────────────
    final rawList = raw['data'];
    if (rawList is List) {
      final decryptedList = rawList.map((item) {
        if (item is! Map<String, dynamic>) return <String, dynamic>{};
        return <String, dynamic>{
          'network_connection_id':        dec(item['network_connection_id']),
          'connected_user_id':            dec(item['connected_user_id']),
          'request_status':               dec(item['request_status']),
          'connected_user_name':          dec(item['connected_user_name']),
          'connected_user_designation':   dec(item['connected_user_designation']),
          'connected_user_company_name':  dec(item['connected_user_company_name']),
          'connected_user_profile_image': dec(item['connected_user_profile_image']),
          'profile_image':                dec(item['profile_image']),
          'block_status':                 dec(item['block_status']),
          'designation':                  dec(item['designation']),
        };
      }).toList();

      try {
        return NetworkResponse.fromJson({
          ...raw,
          'data': decryptedList,
        });
      } catch (e) {
        debugPrint('NetworkResponse parse error: $e');
      }
    }

    // ── Fallback ──────────────────────────────────────────
    return NetworkResponse(
      code:    raw['code']?.toString()    ?? '',
      status:  raw['status']?.toString()  ?? '',
      message: raw['message']?.toString() ?? '',
      data:    [],
    );
  }
}

@riverpod
ProfileRepository profileRepository(ProfileRepositoryRef ref) {
  final dio = ref.watch(dioClientProvider);
  return ProfileRepository(dio);
}
