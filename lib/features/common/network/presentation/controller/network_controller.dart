import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:upxgen/features/authentication/login/data/login_repository/login_repository.dart';
import 'package:upxgen/features/common/network/data/models/network_response.dart';
import 'package:upxgen/features/common/network/data/repository/network_repository.dart';

part 'network_controller.g.dart';

// =============================================================================
// NetworkListController — GET read endpoints
// =============================================================================

@riverpod
class NetworkListController extends _$NetworkListController {
  @override
  AsyncValue<NetworkResponse?> build() => const AsyncValue.data(null);

  Future<void> fetchNetworkConnection({
    required String userId,
    required String keyword,
  }) async {
    state = const AsyncValue.loading();
    final keyData = await ref.read(loginRepositoryProvider).getEncryptionKey();
    state = await AsyncValue.guard(
      () => ref
          .read(networkRepositoryProvider)
          .getNetworkConnection(
            key: keyData.key,
            iv: keyData.iv,
            userId: userId, // ✅ plain — repository encrypts internally
            keyword: keyword,
          ),
    );
  }

  Future<void> fetchMyConnection({
    required String userId,
    required String keyword,
  }) async {
    state = const AsyncValue.loading();
    final keyData = await ref.read(loginRepositoryProvider).getEncryptionKey();
    state = await AsyncValue.guard(
      () => ref
          .read(networkRepositoryProvider)
          .getMyConnection(
            key: keyData.key,
            iv: keyData.iv,
            userId: userId, // ✅ plain — repository encrypts internally
            keyword: keyword,
          ),
    );
  }

  Future<void> fetchSendRequestList({required String userId}) async {
    state = const AsyncValue.loading();
    final keyData = await ref.read(loginRepositoryProvider).getEncryptionKey();
    state = await AsyncValue.guard(
      () => ref
          .read(networkRepositoryProvider)
          .getSendRequestList(
            key: keyData.key,
            iv: keyData.iv,
            userId: userId, // ✅ plain — repository encrypts internally
          ),
    );
  }

  Future<void> fetchInvitationList({required String userId}) async {
    state = const AsyncValue.loading();
    final keyData = await ref.read(loginRepositoryProvider).getEncryptionKey();
    state = await AsyncValue.guard(
      () => ref
          .read(networkRepositoryProvider)
          .invitationList(
            key: keyData.key,
            iv: keyData.iv,
            userId: userId, // ✅ plain — repository encrypts internally
          ),
    );
  }

  Future<void> fetchCancelRequest({
    required String userId,
    required String networkId,
  }) async {
    state = const AsyncValue.loading();
    final keyData = await ref.read(loginRepositoryProvider).getEncryptionKey();
    state = await AsyncValue.guard(
      () => ref
          .read(networkRepositoryProvider)
          .cancelRequest(
            key: keyData.key,
            iv: keyData.iv,
            userId: userId, // ✅ fixed: was `encryptedUserId`, now `userId`
            networkId: networkId,
          ),
    );
  }

  Future<void> fetchRemoveConnection({
    required String networkId,
    required String userId,
  }) async {
    state = const AsyncValue.loading();
    final keyData = await ref.read(loginRepositoryProvider).getEncryptionKey();
    state = await AsyncValue.guard(
      () => ref
          .read(networkRepositoryProvider)
          .removeConnection(
            key: keyData.key,
            iv: keyData.iv,
            networkId: networkId,
            userId: userId, // ✅ plain — repository encrypts internally
          ),
    );
  }
}

// =============================================================================
// NetworkActionController — POST action endpoints
// =============================================================================

@riverpod
class NetworkActionController extends _$NetworkActionController {
  @override
  AsyncValue<NetworkResponse?> build() => const AsyncValue.data(null);

  Future<void> sendRequest({
    required String token,
    required String senderId,
    required String receiverId,
  }) async {
    state = const AsyncValue.loading();
    final keyData = await ref.read(loginRepositoryProvider).getEncryptionKey();
    state = await AsyncValue.guard(
      () => ref
          .read(networkRepositoryProvider)
          .sendRequest(
            token: token,
            key: keyData.key,
            iv: keyData.iv,
            senderId: senderId, // ✅ plain — repository encrypts internally
            receiverId: receiverId, // ✅ plain — repository encrypts internally
          ),
    );
  }

  Future<void> acceptRequest({
    required String token,
    required String networkId,
    required String receiverId,
  }) async {
    state = const AsyncValue.loading();
    final keyData = await ref.read(loginRepositoryProvider).getEncryptionKey();
    state = await AsyncValue.guard(
      () => ref
          .read(networkRepositoryProvider)
          .acceptRequest(
            token: token,
            key: keyData.key,
            iv: keyData.iv,
            networkId: networkId, // ✅ plain — repository encrypts internally
            receiverId: receiverId, // ✅ plain — repository encrypts internally
          ),
    );
  }

  Future<void> rejectRequest({
    required String token,
    required String networkId,
    required String receiverId,
  }) async {
    state = const AsyncValue.loading();
    final keyData = await ref.read(loginRepositoryProvider).getEncryptionKey();
    state = await AsyncValue.guard(
      () => ref
          .read(networkRepositoryProvider)
          .rejectRequest(
            token: token,
            key: keyData.key,
            iv: keyData.iv,
            networkId: networkId, // ✅ plain — repository encrypts internally
            receiverId: receiverId, // ✅ plain — repository encrypts internally
          ),
    );
  }

  Future<void> connectionDetails({
    required String token,
    required String userId,
    required String networkId,
  }) async {
    state = const AsyncValue.loading();
    final keyData = await ref
        .read(loginRepositoryProvider)
        .getEncryptionKey(); // ✅ fixed: now fetches key/iv
    state = await AsyncValue.guard(
      () => ref
          .read(networkRepositoryProvider)
          .connectionDetails(
            token: token,
            key: keyData.key, // ✅ fixed: was missing key
            iv: keyData.iv, // ✅ fixed: was missing iv
            userId: userId, // ✅ plain — repository encrypts internally
            networkId: networkId, // ✅ plain — repository encrypts internally
          ),
    );
  }

  Future<void> blockConnection({
    required String userId,
    required String blockId,
    required String action,
  }) async {
    state = const AsyncValue.loading();
    final keyData = await ref.read(loginRepositoryProvider).getEncryptionKey();
    state = await AsyncValue.guard(
      () => ref
          .read(networkRepositoryProvider)
          .blockConnection(
            key: keyData.key,
            iv: keyData.iv,
            userId: userId, // ✅ plain — repository encrypts internally
            blockId: blockId, // ✅ plain — repository encrypts internally
            action: action, // stays plain text
          ),
    );
  }
}
