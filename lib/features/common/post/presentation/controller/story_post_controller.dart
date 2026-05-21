// lib/features/common/post/presentation/controller/story_post_controller.dart
//
// Feed controller. Consumes storyPostRepositoryProvider (generated).
// post.dart calls these methods:
//   fetchPosts(), toggleLike(id), createPost(...),
//   deletePost(id), repost(...), incrementCommentCount(id)

import 'dart:io';
import 'package:flutter/cupertino.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:upxgen/core/encryption/AES_util.dart';
import 'package:upxgen/core/local/app_prefs.dart';
import '../../data/models/story_post_response.dart';
import '../../data/repository/story_post_repository.dart';

// ─────────────────────────────────────────────────────────────────────────────
// STATE
// ─────────────────────────────────────────────────────────────────────────────

class StoryPostState {
  final List<StoryPostResponse> posts;
  final bool isLoading;
  final String? error;

  const StoryPostState({
    this.posts = const [],
    this.isLoading = false,
    this.error,
  });

  StoryPostState copyWith({
    List<StoryPostResponse>? posts,
    bool? isLoading,
    String? error,
    bool clearError = false,
  }) => StoryPostState(
    posts: posts ?? this.posts,
    isLoading: isLoading ?? this.isLoading,
    error: clearError ? null : error ?? this.error,
  );
}

// ─────────────────────────────────────────────────────────────────────────────
// CONTROLLER
// ─────────────────────────────────────────────────────────────────────────────

class StoryPostController extends StateNotifier<StoryPostState> {
  final StoryPostRepository _repository;

  /// The user whose feed is shown — matches the API call in previous sessions
  static const int _defaultUserId = 42;

  StoryPostController(this._repository)
    : super(const StoryPostState(isLoading: true)) {
    fetchPosts();
  }

  // ── Helpers ────────────────────────────────────────────────────────────────

  //String get _sessionUserId => AppPrefs.instance.userId.toString();

  // AFTER
  String get _sessionUserId {
    final raw = AppPrefs.instance.userId;
    if (raw.isEmpty) return '';
    // Decrypt if it looks encrypted
    if (raw.length > 20 && raw.endsWith('=')) {
      try {
        return AESUtil.decrypt(
          base64Encrypted: raw,
          base64Key: AppPrefs.instance.encryptionKey,
          base64Iv: AppPrefs.instance.encryptionIv,
        );
      } catch (_) {}
    }
    return raw;
  }
  // ── fetchPosts ─────────────────────────────────────────────────────────────

  Future<void> fetchPosts({
    int userId = _defaultUserId,
    String keywords = '',
  }) async {
    // Keep existing list visible during pull-to-refresh; spinner on first load
    state = state.copyWith(isLoading: true, clearError: true);

    try {
      final posts = await _repository.fetchStoryPosts(
        userId: userId,
        keywords: keywords,
        currentUserId: _sessionUserId,
      );
      state = state.copyWith(posts: posts, isLoading: false);
    } on StoryPostException catch (e) {
      state = state.copyWith(isLoading: false, error: e.message);
    } catch (_) {
      state = state.copyWith(
        isLoading: false,
        error: 'An unexpected error occurred. Please try again.',
      );
    }
  }

  // ── toggleLike ─────────────────────────────────────────────────────────────

  /// Optimistic: flips liked/count instantly, reverts on API failure.
  Future<void> toggleLike(String postId) async {
    debugPrint('toggleLike called — userId: $_sessionUserId, postId: $postId');
    // Guard — don't attempt if not logged in
    if (_sessionUserId.isEmpty) return;
    final index = state.posts.indexWhere((p) => p.id == postId);
    if (index == -1) return;

    final original = state.posts[index];
    final updated = original.copyWith(
      liked: !original.liked,
      likes: original.liked ? original.likes - 1 : original.likes + 1,
    );
    _updatePost(index, updated);

    // try {
    //   await _repository.toggleLike(postId: postId, userId: _sessionUserId);
    // } on StoryPostException {
    //   _updatePost(index, original); // revert
    // }
    try {
      await _repository.toggleLike(postId: postId, userId: _sessionUserId);
      debugPrint('toggleLike SUCCESS');   // ← add
    } on StoryPostException catch (e) {
      debugPrint('toggleLike FAILED: ${e.message}');  // ← add
      _updatePost(index, original); // revert
    } catch (e) {
      debugPrint('toggleLike UNKNOWN ERROR: $e');  // ← add
      _updatePost(index, original); // revert
    }
  }

