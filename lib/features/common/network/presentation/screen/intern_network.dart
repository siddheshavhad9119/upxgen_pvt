// lib/features/common/network/presentation/screen/intern_network.dart

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:upxgen/core/constants/assets.dart';
import 'package:upxgen/core/local/app_prefs.dart';
import 'package:upxgen/core/theme/app_theme.dart';
import 'package:upxgen/core/encryption/AES_util.dart';
import 'package:upxgen/features/authentication/login/data/login_repository/login_repository.dart';
import 'package:upxgen/features/common/chat/presentation/chat.dart';
import 'package:upxgen/features/common/network/data/models/network_response.dart';
import 'package:upxgen/features/common/network/data/repository/network_repository.dart';
import 'package:upxgen/features/common/network/presentation/controller/network_controller.dart';
import 'package:upxgen/widgets/AppShell/appshell.dart';

// ── Decryption helpers ────────────────────────────────────────────────────────

NetworkData _decryptNetworkData(NetworkData d, String key, String iv) {
  String dec(String v) {
    if (v.isEmpty) return '';
    try {
      return AESUtil.decrypt(base64Encrypted: v, base64Key: key, base64Iv: iv);
    } catch (_) {
      return v;
    }
  }

  return d.copyWith(
    name: dec(d.name),
    profile_image: dec(d.profile_image),
    designation: dec(d.designation),
    connected_user_designation: dec(d.connected_user_designation),
    email: dec(d.email),
    address: dec(d.address),
    college_name: dec(d.college_name),
    emp_company_name: dec(d.emp_company_name),
    skill: dec(d.skill),
    company_name: dec(d.company_name),
    connected_user_company_name: dec(d.connected_user_company_name),
    request_status: dec(d.request_status),
    network_connection_id: dec(d.network_connection_id),
    network_id: dec(d.network_id),
    connected_user_id: dec(d.connected_user_id),
    connected_user_name: dec(d.connected_user_name),
    block_status: dec(d.block_status),
    connected_user_profile_image: dec(d.connected_user_profile_image),
  );
}

NetworkResponse _decryptResponse(NetworkResponse r, String key, String iv) {
  return r.copyWith(
    data: r.data.map((d) => _decryptNetworkData(d, key, iv)).toList(),
  );
}

// ── Sent-requests provider ────────────────────────────────────────────────────

final networkSentControllerProvider =
    AutoDisposeNotifierProvider<
      NetworkSentController,
      AsyncValue<NetworkResponse?>
    >(NetworkSentController.new);

