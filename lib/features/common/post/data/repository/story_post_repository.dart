import 'dart:io';
import 'package:dio/dio.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:upxgen/core/network/dio_client.dart';
import 'package:upxgen/features/common/post/data/models/story_post_response.dart';

part 'story_post_repository.g.dart';

/// Flutter/Dio equivalent of all Kotlin Retrofit Story Post endpoints.
///
/// Covers:
///   - GET  ContentController/story_post_list             → [getStoryPostList]
///   - POST ContentController/repost                      → [rePost]          (@FormUrlEncoded)
///   - GET  ContentController/get_user_story_post_list    → [getMyStoryPostList]
///   - GET  ContentController/get_my_story_post_list      → [getNetworkStoryPostList]
///   - GET  ContentController/save_story_post_list        → [getSaveStoryPostList]
///   - POST ContentController/multipart_add_story_post    → [addStoryPost]    (@Multipart)
///   - GET  ContentController/story_post_delete           → [deleteStoryPost]
///   - POST ContentController/share                       → [sharePost]       (@FormUrlEncoded)
///   - POST ContentController/save_story_post             → [savePost]        (@FormUrlEncoded)
///   - GET  ContentController/redirect_to_story           → [getStoryPostDetails]
///   - POST CommentsController/like                       → [likePost]        (@FormUrlEncoded)
class StoryPostRepository {
  StoryPostRepository(this._dio);

  final Dio _dio;

  static const String _storyPostListEndpoint =
      'ContentController/story_post_list';
  static const String _repostEndpoint =
      'ContentController/repost';
  static const String _getUserStoryPostListEndpoint =
      'ContentController/get_user_story_post_list';
  static const String _getMyStoryPostListEndpoint =
      'ContentController/get_my_story_post_list';
  static const String _saveStoryPostListEndpoint =
      'ContentController/save_story_post_list';
  // Commented-out alternative (kept for reference):
  // static const String _addStoryPostBodyEndpoint =
  //     'ContentController/add_story_post';
  static const String _multipartAddStoryPostEndpoint =
      'ContentController/multipart_add_story_post';
  static const String _storyPostDeleteEndpoint =
      'ContentController/story_post_delete';
  static const String _shareEndpoint =
      'ContentController/share';
  static const String _saveStoryPostEndpoint =
      'ContentController/save_story_post';
  // Commented-out alternative (kept for reference):
  // static const String _storyPostDetailsOldEndpoint =
  //     'ContentController/story_post_details';
  static const String _redirectToStoryEndpoint =
      'ContentController/redirect_to_story';
  static const String _likeEndpoint =
      'CommentsController/like';

  // ---------------------------------------------------------------------------
  // Get story post list
  // ---------------------------------------------------------------------------

  /// Fetches the story post feed.
  ///
  /// Kotlin original:
  /// ```kotlin
  /// @GET("ContentController/story_post_list")
  /// suspend fun getStoryPostList(
  ///     @Query("user_id") user_id: String,
  ///     @Query("keyword") keyword: String
  /// ): Response<StoryPostResponse>
  /// ```
  Future<StoryPostResponse> getStoryPostList({
    required String userId,
    required String keyword,
  }) async {
    final response = await _dio.get<Map<String, dynamic>>(
      _storyPostListEndpoint,
      queryParameters: {
        'user_id': userId,   // @Query("user_id")
        'keyword': keyword,  // @Query("keyword")
      },
    );
    return StoryPostResponse.fromJson(response.data!);
  }

  // ---------------------------------------------------------------------------
  // Re-post
  // ---------------------------------------------------------------------------

