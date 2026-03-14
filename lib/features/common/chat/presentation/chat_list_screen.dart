import 'package:flutter/material.dart';
import 'package:upxgen/core/theme/app_theme.dart';
import 'package:upxgen/features/common/chat/data/models/chat_models.dart';
import 'package:upxgen/features/common/chat/presentation/chat.dart';

class ChatListScreen extends StatefulWidget {
  const ChatListScreen({super.key});

  @override
  State<ChatListScreen> createState() => _ChatListScreenState();
}

class _ChatListScreenState extends State<ChatListScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  // ── Mock data (replace with your Riverpod provider) ──────────────────────
  final List<MessageData> _friends = [
    MessageData(
      userId: '1',
      userName: 'Tejas Ghegadmal',
      profileImage: '',
      latestMessage: 'Hello 🤔🤔',
      messageTime: 'Yesterday',
      unreadCount: '2',
    ),
    MessageData(
      userId: '2',
      userName: 'upXgen',
      profileImage: '',
      latestMessage: 'Hello',
      messageTime: '07-03-2026',
      unreadCount: '0',
    ),
    MessageData(
      userId: '3',
      userName: 'Aditi Govardhane',
      profileImage: '',
      latestMessage: 'Hello',
      messageTime: '06-03-2026',
      unreadCount: '0',
    ),
    MessageData(
      userId: '4',
      userName: 'Bhavesh Bhavsar',
      profileImage: '',
      latestMessage: 'Oho',
      messageTime: '06-03-2026',
      unreadCount: '3',
    ),
    MessageData(
      userId: '5',
      userName: 'Gauri Bote',
      profileImage: '',
      latestMessage: '📷 Photo',
      messageTime: '02-03-2026',
      unreadCount: '0',
    ),
    MessageData(
      userId: '6',
      userName: 'Jay Gumbade',
      profileImage: '',
      latestMessage: '',
      messageTime: '',
      unreadCount: '0',
    ),
    MessageData(
      userId: '7',
      userName: 'Aditya More',
      profileImage: '',
      latestMessage: '',
      messageTime: '',
      unreadCount: '0',
    ),
    MessageData(
      userId: '8',
      userName: 'Om Suryawanshi',
      profileImage: '',
      latestMessage: '',
      messageTime: '',
      unreadCount: '0',
    ),
  ];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final scheme = context.colorScheme;
    final text = context.textTheme;

    return Scaffold(
      backgroundColor: scheme.background,
      appBar: _buildAppBar(scheme, text),
      body: TabBarView(
        controller: _tabController,
        children: [
          _buildFriendsList(scheme, text),
          _buildMentorList(scheme, text),
        ],
      ),
    );
  }

  PreferredSizeWidget _buildAppBar(ColorScheme scheme, TextTheme text) {
    return PreferredSize(
      preferredSize: const Size.fromHeight(
        112,
      ), // ✅ 64 (title row) + 48 (tab bar)
      child: Container(
        decoration: BoxDecoration(
          color: scheme.primary,
          borderRadius: const BorderRadius.only(
            bottomLeft: Radius.circular(28),
            bottomRight: Radius.circular(28),
          ),
          boxShadow: [
            BoxShadow(
              color: scheme.primary.withOpacity(0.35),
              blurRadius: 16,
              offset: const Offset(0, 6),
            ),
          ],
        ),
        child: SafeArea(
          bottom: false, // ✅ Only pad top (status bar), not bottom
          child: Column(
            mainAxisSize: MainAxisSize.min, // ✅ Shrink-wrap, no overflow
            children: [
              // Title row
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 8,
                ),
                child: Row(
                  children: [
                    IconButton(
                      icon: const Icon(Icons.menu, color: Colors.white),
                      onPressed: () {},
                    ),
                    Expanded(
                      child: Text(
                        'Network',
                        style: text.titleLarge?.copyWith(
                          color: Colors.white,
                          fontWeight: FontWeight.w700,
                          fontSize: 22,
                        ),
                      ),
                    ),
                    IconButton(
                      icon: const Icon(Icons.group, color: Colors.white),
                      onPressed: () {},
                    ),
                  ],
                ),
              ),
              // Tab bar
              TabBar(
                controller: _tabController,
                indicator: BoxDecoration(
                  color: Colors.white.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(30),
                ),
                indicatorSize: TabBarIndicatorSize.tab,
                labelColor: Colors.white,
                unselectedLabelColor: Colors.white60,
                labelStyle: text.labelLarge?.copyWith(
                  fontWeight: FontWeight.w700,
                  color: Colors.white,
                  letterSpacing: 0.5,
                ),
                unselectedLabelStyle: text.labelLarge?.copyWith(
                  fontWeight: FontWeight.w500,
                  color: Colors.white60,
                ),
                tabs: const [
                  Tab(text: 'FRIENDS'),
                  Tab(text: 'MY MENTOR'),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildFriendsList(ColorScheme scheme, TextTheme text) {
    return ListView.separated(
      padding: const EdgeInsets.symmetric(vertical: 8),
      itemCount: _friends.length,
      separatorBuilder: (_, __) => Divider(
        height: 1,
        indent: 80,
        endIndent: 16,
        color: scheme.outlineVariant.withOpacity(0.5),
      ),
      itemBuilder: (context, index) {
        final item = _friends[index];
        return _ChatListTile(
          data: item,
          scheme: scheme,
          text: text,
          onTap: () => Navigator.of(context).push(
            MaterialPageRoute(
              builder: (_) => ChatScreen(
                receiverId: item.userId,
                receiverName: item.userName,
                receiverImage: item.profileImage,
                // Replace with actual currentUserId from auth provider
                currentUserId: 'current_user_id',
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildMentorList(ColorScheme scheme, TextTheme text) {
    return Center(
      child: Text(
        'No mentors yet',
        style: text.bodyLarge?.copyWith(color: scheme.onSurfaceVariant),
      ),
    );
  }
}

// ── Reusable tile ─────────────────────────────────────────────────────────────

class _ChatListTile extends StatelessWidget {
  final MessageData data;
  final ColorScheme scheme;
  final TextTheme text;
  final VoidCallback onTap;

  const _ChatListTile({
    required this.data,
    required this.scheme,
    required this.text,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final hasUnread = data.unreadCount != '0' && data.unreadCount.isNotEmpty;

    return InkWell(
      onTap: onTap,
      splashColor: scheme.primary.withOpacity(0.08),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        child: Row(
          children: [
            // Avatar
            _Avatar(
              name: data.userName,
              imageUrl: data.profileImage,
              scheme: scheme,
            ),
            const SizedBox(width: 14),
            // Name + last message
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    data.userName,
                    style: text.titleSmall?.copyWith(
                      fontWeight: FontWeight.w700,
                      color: scheme.onBackground,
                      fontSize: 15,
                    ),
                  ),
                  if (data.latestMessage.isNotEmpty) ...[
                    const SizedBox(height: 3),
                    Text(
                      data.latestMessage,
                      style: text.bodySmall?.copyWith(
                        color: hasUnread
                            ? scheme.onBackground
                            : scheme.onSurfaceVariant,
                        fontWeight: hasUnread
                            ? FontWeight.w600
                            : FontWeight.normal,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ],
              ),
            ),
            const SizedBox(width: 8),
            // Time + unread badge
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                if (data.messageTime.isNotEmpty)
                  Text(
                    data.messageTime,
                    style: text.labelSmall?.copyWith(
                      color: hasUnread
                          ? scheme.primary
                          : scheme.onSurfaceVariant,
                      fontWeight: hasUnread
                          ? FontWeight.w700
                          : FontWeight.normal,
                    ),
                  ),
                if (hasUnread) ...[
                  const SizedBox(height: 4),
                  Container(
                    padding: const EdgeInsets.all(5),
                    decoration: BoxDecoration(
                      color: scheme.primary,
                      shape: BoxShape.circle,
                    ),
                    child: Text(
                      data.unreadCount,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 10,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ],
              ],
            ),
          ],
        ),
      ),
    );
  }
}

// ── Avatar ────────────────────────────────────────────────────────────────────

class _Avatar extends StatelessWidget {
  final String name;
  final String imageUrl;
  final ColorScheme scheme;

  const _Avatar({
    required this.name,
    required this.imageUrl,
    required this.scheme,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 54,
      height: 54,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(color: scheme.primary.withOpacity(0.2), width: 2),
      ),
      child: ClipOval(
        child: imageUrl.isNotEmpty
            ? Image.network(imageUrl, fit: BoxFit.cover)
            : Container(
                color: scheme.primaryContainer,
                child: Center(
                  child: Text(
                    name.isNotEmpty ? name[0].toUpperCase() : '?',
                    style: TextStyle(
                      color: scheme.primary,
                      fontWeight: FontWeight.w700,
                      fontSize: 20,
                    ),
                  ),
                ),
              ),
      ),
    );
  }
}
