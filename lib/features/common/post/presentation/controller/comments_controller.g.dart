// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'comments_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$commentsControllerHash() =>
    r'abe4ae3ddda1b26e7e021c7bb5ef019d9a023049';

/// State controller for Comment read/fetch APIs.
///
/// Covers:
///   - [fetchComments]    → GET CommentsController/comment_list
///   - [fetchNewComments] → GET CommentsController/new_comment_list
///   - [deleteComment]    → GET CommentsController/comment_delete
///   - [sendComment]      → POST CommentsController/comment (@FormUrlEncoded)
///
/// Copied from [CommentsController].
@ProviderFor(CommentsController)
final commentsControllerProvider =
    AutoDisposeNotifierProvider<
      CommentsController,
      AsyncValue<CommentResponse?>
    >.internal(
      CommentsController.new,
      name: r'commentsControllerProvider',
      debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
          ? null
          : _$commentsControllerHash,
      dependencies: null,
      allTransitiveDependencies: null,
    );

typedef _$CommentsController =
    AutoDisposeNotifier<AsyncValue<CommentResponse?>>;
String _$commentActionControllerHash() =>
    r'4327a459d27324532872de347f9f9af02269b7c5';

/// State controller for Comment action APIs that return [StoryPostResponse].
///
/// Covers:
///   - [replyComment] → POST CommentsController/add_comment_reply (@FormUrlEncoded)
///   - [likeComment]  → POST CommentsController/comment_like      (@FormUrlEncoded)
///
/// Copied from [CommentActionController].
@ProviderFor(CommentActionController)
final commentActionControllerProvider =
    AutoDisposeNotifierProvider<
      CommentActionController,
      AsyncValue<StoryPostResponse?>
    >.internal(
      CommentActionController.new,
      name: r'commentActionControllerProvider',
      debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
          ? null
          : _$commentActionControllerHash,
      dependencies: null,
      allTransitiveDependencies: null,
    );

typedef _$CommentActionController =
    AutoDisposeNotifier<AsyncValue<StoryPostResponse?>>;
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member, deprecated_member_use_from_same_package
