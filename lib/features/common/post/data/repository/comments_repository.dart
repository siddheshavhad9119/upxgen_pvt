import 'package:dio/dio.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:upxgen/core/network/dio_client.dart';
import 'package:upxgen/features/common/post/data/models/story_post_response.dart';

part 'comments_repository.g.dart';

/// Flutter/Dio equivalent of all Kotlin Retrofit Comments endpoints.
///
/// Covers:
///   - GET  CommentsController/comment_list         → [getComments]
///   - GET  CommentsController/new_comment_list     → [getNewComments]
///   - GET  CommentsController/comment_delete       → [commentDelete]
///   - POST CommentsController/comment              → [storyCommentSend]     (@FormUrlEncoded)
///   - POST CommentsController/add_comment_reply    → [storyCommentReply]   (@FormUrlEncoded)
///   - POST CommentsController/comment_like         → [storyCommentLike]    (@FormUrlEncoded)
///
/// Reuses [CommentResponse] and [StoryPostResponse] from story_post feature
/// (Kotlin: com.uvk.internkart.ui.post).
class CommentsRepository {
  CommentsRepository(this._dio);

  final Dio _dio;

  static const String _commentListEndpoint =
      'CommentsController/comment_list';
  static const String _newCommentListEndpoint =
      'CommentsController/new_comment_list';
  static const String _commentDeleteEndpoint =
      'CommentsController/comment_delete';
  static const String _commentEndpoint =
      'CommentsController/comment';
  static const String _addCommentReplyEndpoint =
      'CommentsController/add_comment_reply';
  static const String _commentLikeEndpoint =
      'CommentsController/comment_like';

  // ---------------------------------------------------------------------------
  // Get comments
  // ---------------------------------------------------------------------------

  /// Fetches the comment list for a story post.
  ///
  /// Kotlin original:
  /// ```kotlin
  /// @GET("CommentsController/comment_list")
  /// suspend fun getComments(
  ///     @Query("story_post_id") storyPostId: String,
  ///     @Query("user_id") userId: String,
  ///     @Query("repost_id") repost_id: String
  /// ): Response<CommentResponse>
  /// ```
  Future<CommentResponse> getComments({
    required String storyPostId,
    required String userId,
    required String repostId,
  }) async {
    final response = await _dio.get<Map<String, dynamic>>(
      _commentListEndpoint,
      queryParameters: {
        'story_post_id': storyPostId, // @Query("story_post_id")
        'user_id': userId,            // @Query("user_id")
        'repost_id': repostId,        // @Query("repost_id")
      },
    );
    return CommentResponse.fromJson(response.data!);
  }

  // ---------------------------------------------------------------------------
  // Get new comments (with AES key/iv)
  // ---------------------------------------------------------------------------

  /// Fetches the comment list with AES encryption params.
  ///
  /// Kotlin original:
  /// ```kotlin
  /// @GET("CommentsController/new_comment_list")
  /// suspend fun getNewComments(
  ///     @Query("key") key: String,
  ///     @Query("iv") iv: String,
  ///     @Query("story_post_id") storyPostId: String,
  ///     @Query("user_id") userId: String,
  ///     @Query("repost_id") repost_id: String
  /// ): Response<CommentResponse>
  /// ```
  Future<CommentResponse> getNewComments({
    required String key,
    required String iv,
    required String storyPostId,
    required String userId,
    required String repostId,
  }) async {
    final response = await _dio.get<Map<String, dynamic>>(
      _newCommentListEndpoint,
      queryParameters: {
        'key': key,                   // @Query("key")
        'iv': iv,                     // @Query("iv")
        'story_post_id': storyPostId, // @Query("story_post_id")
        'user_id': userId,            // @Query("user_id")
        'repost_id': repostId,        // @Query("repost_id")
      },
    );
    return CommentResponse.fromJson(response.data!);
  }

  // ---------------------------------------------------------------------------
  // Delete comment
  // ---------------------------------------------------------------------------

  /// Deletes a specific comment.
  ///
  /// Kotlin original:
  /// ```kotlin
  /// @GET("CommentsController/comment_delete")
  /// suspend fun commentDelete(
  ///     @Query("comment_id") commentId: String,
  ///     @Query("user_id") userId: String,
  ///     @Query("repost_id") repost_id: String
  /// ): Response<CommentResponse>
  /// ```
  Future<CommentResponse> commentDelete({
    required String commentId,
    required String userId,
    required String repostId,
  }) async {
    final response = await _dio.get<Map<String, dynamic>>(
      _commentDeleteEndpoint,
      queryParameters: {
        'comment_id': commentId, // @Query("comment_id")
        'user_id': userId,       // @Query("user_id")
        'repost_id': repostId,   // @Query("repost_id")
      },
    );
    return CommentResponse.fromJson(response.data!);
  }

