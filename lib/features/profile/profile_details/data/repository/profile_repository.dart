// import 'dart:io';
// import 'package:dio/dio.dart';
// import 'package:riverpod_annotation/riverpod_annotation.dart';
// import 'package:upxgen/core/network/dio_client.dart';
// import 'package:upxgen/features/profile/profile_details/data/model/profile_response.dart';
//
// part 'profile_repository.g.dart';
//
// /// Flutter/Dio equivalent of all Kotlin Retrofit Profile endpoints.
// ///
// /// Covers:
// ///   - GET  UserProfileController/get_profile                    → [getProfile]
// ///   - GET  UserProfileController/check_profile_completion       → [generateProfileCheck]
// ///   - GET  UserProfileController/profile_completion             → [profilePercent]
// ///   - GET  UserProfileController/get_profile_generate_data      → [getGenerateProfile]
// ///   - GET  ContentController/story_post_user_data               → [getUserDatas]
// ///   - POST UserProfileController/multipart_edit_profile         → [editProfile]   (@Multipart)
// ///   - POST UserProfileController/profile_generate1              → [generateProfile1] (@Body)
// ///   - POST UserProfileController/profile_generate2              → [generateProfile2] (@Body)
// ///   - POST UserProfileController/new_edit_user_personal_details → [editPersonalDetails] (@Multipart)
// ///
// /// Commented-out Kotlin alternatives preserved as comments below.
// class ProfileRepository {
//   ProfileRepository(this._dio);
//
//   final Dio _dio;
//
//   static const String _getProfileEndpoint =
//       'UserProfileController/get_profile';
//   static const String _checkProfileCompletionEndpoint =
//       'UserProfileController/check_profile_completion';
//   static const String _profileCompletionEndpoint =
//       'UserProfileController/profile_completion';
//   static const String _getProfileGenerateDataEndpoint =
//       'UserProfileController/get_profile_generate_data';
//   static const String _storyPostUserDataEndpoint =
//       'ContentController/story_post_user_data';
//   // Commented-out alternative (kept for reference):
//   // static const String _editProfileBodyEndpoint =
//   //     'UserProfileController/edit_profile';
//   static const String _multipartEditProfileEndpoint =
//       'UserProfileController/multipart_edit_profile';
//   static const String _profileGenerate1Endpoint =
//       'UserProfileController/profile_generate1';
//   static const String _profileGenerate2Endpoint =
//       'UserProfileController/profile_generate2';
//   // Commented-out alternative (kept for reference):
//   // static const String _editUserPersonalDetailsOldEndpoint =
//   //     'UserProfileController/edit_user_personal_details';
//   static const String _newEditUserPersonalDetailsEndpoint =
//       'UserProfileController/new_edit_user_personal_details';
//
//   // ---------------------------------------------------------------------------
//   // Get profile
//   // ---------------------------------------------------------------------------
//
//   /// Fetches the full user profile.
//   ///
//   /// Kotlin original:
//   /// ```kotlin
//   /// @GET("UserProfileController/get_profile")
//   /// suspend fun getProfile(
//   ///     @Query("user_id") user_id: String
//   /// ): Response<ProfileResponse>
//   /// ```
//   Future<ProfileResponse> getProfile({required String userId}) async {
//     final response = await _dio.get<Map<String, dynamic>>(
//       _getProfileEndpoint,
//       queryParameters: {'user_id': userId},
//     );
//     return ProfileResponse.fromJson(response.data!);
//   }
//
//   // ---------------------------------------------------------------------------
//   // Generate profile check
//   // ---------------------------------------------------------------------------
//
//   /// Checks whether the user's profile is complete.
//   ///
//   /// Kotlin original:
//   /// ```kotlin
//   /// @GET("UserProfileController/check_profile_completion")
//   /// suspend fun generateProfileCheck(
//   ///     @Query("user_id") user_id: String
//   /// ): Response<ProfileResponse>
//   /// ```
//   Future<ProfileResponse> generateProfileCheck({required String userId}) async {
//     final response = await _dio.get<Map<String, dynamic>>(
//       _checkProfileCompletionEndpoint,
//       queryParameters: {'user_id': userId},
//     );
//     return ProfileResponse.fromJson(response.data!);
//   }
//
//   // ---------------------------------------------------------------------------
//   // Profile percent
//   // ---------------------------------------------------------------------------
//
//   /// Fetches the profile completion percentage.
//   ///
//   /// Kotlin original:
//   /// ```kotlin
//   /// @GET("UserProfileController/profile_completion")
//   /// suspend fun profilePercent(
//   ///     @Query("user_id") user_id: String
//   /// ): Response<ProfileResponse>
//   /// ```
//   Future<ProfileResponse> profilePercent({required String userId}) async {
//     final response = await _dio.get<Map<String, dynamic>>(
//       _profileCompletionEndpoint,
//       queryParameters: {'user_id': userId},
//     );
//     return ProfileResponse.fromJson(response.data!);
//   }
//
//   // ---------------------------------------------------------------------------
//   // Get generate profile
//   // ---------------------------------------------------------------------------
//
//   /// Fetches data needed for profile generation.
//   ///
//   /// Kotlin original:
//   /// ```kotlin
//   /// @GET("UserProfileController/get_profile_generate_data")
//   /// suspend fun getGenerateProfile(
//   ///     @Query("user_id") user_id: String
//   /// ): Response<ProfileResponse>
//   /// ```
//   Future<ProfileResponse> getGenerateProfile({required String userId}) async {
//     final response = await _dio.get<Map<String, dynamic>>(
//       _getProfileGenerateDataEndpoint,
//       queryParameters: {'user_id': userId},
//     );
//     return ProfileResponse.fromJson(response.data!);
//   }
//
//   // ---------------------------------------------------------------------------
//   // Get user datas
//   // ---------------------------------------------------------------------------
//
//   /// Fetches story/post user data.
//   ///
//   /// Kotlin original:
//   /// ```kotlin
//   /// @GET("ContentController/story_post_user_data")
//   /// suspend fun getUserDatas(
//   ///     @Query("user_id") user_id: String
//   /// ): Response<ProfileResponse>
//   /// ```
//   Future<ProfileResponse> getUserDatas({required String userId}) async {
//     final response = await _dio.get<Map<String, dynamic>>(
//       _storyPostUserDataEndpoint,
//       queryParameters: {'user_id': userId},
//     );
//     return ProfileResponse.fromJson(response.data!);
//   }
//
//   // ---------------------------------------------------------------------------
//   // Edit profile (@Multipart)
//   // ---------------------------------------------------------------------------
//
//   /// Edits the user's profile using multipart form data.
//   ///
//   /// Commented-out alternative (kept for reference):
//   /// ```kotlin
//   /// // @POST("UserProfileController/edit_profile")
//   /// // suspend fun editProfile(@Body profileRequest: PrfileRequest): Response<ProfileResponse>
//   /// ```
//   ///
//   /// Kotlin original:
//   /// ```kotlin
//   /// @Multipart
//   /// @POST("UserProfileController/multipart_edit_profile")
//   /// suspend fun editProfile(
//   ///     @Part("user_id") userId: RequestBody,
//   ///     @Part("mobile_no") mobileNo: RequestBody,
//   ///     @Part("email") email: RequestBody,
//   ///     @Part("address") address: RequestBody,
//   ///     @Part("pincode") pincode: RequestBody,
//   ///     @Part("skill") skill: RequestBody,
//   ///     @Part("company_description") companyDescription: RequestBody,
//   ///     @Part("cin_no") cinNo: RequestBody,
//   ///     @Part("state") state: RequestBody,
//   ///     @Part("district") district: RequestBody,
//   ///     @Part("gender_id") genderId: RequestBody,
//   ///     @Part("education_id") educationId: RequestBody,
//   ///     @Part("current_year_id") currentYearId: RequestBody,
//   ///     @Part("work_experience_id") workExperienceId: RequestBody,
//   ///     @Part("emp_company_name") empCompanyName: RequestBody,
//   ///     @Part("university_name") universityName: RequestBody,
//   ///     @Part("college_name") collegeName: RequestBody,
//   ///     @Part("main_category_id") mainCategoryId: RequestBody,
//   ///     @Part category_id: List<MultipartBody.Part>,
//   ///     @Part("role") role: RequestBody,
//   ///     @Part aadhar_image: MultipartBody.Part?
//   /// ): Response<ProfileResponse>
//   /// ```
//   ///
//   /// [aadharImageFile] – Optional local [File] for the Aadhaar image upload.
//   ///                     Pass `null` if no image is being updated.
//   /// [categoryIds]     – List of category IDs sent as repeated multipart parts,
//   ///                     mirroring Kotlin's `List<MultipartBody.Part>`.
//   Future<ProfileResponse> editProfile({
//     required String userId,
//     required String mobileNo,
//     required String email,
//     required String address,
//     required String pincode,
//     required String skill,
//     required String companyDescription,
//     required String cinNo,
//     required String state,
//     required String district,
//     required String genderId,
//     required String educationId,
//     required String currentYearId,
//     required String workExperienceId,
//     required String empCompanyName,
//     required String universityName,
//     required String collegeName,
//     required String mainCategoryId,
//     required List<int> categoryIds, // @Part category_id: List<MultipartBody.Part>
//     required String role,
//     File? aadharImageFile,          // @Part aadhar_image: MultipartBody.Part?
//   }) async {
//     // Build multipart fields
//     final fields = <String, dynamic>{
//       'user_id': userId,
//       'mobile_no': mobileNo,
//       'email': email,
//       'address': address,
//       'pincode': pincode,
//       'skill': skill,
//       'company_description': companyDescription,
//       'cin_no': cinNo,
//       'state': state,
//       'district': district,
//       'gender_id': genderId,
//       'education_id': educationId,
//       'current_year_id': currentYearId,
//       'work_experience_id': workExperienceId,
//       'emp_company_name': empCompanyName,
//       'university_name': universityName,
//       'college_name': collegeName,
//       'main_category_id': mainCategoryId,
//       'role': role,
//     };
//
//     final formData = FormData.fromMap(fields);
//
//     // category_id as repeated multipart parts — mirrors List<MultipartBody.Part>
//     for (final id in categoryIds) {
//       formData.fields.add(MapEntry('category_id[]', id.toString()));
//     }
//
//     // aadhar_image — optional file part — mirrors MultipartBody.Part?
//     if (aadharImageFile != null) {
//       formData.files.add(
//         MapEntry(
//           'aadhar_image',
//           await MultipartFile.fromFile(
//             aadharImageFile.path,
//             filename: aadharImageFile.path.split('/').last,
//           ),
//         ),
//       );
//     }
//
//     final response = await _dio.post<Map<String, dynamic>>(
//       _multipartEditProfileEndpoint,
//       data: formData,
//       options: Options(contentType: 'multipart/form-data'), // @Multipart
//     );
//     return ProfileResponse.fromJson(response.data!);
//   }
//
//   // ---------------------------------------------------------------------------
//   // Generate profile 1
//   // ---------------------------------------------------------------------------
//
//   /// Submits the first stage of profile generation.
//   ///
//   /// Kotlin original:
//   /// ```kotlin
//   /// @POST("UserProfileController/profile_generate1")
//   /// suspend fun generateProfile1(
//   ///     @Body profileRequest1: PrfileRequest1
//   /// ): Response<ProfileResponse1>
//   /// ```
//   ///
//   /// NOTE: [PrfileRequest1] and [ProfileResponse1] class definitions were not
//   /// present in the provided Kotlin source — placeholders used.
//   /// Update once actual class definitions are available.
//   Future<ProfileResponse1> generateProfile1({
//     required PrfileRequest1 profileRequest1,
//   }) async {
//     final response = await _dio.post<Map<String, dynamic>>(
//       _profileGenerate1Endpoint,
//       data: profileRequest1.toJson(), // @Body
//     );
//     return ProfileResponse1.fromJson(response.data!);
//   }
//
//   // ---------------------------------------------------------------------------
//   // Generate profile 2
//   // ---------------------------------------------------------------------------
//
//   /// Submits the second stage of profile generation.
//   ///
//   /// Kotlin original:
//   /// ```kotlin
//   /// @POST("UserProfileController/profile_generate2")
//   /// suspend fun generateProfile2(
//   ///     @Body profileRequest2: PrfileRequest2
//   /// ): Response<ProfileResponse1>
//   /// ```
//   ///
//   /// NOTE: [PrfileRequest2] and [ProfileResponse1] class definitions were not
//   /// present in the provided Kotlin source — placeholders used.
//   /// Update once actual class definitions are available.
//   Future<ProfileResponse1> generateProfile2({
//     required PrfileRequest2 profileRequest2,
//   }) async {
//     final response = await _dio.post<Map<String, dynamic>>(
//       _profileGenerate2Endpoint,
//       data: profileRequest2.toJson(), // @Body
//     );
//     return ProfileResponse1.fromJson(response.data!);
//   }
//
//   // ---------------------------------------------------------------------------
//   // Edit personal details (@Multipart with optional image)
//   // ---------------------------------------------------------------------------
//
//   /// Edits the user's personal details, optionally uploading a profile image.
//   ///
//   /// Commented-out alternative (kept for reference):
//   /// ```kotlin
//   /// // @FormUrlEncoded
//   /// // @POST("UserProfileController/edit_user_personal_details")
//   /// // suspend fun editPersonalDetails(
//   /// //     @Header("Authorization") token: String,
//   /// //     @Field("name") name: String,
//   /// //     @Field("profile_image") profile_image: String,
//   /// //     @Field("role_id") role_id: String,
//   /// //     @Field("designation") designation: String,
//   /// //     @Field("company_name") company_name: String,
//   /// //     @Field("user_id") user_id: String
//   /// // ): Response<ProfileResponse>
//   /// ```
//   ///
//   /// Kotlin original:
//   /// ```kotlin
//   /// @Multipart
//   /// @POST("UserProfileController/new_edit_user_personal_details")
//   /// suspend fun editPersonalDetails(
//   ///     @Header("Authorization") token: String,
//   ///     @Part profile_image: MultipartBody.Part?,   // IMAGE
//   ///     @Part("name") name: RequestBody,
//   ///     @Part("role_id") role_id: RequestBody,
//   ///     @Part("designation") designation: RequestBody,
//   ///     @Part("company_name") company_name: RequestBody,
//   ///     @Part("user_id") user_id: RequestBody
//   /// ): Response<ProfileResponse>
//   /// ```
//   ///
//   /// [token]            – Bearer/raw token from [LoginData.token].
//   /// [profileImageFile] – Optional local [File] for the profile image.
//   ///                      Pass `null` if no image is being updated.
//   Future<ProfileResponse> editPersonalDetails({
//     required String token,
//     required String name,
//     required String roleId,
//     required String designation,
//     required String companyName,
//     required String userId,
//     File? profileImageFile, // @Part profile_image: MultipartBody.Part? — IMAGE
//   }) async {
//     final formData = FormData.fromMap({
//       'name': name,               // @Part("name")
//       'role_id': roleId,          // @Part("role_id")
//       'designation': designation, // @Part("designation")
//       'company_name': companyName,// @Part("company_name")
//       'user_id': userId,          // @Part("user_id")
//     });
//
//     // profile_image — optional file part — mirrors MultipartBody.Part? IMAGE
//     if (profileImageFile != null) {
//       formData.files.add(
//         MapEntry(
//           'profile_image',
//           await MultipartFile.fromFile(
//             profileImageFile.path,
//             filename: profileImageFile.path.split('/').last,
//           ),
//         ),
//       );
//     }
//
//     final response = await _dio.post<Map<String, dynamic>>(
//       _newEditUserPersonalDetailsEndpoint,
//       data: formData,
//       options: Options(
//         contentType: 'multipart/form-data', // @Multipart
//         headers: {
//           'Authorization': token, // @Header("Authorization")
//         },
//       ),
//     );
//     return ProfileResponse.fromJson(response.data!);
//   }
// }
//
// @riverpod
// ProfileRepository profileRepository(ProfileRepositoryRef ref) {
//   final dio = ref.watch(dioClientProvider);
//   return ProfileRepository(dio);
// }



