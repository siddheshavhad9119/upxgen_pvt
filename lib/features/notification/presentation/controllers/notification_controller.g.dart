// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'notification_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$notificationControllerHash() =>
    r'ce0cb232972ae2531f4aec41172baa190b69c834';

/// State controller for all Notification-related API calls.
///
/// Covers:
///   - [fetchNotificationCount]   → GET NotificationsController/notifications_count
///   - [fetchNotificationList]    → GET NotificationsController/notification_list
///   - [fetchNotificationHistory] → GET AppController/notifications_history
///   - [markAsRead]               → GET NotificationsController/mark_notification_as_read
///
/// Copied from [NotificationController].
@ProviderFor(NotificationController)
final notificationControllerProvider =
    AutoDisposeNotifierProvider<
      NotificationController,
      AsyncValue<NotificationResponse?>
    >.internal(
      NotificationController.new,
      name: r'notificationControllerProvider',
      debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
          ? null
          : _$notificationControllerHash,
      dependencies: null,
      allTransitiveDependencies: null,
    );

typedef _$NotificationController =
    AutoDisposeNotifier<AsyncValue<NotificationResponse?>>;
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member, deprecated_member_use_from_same_package
