// 📁 lib/features/common/post/data/repository/comments_repository.dart
//
// Thin wrapper around StoryPostRepository scoped to comments/replies.
// ✅ All method signatures match StoryPostRepository exactly (userId required).

import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../models/story_post_response.dart';
import 'story_post_repository.dart';

part 'comments_repository.g.dart';

// ─────────────────────────────────────────────────────────────────────────────
// PROVIDER  — riverpod_annotation v2 style
// ─────────────────────────────────────────────────────────────────────────────

@riverpod
CommentsRepository commentsRepository(CommentsRepositoryRef ref) {
  final postRepo = ref.watch(storyPostRepositoryProvider);
  return CommentsRepository(postRepo);
}

// ─────────────────────────────────────────────────────────────────────────────
// REPOSITORY
// ─────────────────────────────────────────────────────────────────────────────

class CommentsRepository {
  final StoryPostRepository _postRepository;

  CommentsRepository(this._postRepository);

  // ── Comments ───────────────────────────────────────────────────────────────

  Future<List<StoryCommentResponse>> getComments(String postId) {
    return _postRepository.fetchComments(postId);
  }

  /// ✅ userId is required — forwarded to StoryPostRepository
  Future<StoryCommentResponse> postComment({
    required String postId,
    required String userId,
    required String text,
  }) {
    return _postRepository.addComment(
      postId: postId,
      userId: userId,
      text: text,
    );
  }

  // ── Replies ────────────────────────────────────────────────────────────────

  /// ✅ userId is required — forwarded to StoryPostRepository
  Future<StoryReplyResponse> postReply({
    required String commentId,
    required String userId,
    required String text,
  }) {
    return _postRepository.addReply(
      commentId: commentId,
      userId: userId,
      text: text,
    );
  }

  // ── Likes ──────────────────────────────────────────────────────────────────

  /// ✅ userId is required — forwarded to StoryPostRepository
  Future<void> likeComment({
    required String commentId,
    required String userId,
  }) {
    return _postRepository.likeComment(commentId: commentId, userId: userId);
  }

  /// ✅ userId is required — forwarded to StoryPostRepository
  Future<void> unlikeComment({
    required String commentId,
    required String userId,
  }) {
    return _postRepository.unlikeComment(commentId: commentId, userId: userId);
  }
}
