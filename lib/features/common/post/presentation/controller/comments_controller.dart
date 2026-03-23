import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:upxgen/features/common/post/data/models/story_post_response.dart';
import 'package:upxgen/features/common/post/data/repository/comments_repository.dart';

part 'comments_controller.g.dart';

// =============================================================================
// CommentsController — GET + CommentResponse endpoints
// =============================================================================

/// State controller for Comment read/fetch APIs.
///
/// Covers:
///   - [fetchComments]    → GET CommentsController/comment_list
///   - [fetchNewComments] → GET CommentsController/new_comment_list
///   - [deleteComment]    → GET CommentsController/comment_delete
///   - [sendComment]      → POST CommentsController/comment (@FormUrlEncoded)
@riverpod
class CommentsController extends _$CommentsController {
  @override
  AsyncValue<CommentResponse?> build() => const AsyncValue.data(null);

  // ---------------------------------------------------------------------------
  // Fetch comments
  // ---------------------------------------------------------------------------

  /// Usage in UI:
  /// ```dart
  /// await ref.read(commentsControllerProvider.notifier).fetchComments(
  ///   storyPostId: '10',
  ///   userId: loginData.id,
  ///   repostId: '0',
  /// );
  /// ```
  Future<void> fetchComments({
    required String storyPostId,
    required String userId,
    required String repostId,
  }) async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(
          () => ref.read(commentsRepositoryProvider).getComments(
        storyPostId: storyPostId,
        userId: userId,
        repostId: repostId,
      ),
    );
  }

  // ---------------------------------------------------------------------------
  // Fetch new comments (with AES key/iv)
  // ---------------------------------------------------------------------------

  /// Usage in UI:
  /// ```dart
  /// await ref.read(commentsControllerProvider.notifier).fetchNewComments(
  ///   key: encryptionKey,
  ///   iv: encryptionIv,
  ///   storyPostId: '10',
  ///   userId: loginData.id,
  ///   repostId: '0',
  /// );
  /// ```
  Future<void> fetchNewComments({
    required String key,
    required String iv,
    required String storyPostId,
    required String userId,
    required String repostId,
  }) async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(
          () => ref.read(commentsRepositoryProvider).getNewComments(
        key: key,
        iv: iv,
        storyPostId: storyPostId,
        userId: userId,
        repostId: repostId,
      ),
    );
  }

  // ---------------------------------------------------------------------------
  // Delete comment
  // ---------------------------------------------------------------------------

  /// Usage in UI:
  /// ```dart
  /// await ref.read(commentsControllerProvider.notifier).deleteComment(
  ///   commentId: '5',
  ///   userId: loginData.id,
  ///   repostId: '0',
  /// );
  /// ```
  Future<void> deleteComment({
    required String commentId,
    required String userId,
    required String repostId,
  }) async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(
          () => ref.read(commentsRepositoryProvider).commentDelete(
        commentId: commentId,
        userId: userId,
        repostId: repostId,
      ),
    );
  }

  // ---------------------------------------------------------------------------
  // Send comment
  // ---------------------------------------------------------------------------

  /// Usage in UI:
  /// ```dart
  /// await ref.read(commentsControllerProvider.notifier).sendComment(
  ///   token: loginData.token,
  ///   userId: loginData.id,
  ///   postId: '10',
  ///   comment: 'Great post!',
  ///   repostId: '0',
  /// );
  /// ```
  Future<void> sendComment({
    required String token,
    required String userId,
    required String postId,
    required String comment,
    required String repostId,
  }) async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(
          () => ref.read(commentsRepositoryProvider).storyCommentSend(
        token: token,
        userId: userId,
        postId: postId,
        comment: comment,
        repostId: repostId,
      ),
    );
  }
}

// =============================================================================
// CommentActionController — StoryPostResponse endpoints (reply + like)
// =============================================================================

/// State controller for Comment action APIs that return [StoryPostResponse].
///
/// Covers:
///   - [replyComment] → POST CommentsController/add_comment_reply (@FormUrlEncoded)
///   - [likeComment]  → POST CommentsController/comment_like      (@FormUrlEncoded)
@riverpod
class CommentActionController extends _$CommentActionController {
  @override
  AsyncValue<StoryPostResponse?> build() => const AsyncValue.data(null);

  // ---------------------------------------------------------------------------
  // Reply to comment
  // ---------------------------------------------------------------------------

  /// Usage in UI:
  /// ```dart
  /// await ref.read(commentActionControllerProvider.notifier).replyComment(
  ///   token: loginData.token,
  ///   userId: loginData.id,
  ///   storyPostId: '10',
  ///   commentId: '5',
  ///   comment: 'Thanks!',
  ///   repostId: '0',
  /// );
  /// ```
  Future<void> replyComment({
    required String token,
    required String userId,
    required String storyPostId,
    required String commentId,
    required String comment,
    required String repostId,
  }) async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(
          () => ref.read(commentsRepositoryProvider).storyCommentReply(
        token: token,
        userId: userId,
        storyPostId: storyPostId,
        commentId: commentId,
        comment: comment,
        repostId: repostId,
      ),
    );
  }

  // ---------------------------------------------------------------------------
  // Like comment
  // ---------------------------------------------------------------------------

  /// Usage in UI:
  /// ```dart
  /// await ref.read(commentActionControllerProvider.notifier).likeComment(
  ///   token: loginData.token,
  ///   userId: loginData.id,
  ///   commentId: '5',
  ///   repostCommentId: '0',
  /// );
  /// ```
  Future<void> likeComment({
    required String token,
    required String userId,
    required String commentId,
    required String repostCommentId,
  }) async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(
          () => ref.read(commentsRepositoryProvider).storyCommentLike(
        token: token,
        userId: userId,
        commentId: commentId,
        repostCommentId: repostCommentId,
      ),
    );
  }
}