class NetworkSentController
    extends AutoDisposeNotifier<AsyncValue<NetworkResponse?>> {
  @override
  AsyncValue<NetworkResponse?> build() => const AsyncValue.data(null);

  Future<void> fetchSendRequestList({required String userId}) async {
    state = const AsyncValue.loading();
    final keyData = await ref.read(loginRepositoryProvider).getEncryptionKey();
    state = await AsyncValue.guard(() async {
      final r = await ref
          .read(networkRepositoryProvider)
          .getSendRequestList(key: keyData.key, iv: keyData.iv, userId: userId);
      return r == null ? null : _decryptResponse(r, keyData.key, keyData.iv);
    });
  }

  Future<void> cancelRequest({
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
}

// ══════════════════════════════════════════════════════════════════════════════
// ROOT PAGE
// ══════════════════════════════════════════════════════════════════════════════

class NetworkPage extends ConsumerStatefulWidget {
  const NetworkPage({super.key});

  @override
  ConsumerState<NetworkPage> createState() => _NetworkPageState();
}

class _NetworkPageState extends ConsumerState<NetworkPage> {
  int _view = 0;

  void _goTo(int v) => setState(() => _view = v);
  void _goHome() => setState(() => _view = 0);

  @override
  Widget build(BuildContext context) {
    switch (_view) {
      case 1:
        return _ConnectionsView(
          onNetworkIconTap: _goHome,
          onInvitationTap: () => _goTo(2),
        );
      case 2:
        return _InvitationView(onChatIconTap: _goHome);
      default:
        return _FriendsView(
          onNetworkIconTap: () => _goTo(1),
          onChatIconTap: () => _goTo(2),
        );
    }
  }
}

// ══════════════════════════════════════════════════════════════════════════════
// VIEW 0 — FRIENDS / MY MENTOR
// ══════════════════════════════════════════════════════════════════════════════

class _FriendsView extends ConsumerStatefulWidget {
  final VoidCallback onNetworkIconTap;
  final VoidCallback onChatIconTap;
  const _FriendsView({
    required this.onNetworkIconTap,
    required this.onChatIconTap,
  });

  @override
  ConsumerState<_FriendsView> createState() => _FriendsViewState();
}

class _FriendsViewState extends ConsumerState<_FriendsView>
    with SingleTickerProviderStateMixin {
  late final TabController _tab;

  @override
  void initState() {
    super.initState();
    _tab = TabController(length: 2, vsync: this);
    _tab.addListener(() => setState(() {}));
    WidgetsBinding.instance.addPostFrameCallback((_) => _load());
  }

  @override
  void dispose() {
    _tab.dispose();
    super.dispose();
  }

  void _load() {
    final p = AppPrefs.instance;
    ref
        .read(networkListControllerProvider.notifier)
        .fetchMyConnection(userId: p.userId, keyword: '');
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(networkListControllerProvider);

    return Column(
      children: [
        _AppBar(
          title: 'Network',
          trailing: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              _IconBtn(
                asset: AppAssets.networkBlue,
                onTap: widget.onNetworkIconTap,
              ),
              const SizedBox(width: 16),
              _IconBtn(asset: AppAssets.chat, onTap: widget.onChatIconTap),
            ],
          ),
        ),
        _TabBar(ctrl: _tab, labels: const ['FRIENDS', 'MY MENTOR']),
        Expanded(
          child: TabBarView(
            controller: _tab,
            children: [
              _AsyncBody(
                state: state,
                onRetry: _load,
                onRefresh: _load,
                builder: (items) => ListView.separated(
                  physics: const BouncingScrollPhysics(),
                  padding: const EdgeInsets.symmetric(vertical: 8),
                  itemCount: items.length,
                  separatorBuilder: (_, __) => Divider(
                    height: 1,
                    color: context.colorScheme.outlineVariant,
                    indent: 76,
                  ),
                  itemBuilder: (_, i) => _FriendRow(data: items[i]),
                ),
              ),
              const _EmptyState(),
            ],
          ),
        ),
      ],
    );
  }
}

// ── Friend row ────────────────────────────────────────────────────────────────

class _FriendRow extends StatelessWidget {
  final NetworkData data;
  const _FriendRow({required this.data});

  @override
  Widget build(BuildContext context) {
    final d = data;
    final scheme = context.colorScheme;
    final name = d.connected_user_name.isNotEmpty
        ? d.connected_user_name
        : d.name;
    final designation = d.connected_user_designation.isNotEmpty
        ? d.connected_user_designation
        : d.designation;
    final company = d.connected_user_company_name.isNotEmpty
        ? d.connected_user_company_name
        : d.company_name;
    final profileUrl = d.profile_image.isNotEmpty
        ? d.profile_image
        : d.connected_user_profile_image.isNotEmpty
        ? d.connected_user_profile_image
        : null;

    return ListTile(
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      leading: _Avatar(url: profileUrl, radius: 26),
      title: Text(
        name,
        overflow: TextOverflow.ellipsis,
        style: context.textTheme.labelLarge?.copyWith(
          fontWeight: FontWeight.bold,
        ),
      ),
      subtitle: designation.isNotEmpty
          ? Text(designation, style: context.textTheme.bodySmall)
          : null,
      trailing: company.isNotEmpty
          ? Text(
              company,
              style: context.textTheme.bodySmall?.copyWith(
                color: scheme.onBackground.withOpacity(0.5),
              ),
              overflow: TextOverflow.ellipsis,
            )
          : null,
      onTap: () => Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => ChatScreen(
            receiverId: d.connected_user_id.isNotEmpty
                ? d.connected_user_id
                : d.id,
            receiverName: name,
            receiverImage: profileUrl ?? '',
            currentUserId: AppPrefs.instance.userId,
          ),
        ),
      ),
    );
  }
}

// ══════════════════════════════════════════════════════════════════════════════
// VIEW 1 — CONNECTIONS GRID
// ══════════════════════════════════════════════════════════════════════════════

class _ConnectionsView extends ConsumerStatefulWidget {
  final VoidCallback onNetworkIconTap;
  final VoidCallback onInvitationTap;
  const _ConnectionsView({
    required this.onNetworkIconTap,
    required this.onInvitationTap,
  });