  // ── createPost ─────────────────────────────────────────────────────────────

  /// Creates a post then refreshes the feed.
  Future<void> createPost({
    required String body,
    File? image,
    String authorName = '',
    String field = '',
  }) async {
    try {
      await _repository.createPost(
        userId: _sessionUserId,
        body: body,
        image: image,
      );
      await fetchPosts(); // refresh to get server-confirmed post
    } on StoryPostException catch (e) {
      state = state.copyWith(error: e.message);
    }
  }

  // ── deletePost ─────────────────────────────────────────────────────────────

  /// Removes post optimistically, reverts on failure.
  Future<void> deletePost(String postId) async {
    final index = state.posts.indexWhere((p) => p.id == postId);
    if (index == -1) return;

    final removed = state.posts[index];
    final newList = [...state.posts]..removeAt(index);
    state = state.copyWith(posts: newList);

    try {
      await _repository.deletePost(postId: postId, userId: _sessionUserId);
    } on StoryPostException {
      final restored = [...state.posts]..insert(index, removed);
      state = state.copyWith(posts: restored);
    }
  }

  // ── repost ─────────────────────────────────────────────────────────────────

  /// Instant repost — shows optimistic card, confirms with API.
  Future<void> repost({
    required StoryPostResponse originalPost,
    String myName = '',
    String myField = '',
  }) async {
    final optimistic = StoryPostResponse(
      id: null,
      authorName: myName.isNotEmpty ? myName : AppPrefs.instance.userName,
      authorAvatar: AppPrefs.instance.userProfile.isNotEmpty
          ? AppPrefs.instance.userProfile
          : null,
      body: originalPost.body,
      imageUrl: originalPost.imageUrl,
      field: myField.isNotEmpty ? myField : AppPrefs.instance.designationName,
      dateTime: 'Just now',
      liked: false,
      likes: 0,
      comments: 0,
      isOwn: true,
      repostStatus: true,
      repostUserName: originalPost.authorName,
    );

    state = state.copyWith(posts: [optimistic, ...state.posts]);

    try {
      await _repository.createPost(
        userId: _sessionUserId,
        body: originalPost.body ?? '',
      );
      await fetchPosts();
    } on StoryPostException catch (e) {
      // Remove optimistic card on failure
      final reverted = [...state.posts]..removeAt(0);
      state = state.copyWith(posts: reverted, error: e.message);
    }
  }

  // ── incrementCommentCount ──────────────────────────────────────────────────

  /// Called by comment sheet after a successful addComment()
  /// so the badge updates without a full feed refresh.
  void incrementCommentCount(String postId) {
    final index = state.posts.indexWhere((p) => p.id == postId);
    if (index == -1) return;
    final post = state.posts[index];
    _updatePost(index, post.copyWith(comments: post.comments + 1));
  }

  // ── Private ────────────────────────────────────────────────────────────────

  void _updatePost(int index, StoryPostResponse updated) {
    final newList = [...state.posts]..[index] = updated;
    state = state.copyWith(posts: newList);
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// PROVIDER  (manual — matches the hand-written style of your existing code)
// ─────────────────────────────────────────────────────────────────────────────

final storyPostControllerProvider =
    StateNotifierProvider<StoryPostController, StoryPostState>((ref) {
      // Reads from the generated storyPostRepositoryProvider
      final repository = ref.watch(storyPostRepositoryProvider);
      return StoryPostController(repository);
    });
