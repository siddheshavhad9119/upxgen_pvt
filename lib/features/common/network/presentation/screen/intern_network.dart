// lib/features/common/network/presentation/screen/intern_network.dart
//
// Correct navigation flow (matches video):
//
//  VIEW 0 — Friends / My Mentor  ← DEFAULT
//    AppBar: "Network"
//      • people/network icon top-right → VIEW 1 (Connections)
//      • chat icon                     → VIEW 2 (Invitation)
//    TabBar: FRIENDS | MY MENTOR
//    Friends  → list rows
//    My Mentor → empty state
//
//  VIEW 1 — Connections grid
//    AppBar: "Connections"
//      • network icon top-right → back to VIEW 0
//    Search bar
//    "Incoming Invitations →" banner → VIEW 2
//    2-col grid of people cards
//
//  VIEW 2 — Invitation
//    AppBar: "Invitation"
//      • chat icon top-right → back to VIEW 0
//    TabBar: RECEIVED INVITATIONS | SENT INVITATIONS
//    Both tabs → empty state

import 'package:flutter/material.dart';
import 'package:upxgen/core/constants/assets.dart';
import 'package:upxgen/core/theme/app_theme.dart';
import 'package:upxgen/widgets/AppShell/appshell.dart';

// ─────────────────────────────────────────────
// DATA MODELS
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
  const _Friend(
    this.name,
    this.lastMsg,
    this.date, {
    this.avatarUrl,
    this.unread = 0,
  });
}

// ─────────────────────────────────────────────
// NETWORK PAGE
// ─────────────────────────────────────────────

class NetworkPage extends StatefulWidget {
  const NetworkPage({super.key});

  @override
  State<NetworkPage> createState() => _NetworkPageState();
}

class _NetworkPageState extends State<NetworkPage> {
  // 0 = Friends/Mentor (default), 1 = Connections, 2 = Invitation
  int _view = 0;

  void _goTo(int v) => setState(() => _view = v);
  void _goHome() => setState(() => _view = 0);

  @override
  Widget build(BuildContext context) {
    switch (_view) {
      case 1:
        return _ConnectionsView(
          onNetworkIconTap: _goHome, // network icon → back to Friends
          onInvitationTap: () => _goTo(2), // banner → Invitation
        );
      case 2:
        return _InvitationView(
          onChatIconTap: _goHome, // chat icon → back to Friends
        );
      default:
        return _FriendsView(
          onNetworkIconTap: () => _goTo(1), // network icon → Connections
          onChatIconTap: () => _goTo(2), // chat icon → Invitation
        );
    }
  }
}

// ─────────────────────────────────────────────
// VIEW 0 — FRIENDS / MY MENTOR  (default)
// ─────────────────────────────────────────────

class _FriendsView extends StatefulWidget {
  final VoidCallback onNetworkIconTap;
  final VoidCallback onChatIconTap;
  const _FriendsView({
    required this.onNetworkIconTap,
    required this.onChatIconTap,
  });

  @override
  State<_FriendsView> createState() => _FriendsViewState();
}

