import 'package:dio/dio.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:upxgen/core/network/dio_client.dart';
import '../models/notification_response.dart';

part 'notification_repository.g.dart';

/// Flutter/Dio equivalent of the Kotlin Retrofit Notification endpoints.
///
/// Covers:
///   - GET  NotificationsController/notifications_count     → [getNotificationCount]
///   - GET  NotificationsController/notification_list       → [getNotificationList]
///   - GET  AppController/notifications_history             → [getNotificationHistory]
///   - GET  NotificationsController/mark_notification_as_read → [markNotificationAsRead]
class NotificationRepository {
  NotificationRepository(this._dio);

  final Dio _dio;

  static const String _notificationCountEndpoint =
      'NotificationsController/notifications_count';
  static const String _notificationListEndpoint =
      'NotificationsController/notification_list';
  static const String _notificationHistoryEndpoint =
      'AppController/notifications_history';
  static const String _markNotificationReadEndpoint =
      'NotificationsController/mark_notification_as_read';

  // ---------------------------------------------------------------------------
  // Get notification count
  // ---------------------------------------------------------------------------

  /// Fetches the unread notification count for the given user.
  ///
  /// Kotlin original:
  /// ```kotlin
  /// @GET("NotificationsController/notifications_count")
  /// suspend fun getNotificationCount(
  ///     @Query("user_id") user_id: String
  /// ): Response<NotificationResponse>
  /// ```
  ///
  /// [userId] – The logged-in user's ID.
  ///
  /// Returns [NotificationResponse] on success.
  /// Throws [DioException] on network / server errors.
  Future<NotificationResponse> getNotificationCount({
    required String userId,
  }) async {
    final response = await _dio.get<Map<String, dynamic>>(
      _notificationCountEndpoint,
      queryParameters: {
        'user_id': userId, // @Query("user_id")
      },
    );
    return NotificationResponse.fromJson(response.data!);
  }

  // ---------------------------------------------------------------------------
  // Get notification list
  // ---------------------------------------------------------------------------

  /// Fetches the full notification list for the given user.
  ///
  /// Kotlin original:
  /// ```kotlin
  /// @GET("NotificationsController/notification_list")
  /// suspend fun getNotificationList(
  ///     @Query("user_id") user_id: String
  /// ): Response<NotificationResponse>
  /// ```
  ///
  /// [userId] – The logged-in user's ID.
  ///
  /// Returns [NotificationResponse] on success.
  /// Throws [DioException] on network / server errors.
  Future<NotificationResponse> getNotificationList({
    required String userId,
  }) async {
    final response = await _dio.get<Map<String, dynamic>>(
      _notificationListEndpoint,
      queryParameters: {
        'user_id': userId, // @Query("user_id")
      },
    );
    return NotificationResponse.fromJson(response.data!);
  }

  // ---------------------------------------------------------------------------
  // Get notification history
  // ---------------------------------------------------------------------------

  /// Fetches the notification history for the given user.
  ///
  /// Kotlin original:
  /// ```kotlin
  /// @GET("AppController/notifications_history")
  /// suspend fun getNotificHistory(
  ///     @Query("user_id") user_id: String
  /// ): Response<NotificationResponse>
  /// ```
  ///
  /// [userId] – The logged-in user's ID.
  ///
  /// Returns [NotificationResponse] on success.
  /// Throws [DioException] on network / server errors.
  Future<NotificationResponse> getNotificationHistory({
    required String userId,
  }) async {
    final response = await _dio.get<Map<String, dynamic>>(
      _notificationHistoryEndpoint,
      queryParameters: {
        'user_id': userId, // @Query("user_id")
      },
    );
    return NotificationResponse.fromJson(response.data!);
  }

  // ---------------------------------------------------------------------------
  // Mark notification as read
  // ---------------------------------------------------------------------------

  /// Marks a specific notification as read.
  ///
  /// Kotlin original:
  /// ```kotlin
  /// @GET("NotificationsController/mark_notification_as_read")
  /// suspend fun getNotificationRead(
  ///     @Query("user_id") user_id: String,
  ///     @Query("notification_id") notification_id: String,
  ///     @Query("sender_id") sender_id: String
  /// ): Response<NotificationResponse>
  /// ```
  ///
  /// [userId]         – The logged-in user's ID.
  /// [notificationId] – ID of the notification to mark as read.
  /// [senderId]       – Sender's user ID from [NotificationData.senderId].
  ///
  /// Returns [NotificationResponse] on success.
  /// Throws [DioException] on network / server errors.
  Future<NotificationResponse> markNotificationAsRead({
    required String userId,
    required String notificationId,
    required String senderId,
  }) async {
    final response = await _dio.get<Map<String, dynamic>>(
      _markNotificationReadEndpoint,
      queryParameters: {
        'user_id': userId,           // @Query("user_id")
        'notification_id': notificationId, // @Query("notification_id")
        'sender_id': senderId,       // @Query("sender_id")
      },
    );
    return NotificationResponse.fromJson(response.data!);
  }
}

@riverpod
NotificationRepository notificationRepository(NotificationRepositoryRef ref) {
  final dio = ref.watch(dioClientProvider);
  return NotificationRepository(dio);
}