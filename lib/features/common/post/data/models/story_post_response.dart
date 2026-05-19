// 📁 lib/features/common/post/data/models/story_post_response.dart

// ─────────────────────────────────────────────────────────────────────────────
// STORY POST
// ─────────────────────────────────────────────────────────────────────────────

class StoryPostResponse {
  final String? id;
  final String? authorName;
  final String? authorAvatar;
  final String? imageUrl;
  final String? body;
  final String? field;
  final String? dateTime;
  final bool liked;
  final int likes;
  final int comments;
  final bool? isOwn;

  // Raw API fields
  final String? userId;
  final String? location;
  final String? companyName;
  final String? roleId;
  final String? role;
  final String? rawDatetime;
  final bool? saveStatus;
  final bool? repostStatus;
  final String? repostId;
  final String? repostUserId;
  final String? repostUserName;
  final String? repostDate;
  final String? repostComment;

  StoryPostResponse({
    this.id,
    this.authorName,
    this.authorAvatar,
    this.imageUrl,
    this.body,
    this.field,
    this.dateTime,
    this.liked = false,
    this.likes = 0,
    this.comments = 0,
    this.isOwn,
    this.userId,
    this.location,
    this.companyName,
    this.roleId,
    this.role,
    this.rawDatetime,
    this.saveStatus,
    this.repostStatus,
    this.repostId,
    this.repostUserId,
    this.repostUserName,
    this.repostDate,
    this.repostComment,
  });

  factory StoryPostResponse.fromJson(
    Map<String, dynamic> json, {
    String? currentUserId,
  }) {
    final rawUserId = json['user_id']?.toString() ?? '';
    final profileImage = (json['profile_image'] as String? ?? '').trim();
    final postImage = (json['story_post_image'] as String? ?? '').trim();
    final companyName = (json['company_name'] as String? ?? '').trim();
    final role = (json['role'] as String? ?? '').trim();
    final userName = (json['user_name'] as String? ?? '').trim();
    final name = (json['name'] as String? ?? '').trim();
    final displayName = userName.isNotEmpty ? userName : name;
    final fieldParts = <String>[
      if (role.isNotEmpty) role,
      if (companyName.isNotEmpty) companyName,
    ];
    final rawBody = (json['description'] as String? ?? '').trim();

    return StoryPostResponse(
      id: json['id']?.toString(),
      userId: rawUserId,
      authorName: displayName.isNotEmpty ? displayName : null,
      authorAvatar: profileImage.isNotEmpty ? profileImage : null,
      imageUrl: postImage.isNotEmpty ? postImage : null,
      body: rawBody.isEmpty ? null : rawBody,
      field: fieldParts.isNotEmpty ? fieldParts.join(' · ') : null,
      dateTime: json['created_at'] as String?,
      //liked: json['is_like'] as bool? ?? false,
      liked: _parseBool(json['is_like']),
      likes: _parseInt(json['like_count']),
      comments: _parseInt(json['comment_count']),
      isOwn: currentUserId != null && rawUserId == currentUserId,
      location: json['location'] as String?,
      companyName: companyName,
      roleId: json['role_id']?.toString(),
      role: role,
      rawDatetime: json['raw_datetime'] as String?,
      saveStatus: json['save_status'] as bool?,
      repostStatus: json['repost_status'] as bool?,
      repostId: json['repost_id']?.toString(),
      repostUserId: json['repost_user_id']?.toString(),
      repostUserName: json['repost_user_name'] as String?,
      repostDate: json['repost_date'] as String?,
      repostComment: json['repost_comment'] as String?,
    );
  }

  StoryPostResponse copyWith({
    String? id,
    String? authorName,
    String? authorAvatar,
    String? imageUrl,
    String? body,
    String? field,
    String? dateTime,
    bool? liked,
    int? likes,
    int? comments,
    bool? isOwn,
    bool? repostStatus,
    String? repostUserName,
  }) => StoryPostResponse(
    id: id ?? this.id,
    authorName: authorName ?? this.authorName,
    authorAvatar: authorAvatar ?? this.authorAvatar,
    imageUrl: imageUrl ?? this.imageUrl,
    body: body ?? this.body,
    field: field ?? this.field,
    dateTime: dateTime ?? this.dateTime,
    liked: liked ?? this.liked,
    likes: likes ?? this.likes,
    comments: comments ?? this.comments,
    isOwn: isOwn ?? this.isOwn,
    userId: userId,
    location: location,
    companyName: companyName,
    roleId: roleId,
    role: role,
    rawDatetime: rawDatetime,
    saveStatus: saveStatus,
    repostStatus: repostStatus ?? this.repostStatus,
    repostId: repostId,
    repostUserId: repostUserId,
    repostUserName: repostUserName ?? this.repostUserName,
    repostDate: repostDate,
    repostComment: repostComment,
  );

