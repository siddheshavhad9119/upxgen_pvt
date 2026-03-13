import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../data/repositories/notification_repository.dart';
import '../../data/models/notification_response.dart';

part 'notification_controller.g.dart';

/// State controller for all Notification-related API calls.
///
/// Covers:
///   - [fetchNotificationCount]   → GET NotificationsController/notifications_count
///   - [fetchNotificationList]    → GET NotificationsController/notification_list
///   - [fetchNotificationHistory] → GET AppController/notifications_history
///   - [markAsRead]               → GET NotificationsController/mark_notification_as_read
@riverpod
class NotificationController extends _$NotificationController {
  @override
  AsyncValue<NotificationResponse?> build() => const AsyncValue.data(null);

  // ---------------------------------------------------------------------------
  // Fetch notification count
  // ---------------------------------------------------------------------------

  /// Fetches the unread notification count for the given user.
  ///
  /// Usage in UI:
  /// ```dart
  /// await ref.read(notificationControllerProvider.notifier)
  ///     .fetchNotificationCount(userId: loginData.id);
  /// ```
  Future<void> fetchNotificationCount({
    required String userId,
  }) async {
    state = const AsyncValue.loading();

    state = await AsyncValue.guard(() async {
      final repo = ref.read(notificationRepositoryProvider);
      return await repo.getNotificationCount(userId: userId);
    });
  }

  // ---------------------------------------------------------------------------
  // Fetch notification list
  // ---------------------------------------------------------------------------

  /// Fetches the full notification list for the given user.
  ///
  /// Usage in UI:
  /// ```dart
  /// await ref.read(notificationControllerProvider.notifier)
  ///     .fetchNotificationList(userId: loginData.id);
  /// ```
  Future<void> fetchNotificationList({
    required String userId,
  }) async {
    state = const AsyncValue.loading();

    state = await AsyncValue.guard(() async {
      final repo = ref.read(notificationRepositoryProvider);
      return await repo.getNotificationList(userId: userId);
    });
  }

  // ---------------------------------------------------------------------------
  // Fetch notification history
  // ---------------------------------------------------------------------------

  /// Fetches the notification history for the given user.
  ///
  /// Usage in UI:
  /// ```dart
  /// await ref.read(notificationControllerProvider.notifier)
  ///     .fetchNotificationHistory(userId: loginData.id);
  /// ```
  Future<void> fetchNotificationHistory({
    required String userId,
  }) async {
    state = const AsyncValue.loading();

    state = await AsyncValue.guard(() async {
      final repo = ref.read(notificationRepositoryProvider);
      return await repo.getNotificationHistory(userId: userId);
    });
  }

  // ---------------------------------------------------------------------------
  // Mark notification as read
  // ---------------------------------------------------------------------------

  /// Marks a specific notification as read.
  ///
  /// Usage in UI:
  /// ```dart
  /// await ref.read(notificationControllerProvider.notifier).markAsRead(
  ///   userId: loginData.id,
  ///   notificationId: notification.id,
  ///   senderId: notification.senderId,
  /// );
  /// ```
  Future<void> markAsRead({
    required String userId,
    required String notificationId,
    required String senderId,
  }) async {
    state = const AsyncValue.loading();

    state = await AsyncValue.guard(() async {
      final repo = ref.read(notificationRepositoryProvider);
      return await repo.markNotificationAsRead(
        userId: userId,
        notificationId: notificationId,
        senderId: senderId,
      );
    });
  }
}