import 'dart:io';
import 'package:dio/dio.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:upxgen/core/network/dio_client.dart';
import 'package:upxgen/features/profile/profile_details/data/model/profile_response.dart';

part 'profile_repository.g.dart';
part 'profile_repository.freezed.dart';   // ← ADD THIS

// =============================================================================
// POST / SAVE-POST models
// =============================================================================

// Kotlin StoryPostData — used in MyPostFragment + SavePostFragment
// Converts int/null/String safely to String — API returns int for id, like_count etc.
String _toStr(dynamic v) => v?.toString() ?? '';

@freezed
class StoryPostData with _$StoryPostData {
  const factory StoryPostData({
    @JsonKey(fromJson: _toStr)                       @Default('') String id,
    @JsonKey(name: 'user_id',    fromJson: _toStr)   @Default('') String user_id,
    @Default('') String user_name,
    @Default('') String profile_image,
    @JsonKey(name: 'description')                    @Default('') String post_description,
    @JsonKey(name: 'story_post_image')               @Default('') String post_image,
    @Default('') String post_video,
    @JsonKey(fromJson: _toStr)                       @Default('') String like_count,
    @JsonKey(fromJson: _toStr)                       @Default('') String comment_count,
    @Default(false) bool is_like,
    bool? save_status,
    @Default('') String? repost_id,
    @Default(false) bool repost_status,
    @Default('') String created_at,
  }) = _StoryPostData;

