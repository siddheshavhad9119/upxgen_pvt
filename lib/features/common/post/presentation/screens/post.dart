// lib/features/common/post/presentation/screens/post.dart
//
// Post screen — exact match of the Kotlin Post screen:
//  • Blue rounded AppBar with hamburger, "Post" title, edit/compose icon
//  • Search bar below AppBar
//  • Feed of posts: avatar, name, field, date-time, body text, image, like/comment/repost/send
//  • 3-dot menu bottom sheet → Save / Share
//  • Comments bottom sheet with input + send button
//  • Compose bottom sheet (triggered by AppBar edit icon):
//      avatar, name, "Uvk Link", description field, camera + gallery buttons, send icon
//  • Floating Network FAB (employer only)

import 'package:flutter/material.dart';
import 'package:upxgen/core/constants/assets.dart';
import 'package:upxgen/core/local/app_prefs.dart';
import 'package:upxgen/core/theme/app_theme.dart';
import 'package:upxgen/widgets/AppShell/appshell.dart';

// ─────────────────────────────────────────────
// DATA MODELS
// ─────────────────────────────────────────────

class _Post {
  final String  id, authorName, field, dateTime, body;
  final String? imageUrl, authorAvatar;
  int           likes;
  int           comments;
  bool          liked;

  _Post({
    required this.id,
    required this.authorName,
    required this.field,
    required this.dateTime,
    required this.body,
    this.imageUrl,
    this.authorAvatar,
    this.likes    = 0,
    this.comments = 0,
    this.liked    = false,
  });
}

class _Comment {
  final String author, text;
  _Comment(this.author, this.text);
}

// ─────────────────────────────────────────────
// POST PAGE
// ─────────────────────────────────────────────

class PostPage extends StatefulWidget {
  const PostPage({super.key});

  @override
  State<PostPage> createState() => _PostPageState();
}

class _PostPageState extends State<PostPage> {

  // ── dummy feed ────────────────────────────────────────────────────────────
  final List<_Post> _posts = [
    _Post(
      id: '1',
      authorName: 'Gauri Bote',
      field: 'Diploma in Mechanical Engineering',
      dateTime: '21-03-2026 10:56 AM',
      body: 'Internal Combustion Engine (Cutaway View)\n'
          'Labels to include: Piston, Cylinder, Crankshaft, '
          'Intake Valve, Exhaust Valve, Spark Plug, Connecting Rod...',
      imageUrl: null, // replace with actual network URL
      likes: 4, comments: 0,
    ),
    _Post(
      id: '2',
      authorName: 'Harsh Mavlikar',
      field: 'Industrial Engineering',
      dateTime: '21-03-2026 10:28 AM',
      body: 'Inventory Management (EOQ Model)\n'
          'Labels: Ordering Cost, Holding Cost, EOQ Point\n\nExplanation:...',
      imageUrl: null,
      likes: 3, comments: 0,
    ),
    _Post(
      id: '3',
      authorName: 'Mayur Gaikwad',
      field: 'Computer Science and Engineering',
      dateTime: '20-03-2026 07:17 PM',
      body: 'Fuel Injection System\n'
          'Labels: Fuel Pump, Injector, Fuel Rail, Throttle Body\n\nExplanation:...',
      imageUrl: null,
      likes: 0, comments: 0,
    ),
  ];

  // dummy comments per post
  final Map<String, List<_Comment>> _comments = {};

  final TextEditingController _searchCtrl  = TextEditingController();
  final TextEditingController _composeCtrl = TextEditingController();
  final TextEditingController _commentCtrl = TextEditingController();

  @override
  void dispose() {
    _searchCtrl.dispose();
    _composeCtrl.dispose();
    _commentCtrl.dispose();
    super.dispose();
  }

