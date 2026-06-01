import 'dart:io';
import 'package:flutter/cupertino.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:upxgen/features/profile/profile_details/data/repository/profile_repository.dart';
import 'package:upxgen/features/profile/profile_details/data/model/profile_response.dart';
import 'package:upxgen/core/encryption/AES_util.dart';   // ← MOVE HERE
import 'package:upxgen/core/local/app_prefs.dart';        // ← MOVE HERE

part 'profile_controller.g.dart';

// =============================================================================
// ProfileController — GET endpoints (all return ProfileResponse)
// =============================================================================

/// State controller for read-only Profile GET APIs.
///
/// Covers:
///   - [fetchProfile]         → GET UserProfileController/get_profile
///   - [fetchProfileCheck]    → GET UserProfileController/check_profile_completion
///   - [fetchProfilePercent]  → GET UserProfileController/profile_completion
///   - [fetchGenerateProfile] → GET UserProfileController/get_profile_generate_data
///   - [fetchUserDatas]       → GET ContentController/story_post_user_data
@riverpod
class ProfileController extends _$ProfileController {
  @override
  AsyncValue<ProfileResponse?> build() => const AsyncValue.data(null);

  Future<void> fetchProfile({required String userId}) async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(
          () => ref.read(profileRepositoryProvider).getProfile(userId: userId),
    );
  }

  Future<void> fetchProfileCheck({required String userId}) async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(
          () => ref
          .read(profileRepositoryProvider)
          .generateProfileCheck(userId: userId),
    );
  }

  Future<void> fetchProfilePercent({required String userId}) async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(
          () => ref
          .read(profileRepositoryProvider)
          .profilePercent(userId: userId),
    );
  }

  Future<void> fetchGenerateProfile({required String userId}) async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(
          () => ref
          .read(profileRepositoryProvider)
          .getGenerateProfile(userId: userId),
    );
  }

  Future<void> fetchUserDatas({required String userId}) async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(
          () => ref
          .read(profileRepositoryProvider)
          .getUserDatas(userId: userId),
    );
  }
}

// =============================================================================
// EditProfileController — POST @Multipart edit_profile
// =============================================================================

/// State controller for the multipart edit profile endpoint.
///
/// Covers:
///   - [editProfile] → POST UserProfileController/multipart_edit_profile
@riverpod
class EditProfileController extends _$EditProfileController {
  @override
  AsyncValue<ProfileResponse?> build() => const AsyncValue.data(null);

  /// Usage in UI:
  /// ```dart
  /// await ref.read(editProfileControllerProvider.notifier).editProfile(
  ///   userId: loginData.id,
  ///   mobileNo: '9876543210',
  ///   email: 'user@example.com',
  ///   address: 'Nashik',
  ///   pincode: '422005',
  ///   skill: 'Flutter',
  ///   companyDescription: '',
  ///   cinNo: '',
  ///   state: '27',
  ///   district: '386',
  ///   genderId: '1',
  ///   educationId: '2',
  ///   currentYearId: '3',
  ///   workExperienceId: '1',
  ///   empCompanyName: '',
  ///   universityName: '',
  ///   collegeName: '',
  ///   mainCategoryId: '2',
  ///   categoryIds: [140, 173],
  ///   role: 'intern',
  ///   aadharImageFile: pickedFile, // or null
  /// );
  /// ```
  Future<void> editProfile({
    required String userId,
    required String mobileNo,
    required String email,
    required String address,
    required String pincode,
    required String skill,
    required String companyDescription,
    required String cinNo,
    required String stateValue,    // renamed to avoid shadowing Riverpod state
    required String districtValue, // renamed to avoid shadowing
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
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(
          () => ref.read(profileRepositoryProvider).editProfile(
        userId: userId,
        mobileNo: mobileNo,
        email: email,
        address: address,
        pincode: pincode,
        skill: skill,
        companyDescription: companyDescription,
        cinNo: cinNo,
        state: stateValue,
        district: districtValue,
        genderId: genderId,
        educationId: educationId,
        currentYearId: currentYearId,
        workExperienceId: workExperienceId,
        empCompanyName: empCompanyName,
        universityName: universityName,
        collegeName: collegeName,
        mainCategoryId: mainCategoryId,
        categoryIds: categoryIds,
        role: role,
        aadharImageFile: aadharImageFile,
      ),
    );
  }
}

// =============================================================================
// EditPersonalDetailsController — POST @Multipart new_edit_user_personal_details
// =============================================================================

/// State controller for the multipart edit personal details endpoint.
///
/// Covers:
///   - [editPersonalDetails] → POST UserProfileController/new_edit_user_personal_details
@riverpod
class EditPersonalDetailsController extends _$EditPersonalDetailsController {
  @override
  AsyncValue<ProfileResponse?> build() => const AsyncValue.data(null);

