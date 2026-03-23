import 'dart:io';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:upxgen/features/common/post/data/models/story_post_response.dart';
import 'package:upxgen/features/common/post/data/repository/story_post_repository.dart';


part 'story_post_controller.g.dart';

// =============================================================================
// StoryPostController — GET feed endpoints
// =============================================================================

/// State controller for Story Post read/feed APIs.
///
/// Covers:
///   - [fetchStoryPostList]        → GET ContentController/story_post_list
///   - [fetchMyStoryPostList]      → GET ContentController/get_user_story_post_list
///   - [fetchNetworkStoryPostList] → GET ContentController/get_my_story_post_list
///   - [fetchSaveStoryPostList]    → GET ContentController/save_story_post_list
///   - [fetchStoryPostDetails]     → GET ContentController/redirect_to_story
///   - [fetchDeleteStoryPost]      → GET ContentController/story_post_delete
@riverpod
class StoryPostController extends _$StoryPostController {
  @override
  AsyncValue<StoryPostResponse?> build() => const AsyncValue.data(null);

  /// Usage in UI:
  /// ```dart
  /// await ref.read(storyPostControllerProvider.notifier)
  ///     .fetchStoryPostList(userId: loginData.id, keyword: '');
  /// ```
  Future<void> fetchStoryPostList({
    required String userId,
    required String keyword,
  }) async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(
          () => ref.read(storyPostRepositoryProvider).getStoryPostList(
        userId: userId,
        keyword: keyword,
      ),
    );
  }

  /// Usage in UI:
  /// ```dart
  /// await ref.read(storyPostControllerProvider.notifier)
  ///     .fetchMyStoryPostList(userId: loginData.id);
  /// ```
  Future<void> fetchMyStoryPostList({required String userId}) async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(
          () => ref
          .read(storyPostRepositoryProvider)
          .getMyStoryPostList(userId: userId),
    );
  }

  /// Usage in UI:
  /// ```dart
  /// await ref.read(storyPostControllerProvider.notifier)
  ///     .fetchNetworkStoryPostList(networkId: '5', userId: loginData.id);
  /// ```
  Future<void> fetchNetworkStoryPostList({
    required String networkId,
    required String userId,
  }) async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(
          () => ref.read(storyPostRepositoryProvider).getNetworkStoryPostList(
        networkId: networkId,
        userId: userId,
      ),
    );
  }

  /// Usage in UI:
  /// ```dart
  /// await ref.read(storyPostControllerProvider.notifier)
  ///     .fetchSaveStoryPostList(userId: loginData.id);
  /// ```
  Future<void> fetchSaveStoryPostList({required String userId}) async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(
          () => ref
          .read(storyPostRepositoryProvider)
          .getSaveStoryPostList(userId: userId),
    );
  }

  /// Usage in UI:
  /// ```dart
  /// await ref.read(storyPostControllerProvider.notifier).fetchStoryPostDetails(
  ///   userId: loginData.id,
  ///   storyPostId: '10',
  ///   repostId: '0',
  /// );
  /// ```
  Future<void> fetchStoryPostDetails({
    required String userId,
    required String storyPostId,
    required String repostId,
  }) async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(
          () => ref.read(storyPostRepositoryProvider).getStoryPostDetails(
        userId: userId,
        storyPostId: storyPostId,
        repostId: repostId,
      ),
    );
  }

  /// Usage in UI:
  /// ```dart
  /// await ref.read(storyPostControllerProvider.notifier).fetchDeleteStoryPost(
  ///   storyPostId: '10',
  ///   userId: loginData.id,
  ///   repostId: '0',
  /// );
  /// ```
  Future<void> fetchDeleteStoryPost({
    required String storyPostId,
    required String userId,
    required String repostId,
  }) async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(
          () => ref.read(storyPostRepositoryProvider).deleteStoryPost(
        storyPostId: storyPostId,
        userId: userId,
        repostId: repostId,
      ),
    );
  }
}

// =============================================================================
// StoryPostActionController — POST action endpoints
// =============================================================================