  factory StoryPostData.fromJson(Map<String, dynamic> json) =>
      _$StoryPostDataFromJson(json);
}

// Wrapper matching Kotlin BaseResponse<List<StoryPostData>>
@freezed
class StoryPostResponse with _$StoryPostResponse {
  const factory StoryPostResponse({
    @Default('') String code,
    @Default('') String status,
    @Default('') String message,
    @Default([]) List<StoryPostData> data,
  }) = _StoryPostResponse;

  factory StoryPostResponse.fromJson(Map<String, dynamic> json) =>
      _$StoryPostResponseFromJson(json);
}

// =============================================================================
// CONNECTIONS model
// Kotlin NetworkData — used in MyFollowersFragment
// =============================================================================

// Kotlin: AESUtil.decrypt used on all fields — we store raw (encrypted) and
// decrypt in the UI layer (same pattern as MyFollowersAdapter in Kotlin)
@freezed
class NetworkData with _$NetworkData {
  const factory NetworkData({
    String? network_connection_id,
    String? connected_user_id,
    String? connected_user_name,
    String? connected_user_designation,
    String? connected_user_company_name,
    String? profile_image,
    String? designation,
    String? block_status,
  }) = _NetworkData;

  factory NetworkData.fromJson(Map<String, dynamic> json) =>
      _$NetworkDataFromJson(json);
}

