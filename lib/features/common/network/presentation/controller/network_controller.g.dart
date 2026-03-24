// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'network_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$networkListControllerHash() =>
    r'a792f987e7be072e13e5b0c4963b10b96c33a445';

/// State controller for Network read/fetch APIs.
///
/// Covers:
///   - [fetchNetworkConnection]  → GET SocialGraphController/new_connection_list
///   - [fetchMyConnection]       → GET SocialGraphController/new_my_connection_list
///   - [fetchSendRequestList]    → GET SocialGraphController/new_get_send_request_list
///   - [fetchInvitationList]     → GET SocialGraphController/new_invitation_list
///   - [fetchCancelRequest]      → GET SocialGraphController/new_cancel_connection_request
///   - [fetchRemoveConnection]   → GET SocialGraphController/new_remove_user
///
/// Copied from [NetworkListController].
@ProviderFor(NetworkListController)
final networkListControllerProvider =
    AutoDisposeNotifierProvider<
      NetworkListController,
      AsyncValue<NetworkResponse?>
    >.internal(
      NetworkListController.new,
      name: r'networkListControllerProvider',
      debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
          ? null
          : _$networkListControllerHash,
      dependencies: null,
      allTransitiveDependencies: null,
    );

typedef _$NetworkListController =
    AutoDisposeNotifier<AsyncValue<NetworkResponse?>>;
String _$networkActionControllerHash() =>
    r'e08710e6fb704783bc161eee00a8844b4d315471';

/// State controller for Network action POST APIs.
///
/// Covers:
///   - [sendRequest]       → POST SocialGraphController/new_send_request       (@FormUrlEncoded)
///   - [acceptRequest]     → POST SocialGraphController/new_accept_request     (@FormUrlEncoded)
///   - [rejectRequest]     → POST SocialGraphController/new_reject_request     (@FormUrlEncoded)
///   - [connectionDetails] → POST SocialGraphController/connection_list_details (@FormUrlEncoded)
///   - [blockConnection]   → POST SocialGraphController/new_user_block         (@FormUrlEncoded)
///
/// Copied from [NetworkActionController].
@ProviderFor(NetworkActionController)
final networkActionControllerProvider =
    AutoDisposeNotifierProvider<
      NetworkActionController,
      AsyncValue<NetworkResponse?>
    >.internal(
      NetworkActionController.new,
      name: r'networkActionControllerProvider',
      debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
          ? null
          : _$networkActionControllerHash,
      dependencies: null,
      allTransitiveDependencies: null,
    );

typedef _$NetworkActionController =
    AutoDisposeNotifier<AsyncValue<NetworkResponse?>>;
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member, deprecated_member_use_from_same_package