/// State controller for Story Post action POST APIs.
///
/// Covers:
///   - [rePost]      → POST ContentController/repost       (@FormUrlEncoded)
///   - [sharePost]   → POST ContentController/share        (@FormUrlEncoded)
///   - [savePost]    → POST ContentController/save_story_post (@FormUrlEncoded)
///   - [likePost]    → POST CommentsController/like        (@FormUrlEncoded)
///   - [addStoryPost]→ POST ContentController/multipart_add_story_post (@Multipart)
@riverpod
class StoryPostActionController extends _$StoryPostActionController {
  @override
  AsyncValue<StoryPostResponse?> build() => const AsyncValue.data(null);

  /// Usage in UI:
  /// ```dart
  /// await ref.read(storyPostActionControllerProvider.notifier).rePost(
  ///   token: loginData.token,
  ///   userId: loginData.id,
  ///   storyPostId: '10',
  ///   repostUserId: '5',
  ///   comment: 'Great post!',
  /// );
  /// ```
  Future<void> rePost({
    required String token,
    required String userId,
    required String storyPostId,
    required String repostUserId,
    required String comment,
  }) async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(
          () => ref.read(storyPostRepositoryProvider).rePost(
        token: token,
        userId: userId,
        storyPostId: storyPostId,
        repostUserId: repostUserId,
        comment: comment,
      ),
    );
  }

  /// Usage in UI:
  /// ```dart
  /// await ref.read(storyPostActionControllerProvider.notifier).sharePost(
  ///   token: loginData.token,
  ///   userId: loginData.id,
  ///   postId: '10',
  ///   repostId: '0',
  /// );
  /// ```
  Future<void> sharePost({
    required String token,
    required String userId,
    required String postId,
    required String repostId,
  }) async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(
          () => ref.read(storyPostRepositoryProvider).sharePost(
        token: token,
        userId: userId,
        postId: postId,
        repostId: repostId,
      ),
    );
  }

  /// Usage in UI:
  /// ```dart
  /// await ref.read(storyPostActionControllerProvider.notifier).savePost(
  ///   token: loginData.token,
  ///   userId: loginData.id,
  ///   postId: '10',
  ///   repostId: '0',
  /// );
  /// ```
  Future<void> savePost({
    required String token,
    required String userId,
    required String postId,
    required String repostId,
  }) async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(
          () => ref.read(storyPostRepositoryProvider).savePost(
        token: token,
        userId: userId,
        postId: postId,
        repostId: repostId,
      ),
    );
  }

  /// Usage in UI:
  /// ```dart
  /// await ref.read(storyPostActionControllerProvider.notifier).likePost(
  ///   token: loginData.token,
  ///   userId: loginData.id,
  ///   postId: '10',
  ///   repostId: '0',
  /// );
  /// ```
  Future<void> likePost({
    required String token,
    required String userId,
    required String postId,
    required String repostId,
  }) async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(
          () => ref.read(storyPostRepositoryProvider).likePost(
        token: token,
        userId: userId,
        postId: postId,
        repostId: repostId,
      ),
    );
  }

  /// Usage in UI:
  /// ```dart
  /// await ref.read(storyPostActionControllerProvider.notifier).addStoryPost(
  ///   token: loginData.token,
  ///   userId: loginData.id,
  ///   name: 'John Doe',
  ///   location: 'Nashik',
  ///   companyName: 'UVK Tech',
  ///   role: 'intern',
  ///   description: 'My first post',
  ///   storyPostImageFile: pickedFile, // or null
  /// );
  /// ```
  Future<void> addStoryPost({
    required String token,
    required String userId,
    required String name,
    required String location,
    required String companyName,
    required String role,
    required String description,
    File? storyPostImageFile,
  }) async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(
          () => ref.read(storyPostRepositoryProvider).addStoryPost(
        token: token,
        userId: userId,
        name: name,
        location: location,
        companyName: companyName,
        role: role,
        description: description,
        storyPostImageFile: storyPostImageFile,
      ),
    );
  }
}