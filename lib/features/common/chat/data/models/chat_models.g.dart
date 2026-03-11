// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'chat_models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ChatResponse _$ChatResponseFromJson(Map<String, dynamic> json) => ChatResponse(
  code: (json['code'] as num).toInt(),
  status: json['status'] as bool,
  message: json['message'] as String,
  data: (json['data'] as List<dynamic>)
      .map((e) => ChatDateGroup.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$ChatResponseToJson(ChatResponse instance) =>
    <String, dynamic>{
      'code': instance.code,
      'status': instance.status,
      'message': instance.message,
      'data': instance.data,
    };

ChatRequest _$ChatRequestFromJson(Map<String, dynamic> json) => ChatRequest(
  senderId: json['sender_id'] as String,
  receiverId: json['receiver_id'] as String,
  chatIds: (json['chat_ids'] as List<dynamic>).map((e) => e as String).toList(),
);

Map<String, dynamic> _$ChatRequestToJson(ChatRequest instance) =>
    <String, dynamic>{
      'sender_id': instance.senderId,
      'receiver_id': instance.receiverId,
      'chat_ids': instance.chatIds,
    };

ChatDeleteRequest _$ChatDeleteRequestFromJson(Map<String, dynamic> json) =>
    ChatDeleteRequest(
      senderId: json['sender_id'] as String,
      receiverId: json['receiver_id'] as String,
      deleteType: json['delete_type'] as String,
      chatIds: (json['chat_ids'] as List<dynamic>)
          .map((e) => e as String)
          .toList(),
    );

Map<String, dynamic> _$ChatDeleteRequestToJson(ChatDeleteRequest instance) =>
    <String, dynamic>{
      'sender_id': instance.senderId,
      'receiver_id': instance.receiverId,
      'delete_type': instance.deleteType,
      'chat_ids': instance.chatIds,
    };

ChatDateGroup _$ChatDateGroupFromJson(Map<String, dynamic> json) =>
    ChatDateGroup(
      date: json['date'] as String,
      blockedBy: json['blocked_by'] as String,
      blockedUser: json['blocked_user'] as String,
      status: json['status'] as String,
      messages: (json['messages'] as List<dynamic>)
          .map((e) => ChatMessage.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$ChatDateGroupToJson(ChatDateGroup instance) =>
    <String, dynamic>{
      'date': instance.date,
      'blocked_by': instance.blockedBy,
      'blocked_user': instance.blockedUser,
      'status': instance.status,
      'messages': instance.messages,
    };

ChatMessage _$ChatMessageFromJson(Map<String, dynamic> json) => ChatMessage(
  id: json['id'] as String,
  senderId: json['sender_id'] as String,
  receiverId: json['receiver_id'] as String,
  message: json['message'] as String,
  isRead: json['is_read'] as String,
  image: json['image'] as String?,
  createdAt: json['created_at'] as String,
);

Map<String, dynamic> _$ChatMessageToJson(ChatMessage instance) =>
    <String, dynamic>{
      'id': instance.id,
      'sender_id': instance.senderId,
      'receiver_id': instance.receiverId,
      'message': instance.message,
      'is_read': instance.isRead,
      'image': instance.image,
      'created_at': instance.createdAt,
    };

MessageResponse _$MessageResponseFromJson(Map<String, dynamic> json) =>
    MessageResponse(
      code: (json['code'] as num).toInt(),
      status: json['status'] as bool,
      message: json['message'] as String,
      data: (json['data'] as List<dynamic>)
          .map((e) => MessageData.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$MessageResponseToJson(MessageResponse instance) =>
    <String, dynamic>{
      'code': instance.code,
      'status': instance.status,
      'message': instance.message,
      'data': instance.data,
    };

MessageData _$MessageDataFromJson(Map<String, dynamic> json) => MessageData(
  userId: json['user_id'] as String,
  userName: json['user_name'] as String,
  profileImage: json['profile_image'] as String,
  latestMessage: json['latest_message'] as String,
  messageTime: json['message_time'] as String,
  unreadCount: json['unread_count'] as String,
);

Map<String, dynamic> _$MessageDataToJson(MessageData instance) =>
    <String, dynamic>{
      'user_id': instance.userId,
      'user_name': instance.userName,
      'profile_image': instance.profileImage,
      'latest_message': instance.latestMessage,
      'message_time': instance.messageTime,
      'unread_count': instance.unreadCount,
    };
