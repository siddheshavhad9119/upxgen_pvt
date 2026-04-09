// lib/features/common/network/presentation/screen/intern_network.dart
//
// Network screen — exact match of Kotlin UI:
//
// TAB 1 — Connections ("Network" AppBar, people icon top-right)
//   • Search bar
//   • "Incoming Invitations →" banner → taps to Invitation sub-screen
//   • 2-column grid of connection cards: avatar, name, Connect button
//
// TAB 2 — Friends ("Network" AppBar)
//   • Tab bar: FRIENDS | MY MENTOR
//   • Friends tab → list: avatar, name, last message, date, unread badge
//   • My Mentor tab → empty state (oops! No Data Found)
//
// TAB 3 — Invitation ("Invitation" AppBar, chat icon top-right)
//   • Tab bar: RECEIVED INVITATIONS | SENT INVITATIONS
//   • Both tabs → empty state (oops! No Data Found)
//
// All screens are plain Column (no Scaffold) — AppShell owns the Scaffold.

import 'package:flutter/material.dart';
import 'package:upxgen/core/constants/assets.dart';
import 'package:upxgen/core/theme/app_theme.dart';
import 'package:upxgen/widgets/AppShell/appshell.dart';

// ─────────────────────────────────────────────
// DUMMY DATA MODELS
// ─────────────────────────────────────────────

class _Connection {
  final String name;
  final String? avatarUrl;
  bool connected;
  _Connection(this.name, {this.avatarUrl, this.connected = false});
}

class _Friend {
  final String name, lastMsg, date;
  final String? avatarUrl;
  final int unread;
  const _Friend(this.name, this.lastMsg, this.date,
      {this.avatarUrl, this.unread = 0});
}

// ─────────────────────────────────────────────
// NETWORK PAGE  (entry point — registered in router)
// ─────────────────────────────────────────────

class NetworkPage extends StatefulWidget {
  const NetworkPage({super.key});

  @override
  State<NetworkPage> createState() => _NetworkPageState();
}

class _NetworkPageState extends State<NetworkPage> {
  // Which sub-view is active: 0=Connections, 1=Friends, 2=Invitation
  // We start at Connections (the grid view shown in image 3)
  int _view = 0;

  @override
  Widget build(BuildContext context) {
    switch (_view) {
      case 1:
        return _FriendsView(onBack: () => setState(() => _view = 0));
      case 2:
        return _InvitationView(onBack: () => setState(() => _view = 0));
      default:
        return _ConnectionsView(
          onInvitationTap: () => setState(() => _view = 2),
          onFriendsTap:    () => setState(() => _view = 1),
        );
    }
  }
}

// ─────────────────────────────────────────────
// VIEW 1 — CONNECTIONS  (image 3)
// ─────────────────────────────────────────────

class _ConnectionsView extends StatefulWidget {
  final VoidCallback onInvitationTap;
  final VoidCallback onFriendsTap;
  const _ConnectionsView(
      {required this.onInvitationTap, required this.onFriendsTap});

  @override
  State<_ConnectionsView> createState() => _ConnectionsViewState();
}

class _ConnectionsViewState extends State<_ConnectionsView> {
  final _searchCtrl = TextEditingController();

  final List<_Connection> _connections = [
    _Connection('Miss Gauri'),
    _Connection('Anushka Deshmukh'),
    _Connection('Vedika Pawar'),
    _Connection('Aniket Badhe'),
    _Connection('Rahul Sharma'),
    _Connection('Priya Verma'),
  ];