  static int _parseInt(dynamic value) {
    if (value == null) return 0;
    if (value is int) return value;
    return int.tryParse(value.toString()) ?? 0;
  }
  static bool _parseBool(dynamic value) {
    if (value == null) return false;
    if (value is bool) return value;
    if (value is int) return value == 1;
    if (value is String) return value == '1' || value.toLowerCase() == 'true';
    return false;
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// STORY REPLY
// ─────────────────────────────────────────────────────────────────────────────

class StoryReplyResponse {
  final String? id;
  final String? author;
  final String? authorAvatar;
  final String? text;
  final int? elapsed;

  StoryReplyResponse({
    this.id,
    this.author,
    this.authorAvatar,
    this.text,
    this.elapsed,
  });

  factory StoryReplyResponse.fromJson(Map<String, dynamic> json) {
    final profileImage = (json['profile_image'] as String? ?? '').trim();
    final userName = (json['user_name'] as String? ?? '').trim();
    final name = (json['name'] as String? ?? '').trim();
    final displayName = userName.isNotEmpty ? userName : name;

    int elapsedSeconds = 0;
    final rawDt = (json['raw_datetime'] as String? ?? '').trim();
    if (rawDt.isNotEmpty) {
      final parsed = DateTime.tryParse(rawDt);
      if (parsed != null) {
        elapsedSeconds = DateTime.now().difference(parsed).inSeconds.abs();
      }
    }

    final rawText = ((json['reply'] ?? json['comment'] ?? '') as Object)
        .toString()
        .trim();

    return StoryReplyResponse(
      id: json['id']?.toString(),
      author: displayName.isNotEmpty ? displayName : null,
      authorAvatar: profileImage.isNotEmpty ? profileImage : null,
      text: rawText.isEmpty ? null : rawText,
      elapsed: elapsedSeconds,
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// STORY COMMENT
// ─────────────────────────────────────────────────────────────────────────────

class StoryCommentResponse {
  final String? id;
  final String? author;
  final String? authorAvatar;
  final String? text;
  final int? elapsed;
  int likes;
  bool? likedByMe;
  final List<StoryReplyResponse>? replies;

  StoryCommentResponse({
    this.id,
    this.author,
    this.authorAvatar,
    this.text,
    this.elapsed,
    this.likes = 0,
    this.likedByMe = false,
    this.replies,
  });

  factory StoryCommentResponse.fromJson(Map<String, dynamic> json) {
    final profileImage = (json['profile_image'] as String? ?? '').trim();
    final userName = (json['user_name'] as String? ?? '').trim();
    final name = (json['name'] as String? ?? '').trim();
    final displayName = userName.isNotEmpty ? userName : name;

    int elapsedSeconds = 0;
    final rawDt = (json['raw_datetime'] as String? ?? '').trim();
    if (rawDt.isNotEmpty) {
      final parsed = DateTime.tryParse(rawDt);
      if (parsed != null) {
        elapsedSeconds = DateTime.now().difference(parsed).inSeconds.abs();
      }
    }

    final rawText = (json['comment'] as String? ?? '').trim();

    // ✅ Explicit cast to List<StoryReplyResponse> — fixes List<dynamic> error
    final repliesList = (json['replies'] as List<dynamic>?)
        ?.map((e) => StoryReplyResponse.fromJson(e as Map<String, dynamic>))
        .toList()
        .cast<StoryReplyResponse>();

    return StoryCommentResponse(
      id: json['id']?.toString(),
      author: displayName.isNotEmpty ? displayName : null,
      authorAvatar: profileImage.isNotEmpty ? profileImage : null,
      text: rawText.isEmpty ? null : rawText,
      elapsed: elapsedSeconds,
      likes: StoryPostResponse._parseInt(json['like_count']),
      //likedByMe: json['is_like'] as bool? ?? false,
      likedByMe: StoryPostResponse._parseBool(json['is_like']),
      replies: repliesList,
    );
  }

  StoryCommentResponse copyWith({
    int? likes,
    bool? likedByMe,
    List<StoryReplyResponse>? replies,
  }) => StoryCommentResponse(
    id: id,
    author: author,
    authorAvatar: authorAvatar,
    text: text,
    elapsed: elapsed,
    likes: likes ?? this.likes,
    likedByMe: likedByMe ?? this.likedByMe,
    replies: replies ?? this.replies,
  );
}
