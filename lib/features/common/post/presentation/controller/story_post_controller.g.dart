// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'story_post_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$storyPostControllerHash() =>
    r'c88cc618516e4b6121d79610fa273ae573727be9';

/// State controller for Story Post read/feed APIs.
///
/// Covers:
///   - [fetchStoryPostList]        → GET ContentController/story_post_list
///   - [fetchMyStoryPostList]      → GET ContentController/get_user_story_post_list
///   - [fetchNetworkStoryPostList] → GET ContentController/get_my_story_post_list
///   - [fetchSaveStoryPostList]    → GET ContentController/save_story_post_list
///   - [fetchStoryPostDetails]     → GET ContentController/redirect_to_story
///   - [fetchDeleteStoryPost]      → GET ContentController/story_post_delete
///
/// Copied from [StoryPostController].
@ProviderFor(StoryPostController)
final storyPostControllerProvider =
    AutoDisposeNotifierProvider<
      StoryPostController,
      AsyncValue<StoryPostResponse?>
    >.internal(
      StoryPostController.new,
      name: r'storyPostControllerProvider',
      debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
          ? null
          : _$storyPostControllerHash,
      dependencies: null,
      allTransitiveDependencies: null,
    );

typedef _$StoryPostController =
    AutoDisposeNotifier<AsyncValue<StoryPostResponse?>>;
String _$storyPostActionControllerHash() =>
    r'8a5a0392823ccb5a8f451a5a3d4bc48c82537044';

/// State controller for Story Post action POST APIs.
///
/// Covers:
///   - [rePost]      → POST ContentController/repost       (@FormUrlEncoded)
///   - [sharePost]   → POST ContentController/share        (@FormUrlEncoded)
///   - [savePost]    → POST ContentController/save_story_post (@FormUrlEncoded)
///   - [likePost]    → POST CommentsController/like        (@FormUrlEncoded)
///   - [addStoryPost]→ POST ContentController/multipart_add_story_post (@Multipart)
///
/// Copied from [StoryPostActionController].
@ProviderFor(StoryPostActionController)
final storyPostActionControllerProvider =
    AutoDisposeNotifierProvider<
      StoryPostActionController,
      AsyncValue<StoryPostResponse?>
    >.internal(
      StoryPostActionController.new,
      name: r'storyPostActionControllerProvider',
      debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
          ? null
          : _$storyPostActionControllerHash,
      dependencies: null,
      allTransitiveDependencies: null,
    );

typedef _$StoryPostActionController =
    AutoDisposeNotifier<AsyncValue<StoryPostResponse?>>;
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member, deprecated_member_use_from_same_package
