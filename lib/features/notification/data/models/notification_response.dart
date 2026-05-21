// lib/features/notification/data/models/notification_response.dart
//
// PLAIN DART — no Freezed, no build_runner, no .g.dart needed.
//
// WHY: API returns these fields as integers, not strings:
//   id, user_id, sender_id, chat_id, job_id, challenge_type_id,
//   challenge_id, apply_challenge_id, question_id, community_id,
//   sub_community_id, role_id, is_read, sended_by
// AND reminder_status comes as null.
//
// Freezed's generated `fromJson` does `json['id'] as String`
// which throws TypeError on int 3853. Manual _s() coercion fixes this.
//
// AFTER replacing this file:
//   1. DELETE notification_response.freezed.dart  (if it exists)
//   2. DELETE notification_response.g.dart        (if it exists)
//   3. Remove part directives below if your IDE flags them
//   4. Run: fvm dart run build_runner build --delete-conflicting-outputs

// ── Safe coerce: int / double / bool / null  →  String ───────────────────────
String _s(dynamic v) {
  if (v == null) return '';
  if (v is String) return v;
  return v.toString();
}

// ═════════════════════════════════════════════════════════════════════════════
// NotificationResponse
// ═════════════════════════════════════════════════════════════════════════════
class NotificationResponse {
  final String                 code;
  final bool                   status;
  final String                 message;
  final List<NotificationData> data;

  const NotificationResponse({
    this.code    = '',
    this.status  = false,
    this.message = '',
    this.data    = const [],
  });

  factory NotificationResponse.fromJson(Map<String, dynamic> json) {
    final rawData = json['data'];
    final List<NotificationData> items = (rawData is List)
        ? rawData
        .whereType<Map<String, dynamic>>()
        .map(NotificationData.fromJson)
        .toList()
        : [];

    return NotificationResponse(
      code:    _s(json['code']),
      // API sends status as string "success" or bool true
      status:  json['status'] == true || json['status'] == 'success',
      message: _s(json['message']),
      data:    items,
    );
  }
}

// ═════════════════════════════════════════════════════════════════════════════
// NotificationData
// ═════════════════════════════════════════════════════════════════════════════
class NotificationData {
  // ── Core fields (all int in API → coerced to String) ──────────────────────
  final String id;
  final String userId;
  final String senderId;
  final String chatId;
  final String jobId;
  final String challengeType;
  final String challengeTypeId;
  final String challengeId;
  final String applyChallengeId;
  final String questionId;
  final String communityId;
  final String subCommunityId;
  final String mainCategoryId;
  final String categoryId;
  final String image;
  final String roleId;
  final String question;
  final String title;
  final String message;
  final String notificationType;
  final String isRead;           // "0" = unread, "1" = read
  final String sendedBy;
  final String createdAt;
  final String reminderStatus;   // null in API → ''
  final String currentStatus;
  final String action;

  // ── Navigation fields (used for chat / challenge routing) ─────────────────
  final String receiverId;
  final String name;
  final String profileImage;
  final String versionCode;

  const NotificationData({
    this.id               = '',
    this.userId           = '',
    this.senderId         = '',
    this.chatId           = '',
    this.jobId            = '',
    this.challengeType    = '',
    this.challengeTypeId  = '',
    this.challengeId      = '',
    this.applyChallengeId = '',
    this.questionId       = '',
    this.communityId      = '',
    this.subCommunityId   = '',
    this.mainCategoryId   = '',
    this.categoryId       = '',
    this.image            = '',
    this.roleId           = '',
    this.question         = '',
    this.title            = '',
    this.message          = '',
    this.notificationType = '',
    this.isRead           = '',
    this.sendedBy         = '',
    this.createdAt        = '',
    this.reminderStatus   = '',
    this.currentStatus    = '',
    this.action           = '',
    this.receiverId       = '',
    this.name             = '',
    this.profileImage     = '',
    this.versionCode      = '',
  });

  factory NotificationData.fromJson(Map<String, dynamic> json) {
    return NotificationData(
      id:               _s(json['id']),
      userId:           _s(json['user_id']),
      senderId:         _s(json['sender_id']),
      chatId:           _s(json['chat_id']),
      jobId:            _s(json['job_id']),
      challengeType:    _s(json['challenge_type']),
      challengeTypeId:  _s(json['challenge_type_id']),
      challengeId:      _s(json['challenge_id']),
      applyChallengeId: _s(json['apply_challenge_id']),
      questionId:       _s(json['question_id']),
      communityId:      _s(json['community_id']),
      subCommunityId:   _s(json['sub_community_id']),
      mainCategoryId:   _s(json['main_category_id']),
      categoryId:       _s(json['category_id']),
      image:            _s(json['image']),
      roleId:           _s(json['role_id']),
      question:         _s(json['question']),
      title:            _s(json['title']),
      message:          _s(json['message']),
      notificationType: _s(json['notification_type']),
      isRead:           _s(json['is_read']),
      sendedBy:         _s(json['sended_by']),
      createdAt:        _s(json['created_at']),
      reminderStatus:   _s(json['reminder_status']),
      currentStatus:    _s(json['current_status']),
      action:           _s(json['action']),
      receiverId:       _s(json['receiver_id']),
      name:             _s(json['name']),
      profileImage:     _s(json['profile_image']),
      versionCode:      _s(json['version_code']),
    );
  }
}