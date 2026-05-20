//  lib/features/common/post/presentation/controller/comments_controller.dart
//
// Per-post comments StateNotifier.
// post.dart calls: commentsControllerProvider(post.id!)
// Methods:         addComment(...), addReply(...), toggleCommentLike(id)
//
//  FIX 1: userId passed via CommentsRepository (all params required named)
//  FIX 2: explicit List<StoryCommentResponse> cast on .map().toList()
//  FIX 3: likeComment / unlikeComment use named params

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:upxgen/core/encryption/AES_util.dart';
import 'package:upxgen/core/local/app_prefs.dart';
import '../../data/models/story_post_response.dart';
import '../../data/repository/comments_repository.dart';
import '../../data/repository/story_post_repository.dart';

// ─────────────────────────────────────────────────────────────────────────────
// STATE
// ─────────────────────────────────────────────────────────────────────────────

class CommentsState {
  final List<StoryCommentResponse> comments;
  final bool isLoading;
  final String? error;

  const CommentsState({
    this.comments = const [],
    this.isLoading = false,
    this.error,
  });

  CommentsState copyWith({
    List<StoryCommentResponse>? comments,
    bool? isLoading,
    String? error,
  }) => CommentsState(
    comments: comments ?? this.comments,
    isLoading: isLoading ?? this.isLoading,
    error: error ?? this.error,
  );
}

// ─────────────────────────────────────────────────────────────────────────────
// CONTROLLER
// ─────────────────────────────────────────────────────────────────────────────

class CommentsController extends StateNotifier<CommentsState> {
  final CommentsRepository _repository;
  final String _postId;

  CommentsController(this._repository, this._postId)
    : super(const CommentsState(isLoading: true)) {
    _loadComments();
  }

  //String get _sessionUserId => AppPrefs.instance.userId.toString();

  // BEFORE
  //String get _sessionUserId => AppPrefs.instance.userId.toString();

  // AFTER
  String get _sessionUserId {
    final raw = AppPrefs.instance.userId;
    if (raw.isEmpty) return '';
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

  // ── Load ───────────────────────────────────────────────────────────────────

  Future<void> _loadComments() async {
    try {
      final comments = await _repository.getComments(_postId);
      state = state.copyWith(comments: comments, isLoading: false);
    } on StoryPostException catch (e) {
      state = state.copyWith(isLoading: false, error: e.message);
    } catch (_) {
      state = state.copyWith(
        isLoading: false,
        error: 'Could not load comments.',
      );
    }
  }

  // ── addComment ─────────────────────────────────────────────────────────────

  Future<void> addComment({
    required String text,
    required String authorName,
  }) async {
    // Build optimistic comment shown immediately in the UI
    final optimistic = StoryCommentResponse(
      id: 'temp_${DateTime.now().millisecondsSinceEpoch}',
      author: authorName,
      authorAvatar: AppPrefs.instance.userProfile.isNotEmpty
          ? AppPrefs.instance.userProfile
          : null,
      text: text,
      elapsed: 0,
      likes: 0,
      likedByMe: false,
      replies: const [],
    );

    state = state.copyWith(
      comments: <StoryCommentResponse>[...state.comments, optimistic],
    );

    try {
      final confirmed = await _repository.postComment(
        postId: _postId,
        userId: _sessionUserId, // ✅ userId forwarded
        text: text,
      );

      // ✅ Explicit typed list — no List<dynamic> error
      final updated = state.comments
          .map<StoryCommentResponse>(
            (c) => c.id == optimistic.id ? confirmed : c,
          )
          .toList();
      state = state.copyWith(comments: updated);
    } on StoryPostException {
      // Remove optimistic card on failure
      final reverted = state.comments
          .where((c) => c.id != optimistic.id)
          .toList()
          .cast<StoryCommentResponse>();
      state = state.copyWith(comments: reverted);
    }
  }

  // ── addReply ───────────────────────────────────────────────────────────────

  Future<void> addReply({
    required String commentId,
    required String text,
    required String authorName,
  }) async {
    final optimisticReply = StoryReplyResponse(
      id: 'reply_temp_${DateTime.now().millisecondsSinceEpoch}',
      author: authorName,
      authorAvatar: AppPrefs.instance.userProfile.isNotEmpty
          ? AppPrefs.instance.userProfile
          : null,
      text: text,
      elapsed: 0,
    );

    // Append optimistic reply to the parent comment
    final withOptimistic = state.comments.map<StoryCommentResponse>((c) {
      if (c.id != commentId) return c;
      return c.copyWith(
        replies: <StoryReplyResponse>[
          ...(c.replies ?? <StoryReplyResponse>[]),
          optimisticReply,
        ],
      );
    }).toList();
    state = state.copyWith(comments: withOptimistic);

    try {
      await _repository.postReply(
        commentId: commentId,
        userId: _sessionUserId, // ✅ userId forwarded
        text: text,
      );
      // Optimistic reply is good enough — no further update needed
    } on StoryPostException {
      // Remove optimistic reply on failure
      final reverted = state.comments.map<StoryCommentResponse>((c) {
        if (c.id != commentId) return c;
        final filtered = (c.replies ?? <StoryReplyResponse>[])
            .where((r) => r.id != optimisticReply.id)
            .toList()
            .cast<StoryReplyResponse>();
        return c.copyWith(replies: filtered);
      }).toList();
      state = state.copyWith(comments: reverted);
    }
  }

  // ── toggleCommentLike ──────────────────────────────────────────────────────

  Future<void> toggleCommentLike(String commentId) async {
    final index = state.comments.indexWhere((c) => c.id == commentId);
    if (index == -1) return;

    final original = state.comments[index];
    final isLiked = original.likedByMe ?? false;

    // Optimistic update
    final updated = original.copyWith(
      likedByMe: !isLiked,
      likes: isLiked ? original.likes - 1 : original.likes + 1,
    );
    final newList = <StoryCommentResponse>[...state.comments]
      ..[index] = updated;
    state = state.copyWith(comments: newList);

    try {
      if (isLiked) {
        // ✅ named params — matches CommentsRepository.unlikeComment signature
        await _repository.unlikeComment(
          commentId: commentId,
          userId: _sessionUserId,
        );
      } else {
        // ✅ named params — matches CommentsRepository.likeComment signature
        await _repository.likeComment(
          commentId: commentId,
          userId: _sessionUserId,
        );
      }
    } on StoryPostException {
      // Revert on failure
      final reverted = <StoryCommentResponse>[...state.comments]
        ..[index] = original;
      state = state.copyWith(comments: reverted);
    }
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// PROVIDER
// ─────────────────────────────────────────────────────────────────────────────

/// Keyed by postId — post.dart uses: commentsControllerProvider(post.id!)
final commentsControllerProvider =
    StateNotifierProvider.family<CommentsController, CommentsState, String>((
      ref,
      postId,
    ) {
      // ✅ reads from generated commentsRepositoryProvider
      final repository = ref.watch(commentsRepositoryProvider);
      return CommentsController(repository, postId);
    });