class _FriendsViewState extends State<_FriendsView>
    with SingleTickerProviderStateMixin {
  late final TabController _tab;

  static const List<_Friend> _friends = [
    _Friend('upXgen', 'Hello', '06-03-2026'),
    _Friend('Siddhesh avhad', 'Hello', '06-03-2026', unread: 1),
    _Friend('Gauri Bote', '', ''),
    _Friend('Bhavesh Bhavsar', '', ''),
    _Friend('Archana Rajput', '', ''),
    _Friend('Bhakti', '', ''),
    _Friend('Deven', '', ''),
  ];

  @override
  void initState() {
    super.initState();
    _tab = TabController(length: 2, vsync: this);
    _tab.addListener(() => setState(() {}));
  }

  @override
  void dispose() {
    _tab.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // AppBar — network icon + chat icon both visible
        _appBar(
          context,
          title: 'Network',
          trailing: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Network/people icon → Connections
              GestureDetector(
                onTap: widget.onNetworkIconTap,
                child: Image.asset(
                  AppAssets.networkBlue,
                  width: 26,
                  height: 26,
                  color: context.colorScheme.onPrimary,
                ),
              ),
              const SizedBox(width: 16),
              // Chat icon → Invitation
              GestureDetector(
                onTap: widget.onChatIconTap,
                child: Image.asset(
                  AppAssets.chat,
                  width: 26,
                  height: 26,
                  color: context.colorScheme.onPrimary,
                ),
              ),
            ],
          ),
        ),

        _tabBar(context, _tab, ['FRIENDS', 'MY MENTOR']),

        Expanded(
          child: TabBarView(
            controller: _tab,
            children: [
              // FRIENDS
              ListView.separated(
                physics: const BouncingScrollPhysics(),
                padding: const EdgeInsets.symmetric(vertical: 8),
                itemCount: _friends.length,
                separatorBuilder: (_, __) => Divider(
                  height: 1,
                  color: context.colorScheme.outlineVariant,
                  indent: 76,
                ),
                itemBuilder: (_, i) => _friendRow(context, _friends[i]),
              ),
              // MY MENTOR
              _emptyState(context),
            ],
          ),
        ),
      ],
    );
  }

  Widget _friendRow(BuildContext context, _Friend f) {
    final scheme = context.colorScheme;
    return ListTile(
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      leading: CircleAvatar(
        radius: 26,
        backgroundColor: scheme.surfaceVariant,
        backgroundImage: f.avatarUrl != null
            ? NetworkImage(f.avatarUrl!)
            : null,
        child: f.avatarUrl == null
            ? Image.asset(AppAssets.worker, width: 36, height: 36)
            : null,
      ),
      title: Row(
        children: [
          Flexible(
            child: Text(
              f.name,
              overflow: TextOverflow.ellipsis,
              style: context.textTheme.labelLarge?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          if (f.unread > 0) ...[
            const SizedBox(width: 8),
            Container(
              width: 20,
              height: 20,
              decoration: const BoxDecoration(
                color: Color(0xFF1565C0),
                shape: BoxShape.circle,
              ),
              alignment: Alignment.center,
              child: Text(
                '${f.unread}',
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 11,
                  fontWeight: FontWeight.bold,
                ),
              ),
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
// VIEW 1 — CONNECTIONS GRID
// ─────────────────────────────────────────────

class _ConnectionsView extends StatefulWidget {
  final VoidCallback onNetworkIconTap; // back to Friends
  final VoidCallback onInvitationTap; // banner → Invitation
  const _ConnectionsView({
    required this.onNetworkIconTap,
    required this.onInvitationTap,
  });

  @override
  State<_ConnectionsView> createState() => _ConnectionsViewState();
}

class _ConnectionsViewState extends State<_ConnectionsView> {
  final _searchCtrl = TextEditingController();

  final List<_Connection> _people = [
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
    return Column(
      children: [
        _appBar(
          context,
          title: 'Connections',
          trailing: GestureDetector(
            onTap: widget.onNetworkIconTap, // back to Friends
            child: Image.asset(
              AppAssets.networkBlue,
              width: 26,
              height: 26,
              color: context.colorScheme.onPrimary,
            ),
          ),
        ),

        _searchBar(context, _searchCtrl),

        // Incoming Invitations banner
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

        // 2-col grid
        Expanded(
          child: GridView.builder(
            padding: const EdgeInsets.all(12),
            physics: const BouncingScrollPhysics(),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              mainAxisSpacing: 12,
              crossAxisSpacing: 12,
              childAspectRatio: 0.78,
            ),
            itemCount: _people.length,
            itemBuilder: (_, i) => _card(context, _people[i]),
          ),
        ),
      ],
    );
  }

  Widget _card(BuildContext context, _Connection c) {
    final scheme = context.colorScheme;
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFFF0F2FF),
        borderRadius: BorderRadius.circular(16),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          CircleAvatar(
            radius: 34,
            backgroundColor: const Color(0xFF1565C0),
            backgroundImage: c.avatarUrl != null
                ? NetworkImage(c.avatarUrl!)
                : null,
            child: c.avatarUrl == null
                ? Image.asset(
                    AppAssets.people,
                    width: 36,
                    height: 36,
                    color: Colors.white,
                  )
                : null,
          ),
          Text(
            c.name,
            textAlign: TextAlign.center,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: context.textTheme.labelMedium?.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ),
          GestureDetector(
            onTap: () => setState(() => c.connected = !c.connected),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 6),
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
// VIEW 2 — INVITATION
// ─────────────────────────────────────────────

class _InvitationView extends StatefulWidget {
  final VoidCallback onChatIconTap; // chat icon → back to Friends
  const _InvitationView({required this.onChatIconTap});

  @override
  State<_InvitationView> createState() => _InvitationViewState();
}

class _InvitationViewState extends State<_InvitationView>
    with SingleTickerProviderStateMixin {
  late final TabController _tab;

  @override
  void initState() {
    super.initState();
    _tab = TabController(length: 2, vsync: this);
    _tab.addListener(() => setState(() {}));
  }

  @override
  void dispose() {
    _tab.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        _appBar(
          context,
          title: 'Invitation',
          trailing: GestureDetector(
            onTap: widget.onChatIconTap, // chat icon → back to Friends
            child: Image.asset(
              AppAssets.chat,
              width: 26,
              height: 26,
              color: context.colorScheme.onPrimary,
            ),
          ),
        ),
        _tabBar(context, _tab, ['RECEIVED INVITATIONS', 'SENT INVITATIONS']),
        Expanded(
          child: TabBarView(
            controller: _tab,
            children: [_emptyState(context), _emptyState(context)],
          ),
        ),
      ],
    );
  }
}

// ─────────────────────────────────────────────
// SHARED HELPERS
// ─────────────────────────────────────────────

Widget _appBar(
  BuildContext context, {
  required String title,
  Widget? trailing,
}) {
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
        if (trailing != null) trailing,
      ],
    ),
  );
}

Widget _searchBar(BuildContext context, TextEditingController ctrl) {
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
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          const SizedBox(width: 14),
          Icon(
            Icons.search,
            color: context.colorScheme.onBackground.withOpacity(0.5),
            size: 22,
          ),
          const SizedBox(width: 10),
          Expanded(
            child: TextField(
              controller: ctrl,
              decoration: InputDecoration(
                hintText: 'Search....',
                hintStyle: context.textTheme.bodyMedium?.copyWith(
                  color: context.colorScheme.onBackground.withOpacity(0.4),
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
            color: context.colorScheme.onBackground.withOpacity(0.5),
            size: 22,
          ),
          const SizedBox(width: 14),
        ],
      ),
    ),
  );
}

Widget _tabBar(BuildContext context, TabController ctrl, List<String> labels) {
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

Widget _emptyState(BuildContext context) {
  return Center(
    child: Image.asset(AppAssets.noDataFound, width: 280, fit: BoxFit.contain),
  );
}
