import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:upxgen/features/common/network/data/models/network_response.dart';
import 'package:upxgen/features/common/network/data/repository/network_repository.dart';

part 'network_controller.g.dart';

// =============================================================================
// NetworkListController — GET read endpoints
// =============================================================================

/// State controller for Network read/fetch APIs.
///
/// Covers:
///   - [fetchNetworkConnection]  → GET SocialGraphController/new_connection_list
///   - [fetchMyConnection]       → GET SocialGraphController/new_my_connection_list
///   - [fetchSendRequestList]    → GET SocialGraphController/new_get_send_request_list
///   - [fetchInvitationList]     → GET SocialGraphController/new_invitation_list
///   - [fetchCancelRequest]      → GET SocialGraphController/new_cancel_connection_request
///   - [fetchRemoveConnection]   → GET SocialGraphController/new_remove_user
@riverpod
class NetworkListController extends _$NetworkListController {
  @override
  AsyncValue<NetworkResponse?> build() => const AsyncValue.data(null);

  /// Usage in UI:
  /// ```dart
  /// await ref.read(networkListControllerProvider.notifier).fetchNetworkConnection(
  ///   key: encryptionKey,
  ///   iv: encryptionIv,
  ///   userId: loginData.id,
  ///   keyword: '',
  /// );
  /// ```
  Future<void> fetchNetworkConnection({
    required String key,
    required String iv,
    required String userId,
    required String keyword,
  }) async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(
          () => ref.read(networkRepositoryProvider).getNetworkConnection(
        key: key,
        iv: iv,
        userId: userId,
        keyword: keyword,
      ),
    );
  }

  /// Usage in UI:
  /// ```dart
  /// await ref.read(networkListControllerProvider.notifier).fetchMyConnection(
  ///   key: encryptionKey,
  ///   iv: encryptionIv,
  ///   userId: loginData.id,
  ///   keyword: '',
  /// );
  /// ```
  Future<void> fetchMyConnection({
    required String key,
    required String iv,
    required String userId,
    required String keyword,
  }) async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(
          () => ref.read(networkRepositoryProvider).getMyConnection(
        key: key,
        iv: iv,
        userId: userId,
        keyword: keyword,
      ),
    );
  }

  /// Usage in UI:
  /// ```dart
  /// await ref.read(networkListControllerProvider.notifier).fetchSendRequestList(
  ///   key: encryptionKey,
  ///   iv: encryptionIv,
  ///   userId: loginData.id,
  /// );
  /// ```
  Future<void> fetchSendRequestList({
    required String key,
    required String iv,
    required String userId,
  }) async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(
          () => ref.read(networkRepositoryProvider).getSendRequestList(
        key: key,
        iv: iv,
        userId: userId,
      ),
    );
  }

  /// Usage in UI:
  /// ```dart
  /// await ref.read(networkListControllerProvider.notifier).fetchInvitationList(
  ///   key: encryptionKey,
  ///   iv: encryptionIv,
  ///   userId: loginData.id,
  /// );
  /// ```
  Future<void> fetchInvitationList({
    required String key,
    required String iv,
    required String userId,
  }) async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(
          () => ref.read(networkRepositoryProvider).invitationList(
        key: key,
        iv: iv,
        userId: userId,
      ),
    );
  }

  /// Usage in UI:
  /// ```dart
  /// await ref.read(networkListControllerProvider.notifier).fetchCancelRequest(
  ///   key: encryptionKey,
  ///   iv: encryptionIv,
  ///   userId: loginData.id,
  ///   networkId: '5',
  /// );
  /// ```
  Future<void> fetchCancelRequest({
    required String key,
    required String iv,
    required String userId,
    required String networkId,
  }) async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(
          () => ref.read(networkRepositoryProvider).cancelRequest(
        key: key,
        iv: iv,
        userId: userId,
        networkId: networkId,
      ),
    );
  }

  /// Usage in UI:
  /// ```dart
  /// await ref.read(networkListControllerProvider.notifier).fetchRemoveConnection(
  ///   key: encryptionKey,
  ///   iv: encryptionIv,
  ///   networkId: '5',
  ///   userId: loginData.id,
  /// );
  /// ```
  Future<void> fetchRemoveConnection({
    required String key,
    required String iv,
    required String networkId,
    required String userId,
  }) async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(
          () => ref.read(networkRepositoryProvider).removeConnection(
        key: key,
        iv: iv,
        networkId: networkId,
        userId: userId,
      ),
    );
  }
}