  // ---------------------------------------------------------------------------
  // Send comment
  // ---------------------------------------------------------------------------

  /// Posts a comment on a story post.
  ///
  /// Kotlin original:
  /// ```kotlin
  /// @FormUrlEncoded
  /// @POST("CommentsController/comment")
  /// suspend fun storyCommentsend(
  ///     @Header("Authorization") token: String,
  ///     @Field("user_id") userId: String,
  ///     @Field("story_post_id") postId: String,
  ///     @Field("comment") comment: String,
  ///     @Field("repost_id") repost_id: String
  /// ): Response<CommentResponse>
  /// ```
  Future<CommentResponse> storyCommentSend({
    required String token,
    required String userId,
    required String postId,
    required String comment,
    required String repostId,
  }) async {
    final response = await _dio.post<Map<String, dynamic>>(
      _commentEndpoint,
      data: FormData.fromMap({
        'user_id': userId,        // @Field("user_id")
        'story_post_id': postId,  // @Field("story_post_id")
        'comment': comment,       // @Field("comment")
        'repost_id': repostId,    // @Field("repost_id")
      }),
      options: Options(
        contentType: 'application/x-www-form-urlencoded', // @FormUrlEncoded
        headers: {'Authorization': token},                // @Header
      ),
    );
    return CommentResponse.fromJson(response.data!);
  }

  // ---------------------------------------------------------------------------
  // Reply to comment
  // ---------------------------------------------------------------------------

  /// Posts a reply to an existing comment.
  ///
  /// Kotlin original:
  /// ```kotlin
  /// @FormUrlEncoded
  /// @POST("CommentsController/add_comment_reply")
  /// suspend fun storyCommentReply(
  ///     @Header("Authorization") token: String,
  ///     @Field("user_id") userId: String,
  ///     @Field("story_post_id") storypostId: String,
  ///     @Field("parent_comment_id") commentId: String,
  ///     @Field("comment") comment: String,
  ///     @Field("repost_id") repost_id: String
  /// ): Response<StoryPostResponse>
  /// ```
  ///
  /// Note: returns [StoryPostResponse] not [CommentResponse] — matches Kotlin.
  Future<StoryPostResponse> storyCommentReply({
    required String token,
    required String userId,
    required String storyPostId,
    required String commentId,
    required String comment,
    required String repostId,
  }) async {
    final response = await _dio.post<Map<String, dynamic>>(
      _addCommentReplyEndpoint,
      data: FormData.fromMap({
        'user_id': userId,                 // @Field("user_id")
        'story_post_id': storyPostId,      // @Field("story_post_id")
        'parent_comment_id': commentId,    // @Field("parent_comment_id")
        'comment': comment,                // @Field("comment")
        'repost_id': repostId,             // @Field("repost_id")
      }),
      options: Options(
        contentType: 'application/x-www-form-urlencoded',
        headers: {'Authorization': token},
      ),
    );
    return StoryPostResponse.fromJson(response.data!);
  }

  // ---------------------------------------------------------------------------
  // Like comment
  // ---------------------------------------------------------------------------

  /// Likes a specific comment.
  ///
  /// Kotlin original:
  /// ```kotlin
  /// @FormUrlEncoded
  /// @POST("CommentsController/comment_like")
  /// suspend fun storyCommentLike(
  ///     @Header("Authorization") token: String,
  ///     @Field("user_id") userId: String,
  ///     @Field("comment_id") commentId: String,
  ///     @Field("repost_id") repost_comment_id: String
  /// ): Response<StoryPostResponse>
  /// ```
  ///
  /// Note: [repostCommentId] maps from Kotlin field name [repost_comment_id]
  /// (field key is still `"repost_id"` in the @Field annotation).
  /// Returns [StoryPostResponse] — matches Kotlin.
  Future<StoryPostResponse> storyCommentLike({
    required String token,
    required String userId,
    required String commentId,
    required String repostCommentId, // @Field("repost_id") repost_comment_id
  }) async {
    final response = await _dio.post<Map<String, dynamic>>(
      _commentLikeEndpoint,
      data: FormData.fromMap({
        'user_id': userId,                    // @Field("user_id")
        'comment_id': commentId,              // @Field("comment_id")
        'repost_id': repostCommentId,         // @Field("repost_id") — param named repost_comment_id in Kotlin
      }),
      options: Options(
        contentType: 'application/x-www-form-urlencoded',
        headers: {'Authorization': token},
      ),
    );
    return StoryPostResponse.fromJson(response.data!);
  }
}

@riverpod
CommentsRepository commentsRepository(CommentsRepositoryRef ref) {
  final dio = ref.watch(dioClientProvider);
  return CommentsRepository(dio);
}