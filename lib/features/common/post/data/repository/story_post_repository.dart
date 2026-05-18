// 📁 lib/features/common/post/data/repository/story_post_repository.dart
//
// ✅ FIX: riverpod_annotation 2.x uses ProviderRef, NOT bare Ref.
//    The @riverpod annotation + part file handles provider generation.
//    After placing this file run:
//    flutter pub run build_runner build --delete-conflicting-outputs

import 'dart:io';
import 'package:dio/dio.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../models/story_post_response.dart';

part 'story_post_repository.g.dart';

// ─────────────────────────────────────────────────────────────────────────────
// TYPED EXCEPTION
// ─────────────────────────────────────────────────────────────────────────────

class StoryPostException implements Exception {
  final String message;
  const StoryPostException(this.message);

  @override
  String toString() => message;
}

// ─────────────────────────────────────────────────────────────────────────────
// PROVIDER FUNCTION  — riverpod_annotation v2 style
// ✅ No Ref parameter here; the generated .g.dart provides the provider.
// ─────────────────────────────────────────────────────────────────────────────

@riverpod
StoryPostRepository storyPostRepository(StoryPostRepositoryRef ref) {
  return StoryPostRepository();
}

// ─────────────────────────────────────────────────────────────────────────────
// REPOSITORY
// ─────────────────────────────────────────────────────────────────────────────

class StoryPostRepository {
  static const String _baseUrl =
      'https://upxgen.com/UpxgenDev/ContentController';

  static const Duration _connectTimeout = Duration(seconds: 15);
  static const Duration _receiveTimeout = Duration(seconds: 20);

  final Dio _dio;

  StoryPostRepository({Dio? dio})
    : _dio =
          dio ??
          Dio(
            BaseOptions(
              baseUrl: _baseUrl,
              connectTimeout: _connectTimeout,
              receiveTimeout: _receiveTimeout,
              headers: {'Accept': 'application/json'},
            ),
          );

  // ── POSTS ──────────────────────────────────────────────────────────────────

  Future<List<StoryPostResponse>> fetchStoryPosts({
    required int userId,
    String keywords = '',
    String? currentUserId,
  }) async {
    try {
      final response = await _dio.get<Map<String, dynamic>>(
        '/story_post_list',
        queryParameters: {'user_id': userId, 'keywords': keywords},
      );
      _assertOk(response);

      final rawList = response.data!['data'] as List<dynamic>? ?? [];
      // ✅ Explicit typed cast — no List<dynamic> assignment error
      return rawList
          .map(
            (e) => StoryPostResponse.fromJson(
              e as Map<String, dynamic>,
              currentUserId: currentUserId,
            ),
          )
          .toList()
          .cast<StoryPostResponse>();
    } on DioException catch (e) {
      throw StoryPostException(_mapDioError(e));
    } on StoryPostException {
      rethrow;
    } catch (_) {
      throw const StoryPostException(
        'Failed to process the server response. Please try again.',
      );
    }
  }

  Future<void> toggleLike({
    required String postId,
    required String userId,
  }) async {
    try {
      await _dio.post<dynamic>(
        '/story_post_like',
        data: {'post_id': postId, 'user_id': userId},
      );
    } on DioException catch (e) {
      throw StoryPostException(_mapDioError(e));
    } catch (_) {
      throw const StoryPostException(
        'Could not update like. Please try again.',
      );
    }
  }

  Future<void> createPost({
    required String userId,
    required String body,
    File? image,
  }) async {
    try {
      final FormData formData;
      if (image != null) {
        formData = FormData.fromMap({
          'user_id': userId,
          'description': body,
          'story_post_image': await MultipartFile.fromFile(
            image.path,
            filename: image.path.split('/').last,
          ),
        });
      } else {
        formData = FormData.fromMap({'user_id': userId, 'description': body});
      }
      await _dio.post<dynamic>('/story_post_create', data: formData);
    } on DioException catch (e) {
      throw StoryPostException(_mapDioError(e));
    } catch (_) {
      throw const StoryPostException(
        'Could not create post. Please try again.',
      );
    }
  }

  Future<void> deletePost({
    required String postId,
    required String userId,
  }) async {
    try {
      await _dio.post<dynamic>(
        '/story_post_delete',
        data: {'post_id': postId, 'user_id': userId},
      );
    } on DioException catch (e) {
      throw StoryPostException(_mapDioError(e));
    } catch (_) {
      throw const StoryPostException(
        'Could not delete post. Please try again.',
      );
    }
  }