@freezed
class NetworkResponse with _$NetworkResponse {
  const factory NetworkResponse({
    @Default('') String code,
    @Default('') String status,
    @Default('') String message,
    @Default('') String count,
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

  // ── existing endpoints ─────────────────────────────────────────────────────
  static const String _getProfileEndpoint =
      'UserProfileController/get_profile';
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

  // ── NEW: tab endpoints ─────────────────────────────────────────────────────

  /// Kotlin: @GET("ContentController/get_user_story_post_list")
  /// suspend fun getMyStoryPostList(@Query("user_id") user_id: String)
  static const String _myPostListEndpoint =
      'ContentController/get_user_story_post_list';

  /// Kotlin: @GET("ContentController/save_story_post_list")
  /// suspend fun getSaveStoryPostList(@Query("user_id") user_id: String)
  static const String _savePostListEndpoint =
      'ContentController/save_story_post_list';

  /// Kotlin: @GET("SocialGraphController/new_my_connection_list")
  /// suspend fun getMyConnection(key, iv, user_id, keyword)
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
        headers: {
          'Authorization': token,
        },
      ),
    );
    return ProfileResponse.fromJson(response.data!);
  }

  // ---------------------------------------------------------------------------
  // NEW: My Post List — Tab 1
  // Kotlin: MyPostFragment → viewModel.getMyStoryPostList(user_id)
  //
  // Kotlin original:
  // @GET("ContentController/get_my_story_post_list")
  // suspend fun getMyStoryPostList(
  //     @Query("user_id") user_id: String
  // ): Response<BaseResponse<List<StoryPostData>>>
  // ---------------------------------------------------------------------------
  Future<StoryPostResponse> getMyPostList({required String userId}) async {
    final response = await _dio.get<Map<String, dynamic>>(
      _myPostListEndpoint,
      queryParameters: {'user_id': userId},
    );
    return StoryPostResponse.fromJson(response.data!);
  }

  // ---------------------------------------------------------------------------
  // NEW: Save Post List — Tab 2
  // Kotlin: SavePostFragment → viewModel.getSaveStoryPostList(user_id)
  //
  // Kotlin original:
  // @GET("ContentController/get_save_story_post_list")
  // suspend fun getSaveStoryPostList(
  //     @Query("user_id") user_id: String
  // ): Response<BaseResponse<List<StoryPostData>>>
  // ---------------------------------------------------------------------------
  Future<StoryPostResponse> getSavePostList({required String userId}) async {
    final response = await _dio.get<Map<String, dynamic>>(
      _savePostListEndpoint,
      queryParameters: {'user_id': userId},
    );
    return StoryPostResponse.fromJson(response.data!);
  }

  // ---------------------------------------------------------------------------
  // NEW: My Connections List — Tab 3
  // Kotlin: MyFollowersFragment → viewModel.getMyConnectionList(key, iv, encUserId, encKeyword)
  //
  // Kotlin original (NetworkConViewModel):
  // fun getMyConnectionList(key: String, iv: String, userId: String, keyword: String)
  // → calls userRepo.getMyConnectionList(key, iv, userId, keyword)
  //
  // All params are AES-encrypted before sending — pass pre-encrypted values.
  // ---------------------------------------------------------------------------
  /// Kotlin: @GET("SocialGraphController/new_my_connection_list")
  /// suspend fun getMyConnection(
  ///     @Query("key") key: String,
  ///     @Query("iv") iv: String,
  ///     @Query("user_id") user_id: String,
  ///     @Query("keyword") keyword: String
  /// ): Response<NetworkResponse>
  ///
  /// Note: key and iv are sent RAW (not encrypted).
  /// user_id and keyword are AES-encrypted values.
  Future<NetworkResponse> getMyConnectionList({
    required String encryptionKey,    // raw key — sent as-is
    required String encryptionIv,     // raw iv — sent as-is
    required String encryptedUserId,  // AESUtil.encrypt(userId, key, iv)
    required String encryptedKeyword, // AESUtil.encrypt("", key, iv)
  }) async {
    final response = await _dio.get<Map<String, dynamic>>(
      _myConnectionListEndpoint,
      queryParameters: {
        'key':     encryptionKey,     // @Query("key")
        'iv':      encryptionIv,      // @Query("iv")
        'user_id': encryptedUserId,   // @Query("user_id")
        'keyword': encryptedKeyword,  // @Query("keyword")
      },
    );
    return NetworkResponse.fromJson(response.data!);
  }
}

@riverpod
ProfileRepository profileRepository(ProfileRepositoryRef ref) {
  final dio = ref.watch(dioClientProvider);
  return ProfileRepository(dio);
}