  /// Reposts a story post.
  ///
  /// Kotlin original:
  /// ```kotlin
  /// @FormUrlEncoded
  /// @POST("ContentController/repost")
  /// suspend fun rePost(
  ///     @Header("Authorization") token: String,
  ///     @Field("user_id") userId: String,
  ///     @Field("story_post_id") story_post_id: String,
  ///     @Field("repost_user_id") repost_user_id: String,
  ///     @Field("comment") comment: String,
  /// ): Response<StoryPostResponse>
  /// ```
  Future<StoryPostResponse> rePost({
    required String token,
    required String userId,
    required String storyPostId,
    required String repostUserId,
    required String comment,
  }) async {
    final response = await _dio.post<Map<String, dynamic>>(
      _repostEndpoint,
      data: FormData.fromMap({
        'user_id': userId,               // @Field("user_id")
        'story_post_id': storyPostId,    // @Field("story_post_id")
        'repost_user_id': repostUserId,  // @Field("repost_user_id")
        'comment': comment,              // @Field("comment")
      }),
      options: Options(
        contentType: 'application/x-www-form-urlencoded', // @FormUrlEncoded
        headers: {'Authorization': token},                // @Header
      ),
    );
    return StoryPostResponse.fromJson(response.data!);
  }

  // ---------------------------------------------------------------------------
  // Get my story post list
  // ---------------------------------------------------------------------------

  /// Fetches the current user's own story posts.
  ///
  /// Kotlin original:
  /// ```kotlin
  /// @GET("ContentController/get_user_story_post_list")
  /// suspend fun getMyStoryPostList(
  ///     @Query("user_id") user_id: String
  /// ): Response<StoryPostResponse>
  /// ```
  Future<StoryPostResponse> getMyStoryPostList({
    required String userId,
  }) async {
    final response = await _dio.get<Map<String, dynamic>>(
      _getUserStoryPostListEndpoint,
      queryParameters: {'user_id': userId},
    );
    return StoryPostResponse.fromJson(response.data!);
  }

  // ---------------------------------------------------------------------------
  // Get network story post list
  // ---------------------------------------------------------------------------

  /// Fetches story posts from a specific network.
  ///
  /// Kotlin original:
  /// ```kotlin
  /// @GET("ContentController/get_my_story_post_list")
  /// suspend fun getNetworkStoryPostList(
  ///     @Query("network_id") network_id: String,
  ///     @Query("user_id") user_id: String
  /// ): Response<StoryPostResponse>
  /// ```
  Future<StoryPostResponse> getNetworkStoryPostList({
    required String networkId,
    required String userId,
  }) async {
    final response = await _dio.get<Map<String, dynamic>>(
      _getMyStoryPostListEndpoint,
      queryParameters: {
        'network_id': networkId, // @Query("network_id")
        'user_id': userId,       // @Query("user_id")
      },
    );
    return StoryPostResponse.fromJson(response.data!);
  }

  // ---------------------------------------------------------------------------
  // Get saved story post list
  // ---------------------------------------------------------------------------

  /// Fetches the user's saved story posts.
  ///
  /// Kotlin original:
  /// ```kotlin
  /// @GET("ContentController/save_story_post_list")
  /// suspend fun getSaveStoryPostList(
  ///     @Query("user_id") user_id: String
  /// ): Response<StoryPostResponse>
  /// ```
  Future<StoryPostResponse> getSaveStoryPostList({
    required String userId,
  }) async {
    final response = await _dio.get<Map<String, dynamic>>(
      _saveStoryPostListEndpoint,
      queryParameters: {'user_id': userId},
    );
    return StoryPostResponse.fromJson(response.data!);
  }

  // ---------------------------------------------------------------------------
  // Add story post (@Multipart)
  // ---------------------------------------------------------------------------

