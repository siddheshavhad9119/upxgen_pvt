import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:upxgen/core/encryption/AES_util.dart';
import 'package:upxgen/features/authentication/login/data/login_repository/login_repository.dart';
import 'package:upxgen/features/common/network/data/models/network_response.dart';
import 'package:upxgen/features/common/network/data/repository/network_repository.dart';

part 'network_controller.g.dart';

// ── Decrypt helpers ───────────────────────────────────────────────────────────

NetworkData _dec(NetworkData d, String key, String iv) {
  String s(String v) {
    if (v.isEmpty) return '';
    try {
      return AESUtil.decrypt(base64Encrypted: v, base64Key: key, base64Iv: iv);
    } catch (_) {
      return v;
    }
  }

  return d.copyWith(
    name: s(d.name),
    profile_image: s(d.profile_image),
    designation: s(d.designation),
    connected_user_designation: s(d.connected_user_designation),
    email: s(d.email),
    address: s(d.address),
    college_name: s(d.college_name),
    emp_company_name: s(d.emp_company_name),
    skill: s(d.skill),
    company_name: s(d.company_name),
    connected_user_company_name: s(d.connected_user_company_name),
    request_status: s(d.request_status),
    network_connection_id: s(d.network_connection_id),
    network_id: s(d.network_id),
    connected_user_id: s(d.connected_user_id),
    connected_user_name: s(d.connected_user_name),
    block_status: s(d.block_status),
    connected_user_profile_image: s(d.connected_user_profile_image),
  );
}

NetworkResponse? _decryptAll(NetworkResponse? r, String key, String iv) {
  if (r == null) return null;
  return r.copyWith(data: r.data.map((d) => _dec(d, key, iv)).toList());
}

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
    state = await AsyncValue.guard(() async {
      final r = await ref
          .read(networkRepositoryProvider)
          .getNetworkConnection(
            key: keyData.key,
            iv: keyData.iv,
            userId: userId,
            keyword: keyword,
          );
      return _decryptAll(r, keyData.key, keyData.iv);
    });
  }

  Future<void> fetchMyConnection({
    required String userId,
    required String keyword,
  }) async {
    state = const AsyncValue.loading();
    final keyData = await ref.read(loginRepositoryProvider).getEncryptionKey();
    state = await AsyncValue.guard(() async {
      final r = await ref
          .read(networkRepositoryProvider)
          .getMyConnection(
            key: keyData.key,
            iv: keyData.iv,
            userId: userId,
            keyword: keyword,
          );
      return _decryptAll(r, keyData.key, keyData.iv);
    });
  }

  Future<void> fetchSendRequestList({required String userId}) async {
    state = const AsyncValue.loading();
    final keyData = await ref.read(loginRepositoryProvider).getEncryptionKey();
    state = await AsyncValue.guard(() async {
      final r = await ref
          .read(networkRepositoryProvider)
          .getSendRequestList(key: keyData.key, iv: keyData.iv, userId: userId);
      return _decryptAll(r, keyData.key, keyData.iv);
    });
  }

  Future<void> fetchInvitationList({required String userId}) async {
    state = const AsyncValue.loading();
    final keyData = await ref.read(loginRepositoryProvider).getEncryptionKey();
    state = await AsyncValue.guard(() async {
      final r = await ref
          .read(networkRepositoryProvider)
          .invitationList(key: keyData.key, iv: keyData.iv, userId: userId);
      return _decryptAll(r, keyData.key, keyData.iv);
    });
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
            userId: userId,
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
            userId: userId,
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
            senderId: senderId,
            receiverId: receiverId,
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
            networkId: networkId,
            receiverId: receiverId,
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
            networkId: networkId,
            receiverId: receiverId,
          ),
    );
  }

  Future<void> connectionDetails({
    required String token,
    required String userId,
    required String networkId,
  }) async {
    state = const AsyncValue.loading();
    final keyData = await ref.read(loginRepositoryProvider).getEncryptionKey();
    state = await AsyncValue.guard(
      () => ref
          .read(networkRepositoryProvider)
          .connectionDetails(
            token: token,
            key: keyData.key,
            iv: keyData.iv,
            userId: userId,
            networkId: networkId,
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
            userId: userId,
            blockId: blockId,
            action: action,
          ),
    );
  }
}