  @override
  void dispose() {
    _searchCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final scheme = context.colorScheme;
    return Column(
      children: [
        // ── AppBar ──────────────────────────────────────────────────────
        _buildAppBar(context, 'Connections',
            trailing: GestureDetector(
              onTap: widget.onFriendsTap,
              child: Icon(Icons.people, color: scheme.onPrimary, size: 26),
            )),

        // ── Search bar ──────────────────────────────────────────────────
        _buildSearchBar(context, _searchCtrl),

        // ── Incoming Invitations banner ─────────────────────────────────
        GestureDetector(
          onTap: widget.onInvitationTap,
          child: Container(
            width: double.infinity,
            color: const Color(0xFFE8EAF6),
            padding:
            const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
            child: Row(
              children: [
                Text('Incoming Invitations',
                    style: context.textTheme.titleSmall
                        ?.copyWith(fontWeight: FontWeight.bold)),
                const Spacer(),
                const Icon(Icons.arrow_forward, size: 20),
              ],
            ),
          ),
        ),

        // ── 2-column grid ───────────────────────────────────────────────
        Expanded(
          child: GridView.builder(
            padding: const EdgeInsets.all(12),
            physics: const BouncingScrollPhysics(),
            gridDelegate:
            const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              mainAxisSpacing: 12,
              crossAxisSpacing: 12,
              childAspectRatio: 0.82,
            ),
            itemCount: _connections.length,
            itemBuilder: (_, i) {
              final c = _connections[i];
              return _connectionCard(context, c, i);
            },
          ),
        ),
      ],
    );
  }

  Widget _connectionCard(
      BuildContext context, _Connection c, int i) {
    final scheme = context.colorScheme;
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFFF0F2FF),
        borderRadius: BorderRadius.circular(16),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 12),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          // Avatar
          CircleAvatar(
            radius: 34,                          // reduced from 40
            backgroundColor: const Color(0xFF1565C0),
            backgroundImage:
            c.avatarUrl != null ? NetworkImage(c.avatarUrl!) : null,
            child: c.avatarUrl == null
                ? const Icon(Icons.person, size: 34, color: Colors.white)
                : null,
          ),
          // Name
          Text(c.name,
              textAlign: TextAlign.center,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: context.textTheme.labelMedium
                  ?.copyWith(fontWeight: FontWeight.bold)),
          // Connect button
          GestureDetector(
            onTap: () => setState(() => c.connected = !c.connected),
            child: Container(
              padding:
              const EdgeInsets.symmetric(horizontal: 20, vertical: 6),
              decoration: BoxDecoration(
                color: c.connected ? scheme.primary : Colors.transparent,
                borderRadius: BorderRadius.circular(24),
                border: Border.all(color: scheme.primary),
              ),
              child: Text(
                c.connected ? 'Connected' : 'Connect',
                style: context.textTheme.labelSmall?.copyWith(
                  color: c.connected ? scheme.onPrimary : scheme.primary,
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

// ─────────────────────────────────────────────
// VIEW 2 — FRIENDS  (image 5 + image 4)
// Tab: FRIENDS | MY MENTOR
// ─────────────────────────────────────────────

class _FriendsView extends StatefulWidget {
  final VoidCallback onBack;
  const _FriendsView({required this.onBack});

  @override
  State<_FriendsView> createState() => _FriendsViewState();
}

class _FriendsViewState extends State<_FriendsView>
    with SingleTickerProviderStateMixin {
  late final TabController _tabCtrl;

  final List<_Friend> _friends = const [
    _Friend('upXgen',          'Hello', '06-03-2026'),
    _Friend('Siddhesh avhad',  'Hello', '06-03-2026', unread: 1),
    _Friend('Gauri Bote',      '',      ''),
    _Friend('Bhavesh Bhavsar', '',      ''),
    _Friend('Archana Rajput',  '',      ''),
    _Friend('Bhakti',          '',      ''),
    _Friend('Deven',           '',      ''),
  ];

  @override
  void initState() {
    super.initState();
    _tabCtrl = TabController(length: 2, vsync: this);
    _tabCtrl.addListener(() => setState(() {}));
  }

  @override
  void dispose() {
    _tabCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final scheme = context.colorScheme;
    return Column(
      children: [
        // ── AppBar ──────────────────────────────────────────────────────
        _buildAppBar(context, 'Network',
            trailing: Icon(Icons.people,
                color: scheme.onPrimary, size: 26)),

        // ── Tab bar ─────────────────────────────────────────────────────
        _buildTabBar(context, _tabCtrl, ['FRIENDS', 'MY MENTOR']),

        // ── Tab content ─────────────────────────────────────────────────
        Expanded(
          child: TabBarView(
            controller: _tabCtrl,
            children: [
              // FRIENDS list
              ListView.separated(
                physics: const BouncingScrollPhysics(),
                padding: const EdgeInsets.symmetric(vertical: 8),
                itemCount: _friends.length,
                separatorBuilder: (_, __) => Divider(
                    height: 1,
                    color: scheme.outlineVariant,
                    indent: 76),
                itemBuilder: (_, i) =>
                    _friendTile(context, _friends[i]),
              ),
              // MY MENTOR — empty
              _emptyState(context),
            ],
          ),
        ),
      ],
    );
  }

  Widget _friendTile(BuildContext context, _Friend f) {
    final scheme = context.colorScheme;
    return ListTile(
      contentPadding:
      const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      leading: CircleAvatar(
        radius: 26,
        backgroundColor: scheme.surfaceVariant,
        backgroundImage:
        f.avatarUrl != null ? NetworkImage(f.avatarUrl!) : null,
        child: f.avatarUrl == null
            ? Image.asset(AppAssets.worker, width: 36, height: 36)
            : null,
      ),
      title: Row(
        children: [
          Text(f.name,
              style: context.textTheme.labelLarge
                  ?.copyWith(fontWeight: FontWeight.bold)),
          if (f.unread > 0) ...[
            const SizedBox(width: 8),
            Container(
              width: 20, height: 20,
              decoration: const BoxDecoration(
                  color: Color(0xFF1565C0), shape: BoxShape.circle),
              alignment: Alignment.center,
              child: Text('${f.unread}',
                  style: const TextStyle(
                      color: Colors.white,
                      fontSize: 11,
                      fontWeight: FontWeight.bold)),
            ),
          ],
        ],
      ),
      subtitle: f.lastMsg.isNotEmpty
          ? Text(f.lastMsg, style: context.textTheme.bodySmall)
          : null,
      trailing: f.date.isNotEmpty
          ? Text(f.date, style: context.textTheme.bodySmall)
          : null,
      onTap: () {},
    );
  }
}

// ─────────────────────────────────────────────
// VIEW 3 — INVITATION  (image 1 + image 2)
// Tab: RECEIVED INVITATIONS | SENT INVITATIONS
// ─────────────────────────────────────────────

class _InvitationView extends StatefulWidget {
  final VoidCallback onBack;
  const _InvitationView({required this.onBack});

  @override
  State<_InvitationView> createState() => _InvitationViewState();
}

class _InvitationViewState extends State<_InvitationView>
    with SingleTickerProviderStateMixin {
  late final TabController _tabCtrl;

  @override
  void initState() {
    super.initState();
    _tabCtrl = TabController(length: 2, vsync: this);
    _tabCtrl.addListener(() => setState(() {}));
  }

  @override
  void dispose() {
    _tabCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final scheme = context.colorScheme;
    return Column(
      children: [
        // ── AppBar with chat icon ────────────────────────────────────────
        _buildAppBar(context, 'Invitation',
            trailing: Icon(Icons.chat_bubble_outline,
                color: scheme.onPrimary, size: 26)),

        // ── Tab bar ─────────────────────────────────────────────────────
        _buildTabBar(context, _tabCtrl,
            ['RECEIVED INVITATIONS', 'SENT INVITATIONS']),

        // ── Both tabs empty ──────────────────────────────────────────────
        Expanded(
          child: TabBarView(
            controller: _tabCtrl,
            children: [
              _emptyState(context),
              _emptyState(context),
            ],
          ),
        ),
      ],
    );
  }
}

// ─────────────────────────────────────────────
// SHARED HELPERS
// ─────────────────────────────────────────────

/// Blue rounded AppBar — same style as Home/Post/etc.
Widget _buildAppBar(BuildContext context, String title,
    {Widget? trailing}) {
  final scheme = context.colorScheme;
  return Container(
    decoration: BoxDecoration(
      color: scheme.primary,
      borderRadius: const BorderRadius.only(
        bottomLeft:  Radius.circular(24),
        bottomRight: Radius.circular(24),
      ),
      boxShadow: const [
        BoxShadow(
            color: Colors.black26, blurRadius: 8, offset: Offset(0, 3)),
      ],
    ),
    padding: EdgeInsets.only(
      top:    MediaQuery.of(context).padding.top + 12,
      bottom: 16,
      left:   16,
      right:  16,
    ),
    child: Row(
      children: [
        GestureDetector(
          onTap: AppShell.openDrawer,
          child: Icon(Icons.menu, color: scheme.onPrimary, size: 26),
        ),
        const SizedBox(width: 16),
        Text(title,
            style: context.textTheme.titleLarge
                ?.copyWith(color: scheme.onPrimary)),
        const Spacer(),
        if (trailing != null) trailing,
      ],
    ),
  );
}

/// Rounded search bar
Widget _buildSearchBar(
    BuildContext context, TextEditingController ctrl) {
  return Container(
    color: context.colorScheme.background,
    padding: const EdgeInsets.fromLTRB(16, 14, 16, 8),
    child: Container(
      height: 48,
      decoration: BoxDecoration(
        color: context.colorScheme.surface,
        borderRadius: BorderRadius.circular(28),
        boxShadow: [
          BoxShadow(
              color: Colors.black.withOpacity(0.07),
              blurRadius: 8,
              offset: const Offset(0, 2)),
        ],
      ),
      child: Row(
        children: [
          const SizedBox(width: 14),
          Icon(Icons.search,
              color: context.colorScheme.onBackground.withOpacity(0.5),
              size: 22),
          const SizedBox(width: 10),
          Expanded(
            child: TextField(
              controller: ctrl,
              decoration: InputDecoration(
                hintText: 'Search....',
                hintStyle: context.textTheme.bodyMedium?.copyWith(
                    color: context.colorScheme.onBackground
                        .withOpacity(0.4)),
                border: InputBorder.none,
                isDense: true,
                contentPadding: EdgeInsets.zero,
              ),
              style: context.textTheme.bodyMedium,
            ),
          ),
          Icon(Icons.mic_none_outlined,
              color:
              context.colorScheme.onBackground.withOpacity(0.5),
              size: 22),
          const SizedBox(width: 14),
        ],
      ),
    ),
  );
}

/// Pill-style tab bar matching Kotlin — selected tab has blue/purple bg pill
Widget _buildTabBar(BuildContext context, TabController ctrl,
    List<String> labels) {
  final scheme = context.colorScheme;
  return Container(
    color: scheme.background,
    child: TabBar(
      controller: ctrl,
      indicator: BoxDecoration(
        color: const Color(0xFFBBCCFF), // light purple-blue pill
        borderRadius: BorderRadius.circular(28),
      ),
      indicatorSize: TabBarIndicatorSize.tab,
      dividerColor: Colors.transparent,
      labelColor: scheme.onBackground,
      unselectedLabelColor: scheme.onBackground.withOpacity(0.45),
      labelStyle: context.textTheme.labelMedium
          ?.copyWith(fontWeight: FontWeight.bold, letterSpacing: 0.5),
      unselectedLabelStyle: context.textTheme.labelMedium
          ?.copyWith(fontWeight: FontWeight.w500, letterSpacing: 0.5),
      tabs: labels.map((l) => Tab(text: l)).toList(),
    ),
  );
}

/// Oops! No Data Found — used in empty tab states
Widget _emptyState(BuildContext context) {
  return Center(
    child: Image.asset(
      AppAssets.noDataFound,
      width: 280,
      fit: BoxFit.contain,
    ),
  );
}