  /// Creates a new story post with optional image upload.
  ///
  /// Commented-out alternative (kept for reference):
  /// ```kotlin
  /// // @POST("ContentController/add_story_post")
  /// // suspend fun addStoryPost(
  /// //     @Header("Authorization") token: String,
  /// //     @Body body: StoryPostRequestBody
  /// // ): Response<StoryPostResponse>
  /// ```
  ///
  /// Kotlin original:
  /// ```kotlin
  /// @Multipart
  /// @POST("ContentController/multipart_add_story_post")
  /// suspend fun addStoryPost(
  ///     @Header("Authorization") token: String,
  ///     @Part("user_id") userId: RequestBody,
  ///     @Part("name") name: RequestBody,
  ///     @Part("location") location: RequestBody,
  ///     @Part("company_name") companyName: RequestBody,
  ///     @Part("role") role: RequestBody,
  ///     @Part("description") description: RequestBody,
  ///     @Part story_post_image: MultipartBody.Part?
  /// ): Response<StoryPostResponse>
  /// ```
  ///
  /// [storyPostImageFile] – Optional local [File] for the story post image.
  ///                        Pass `null` if no image.
  Future<StoryPostResponse> addStoryPost({
    required String token,
    required String userId,
    required String name,
    required String location,
    required String companyName,
    required String role,
    required String description,
    File? storyPostImageFile, // @Part story_post_image: MultipartBody.Part?
  }) async {
    final formData = FormData.fromMap({
      'user_id': userId,          // @Part("user_id")
      'name': name,               // @Part("name")
      'location': location,       // @Part("location")
      'company_name': companyName,// @Part("company_name")
      'role': role,               // @Part("role")
      'description': description, // @Part("description")
    });

    // story_post_image — optional file — mirrors MultipartBody.Part?
    if (storyPostImageFile != null) {
      formData.files.add(
        MapEntry(
          'story_post_image',
          await MultipartFile.fromFile(
            storyPostImageFile.path,
            filename: storyPostImageFile.path.split('/').last,
          ),
        ),
      );
    }

    final response = await _dio.post<Map<String, dynamic>>(
      _multipartAddStoryPostEndpoint,
      data: formData,
      options: Options(
        contentType: 'multipart/form-data', // @Multipart
        headers: {'Authorization': token},  // @Header
      ),
    );
    return StoryPostResponse.fromJson(response.data!);
  }

  // ---------------------------------------------------------------------------
  // Delete story post
  // ---------------------------------------------------------------------------

  /// Deletes a story post.
  ///
  /// Kotlin original:
  /// ```kotlin
  /// @GET("ContentController/story_post_delete")
  /// suspend fun deleteStoryPost(
  ///     @Query("story_post_id") story_post_id: String,
  ///     @Query("user_id") user_id: String,
  ///     @Query("repost_id") repost_id: String
  /// ): Response<StoryPostResponse>
  /// ```
  Future<StoryPostResponse> deleteStoryPost({
    required String storyPostId,
    required String userId,
    required String repostId,
  }) async {
    final response = await _dio.get<Map<String, dynamic>>(
      _storyPostDeleteEndpoint,
      queryParameters: {
        'story_post_id': storyPostId, // @Query("story_post_id")
        'user_id': userId,            // @Query("user_id")
        'repost_id': repostId,        // @Query("repost_id")
      },
    );
    return StoryPostResponse.fromJson(response.data!);
  }

  // ---------------------------------------------------------------------------
  // Share post
  // ---------------------------------------------------------------------------

  /// Shares a story post.
  ///
  /// Kotlin original:
  /// ```kotlin
  /// @FormUrlEncoded
  /// @POST("ContentController/share")
  /// suspend fun sharePost(
  ///     @Header("Authorization") token: String,
  ///     @Field("user_id") userId: String,
  ///     @Field("story_post_id") postId: String,
  ///     @Field("repost_id") repost_id: String
  /// ): Response<StoryPostResponse>
  /// ```
  Future<StoryPostResponse> sharePost({
    required String token,
    required String userId,
    required String postId,
    required String repostId,
  }) async {
    final response = await _dio.post<Map<String, dynamic>>(
      _shareEndpoint,
      data: FormData.fromMap({
        'user_id': userId,        // @Field("user_id")
        'story_post_id': postId,  // @Field("story_post_id")
        'repost_id': repostId,    // @Field("repost_id")
      }),
      options: Options(
        contentType: 'application/x-www-form-urlencoded',
        headers: {'Authorization': token},
      ),
    );
    return StoryPostResponse.fromJson(response.data!);
  }