// =============================================================================
// NetworkActionController — POST action endpoints
// =============================================================================

/// State controller for Network action POST APIs.
///
/// Covers:
///   - [sendRequest]       → POST SocialGraphController/new_send_request       (@FormUrlEncoded)
///   - [acceptRequest]     → POST SocialGraphController/new_accept_request     (@FormUrlEncoded)
///   - [rejectRequest]     → POST SocialGraphController/new_reject_request     (@FormUrlEncoded)
///   - [connectionDetails] → POST SocialGraphController/connection_list_details (@FormUrlEncoded)
///   - [blockConnection]   → POST SocialGraphController/new_user_block         (@FormUrlEncoded)
@riverpod
class NetworkActionController extends _$NetworkActionController {
  @override
  AsyncValue<NetworkResponse?> build() => const AsyncValue.data(null);

  /// Usage in UI:
  /// ```dart
  /// await ref.read(networkActionControllerProvider.notifier).sendRequest(
  ///   token: loginData.token,
  ///   key: encryptionKey,
  ///   iv: encryptionIv,
  ///   senderId: loginData.id,
  ///   receiverId: '42',
  /// );
  /// ```
  Future<void> sendRequest({
    required String token,
    required String key,
    required String iv,
    required String senderId,
    required String receiverId,
  }) async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(
          () => ref.read(networkRepositoryProvider).sendRequest(
        token: token,
        key: key,
        iv: iv,
        senderId: senderId,
        receiverId: receiverId,
      ),
    );
  }

  /// Usage in UI:
  /// ```dart
  /// await ref.read(networkActionControllerProvider.notifier).acceptRequest(
  ///   token: loginData.token,
  ///   key: encryptionKey,
  ///   iv: encryptionIv,
  ///   networkId: '5',
  ///   receiverId: loginData.id,
  /// );
  /// ```
  Future<void> acceptRequest({
    required String token,
    required String key,
    required String iv,
    required String networkId,
    required String receiverId,
  }) async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(
          () => ref.read(networkRepositoryProvider).acceptRequest(
        token: token,
        key: key,
        iv: iv,
        networkId: networkId,
        receiverId: receiverId,
      ),
    );
  }

  /// Usage in UI:
  /// ```dart
  /// await ref.read(networkActionControllerProvider.notifier).rejectRequest(
  ///   token: loginData.token,
  ///   key: encryptionKey,
  ///   iv: encryptionIv,
  ///   networkId: '5',
  ///   receiverId: loginData.id,
  /// );
  /// ```
  Future<void> rejectRequest({
    required String token,
    required String key,
    required String iv,
    required String networkId,
    required String receiverId,
  }) async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(
          () => ref.read(networkRepositoryProvider).rejectRequest(
        token: token,
        key: key,
        iv: iv,
        networkId: networkId,
        receiverId: receiverId,
      ),
    );
  }

  /// Usage in UI:
  /// ```dart
  /// await ref.read(networkActionControllerProvider.notifier).connectionDetails(
  ///   token: loginData.token,
  ///   userId: loginData.id,
  ///   networkId: '5',
  /// );
  /// ```
  Future<void> connectionDetails({
    required String token,
    required String userId,
    required String networkId,
  }) async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(
          () => ref.read(networkRepositoryProvider).connectionDetails(
        token: token,
        userId: userId,
        networkId: networkId,
      ),
    );
  }

  /// Usage in UI:
  /// ```dart
  /// await ref.read(networkActionControllerProvider.notifier).blockConnection(
  ///   key: encryptionKey,
  ///   iv: encryptionIv,
  ///   userId: loginData.id,
  ///   blockId: '42',
  ///   action: 'block', // or 'unblock'
  /// );
  /// ```
  Future<void> blockConnection({
    required String key,
    required String iv,
    required String userId,
    required String blockId,
    required String action,
  }) async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(
          () => ref.read(networkRepositoryProvider).blockConnection(
        key: key,
        iv: iv,
        userId: userId,
        blockId: blockId,
        action: action,
      ),
    );
  }
}