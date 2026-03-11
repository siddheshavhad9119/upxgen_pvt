// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'chat_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$chatHistoryControllerHash() =>
    r'6bce240fdd62947d06c010c4d56f875589fb8eb3';

/// See also [ChatHistoryController].
@ProviderFor(ChatHistoryController)
final chatHistoryControllerProvider =
    AutoDisposeAsyncNotifierProvider<
      ChatHistoryController,
      List<ChatItem>
    >.internal(
      ChatHistoryController.new,
      name: r'chatHistoryControllerProvider',
      debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
          ? null
          : _$chatHistoryControllerHash,
      dependencies: null,
      allTransitiveDependencies: null,
    );

typedef _$ChatHistoryController = AutoDisposeAsyncNotifier<List<ChatItem>>;
String _$markReadControllerHash() =>
    r'8049d91ead3d4b2d960376b1b5d1a2a0dcb5b0f1';

/// See also [MarkReadController].
@ProviderFor(MarkReadController)
final markReadControllerProvider =
    AutoDisposeAsyncNotifierProvider<MarkReadController, void>.internal(
      MarkReadController.new,
      name: r'markReadControllerProvider',
      debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
          ? null
          : _$markReadControllerHash,
      dependencies: null,
      allTransitiveDependencies: null,
    );

typedef _$MarkReadController = AutoDisposeAsyncNotifier<void>;
String _$deleteMessagesControllerHash() =>
    r'ce5d33762cb7fad5baa40b111f29b268cd3f816a';

/// See also [DeleteMessagesController].
@ProviderFor(DeleteMessagesController)
final deleteMessagesControllerProvider =
    AutoDisposeAsyncNotifierProvider<DeleteMessagesController, void>.internal(
      DeleteMessagesController.new,
      name: r'deleteMessagesControllerProvider',
      debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
          ? null
          : _$deleteMessagesControllerHash,
      dependencies: null,
      allTransitiveDependencies: null,
    );

typedef _$DeleteMessagesController = AutoDisposeAsyncNotifier<void>;
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member, deprecated_member_use_from_same_package
