import 'package:json_annotation/json_annotation.dart';

part 'chat_models.g.dart';

// ---------------------------------------------------------------------------
// ChatResponse
// ---------------------------------------------------------------------------

@JsonSerializable()
class ChatResponse {
  final int code;
  final bool status;
  final String message;
  final List<ChatDateGroup> data;

  const ChatResponse({
    required this.code,
    required this.status,
    required this.message,
    required this.data,
  });

  factory ChatResponse.fromJson(Map<String, dynamic> json) =>
      _$ChatResponseFromJson(json);

  Map<String, dynamic> toJson() => _$ChatResponseToJson(this);
}

// ---------------------------------------------------------------------------
// ChatRequest  (mark-read / fetch request body)
// ---------------------------------------------------------------------------

@JsonSerializable()
class ChatRequest {
  @JsonKey(name: 'sender_id') final String senderId;
  @JsonKey(name: 'receiver_id') final String receiverId;
  @JsonKey(name: 'chat_ids') final List<String> chatIds;

  const ChatRequest({
    required this.senderId,
    required this.receiverId,
    required this.chatIds,
  });

  factory ChatRequest.fromJson(Map<String, dynamic> json) =>
      _$ChatRequestFromJson(json);

  Map<String, dynamic> toJson() => _$ChatRequestToJson(this);
}

// ---------------------------------------------------------------------------
// ChatDeleteRequest
// ---------------------------------------------------------------------------

@JsonSerializable()
class ChatDeleteRequest {
  @JsonKey(name: 'sender_id') final String senderId;
  @JsonKey(name: 'receiver_id') final String receiverId;
  @JsonKey(name: 'delete_type') final String deleteType;
  @JsonKey(name: 'chat_ids') final List<String> chatIds;

  const ChatDeleteRequest({
    required this.senderId,
    required this.receiverId,
    required this.deleteType,
    required this.chatIds,
  });

  factory ChatDeleteRequest.fromJson(Map<String, dynamic> json) =>
      _$ChatDeleteRequestFromJson(json);

  Map<String, dynamic> toJson() => _$ChatDeleteRequestToJson(this);
}

// ---------------------------------------------------------------------------
// ChatDateGroup  (one entry per date bucket in response)
// ---------------------------------------------------------------------------

@JsonSerializable()
class ChatDateGroup {
  final String date;
  @JsonKey(name: 'blocked_by') final String blockedBy;
  @JsonKey(name: 'blocked_user') final String blockedUser;
  final String status;
  final List<ChatMessage> messages;

  const ChatDateGroup({
    required this.date,
    required this.blockedBy,
    required this.blockedUser,
    required this.status,
    required this.messages,
  });

  factory ChatDateGroup.fromJson(Map<String, dynamic> json) =>
      _$ChatDateGroupFromJson(json);

  Map<String, dynamic> toJson() => _$ChatDateGroupToJson(this);
}

// ---------------------------------------------------------------------------
// ChatMessage
// ---------------------------------------------------------------------------

@JsonSerializable()
class ChatMessage {
  final String id;
  @JsonKey(name: 'sender_id') final String senderId;
  @JsonKey(name: 'receiver_id') final String receiverId;
  final String message;
  @JsonKey(name: 'is_read') String isRead;   // mutable – updated locally
  final String? image;
  @JsonKey(name: 'created_at') final String createdAt;

  ChatMessage({
    required this.id,
    required this.senderId,
    required this.receiverId,
    required this.message,
    required this.isRead,
    this.image,
    required this.createdAt,
  });

  factory ChatMessage.fromJson(Map<String, dynamic> json) =>
      _$ChatMessageFromJson(json);

  Map<String, dynamic> toJson() => _$ChatMessageToJson(this);
}

// ---------------------------------------------------------------------------
// ChatItem  –  sealed-class equivalent (discriminated union via subclasses)
// ---------------------------------------------------------------------------

/// Mirrors Kotlin's sealed class [ChatItem].
/// Use [ChatItem.message] or [ChatItem.dateHeader] factory constructors.
abstract class ChatItem {
  const ChatItem._();

  /// A regular chat message bubble.
  factory ChatItem.message(ChatMessage message) = MessageItem;

  /// A date separator header.
  factory ChatItem.dateHeader(String date) = DateHeader;

  /// Pattern-match helper.
  T when<T>({
    required T Function(ChatMessage message) message,
    required T Function(String date) dateHeader,
  }) {
    if (this is MessageItem) return message((this as MessageItem).message);
    if (this is DateHeader) return dateHeader((this as DateHeader).date);
    throw StateError('Unknown ChatItem subtype');
  }
}

class MessageItem extends ChatItem {
  final ChatMessage message;
  const MessageItem(this.message) : super._();
}

class DateHeader extends ChatItem {
  final String date;
  const DateHeader(this.date) : super._();
}

// ---------------------------------------------------------------------------
// MessageResponse  (chat-list / conversation list)
// ---------------------------------------------------------------------------

@JsonSerializable()
class MessageResponse {
  final int code;
  final bool status;
  final String message;
  final List<MessageData> data;

  const MessageResponse({
    required this.code,
    required this.status,
    required this.message,
    required this.data,
  });

  factory MessageResponse.fromJson(Map<String, dynamic> json) =>
      _$MessageResponseFromJson(json);

  Map<String, dynamic> toJson() => _$MessageResponseToJson(this);
}

// ---------------------------------------------------------------------------
// MessageData  (one row in conversation list)
// ---------------------------------------------------------------------------

@JsonSerializable()
class MessageData {
  @JsonKey(name: 'user_id') final String userId;
  @JsonKey(name: 'user_name') final String userName;
  @JsonKey(name: 'profile_image') final String profileImage;
  @JsonKey(name: 'latest_message') final String latestMessage;
  @JsonKey(name: 'message_time') final String messageTime;
  @JsonKey(name: 'unread_count') final String unreadCount;

  const MessageData({
    required this.userId,
    required this.userName,
    required this.profileImage,
    required this.latestMessage,
    required this.messageTime,
    required this.unreadCount,
  });

  factory MessageData.fromJson(Map<String, dynamic> json) =>
      _$MessageDataFromJson(json);

  Map<String, dynamic> toJson() => _$MessageDataToJson(this);
}