  @override
  ConsumerState<_ConnectionsView> createState() => _ConnectionsViewState();
}

class _ConnectionsViewState extends ConsumerState<_ConnectionsView> {
  final _searchCtrl = TextEditingController();
  String _keyword = '';

  @override
  void initState() {
    super.initState();
    _searchCtrl.addListener(_onSearch);
    WidgetsBinding.instance.addPostFrameCallback((_) => _load());
  }

  @override
  void dispose() {
    _searchCtrl.removeListener(_onSearch);
    _searchCtrl.dispose();
    super.dispose();
  }

  void _onSearch() {
    if (_searchCtrl.text == _keyword) return;
    _keyword = _searchCtrl.text;
    _load();
  }

  void _load() {
    final p = AppPrefs.instance;
    ref
        .read(networkListControllerProvider.notifier)
        .fetchNetworkConnection(userId: p.userId, keyword: _keyword);
  }

  void _sendRequest(NetworkData d) {
    final p = AppPrefs.instance;
    final receiverId = d.connected_user_id.isNotEmpty
        ? d.connected_user_id
        : d.id;
    ref
        .read(networkActionControllerProvider.notifier)
        .sendRequest(
          token: p.token,
          senderId: p.userId,
          receiverId: receiverId,
        );
  }

  @override
  Widget build(BuildContext context) {
    final listState = ref.watch(networkListControllerProvider);
    final actionState = ref.watch(networkActionControllerProvider);

    ref.listen<AsyncValue<NetworkResponse?>>(
      networkActionControllerProvider,
      (_, next) => _handleActionResult(next),
    );

    return Column(
      children: [
        _AppBar(
          title: 'Connections',
          trailing: _IconBtn(
            asset: AppAssets.networkBlue,
            onTap: widget.onNetworkIconTap,
          ),
        ),
        _SearchBar(ctrl: _searchCtrl),
        GestureDetector(
          onTap: widget.onInvitationTap,
          child: Container(
            width: double.infinity,
            color: const Color(0xFFE8EAF6),
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
            child: Row(
              children: [
                Text(
                  'Incoming Invitations',
                  style: context.textTheme.titleSmall?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const Spacer(),
                const Icon(Icons.arrow_forward, size: 20),
              ],
            ),
          ),
        ),
        Expanded(
          child: _AsyncBody(
            state: listState,
            onRetry: _load,
            onRefresh: _load,
            builder: (items) => GridView.builder(
              padding: const EdgeInsets.all(12),
              physics: const BouncingScrollPhysics(),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                mainAxisSpacing: 12,
                crossAxisSpacing: 12,
                childAspectRatio: 0.75,
              ),
              itemCount: items.length,
              itemBuilder: (_, i) => _ConnectionCard(
                data: items[i],
                isActionLoading: actionState.isLoading,
                onConnect: () => _sendRequest(items[i]),
              ),
            ),
          ),
        ),
      ],
    );
  }

  void _handleActionResult(AsyncValue<NetworkResponse?> state) {
    state.whenOrNull(
      data: (r) {
        if (r == null) return;
        _showSnack(r.message.isNotEmpty ? r.message : 'Request sent!');
        if (r.status == '1') _load();
      },
      error: (e, _) => _showSnack('Error: $e', isError: true),
    );
  }

  void _showSnack(String msg, {bool isError = false}) {
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(msg),
        backgroundColor: isError ? Colors.red.shade700 : null,
      ),
    );
  }
}

// ── Connection card ───────────────────────────────────────────────────────────

class _ConnectionCard extends StatelessWidget {
  final NetworkData data;
  final bool isActionLoading;
  final VoidCallback onConnect;
  const _ConnectionCard({
    required this.data,
    required this.isActionLoading,
    required this.onConnect,
  });

