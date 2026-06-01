// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'profile_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$profileControllerHash() => r'bde95b3e183b0320dd3f7684e7416cdbba947082';

/// State controller for read-only Profile GET APIs.
///
/// Covers:
///   - [fetchProfile]         → GET UserProfileController/get_profile
///   - [fetchProfileCheck]    → GET UserProfileController/check_profile_completion
///   - [fetchProfilePercent]  → GET UserProfileController/profile_completion
///   - [fetchGenerateProfile] → GET UserProfileController/get_profile_generate_data
///   - [fetchUserDatas]       → GET ContentController/story_post_user_data
///
/// Copied from [ProfileController].
@ProviderFor(ProfileController)
final profileControllerProvider =
    AutoDisposeNotifierProvider<
      ProfileController,
      AsyncValue<ProfileResponse?>
    >.internal(
      ProfileController.new,
      name: r'profileControllerProvider',
      debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
          ? null
          : _$profileControllerHash,
      dependencies: null,
      allTransitiveDependencies: null,
    );

typedef _$ProfileController = AutoDisposeNotifier<AsyncValue<ProfileResponse?>>;
String _$editProfileControllerHash() =>
    r'b3f5060d2e40886b03d62c6e2242cf204243aece';

/// State controller for the multipart edit profile endpoint.
///
/// Covers:
///   - [editProfile] → POST UserProfileController/multipart_edit_profile
///
/// Copied from [EditProfileController].
@ProviderFor(EditProfileController)
final editProfileControllerProvider =
    AutoDisposeNotifierProvider<
      EditProfileController,
      AsyncValue<ProfileResponse?>
    >.internal(
      EditProfileController.new,
      name: r'editProfileControllerProvider',
      debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
          ? null
          : _$editProfileControllerHash,
      dependencies: null,
      allTransitiveDependencies: null,
    );

typedef _$EditProfileController =
    AutoDisposeNotifier<AsyncValue<ProfileResponse?>>;
String _$editPersonalDetailsControllerHash() =>
    r'85a54f1236edf2bd36b6f0eb943a87949d9d8839';

/// State controller for the multipart edit personal details endpoint.
///
/// Covers:
///   - [editPersonalDetails] → POST UserProfileController/new_edit_user_personal_details
///
/// Copied from [EditPersonalDetailsController].
@ProviderFor(EditPersonalDetailsController)
final editPersonalDetailsControllerProvider =
    AutoDisposeNotifierProvider<
      EditPersonalDetailsController,
      AsyncValue<ProfileResponse?>
    >.internal(
      EditPersonalDetailsController.new,
      name: r'editPersonalDetailsControllerProvider',
      debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
          ? null
          : _$editPersonalDetailsControllerHash,
      dependencies: null,
      allTransitiveDependencies: null,
    );

typedef _$EditPersonalDetailsController =
    AutoDisposeNotifier<AsyncValue<ProfileResponse?>>;
String _$generateProfileControllerHash() =>
    r'f6d3361265adaa31ba7bb0088958b3efdf158ab4';

/// State controller for profile generation endpoints.
///
/// Covers:
///   - [generateProfile1] → POST UserProfileController/profile_generate1
///   - [generateProfile2] → POST UserProfileController/profile_generate2
///
/// NOTE: [PrfileRequest1], [PrfileRequest2], [ProfileResponse1] are placeholders
/// — update once actual Kotlin class definitions are available.
///
/// Copied from [GenerateProfileController].
@ProviderFor(GenerateProfileController)
final generateProfileControllerProvider =
    AutoDisposeNotifierProvider<
      GenerateProfileController,
      AsyncValue<ProfileResponse1?>
    >.internal(
      GenerateProfileController.new,
      name: r'generateProfileControllerProvider',
      debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
          ? null
          : _$generateProfileControllerHash,
      dependencies: null,
      allTransitiveDependencies: null,
    );

typedef _$GenerateProfileController =
    AutoDisposeNotifier<AsyncValue<ProfileResponse1?>>;
String _$myPostControllerHash() => r'd7fc05dfa6914a38692973b1372220a4f21862d7';

/// See also [MyPostController].
@ProviderFor(MyPostController)
final myPostControllerProvider =
    AutoDisposeNotifierProvider<
      MyPostController,
      AsyncValue<StoryPostResponse?>
    >.internal(
      MyPostController.new,
      name: r'myPostControllerProvider',
      debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
          ? null
          : _$myPostControllerHash,
      dependencies: null,
      allTransitiveDependencies: null,
    );

typedef _$MyPostController =
    AutoDisposeNotifier<AsyncValue<StoryPostResponse?>>;
String _$savePostControllerHash() =>
    r'438dcd00f511335bcfdf127ac689613fa0791bd6';

/// See also [SavePostController].
@ProviderFor(SavePostController)
final savePostControllerProvider =
    AutoDisposeNotifierProvider<
      SavePostController,
      AsyncValue<StoryPostResponse?>
    >.internal(
      SavePostController.new,
      name: r'savePostControllerProvider',
      debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
          ? null
          : _$savePostControllerHash,
      dependencies: null,
      allTransitiveDependencies: null,
    );

typedef _$SavePostController =
    AutoDisposeNotifier<AsyncValue<StoryPostResponse?>>;
String _$myConnectionsControllerHash() =>
    r'98cb79fbdca42f95fc9777e82ba21a18c9022eed';

/// See also [MyConnectionsController].
@ProviderFor(MyConnectionsController)
final myConnectionsControllerProvider =
    AutoDisposeNotifierProvider<
      MyConnectionsController,
      AsyncValue<NetworkResponse?>
    >.internal(
      MyConnectionsController.new,
      name: r'myConnectionsControllerProvider',
      debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
          ? null
          : _$myConnectionsControllerHash,
      dependencies: null,
      allTransitiveDependencies: null,
    );

typedef _$MyConnectionsController =
    AutoDisposeNotifier<AsyncValue<NetworkResponse?>>;
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member, deprecated_member_use_from_same_package