  // ── BUILD ─────────────────────────────────────────────────────────────────
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        _buildAppBar(context),
        _buildSearchBar(context),
        Expanded(
          child: ListView.separated(
            physics: const BouncingScrollPhysics(),
            padding: const EdgeInsets.only(bottom: 16),
            itemCount: _posts.length,
            separatorBuilder: (_, __) =>
                Divider(height: 1, color: context.colorScheme.outlineVariant),
            itemBuilder: (_, i) => _buildPostCard(context, _posts[i]),
          ),
        ),
      ],
    );
  }

  // ── APP BAR ───────────────────────────────────────────────────────────────
  Widget _buildAppBar(BuildContext context) {
    final scheme = context.colorScheme;
    return Container(
      decoration: BoxDecoration(
        color: scheme.primary,
        borderRadius: const BorderRadius.only(
          bottomLeft:  Radius.circular(24),
          bottomRight: Radius.circular(24),
        ),
        boxShadow: const [
          BoxShadow(color: Colors.black26, blurRadius: 8, offset: Offset(0, 3)),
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
          // Hamburger
          GestureDetector(
            onTap: AppShell.openDrawer,
            child: Icon(Icons.menu, color: scheme.onPrimary, size: 26),
          ),
          const SizedBox(width: 16),
          Text('Post',
              style: context.textTheme.titleLarge
                  ?.copyWith(color: scheme.onPrimary)),
          const Spacer(),
          // Compose icon (top-right)
          GestureDetector(
            onTap: () => _showComposeSheet(context),
            child: Container(
              padding: const EdgeInsets.all(6),
              decoration: BoxDecoration(
                border: Border.all(color: scheme.onPrimary.withOpacity(0.6)),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Icon(Icons.edit_outlined,
                  color: scheme.onPrimary, size: 20),
            ),
          ),
        ],
      ),
    );
  }

  // ── SEARCH BAR ────────────────────────────────────────────────────────────
  Widget _buildSearchBar(BuildContext context) {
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
                controller: _searchCtrl,
                decoration: InputDecoration(
                  hintText: 'Search...',
                  hintStyle: context.textTheme.bodyMedium?.copyWith(
                      color: context.colorScheme.onBackground.withOpacity(0.4)),
                  border: InputBorder.none,
                  isDense: true,
                  contentPadding: EdgeInsets.zero,
                ),
                style: context.textTheme.bodyMedium,
              ),
            ),
            Icon(Icons.mic_none_outlined,
                color: context.colorScheme.onBackground.withOpacity(0.5),
                size: 22),
            const SizedBox(width: 14),
          ],
        ),
      ),
    );
  }

  // ── POST CARD ─────────────────────────────────────────────────────────────
  Widget _buildPostCard(BuildContext context, _Post post) {
    final scheme = context.colorScheme;
    final expanded = ValueNotifier(false);

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // ── Header row ──────────────────────────────────────────────────
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Avatar
              CircleAvatar(
                radius: 24,
                backgroundColor: scheme.surfaceVariant,
                backgroundImage: post.authorAvatar != null
                    ? NetworkImage(post.authorAvatar!)
                    : null,
                child: post.authorAvatar == null
                    ? Text(post.authorName[0],
                    style: TextStyle(
                        fontWeight: FontWeight.bold,
                        color: scheme.primary))
                    : null,
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(post.authorName,
                        style: context.textTheme.labelLarge
                            ?.copyWith(fontWeight: FontWeight.bold)),
                    Text(post.field,
                        style: context.textTheme.bodySmall
                            ?.copyWith(fontWeight: FontWeight.w600)),
                    Text(post.dateTime,
                        style: context.textTheme.bodySmall),
                  ],
                ),
              ),
              // 3-dot menu
              GestureDetector(
                onTap: () => _showPostMenu(context, post),
                child: Icon(Icons.more_vert,
                    color: scheme.onBackground.withOpacity(0.6), size: 22),
              ),
            ],
          ),

          const SizedBox(height: 10),

          // ── Body text with Read More ──────────────────────────────────
          ValueListenableBuilder<bool>(
            valueListenable: expanded,
            builder: (_, isExp, __) {
              final lines = isExp ? null : 4;
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(post.body,
                      style: context.textTheme.bodyMedium,
                      maxLines: lines,
                      overflow:
                      isExp ? TextOverflow.visible : TextOverflow.ellipsis),
                  if (!isExp && post.body.length > 120)
                    GestureDetector(
                      onTap: () => expanded.value = true,
                      child: Text('Read More',
                          style: context.textTheme.labelMedium
                              ?.copyWith(color: scheme.primary)),
                    ),
                ],
              );
            },
          ),

          // ── Post image ────────────────────────────────────────────────
          if (post.imageUrl != null) ...[
            const SizedBox(height: 10),
            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Image.network(
                post.imageUrl!,
                width: double.infinity,
                fit: BoxFit.cover,
                errorBuilder: (_, __, ___) => Container(
                  height: 180,
                  color: scheme.surfaceVariant,
                  child: Icon(Icons.image_outlined,
                      size: 48, color: scheme.onBackground.withOpacity(0.3)),
                ),
              ),
            ),
          ],

          const SizedBox(height: 10),

          // ── Like count + comment count row ────────────────────────────
          Row(
            children: [
              Icon(Icons.thumb_up_outlined,
                  size: 16, color: scheme.primary),
              const SizedBox(width: 4),
              Text('${post.likes}',
                  style: context.textTheme.bodySmall
                      ?.copyWith(color: scheme.primary)),
              const Spacer(),
              Text('${post.comments} Comments',
                  style: context.textTheme.bodySmall),
            ],
          ),

          Divider(color: scheme.outlineVariant, height: 16),

          // ── Action bar: Like | Comments | Repost | Send ───────────────
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              _actionBtn(
                context,
                icon: post.liked
                    ? Icons.thumb_up
                    : Icons.thumb_up_outlined,
                label: 'Like',
                color: post.liked ? scheme.primary : null,
                onTap: () => setState(() {
                  post.liked = !post.liked;
                  post.likes += post.liked ? 1 : -1;
                }),
              ),
              _actionBtn(
                context,
                icon: Icons.chat_bubble_outline,
                label: 'Comments',
                onTap: () => _showCommentsSheet(context, post),
              ),
              _actionBtn(
                context,
                assetIcon: AppAssets.repost,
                label: 'Repost',
                onTap: () {},
              ),
              _actionBtn(
                context,
                assetIcon: AppAssets.send,
                label: 'Send',
                onTap: () {},
              ),
            ],
          ),
        ],
      ),
    );
  }

  // ── action button helper ──────────────────────────────────────────────────
  Widget _actionBtn(
      BuildContext context, {
        IconData?  icon,
        String?    assetIcon,
        required String    label,
        Color?     color,
        required VoidCallback onTap,
      }) {
    final c = color ?? context.colorScheme.onBackground.withOpacity(0.65);
    return GestureDetector(
      onTap: onTap,
      child: Column(
        children: [
          if (icon != null)
            Icon(icon, size: 22, color: c)
          else if (assetIcon != null)
            Image.asset(assetIcon, width: 22, height: 22, color: c),
          const SizedBox(height: 3),
          Text(label,
              style: context.textTheme.bodySmall?.copyWith(color: c)),
        ],
      ),
    );
  }

  // ─────────────────────────────────────────────────────────────────────────
  // BOTTOM SHEETS
  // ─────────────────────────────────────────────────────────────────────────

  // ── 3-dot menu: Save / Share ──────────────────────────────────────────────
  void _showPostMenu(BuildContext context, _Post post) {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
      builder: (_) {
        return Padding(
          padding: const EdgeInsets.symmetric(vertical: 8),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // drag handle
              Container(
                width: 40, height: 4,
                margin: const EdgeInsets.only(bottom: 12),
                decoration: BoxDecoration(
                  color: Colors.grey.shade300,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              ListTile(
                leading: Image.asset(AppAssets.save,
                    width: 22, height: 22,
                    color: context.colorScheme.onBackground),
                title: const Text('Save'),
                onTap: () { Navigator.pop(context); },
              ),
              ListTile(
                leading: Image.asset(AppAssets.share,
                    width: 22, height: 22,
                    color: context.colorScheme.onBackground),
                title: const Text('Share'),
                onTap: () { Navigator.pop(context); },
              ),
            ],
          ),
        );
      },
    );
  }

  // ── Comments bottom sheet ─────────────────────────────────────────────────
  void _showCommentsSheet(BuildContext context, _Post post) {
    _commentCtrl.clear();
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(24))),
      builder: (ctx) {
        return StatefulBuilder(
          builder: (ctx, setSheet) {
            final comments = _comments[post.id] ?? [];
            final prefs    = AppPrefs.instance;
            final avatar   = prefs.userProfile;

            return DraggableScrollableSheet(
              expand: false,
              initialChildSize: 0.7,
              minChildSize: 0.4,
              maxChildSize: 0.95,
              builder: (_, scrollCtrl) {
                return Padding(
                  padding: EdgeInsets.only(
                      bottom: MediaQuery.of(ctx).viewInsets.bottom),
                  child: Column(
                    children: [
                      // drag handle
                      Container(
                        width: 40, height: 4,
                        margin: const EdgeInsets.symmetric(vertical: 12),
                        decoration: BoxDecoration(
                          color: Colors.grey.shade300,
                          borderRadius: BorderRadius.circular(2),
                        ),
                      ),
                      Text('Comments',
                          style: context.textTheme.titleMedium
                              ?.copyWith(fontWeight: FontWeight.bold)),
                      const SizedBox(height: 8),
                      Expanded(
                        child: comments.isEmpty
                            ? const SizedBox()
                            : ListView.builder(
                          controller: scrollCtrl,
                          padding: const EdgeInsets.symmetric(
                              horizontal: 16, vertical: 8),
                          itemCount: comments.length,
                          itemBuilder: (_, i) {
                            final c = comments[i];
                            return Padding(
                              padding: const EdgeInsets.only(bottom: 12),
                              child: Row(
                                crossAxisAlignment:
                                CrossAxisAlignment.start,
                                children: [
                                  CircleAvatar(
                                    radius: 18,
                                    backgroundColor: context
                                        .colorScheme.surfaceVariant,
                                    child: Text(c.author[0],
                                        style: TextStyle(
                                            color: context
                                                .colorScheme.primary,
                                            fontWeight:
                                            FontWeight.bold)),
                                  ),
                                  const SizedBox(width: 10),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                      CrossAxisAlignment.start,
                                      children: [
                                        Text(c.author,
                                            style: context.textTheme
                                                .labelMedium
                                                ?.copyWith(
                                                fontWeight:
                                                FontWeight.bold)),
                                        Text(c.text,
                                            style: context
                                                .textTheme.bodySmall),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            );
                          },
                        ),
                      ),
                      // ── Comment input row ──────────────────────────────
                      Padding(
                        padding: const EdgeInsets.fromLTRB(12, 8, 12, 16),
                        child: Row(
                          children: [
                            CircleAvatar(
                              radius: 20,
                              backgroundColor:
                              context.colorScheme.surfaceVariant,
                              backgroundImage: avatar.isNotEmpty
                                  ? NetworkImage(avatar)
                                  : null,
                              child: avatar.isEmpty
                                  ? Image.asset(AppAssets.worker,
                                  width: 28, height: 28)
                                  : null,
                            ),
                            const SizedBox(width: 10),
                            Expanded(
                              child: Container(
                                height: 44,
                                decoration: BoxDecoration(
                                  color: context.colorScheme.surface,
                                  borderRadius: BorderRadius.circular(22),
                                  border: Border.all(
                                      color: context
                                          .colorScheme.outlineVariant),
                                ),
                                child: Row(
                                  children: [
                                    const SizedBox(width: 14),
                                    Expanded(
                                      child: TextField(
                                        controller: _commentCtrl,
                                        decoration: InputDecoration(
                                          hintText: 'Write a comment...',
                                          hintStyle: context.textTheme
                                              .bodySmall?.copyWith(
                                              color: context.colorScheme
                                                  .onBackground
                                                  .withOpacity(0.4)),
                                          border: InputBorder.none,
                                          isDense: true,
                                          contentPadding: EdgeInsets.zero,
                                        ),
                                        style: context.textTheme.bodyMedium,
                                      ),
                                    ),
                                    // Send button
                                    GestureDetector(
                                      onTap: () {
                                        final txt =
                                        _commentCtrl.text.trim();
                                        if (txt.isEmpty) return;
                                        final name = prefs.userName
                                            .isNotEmpty
                                            ? prefs.userName
                                            : 'You';
                                        setSheet(() {
                                          _comments
                                              .putIfAbsent(post.id,
                                                  () => [])
                                              .add(_Comment(name, txt));
                                          post.comments++;
                                        });
                                        setState(() {});
                                        _commentCtrl.clear();
                                      },
                                      child: Container(
                                        margin: const EdgeInsets.all(4),
                                        width: 36, height: 36,
                                        decoration: BoxDecoration(
                                          color: context.colorScheme.primary,
                                          shape: BoxShape.circle,
                                        ),
                                        child: Icon(Icons.send_rounded,
                                            color: context
                                                .colorScheme.onPrimary,
                                            size: 18),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                );
              },
            );
          },
        );
      },
    );
  }

  // ── Compose sheet (write new post) ────────────────────────────────────────
  void _showComposeSheet(BuildContext context) {
    _composeCtrl.clear();
    final prefs  = AppPrefs.instance;
    final name   = prefs.userName.isNotEmpty ? prefs.userName : 'User';
    final avatar = prefs.userProfile;

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(24))),
      builder: (ctx) {
        return Padding(
          padding: EdgeInsets.only(
              bottom: MediaQuery.of(ctx).viewInsets.bottom),
          child: Container(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // ── Header row ────────────────────────────────────────
                Row(
                  children: [
                    CircleAvatar(
                      radius: 22,
                      backgroundColor: context.colorScheme.surfaceVariant,
                      backgroundImage: avatar.isNotEmpty
                          ? NetworkImage(avatar)
                          : null,
                      child: avatar.isEmpty
                          ? Image.asset(AppAssets.worker,
                          width: 30, height: 30)
                          : null,
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(name,
                              style: context.textTheme.labelLarge
                                  ?.copyWith(fontWeight: FontWeight.bold)),
                          Text('Uvk Link',
                              style: context.textTheme.bodySmall),
                        ],
                      ),
                    ),
                    // Send / publish icon
                    GestureDetector(
                      onTap: () {
                        final txt = _composeCtrl.text.trim();
                        if (txt.isEmpty) return;
                        setState(() {
                          _posts.insert(
                            0,
                            _Post(
                              id: DateTime.now()
                                  .millisecondsSinceEpoch
                                  .toString(),
                              authorName: name,
                              field:      prefs.designationName.isNotEmpty
                                  ? prefs.designationName
                                  : 'Uvk Link',
                              dateTime: _nowFormatted(),
                              body:     txt,
                            ),
                          );
                        });
                        Navigator.pop(ctx);
                      },
                      child: Container(
                        width: 40, height: 40,
                        decoration: const BoxDecoration(
                          shape: BoxShape.circle,
                          color: Color(0xFF5C6BC0),
                        ),
                        child: const Icon(Icons.send_rounded,
                            color: Colors.white, size: 20),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 14),

                // ── Description field ─────────────────────────────────
                Container(
                  height: 48,
                  decoration: BoxDecoration(
                    color: context.colorScheme.surface,
                    borderRadius: BorderRadius.circular(24),
                    border: Border.all(
                        color: context.colorScheme.outlineVariant),
                  ),
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: TextField(
                    controller: _composeCtrl,
                    decoration: InputDecoration(
                      hintText: 'Add a description to your post...',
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

                // ── Large blank writing area ───────────────────────────
                const SizedBox(height: 120),

                // ── Camera + Gallery icons ────────────────────────────
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    _circleIconBtn(
                      context,
                      asset: AppAssets.camera,
                      onTap: () {},
                    ),
                    const SizedBox(width: 16),
                    _circleIconBtn(
                      context,
                      asset: AppAssets.gallery,
                      onTap: () {},
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _circleIconBtn(BuildContext context,
      {required String asset, required VoidCallback onTap}) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 50, height: 50,
        decoration: BoxDecoration(
          color: context.colorScheme.surfaceVariant,
          shape: BoxShape.circle,
        ),
        padding: const EdgeInsets.all(12),
        child: Image.asset(asset,
            color: context.colorScheme.onBackground.withOpacity(0.7)),
      ),
    );
  }

  String _nowFormatted() {
    final n = DateTime.now();
    final dd = n.day.toString().padLeft(2, '0');
    final mm = n.month.toString().padLeft(2, '0');
    final yyyy = n.year;
    final hh = n.hour.toString().padLeft(2, '0');
    final min = n.minute.toString().padLeft(2, '0');
    final ampm = n.hour < 12 ? 'AM' : 'PM';
    final h12 = n.hour % 12 == 0 ? 12 : n.hour % 12;
    return '$dd-$mm-$yyyy ${h12.toString().padLeft(2, '0')}:$min $ampm';
  }
}