  // ── COMMENTS ───────────────────────────────────────────────────────────────

  Future<List<StoryCommentResponse>> fetchComments(String postId) async {
    try {
      final response = await _dio.get<Map<String, dynamic>>(
        '/story_post_comment_list',
        queryParameters: {'post_id': postId},
      );
      _assertOk(response);

      final rawList = response.data!['data'] as List<dynamic>? ?? [];
      return rawList
          .map((e) => StoryCommentResponse.fromJson(e as Map<String, dynamic>))
          .toList()
          .cast<StoryCommentResponse>(); // ✅ explicit cast
    } on DioException catch (e) {
      throw StoryPostException(_mapDioError(e));
    } on StoryPostException {
      rethrow;
    } catch (_) {
      throw const StoryPostException(
        'Failed to load comments. Please try again.',
      );
    }
  }

  Future<StoryCommentResponse> addComment({
    required String postId,
    required String userId, // ✅ userId param present
    required String text,
  }) async {
    try {
      final response = await _dio.post<Map<String, dynamic>>(
        '/story_post_comment_add',
        data: {'post_id': postId, 'user_id': userId, 'comment': text},
      );
      _assertOk(response);

      final data = response.data!['data'];
      if (data is Map<String, dynamic>) {
        return StoryCommentResponse.fromJson(data);
      }
      // Fallback local object when server echoes nothing
      return StoryCommentResponse(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        text: text,
        elapsed: 0,
      );
    } on DioException catch (e) {
      throw StoryPostException(_mapDioError(e));
    } on StoryPostException {
      rethrow;
    } catch (_) {
      throw const StoryPostException(
        'Could not post comment. Please try again.',
      );
    }
  }

  Future<StoryReplyResponse> addReply({
    required String commentId,
    required String userId, // ✅ userId param present
    required String text,
  }) async {
    try {
      final response = await _dio.post<Map<String, dynamic>>(
        '/story_post_comment_reply',
        data: {'comment_id': commentId, 'user_id': userId, 'reply': text},
      );
      _assertOk(response);

      final data = response.data!['data'];
      if (data is Map<String, dynamic>) {
        return StoryReplyResponse.fromJson(data);
      }
      return StoryReplyResponse(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        text: text,
        elapsed: 0,
      );
    } on DioException catch (e) {
      throw StoryPostException(_mapDioError(e));
    } on StoryPostException {
      rethrow;
    } catch (_) {
      throw const StoryPostException('Could not post reply. Please try again.');
    }
  }

  Future<void> likeComment({
    required String commentId,
    required String userId, // ✅ userId param present
  }) async {
    try {
      await _dio.post<dynamic>(
        '/story_post_comment_like',
        data: {'comment_id': commentId, 'user_id': userId, 'action': 'like'},
      );
    } on DioException catch (e) {
      throw StoryPostException(_mapDioError(e));
    } catch (_) {
      throw const StoryPostException(
        'Could not like comment. Please try again.',
      );
    }
  }

  Future<void> unlikeComment({
    required String commentId,
    required String userId, // ✅ userId param present
  }) async {
    try {
      await _dio.post<dynamic>(
        '/story_post_comment_like',
        data: {'comment_id': commentId, 'user_id': userId, 'action': 'unlike'},
      );
    } on DioException catch (e) {
      throw StoryPostException(_mapDioError(e));
    } catch (_) {
      throw const StoryPostException(
        'Could not unlike comment. Please try again.',
      );
    }
  }

  // ── Helpers ────────────────────────────────────────────────────────────────

  void _assertOk(Response<Map<String, dynamic>> response) {
    if (response.statusCode != 200 || response.data == null) {
      throw StoryPostException(
        'Unexpected response (HTTP ${response.statusCode}). Please try again.',
      );
    }
  }

  String _mapDioError(DioException e) {
    switch (e.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
        return 'Connection timed out. Check your internet and try again.';
      case DioExceptionType.connectionError:
        return 'No internet connection. Please check your network.';
      case DioExceptionType.badResponse:
        return 'Server error (${e.response?.statusCode}). Try again later.';
      default:
        return 'Something went wrong. Please try again.';
    }
  }
}