  // ---------------------------------------------------------------------------
  // Save post
  // ---------------------------------------------------------------------------

  /// Saves a story post for the user.
  ///
  /// Kotlin original:
  /// ```kotlin
  /// @FormUrlEncoded
  /// @POST("ContentController/save_story_post")
  /// suspend fun savePost(
  ///     @Header("Authorization") token: String,
  ///     @Field("user_id") userId: String,
  ///     @Field("story_post_id") postId: String,
  ///     @Field("repost_id") repost_id: String
  /// ): Response<StoryPostResponse>
  /// ```
  Future<StoryPostResponse> savePost({
    required String token,
    required String userId,
    required String postId,
    required String repostId,
  }) async {
    final response = await _dio.post<Map<String, dynamic>>(
      _saveStoryPostEndpoint,
      data: FormData.fromMap({
        'user_id': userId,        // @Field("user_id")
        'story_post_id': postId,  // @Field("story_post_id")
        'repost_id': repostId,    // @Field("repost_id")
      }),
      options: Options(
        contentType: 'application/x-www-form-urlencoded',
        headers: {'Authorization': token},
      ),
    );
    return StoryPostResponse.fromJson(response.data!);
  }

  // ---------------------------------------------------------------------------
  // Get story post details
  // ---------------------------------------------------------------------------

  /// Fetches details for a specific story post.
  ///
  /// Kotlin original:
  /// ```kotlin
  /// // Commented-out alternative (kept for reference):
  /// // @GET("ContentController/story_post_details")
  ///
  /// @GET("ContentController/redirect_to_story")
  /// suspend fun getStoryPostDetails(
  ///     @Query("user_id") user_id: String,
  ///     @Query("story_post_id") story_post_id: String,
  ///     @Query("repost_id") repost_id: String
  /// ): Response<StoryPostResponse>
  /// ```
  Future<StoryPostResponse> getStoryPostDetails({
    required String userId,
    required String storyPostId,
    required String repostId,
  }) async {
    final response = await _dio.get<Map<String, dynamic>>(
      _redirectToStoryEndpoint,
      queryParameters: {
        'user_id': userId,             // @Query("user_id")
        'story_post_id': storyPostId,  // @Query("story_post_id")
        'repost_id': repostId,         // @Query("repost_id")
      },
    );
    return StoryPostResponse.fromJson(response.data!);
  }

  // ---------------------------------------------------------------------------
  // Like post
  // ---------------------------------------------------------------------------

  /// Likes or unlikes a story post.
  ///
  /// Kotlin original:
  /// ```kotlin
  /// @FormUrlEncoded
  /// @POST("CommentsController/like")
  /// suspend fun likePost(
  ///     @Header("Authorization") token: String,
  ///     @Field("user_id") userId: String,
  ///     @Field("story_post_id") postId: String,
  ///     @Field("repost_id") repost_id: String
  /// ): Response<StoryPostResponse>
  /// // "Post liked successfully!" / "You already like the post!"
  /// ```
  Future<StoryPostResponse> likePost({
    required String token,
    required String userId,
    required String postId,
    required String repostId,
  }) async {
    final response = await _dio.post<Map<String, dynamic>>(
      _likeEndpoint,
      data: FormData.fromMap({
        'user_id': userId,        // @Field("user_id")
        'story_post_id': postId,  // @Field("story_post_id")
        'repost_id': repostId,    // @Field("repost_id")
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
StoryPostRepository storyPostRepository(StoryPostRepositoryRef ref) {
  final dio = ref.watch(dioClientProvider);
  return StoryPostRepository(dio);
}