  @override
  Widget build(BuildContext context) {
    final scheme = context.colorScheme;
    final d = data;
    final name = d.connected_user_name.isNotEmpty
        ? d.connected_user_name
        : d.name;
    final designation = d.connected_user_designation.isNotEmpty
        ? d.connected_user_designation
        : d.designation;
    final profileUrl = d.profile_image.isNotEmpty
        ? d.profile_image
        : d.connected_user_profile_image.isNotEmpty
        ? d.connected_user_profile_image
        : null;
    final isConnected = d.request_status == 'connected';
    final isPending = d.request_status == 'pending';

    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFFF0F2FF),
        borderRadius: BorderRadius.circular(16),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 12),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          _Avatar(url: profileUrl, radius: 34, iconColor: Colors.white),
          Text(
            name,
            textAlign: TextAlign.center,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: context.textTheme.labelMedium?.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ),
          if (designation.isNotEmpty)
            Text(
              designation,
              textAlign: TextAlign.center,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: context.textTheme.bodySmall?.copyWith(
                color: scheme.onSurface.withOpacity(0.55),
              ),
            ),
          GestureDetector(
            onTap: (isActionLoading || isConnected || isPending)
                ? null
                : onConnect,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 6),
              decoration: BoxDecoration(
                color: isConnected
                    ? scheme.primary
                    : isPending
                    ? Colors.orange.shade50
                    : Colors.transparent,
                borderRadius: BorderRadius.circular(24),
                border: Border.all(
                  color: isConnected
                      ? scheme.primary
                      : isPending
                      ? Colors.orange
                      : scheme.primary,
                ),
              ),
              child: isActionLoading && !isConnected && !isPending
                  ? SizedBox(
                      width: 14,
                      height: 14,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        color: scheme.primary,
                      ),
                    )
                  : Text(
                      isConnected
                          ? 'Connected'
                          : isPending
                          ? 'Pending'
                          : 'Connect',
                      style: context.textTheme.labelSmall?.copyWith(
                        color: isConnected
                            ? scheme.onPrimary
                            : isPending
                            ? Colors.orange.shade800
                            : scheme.primary,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
            ),
          ),
        ],
      ),
    );
  }
}

// ══════════════════════════════════════════════════════════════════════════════
// VIEW 2 — INVITATION
// ══════════════════════════════════════════════════════════════════════════════

class _InvitationView extends ConsumerStatefulWidget {
  final VoidCallback onChatIconTap;
  const _InvitationView({required this.onChatIconTap});

  @override
  ConsumerState<_InvitationView> createState() => _InvitationViewState();
}