  /// Usage in UI:
  /// ```dart
  /// await ref.read(editPersonalDetailsControllerProvider.notifier).editPersonalDetails(
  ///   token: loginData.token,
  ///   name: 'John Doe',
  ///   roleId: '3',
  ///   designation: 'Flutter Developer',
  ///   companyName: 'UVK Tech',
  ///   userId: loginData.id,
  ///   profileImageFile: pickedFile, // or null
  /// );
  /// ```
  Future<void> editPersonalDetails({
    required String token,
    required String name,
    required String roleId,
    required String designation,
    required String companyName,
    required String userId,
    File? profileImageFile,
  }) async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(
          () => ref.read(profileRepositoryProvider).editPersonalDetails(
        token: token,
        name: name,
        roleId: roleId,
        designation: designation,
        companyName: companyName,
        userId: userId,
        profileImageFile: profileImageFile,
      ),
    );
  }
}

// =============================================================================
// GenerateProfileController — POST @Body profile_generate1 / profile_generate2
// =============================================================================

/// State controller for profile generation endpoints.
///
/// Covers:
///   - [generateProfile1] → POST UserProfileController/profile_generate1
///   - [generateProfile2] → POST UserProfileController/profile_generate2
///
/// NOTE: [PrfileRequest1], [PrfileRequest2], [ProfileResponse1] are placeholders
/// — update once actual Kotlin class definitions are available.
@riverpod
class GenerateProfileController extends _$GenerateProfileController {
  @override
  AsyncValue<ProfileResponse1?> build() => const AsyncValue.data(null);

  /// Usage in UI:
  /// ```dart
  /// await ref.read(generateProfileControllerProvider.notifier)
  ///     .generateProfile1(profileRequest1: PrfileRequest1());
  /// ```
  Future<void> generateProfile1({
    required PrfileRequest1 profileRequest1,
  }) async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(
          () => ref
          .read(profileRepositoryProvider)
          .generateProfile1(profileRequest1: profileRequest1),
    );
  }

  /// Usage in UI:
  /// ```dart
  /// await ref.read(generateProfileControllerProvider.notifier)
  ///     .generateProfile2(profileRequest2: PrfileRequest2());
  /// ```
  Future<void> generateProfile2({
    required PrfileRequest2 profileRequest2,
  }) async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(
          () => ref
          .read(profileRepositoryProvider)
          .generateProfile2(profileRequest2: profileRequest2),
    );
  }
}

// =============================================================================
// ADD THESE 3 CONTROLLERS TO THE BOTTOM OF YOUR EXISTING profile_controller.dart
// =============================================================================


// =============================================================================
// MyPostController — Tab 1
// Kotlin: MyPostFragment → viewModel.getMyStoryPostList(user_id)
// Endpoint: GET ContentController/get_user_story_post_list?user_id=...
// =============================================================================

@riverpod
class MyPostController extends _$MyPostController {
  @override
  AsyncValue<StoryPostResponse?> build() => const AsyncValue.data(null);

  Future<void> fetchMyPosts({required String userId}) async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(
          () => ref.read(profileRepositoryProvider).getMyPostList(userId: userId),
    );
  }
}

// =============================================================================
// SavePostController — Tab 2
// Kotlin: SavePostFragment → viewModel.getSaveStoryPostList(user_id)
// Endpoint: GET ContentController/save_story_post_list?user_id=...
// =============================================================================

@riverpod
class SavePostController extends _$SavePostController {
  @override
  AsyncValue<StoryPostResponse?> build() => const AsyncValue.data(null);

  Future<void> fetchSavedPosts({required String userId}) async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(
          () => ref.read(profileRepositoryProvider).getSavePostList(userId: userId),
    );
  }
}

// =============================================================================
// MyConnectionsController — Tab 3
// Kotlin: MyFollowersFragment → viewModel.getMyConnectionList(key, iv, encUserId, encKeyword)
// Endpoint: GET SocialGraphController/new_my_connection_list?key=&iv=&user_id=&keyword=
// All user_id and keyword values are AES-encrypted before sending.
// =============================================================================

@riverpod
class MyConnectionsController extends _$MyConnectionsController {
  @override
  AsyncValue<NetworkResponse?> build() => const AsyncValue.data(null);

  Future<void> fetchConnections({required String userId}) async {
    final key = AppPrefs.instance.encryptionKey;
    final iv  = AppPrefs.instance.encryptionIv;

    // ← ADD THIS GUARD
    if (key.isEmpty || iv.isEmpty) {
      state = AsyncValue.error(
        'Encryption keys not ready',
        StackTrace.current,
      );
      return;
    }

    final encUserId  = AESUtil.encrypt(data: userId, base64Key: key, base64Iv: iv);
    // ← empty string crashes PointyCastle; send a space or skip
    final encKeyword = AESUtil.encrypt(data: ' ',    base64Key: key, base64Iv: iv);

    state = const AsyncValue.loading();
    state = await AsyncValue.guard(
          () => ref.read(profileRepositoryProvider).getMyConnectionList(
        encryptionKey:    key,
        encryptionIv:     iv,
        encryptedUserId:  encUserId,
        encryptedKeyword: encKeyword,
      ),
    );
  }
}