class _InvitationViewState extends ConsumerState<_InvitationView>
    with SingleTickerProviderStateMixin {
  late final TabController _tab;

  @override
  void initState() {
    super.initState();
    _tab = TabController(length: 2, vsync: this);
    _tab.addListener(() => setState(() {}));
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _loadReceived();
      _loadSent();
    });
  }

  @override
  void dispose() {
    _tab.dispose();
    super.dispose();
  }

  void _loadReceived() {
    final p = AppPrefs.instance;
    ref
        .read(networkListControllerProvider.notifier)
        .fetchInvitationList(userId: p.userId);
  }

  void _loadSent() {
    final p = AppPrefs.instance;
    ref
        .read(networkSentControllerProvider.notifier)
        .fetchSendRequestList(userId: p.userId);
  }

  void _accept(NetworkData d) {
    final p = AppPrefs.instance;
    final networkId = d.network_id.isNotEmpty
        ? d.network_id
        : d.network_connection_id;
    ref
        .read(networkActionControllerProvider.notifier)
        .acceptRequest(
          token: p.token,
          networkId: networkId,
          receiverId: p.userId,
        );
  }

  void _reject(NetworkData d) {
    final p = AppPrefs.instance;
    final networkId = d.network_id.isNotEmpty
        ? d.network_id
        : d.network_connection_id;
    ref
        .read(networkActionControllerProvider.notifier)
        .rejectRequest(
          token: p.token,
          networkId: networkId,
          receiverId: p.userId,
        );
  }

  void _cancel(NetworkData d) {
    final p = AppPrefs.instance;
    final networkId = d.network_id.isNotEmpty
        ? d.network_id
        : d.network_connection_id;
    ref
        .read(networkSentControllerProvider.notifier)
        .cancelRequest(userId: p.userId, networkId: networkId);
  }

  @override
  Widget build(BuildContext context) {
    final receivedState = ref.watch(networkListControllerProvider);
    final sentState = ref.watch(networkSentControllerProvider);
    final actionState = ref.watch(networkActionControllerProvider);

    ref.listen<AsyncValue<NetworkResponse?>>(networkActionControllerProvider, (
      _,
      next,
    ) {
      next.whenOrNull(
        data: (r) {
          if (r == null) return;
          _showSnack(r.message.isNotEmpty ? r.message : 'Done!');
          if (r.status == '1') _loadReceived();
        },
        error: (e, _) => _showSnack('Error: $e', isError: true),
      );
    });

    ref.listen<AsyncValue<NetworkResponse?>>(networkSentControllerProvider, (
      _,
      next,
    ) {
      next.whenOrNull(
        data: (r) {
          if (r != null && r.status == '1') {
            _showSnack(r.message.isNotEmpty ? r.message : 'Cancelled!');
            _loadSent();
          }
        },
        error: (e, _) => _showSnack('Error: $e', isError: true),
      );
    });

    return Column(
      children: [
        _AppBar(
          title: 'Invitation',
          trailing: _IconBtn(
            asset: AppAssets.chat,
            onTap: widget.onChatIconTap,
          ),
        ),
        _TabBar(
          ctrl: _tab,
          labels: const ['RECEIVED INVITATIONS', 'SENT INVITATIONS'],
        ),
        Expanded(
          child: TabBarView(
            controller: _tab,
            children: [
              _AsyncBody(
                state: receivedState,
                onRetry: _loadReceived,
                onRefresh: _loadReceived,
                builder: (items) => ListView.separated(
                  physics: const BouncingScrollPhysics(),
                  padding: const EdgeInsets.symmetric(vertical: 8),
                  itemCount: items.length,
                  separatorBuilder: (_, __) => Divider(
                    height: 1,
                    color: context.colorScheme.outlineVariant,
                    indent: 76,
                  ),
                  itemBuilder: (_, i) => _InvitationRow(
                    data: items[i],
                    isActionLoading: actionState.isLoading,
                    onAccept: () => _accept(items[i]),
                    onReject: () => _reject(items[i]),
                  ),
                ),
              ),
              _AsyncBody(
                state: sentState,
                onRetry: _loadSent,
                onRefresh: _loadSent,
                builder: (items) => ListView.separated(
                  physics: const BouncingScrollPhysics(),
                  padding: const EdgeInsets.symmetric(vertical: 8),
                  itemCount: items.length,
                  separatorBuilder: (_, __) => Divider(
                    height: 1,
                    color: context.colorScheme.outlineVariant,
                    indent: 76,
                  ),
                  itemBuilder: (_, i) => _SentRow(
                    data: items[i],
                    isActionLoading: actionState.isLoading,
                    onCancel: () => _cancel(items[i]),
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  void _showSnack(String msg, {bool isError = false}) {
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(msg),
        backgroundColor: isError ? Colors.red.shade700 : null,
      ),
    );
  }
}

// ── Received invitation row ───────────────────────────────────────────────────

class _InvitationRow extends StatelessWidget {
  final NetworkData data;
  final bool isActionLoading;
  final VoidCallback onAccept;
  final VoidCallback onReject;
  const _InvitationRow({
    required this.data,
    required this.isActionLoading,
    required this.onAccept,
    required this.onReject,
  });

  @override
  Widget build(BuildContext context) {
    final d = data;
    final name = d.connected_user_name.isNotEmpty
        ? d.connected_user_name
        : d.name;
    final designation = d.connected_user_designation.isNotEmpty
        ? d.connected_user_designation
        : d.designation;
    final profileUrl = d.profile_image.isNotEmpty
        ? d.profile_image
        : d.connected_user_profile_image.isNotEmpty
        ? d.connected_user_profile_image
        : null;

    return ListTile(
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      leading: _Avatar(url: profileUrl, radius: 26),
      title: Text(
        name,
        style: context.textTheme.labelLarge?.copyWith(
          fontWeight: FontWeight.bold,
        ),
      ),
      subtitle: designation.isNotEmpty
          ? Text(designation, style: context.textTheme.bodySmall)
          : null,
      trailing: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          _PillBtn(
            label: 'Accept',
            filled: true,
            color: context.colorScheme.primary,
            isLoading: isActionLoading,
            onTap: onAccept,
          ),
          const SizedBox(width: 6),
          _PillBtn(
            label: 'Reject',
            filled: false,
            color: Colors.red,
            isLoading: isActionLoading,
            onTap: onReject,
          ),
        ],
      ),
    );
  }
}

// ── Sent request row ──────────────────────────────────────────────────────────

class _SentRow extends StatelessWidget {
  final NetworkData data;
  final bool isActionLoading;
  final VoidCallback onCancel;
  const _SentRow({
    required this.data,
    required this.isActionLoading,
    required this.onCancel,
  });

  @override
  Widget build(BuildContext context) {
    final d = data;
    final name = d.connected_user_name.isNotEmpty
        ? d.connected_user_name
        : d.name;
    final designation = d.connected_user_designation.isNotEmpty
        ? d.connected_user_designation
        : d.designation;
    final profileUrl = d.profile_image.isNotEmpty
        ? d.profile_image
        : d.connected_user_profile_image.isNotEmpty
        ? d.connected_user_profile_image
        : null;

    return ListTile(
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      leading: _Avatar(url: profileUrl, radius: 26),
      title: Text(
        name,
        style: context.textTheme.labelLarge?.copyWith(
          fontWeight: FontWeight.bold,
        ),
      ),
      subtitle: designation.isNotEmpty
          ? Text(designation, style: context.textTheme.bodySmall)
          : null,
      trailing: _PillBtn(
        label: 'Cancel',
        filled: false,
        color: Colors.grey.shade600,
        isLoading: isActionLoading,
        onTap: onCancel,
      ),
    );
  }
}

// ══════════════════════════════════════════════════════════════════════════════
// REUSABLE WIDGETS
// ══════════════════════════════════════════════════════════════════════════════

class _AppBar extends StatelessWidget {
  final String title;
  final Widget? trailing;
  const _AppBar({required this.title, this.trailing});

  @override
  Widget build(BuildContext context) {
    final scheme = context.colorScheme;
    return Container(
      decoration: BoxDecoration(
        color: scheme.primary,
        borderRadius: const BorderRadius.only(
          bottomLeft: Radius.circular(24),
          bottomRight: Radius.circular(24),
        ),
        boxShadow: const [
          BoxShadow(color: Colors.black26, blurRadius: 8, offset: Offset(0, 3)),
        ],
      ),
      padding: EdgeInsets.only(
        top: MediaQuery.of(context).padding.top + 12,
        bottom: 16,
        left: 16,
        right: 16,
      ),
      child: Row(
        children: [
          GestureDetector(
            onTap: AppShell.openDrawer,
            child: Icon(Icons.menu, color: scheme.onPrimary, size: 26),
          ),
          const SizedBox(width: 16),
          Text(
            title,
            style: context.textTheme.titleLarge?.copyWith(
              color: scheme.onPrimary,
            ),
          ),
          const Spacer(),
          if (trailing != null) trailing!,
        ],
      ),
    );
  }
}

class _IconBtn extends StatelessWidget {
  final String asset;
  final VoidCallback onTap;
  const _IconBtn({required this.asset, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Image.asset(
        asset,
        width: 26,
        height: 26,
        color: context.colorScheme.onPrimary,
      ),
    );
  }
}

class _SearchBar extends StatelessWidget {
  final TextEditingController ctrl;
  const _SearchBar({required this.ctrl});

  @override
  Widget build(BuildContext context) {
    final scheme = context.colorScheme;
    return Container(
      color: scheme.background,
      padding: const EdgeInsets.fromLTRB(16, 14, 16, 8),
      child: Container(
        height: 48,
        decoration: BoxDecoration(
          color: scheme.surface,
          borderRadius: BorderRadius.circular(28),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.07),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Row(
          children: [
            const SizedBox(width: 14),
            Icon(
              Icons.search,
              color: scheme.onBackground.withOpacity(0.5),
              size: 22,
            ),
            const SizedBox(width: 10),
            Expanded(
              child: TextField(
                controller: ctrl,
                decoration: InputDecoration(
                  hintText: 'Search....',
                  hintStyle: context.textTheme.bodyMedium?.copyWith(
                    color: scheme.onBackground.withOpacity(0.4),
                  ),
                  border: InputBorder.none,
                  isDense: true,
                  contentPadding: EdgeInsets.zero,
                ),
                style: context.textTheme.bodyMedium,
              ),
            ),
            Icon(
              Icons.mic_none_outlined,
              color: scheme.onBackground.withOpacity(0.5),
              size: 22,
            ),
            const SizedBox(width: 14),
          ],
        ),
      ),
    );
  }
}

class _TabBar extends StatelessWidget {
  final TabController ctrl;
  final List<String> labels;
  const _TabBar({required this.ctrl, required this.labels});

  @override
  Widget build(BuildContext context) {
    final scheme = context.colorScheme;
    return Container(
      color: scheme.background,
      child: TabBar(
        controller: ctrl,
        indicator: BoxDecoration(
          color: const Color(0xFFBBCCFF),
          borderRadius: BorderRadius.circular(28),
        ),
        indicatorSize: TabBarIndicatorSize.tab,
        dividerColor: Colors.transparent,
        labelColor: scheme.onBackground,
        unselectedLabelColor: scheme.onBackground.withOpacity(0.45),
        labelStyle: context.textTheme.labelMedium?.copyWith(
          fontWeight: FontWeight.bold,
          letterSpacing: 0.5,
        ),
        unselectedLabelStyle: context.textTheme.labelMedium?.copyWith(
          fontWeight: FontWeight.w500,
          letterSpacing: 0.5,
        ),
        tabs: labels.map((l) => Tab(text: l)).toList(),
      ),
    );
  }
}

class _Avatar extends StatelessWidget {
  final String? url;
  final double radius;
  final Color? iconColor;
  const _Avatar({this.url, required this.radius, this.iconColor});

  @override
  Widget build(BuildContext context) {
    return CircleAvatar(
      radius: radius,
      backgroundColor: const Color(0xFF1565C0),
      backgroundImage: (url != null && url!.isNotEmpty)
          ? NetworkImage(url!)
          : null,
      child: (url == null || url!.isEmpty)
          ? Image.asset(
              AppAssets.worker,
              width: radius * 1.1,
              height: radius * 1.1,
              color: iconColor ?? Colors.white,
            )
          : null,
    );
  }
}

class _PillBtn extends StatelessWidget {
  final String label;
  final bool filled;
  final Color color;
  final bool isLoading;
  final VoidCallback onTap;
  const _PillBtn({
    required this.label,
    required this.filled,
    required this.color,
    required this.isLoading,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: isLoading ? null : onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        decoration: BoxDecoration(
          color: filled ? color : Colors.transparent,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: color),
        ),
        child: isLoading
            ? SizedBox(
                width: 14,
                height: 14,
                child: CircularProgressIndicator(
                  strokeWidth: 2,
                  color: filled ? Colors.white : color,
                ),
              )
            : Text(
                label,
                style: TextStyle(
                  color: filled ? Colors.white : color,
                  fontSize: 11,
                  fontWeight: FontWeight.w600,
                ),
              ),
      ),
    );
  }
}

class _AsyncBody extends StatelessWidget {
  final AsyncValue<NetworkResponse?> state;
  final VoidCallback onRetry;
  final VoidCallback onRefresh;
  final Widget Function(List<NetworkData> items) builder;

  const _AsyncBody({
    required this.state,
    required this.onRetry,
    required this.onRefresh,
    required this.builder,
  });

  @override
  Widget build(BuildContext context) {
    return state.when(
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (e, _) => _ErrorState(message: e.toString(), onRetry: onRetry),
      data: (response) {
        final items = response?.data ?? [];
        if (items.isEmpty) return const _EmptyState();
        return RefreshIndicator(
          onRefresh: () async => onRefresh(),
          child: builder(items),
        );
      },
    );
  }
}

class _EmptyState extends StatelessWidget {
  const _EmptyState();

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Image.asset(
        AppAssets.noDataFound,
        width: 280,
        fit: BoxFit.contain,
      ),
    );
  }
}

class _ErrorState extends StatelessWidget {
  final String message;
  final VoidCallback onRetry;
  const _ErrorState({required this.message, required this.onRetry});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.cloud_off_rounded,
              size: 52,
              color: context.colorScheme.error.withOpacity(0.7),
            ),
            const SizedBox(height: 12),
            Text(
              'Something went wrong',
              style: context.textTheme.titleSmall?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              message,
              style: context.textTheme.bodySmall?.copyWith(
                color: context.colorScheme.error,
              ),
              textAlign: TextAlign.center,
              maxLines: 3,
              overflow: TextOverflow.ellipsis,
            ),
            const SizedBox(height: 18),
            ElevatedButton.icon(
              onPressed: onRetry,
              icon: const Icon(Icons.refresh, size: 18),
              label: const Text('Retry'),
            ),
          ],
        ),
      ),
    );
  }
}
