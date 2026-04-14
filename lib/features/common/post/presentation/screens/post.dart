// lib/features/common/post/presentation/screens/post.dart
//
// Enhanced Post screen — exact match of all 8 Kotlin images:
//
// Feed (Image 2, 3, 8):
//   • AppBar: hamburger + "Post" + edit icon
//   • Search bar
//   • Post cards: avatar, name (bold), field (bold), datetime, body,
//     full-width image, like count + comment count, Like/Comments/Repost/Send
//
// Compose (Image 1, 7) — showDialog (NOT bottom sheet):
//   • Blurred/dimmed background (barrier)
//   • White dialog card — NOT full screen
//   • Avatar + name + field + purple send icon (top-right)
//   • Multiline text field "Add a description to your post..."
//   • Selected image preview inside dialog
//   • Camera + Gallery circle buttons at bottom
//
// 3-dot menu (Image 2, 3):
//   • Own post  → Save / Share / Delete Post
//   • Other post → Save / Share
//
// Repost bottom sheet (Image 8):
//   • "Repost With your thoughts" — edit icon + description
//   • "Repost" — repost icon + description
//
// Comments bottom sheet (Image 4, 5, 6):
//   • "Comments" title
//   • Comment row: avatar, name, time elapsed, like icon
//   • "Like N | Reply N" below each comment
//   • Reply row (indented): avatar, name, time, text
//   • "See More Replies" in blue
//   • Input: avatar + "Write a comment..." + blue send button

import 'dart:io';
import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:upxgen/core/constants/assets.dart';
import 'package:upxgen/core/local/app_prefs.dart';
import 'package:upxgen/core/theme/app_theme.dart';
import 'package:upxgen/widgets/AppShell/appshell.dart';

// ─────────────────────────────────────────────
// DATA MODELS
// ─────────────────────────────────────────────

class _Reply {
  final String author;
  final String? avatarUrl;
  String text;
  int    likes;
  int    elapsed; // seconds since posted
  _Reply({
    required this.author,
    required this.text,
    this.avatarUrl,
    this.likes   = 0,
    this.elapsed = 0,
  });
}

class _Comment {
  final String  author;
  final String? avatarUrl;
  String        text;
  int           likes;
  int           elapsed;
  bool          likedByMe;
  List<_Reply>  replies;

  _Comment({
    required this.author,
    required this.text,
    this.avatarUrl,
    this.likes     = 0,
    this.elapsed   = 0,
    this.likedByMe = false,
    List<_Reply>? replies,
  }) : replies = replies ?? [];
}

class _Post {
  final String  id;
  final String  authorName;
  final String  field;
  final String  dateTime;
  String        body;
  String?       imageUrl;
  File?         imageFile;
  final String? authorAvatar;
  final bool    isOwn;        // true = logged-in user's post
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
    this.imageFile,
    this.authorAvatar,
    this.isOwn    = false,
    this.likes    = 0,
    this.comments = 0,
    this.liked    = false,
  });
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

  // ── Feed data ─────────────────────────────────────────────────────────────
  final List<_Post> _posts = [
    _Post(
      id: '1',
      authorName: 'Gauri Bote',
      field: 'Diploma in Mechanical Engineering',
      dateTime: '21-03-2026 10:56 AM',
      body: 'Internal Combustion Engine (Cutaway View)\n'
          'Labels to include: Piston, Cylinder, Crankshaft, '
          'Intake Valve, Exhaust Valve, Spark Plug, Connecting Rod...',
      likes: 4, comments: 0,
    ),
    _Post(
      id: '2',
      authorName: 'Harsh Mavlikar',
      field: 'Industrial Engineering',
      dateTime: '21-03-2026 10:28 AM',
      body: 'Inventory Management (EOQ Model)\n'
          'Labels: Ordering Cost, Holding Cost, EOQ Point\n\nExplanation:...',
      likes: 3, comments: 0,
    ),
  ];

  // Per-post comments store
  final Map<String, List<_Comment>> _commentsMap = {};

  final _searchCtrl  = TextEditingController();
  final _commentCtrl = TextEditingController();
  final _composeCtrl = TextEditingController();
  final _imagePicker = ImagePicker();

  // Compose dialog state
  File?   _composeImage;
  bool    _showCompose = false;

  @override
  void dispose() {
    _searchCtrl.dispose();
    _commentCtrl.dispose();
    _composeCtrl.dispose();
    super.dispose();
  }

  // ── helpers ───────────────────────────────────────────────────────────────
  String get _myName =>
      AppPrefs.instance.userName.isNotEmpty
          ? AppPrefs.instance.userName : 'You';
  String get _myAvatar => AppPrefs.instance.userProfile;
  String get _myField  =>
      AppPrefs.instance.designationName.isNotEmpty
          ? AppPrefs.instance.designationName : 'Software Engineering';

  String _elapsed(int seconds) {
    if (seconds < 60)  return '${seconds}s';
    if (seconds < 3600) return '${seconds ~/ 60}m';
    return '${seconds ~/ 3600}h';
  }

  String _nowFormatted() {
    final n = DateTime.now();
    final h = n.hour % 12 == 0 ? 12 : n.hour % 12;
    final ampm = n.hour < 12 ? 'AM' : 'PM';
    return '${n.day.toString().padLeft(2,'0')}-'
        '${n.month.toString().padLeft(2,'0')}-${n.year} '
        '${h.toString().padLeft(2,'0')}:'
        '${n.minute.toString().padLeft(2,'0')} $ampm';
  }

  // ── BUILD ─────────────────────────────────────────────────────────────────
  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        // ── Main feed ───────────────────────────────────────────────────────
        Column(
          children: [
            _buildAppBar(context),
            _buildSearchBar(context),
            Expanded(
              child: ListView.separated(
                physics: const BouncingScrollPhysics(),
                padding: const EdgeInsets.only(bottom: 16),
                itemCount: _posts.length,
                separatorBuilder: (_, __) => Divider(
                    height: 1,
                    color: context.colorScheme.outlineVariant),
                itemBuilder: (_, i) =>
                    _buildPostCard(context, _posts[i]),
              ),
            ),
          ],
        ),

        // ── Compose dialog overlay ───────────────────────────────────────────
        if (_showCompose) _buildComposeOverlay(context),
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
        bottom: 16, left: 16, right: 16,
      ),
      child: Row(
        children: [
          GestureDetector(
            onTap: AppShell.openDrawer,
            child: Icon(Icons.menu, color: scheme.onPrimary, size: 26),
          ),
          const SizedBox(width: 16),
          Text('Post',
              style: context.textTheme.titleLarge
                  ?.copyWith(color: scheme.onPrimary)),
          const Spacer(),
          // Compose icon (top-right) — AppAssets.write
          GestureDetector(
            onTap: () {
              _composeCtrl.clear();
              setState(() { _composeImage = null; _showCompose = true; });
            },
            child: Image.asset(
              AppAssets.write,
              width: 28, height: 28,
              color: scheme.onPrimary,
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
                      color: context.colorScheme.onBackground
                          .withOpacity(0.4)),
                  border: InputBorder.none,
                  isDense: true,
                  contentPadding: EdgeInsets.zero,
                ),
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
    final scheme  = context.colorScheme;
    final expanded = ValueNotifier(false);

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header row
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CircleAvatar(
                radius: 24,
                backgroundColor: scheme.surfaceVariant,
                backgroundImage: post.authorAvatar != null
                    ? NetworkImage(post.authorAvatar!) : null,
                child: post.authorAvatar == null
                    ? Image.asset(AppAssets.worker, width: 32, height: 32)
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
              // 3-dot menu — AppAssets.dots (natural color)
              GestureDetector(
                onTap: () => _showPostMenu(context, post),
                child: Image.asset(
                  AppAssets.dots,
                  width: 20, height: 20,
                ),
              ),
            ],
          ),

          const SizedBox(height: 10),

          // Body with Read More
          ValueListenableBuilder<bool>(
            valueListenable: expanded,
            builder: (_, isExp, __) => Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(post.body,
                    style: context.textTheme.bodyMedium,
                    maxLines: isExp ? null : 4,
                    overflow: isExp
                        ? TextOverflow.visible
                        : TextOverflow.ellipsis),
                if (!isExp && post.body.length > 120)
                  GestureDetector(
                    onTap: () => expanded.value = true,
                    child: Text('Read More',
                        style: context.textTheme.labelMedium
                            ?.copyWith(color: scheme.primary)),
                  ),
              ],
            ),
          ),

          // Post image
          if (post.imageFile != null || post.imageUrl != null) ...[
            const SizedBox(height: 10),
            ClipRRect(
              borderRadius: BorderRadius.circular(0),
              child: post.imageFile != null
                  ? Image.file(post.imageFile!,
                  width: double.infinity, fit: BoxFit.cover)
                  : Image.network(post.imageUrl!,
                  width: double.infinity, fit: BoxFit.cover,
                  errorBuilder: (_, __, ___) => Container(
                    height: 180,
                    color: scheme.surfaceVariant,
                  )),
            ),
          ],

          const SizedBox(height: 10),

          // Like count + comment count row
          Row(
            children: [
              Image.asset(AppAssets.likeCount,
                  width: 18, height: 18),   // natural asset color
              const SizedBox(width: 4),
              Text('${post.likes}',
                  style: context.textTheme.bodySmall),
              const Spacer(),
              Text('${post.comments} Comments',
                  style: context.textTheme.bodySmall),
            ],
          ),

          Divider(color: scheme.outlineVariant, height: 16),

          // Action bar — exact asset icons matching Kotlin
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              _actionBtn(context,
                  assetIcon: post.liked
                      ? AppAssets.likeCount   // filled thumb when liked
                      : AppAssets.like,       // outline thumb when not liked
                  label: 'Like',
                  color: post.liked ? scheme.primary : null,
                  onTap: () => setState(() {
                    post.liked = !post.liked;
                    post.likes += post.liked ? 1 : -1;
                  })),
              _actionBtn(context,
                  assetIcon: AppAssets.comment,
                  label: 'Comments',
                  onTap: () => _showCommentsSheet(context, post)),
              _actionBtn(context,
                  assetIcon: AppAssets.repost,
                  label: 'Repost',
                  onTap: () => _showRepostSheet(context, post)),
              _actionBtn(context,
                  assetIcon: AppAssets.send,
                  label: 'Send',
                  onTap: () {}),
            ],
          ),
        ],
      ),
    );
  }

  Widget _actionBtn(BuildContext context, {
    String?       assetIcon,
    IconData?     icon,
    required String       label,
    Color?        color,
    required VoidCallback onTap,
  }) {
    // Use theme color only when explicitly passed (liked state)
    // otherwise use natural asset colors (no tint = matches Kotlin)
    final labelColor = color ??
        context.colorScheme.onBackground.withOpacity(0.65);
    return GestureDetector(
      onTap: onTap,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (assetIcon != null)
            Image.asset(
              assetIcon,
              width: 24, height: 24,
              // Only apply color tint when liked (blue), otherwise natural
              color: color,
            )
          else if (icon != null)
            Icon(icon, size: 24, color: labelColor),
          const SizedBox(height: 3),
          Text(label,
              style: context.textTheme.bodySmall
                  ?.copyWith(color: labelColor, fontSize: 12)),
        ],
      ),
    );
  }

  // ─────────────────────────────────────────────
  // COMPOSE DIALOG (Images 1 & 7)
  // NOT a bottom sheet — shows as a centered dialog
  // with blurred background behind it
  // ─────────────────────────────────────────────
  Widget _buildComposeOverlay(BuildContext context) {
    final scheme = context.colorScheme;
    final avatar = _myAvatar;

    return GestureDetector(
      // Tap outside → dismiss
      onTap: () => setState(() => _showCompose = false),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 3, sigmaY: 3),
        child: Container(
          color: Colors.black.withOpacity(0.35),
          child: Center(
            child: GestureDetector(
              // Prevent tap inside from dismissing
              onTap: () {},
              child: Container(
                margin: const EdgeInsets.symmetric(
                    horizontal: 16, vertical: 40),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: StatefulBuilder(
                  builder: (ctx, setDialog) => SingleChildScrollView(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        // ── Header: avatar + name + send icon ──────────
                        Padding(
                          padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
                          child: Row(
                            children: [
                              CircleAvatar(
                                radius: 22,
                                backgroundColor: scheme.surfaceVariant,
                                backgroundImage: avatar.isNotEmpty
                                    ? NetworkImage(avatar) : null,
                                child: avatar.isEmpty
                                    ? Image.asset(AppAssets.worker,
                                    width: 30, height: 30)
                                    : null,
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment:
                                  CrossAxisAlignment.start,
                                  children: [
                                    Text(_myName,
                                        style: context.textTheme.labelLarge
                                            ?.copyWith(
                                            fontWeight:
                                            FontWeight.bold)),
                                    Text(_myField,
                                        style: context.textTheme.bodySmall),
                                  ],
                                ),
                              ),
                              // Purple triangle send icon — AppAssets.postSend (plain, no circle)
                              GestureDetector(
                                onTap: _submitCompose,
                                child: Image.asset(
                                  AppAssets.postSend,
                                  width: 44, height: 44,
                                ),
                              ),
                            ],
                          ),
                        ),

                        const SizedBox(height: 12),

                        // ── Description text field ─────────────────────
                        Padding(
                          padding:
                          const EdgeInsets.symmetric(horizontal: 16),
                          child: Container(
                            decoration: BoxDecoration(
                              color: scheme.surface,
                              borderRadius: BorderRadius.circular(24),
                              border: Border.all(
                                  color: scheme.outlineVariant),
                            ),
                            padding: const EdgeInsets.symmetric(
                                horizontal: 16, vertical: 4),
                            child: TextField(
                              controller: _composeCtrl,
                              maxLines: 4,
                              minLines: 2,
                              decoration: InputDecoration(
                                hintText:
                                'Add a description to your post...',
                                hintStyle:
                                context.textTheme.bodyMedium?.copyWith(
                                    color: scheme.onBackground
                                        .withOpacity(0.4)),
                                border: InputBorder.none,
                                isDense: true,
                              ),
                            ),
                          ),
                        ),

                        // ── Selected image preview ─────────────────────
                        if (_composeImage != null) ...[
                          const SizedBox(height: 10),
                          Stack(
                            children: [
                              ClipRRect(
                                borderRadius: const BorderRadius.only(
                                  bottomLeft: Radius.circular(20),
                                  bottomRight: Radius.circular(20),
                                ),
                                child: Image.file(
                                  _composeImage!,
                                  width: double.infinity,
                                  height: 200,
                                  fit: BoxFit.cover,
                                ),
                              ),
                              // Remove image X button
                              Positioned(
                                top: 8, right: 8,
                                child: GestureDetector(
                                  onTap: () => setDialog(
                                          () => _composeImage = null),
                                  child: Container(
                                    width: 28, height: 28,
                                    decoration: const BoxDecoration(
                                      color: Colors.black54,
                                      shape: BoxShape.circle,
                                    ),
                                    child: const Icon(Icons.close,
                                        color: Colors.white, size: 16),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ] else ...[
                          // blank writing area (reduced so icons stay visible)
                          const SizedBox(height: 200),
                        ],

                        // ── Camera + Gallery buttons ───────────────────
                        Padding(
                          padding:
                          const EdgeInsets.fromLTRB(16, 12, 16, 20),
                          child: Row(
                            mainAxisAlignment:
                            MainAxisAlignment.center,
                            children: [
                              _composeIconBtn(
                                assetIcon: AppAssets.camera,
                                onTap: () async {
                                  final f =
                                  await _imagePicker.pickImage(
                                      source: ImageSource.camera);
                                  if (f != null) {
                                    setDialog(() =>
                                    _composeImage =
                                        File(f.path));
                                  }
                                },
                              ),
                              const SizedBox(width: 16),
                              _composeIconBtn(
                                assetIcon: AppAssets.gallery,
                                onTap: () async {
                                  final f =
                                  await _imagePicker.pickImage(
                                      source: ImageSource.gallery);
                                  if (f != null) {
                                    setDialog(() =>
                                    _composeImage =
                                        File(f.path));
                                  }
                                },
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),       // Column
                  ),         // SingleChildScrollView
                ),         // StatefulBuilder
              ),           // Container (white card)
            ),             // GestureDetector (inner)
          ),               // Center
        ),                 // Container (barrier)
      ),                   // BackdropFilter
    );                     // GestureDetector (outer dismiss)
  }

  Widget _composeIconBtn({
    required String       assetIcon,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Image.asset(assetIcon),
    );
  }

  void _submitCompose() {
    final txt = _composeCtrl.text.trim();
    if (txt.isEmpty && _composeImage == null) return;
    setState(() {
      _posts.insert(
        0,
        _Post(
          id:         DateTime.now().millisecondsSinceEpoch.toString(),
          authorName: _myName,
          field:      _myField,
          dateTime:   'Just now',
          body:       txt,
          imageFile:  _composeImage,
          isOwn:      true,
        ),
      );
      _showCompose  = false;
      _composeImage = null;
    });
    _composeCtrl.clear();
  }

  // ─────────────────────────────────────────────
  // 3-DOT MENU  (Images 2 & 3)
  // Own post   → Save / Share / Delete Post
  // Other post → Save / Share
  // ─────────────────────────────────────────────
  void _showPostMenu(BuildContext context, _Post post) {
    final scheme = context.colorScheme;
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
          borderRadius:
          BorderRadius.vertical(top: Radius.circular(20))),
      builder: (_) => Padding(
        padding: const EdgeInsets.symmetric(vertical: 8),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // drag handle
            Container(
              width: 40, height: 4,
              margin: const EdgeInsets.only(bottom: 12),
              decoration: BoxDecoration(
                  color: Colors.grey[300],
                  borderRadius: BorderRadius.circular(2)),
            ),
            ListTile(
              leading: Image.asset(AppAssets.save,
                  width: 22, height: 22),
              title: const Text('Save'),
              onTap: () => Navigator.pop(context),
            ),
            ListTile(
              leading: Image.asset(AppAssets.share,
                  width: 22, height: 22),
              title: const Text('Share'),
              onTap: () => Navigator.pop(context),
            ),
            // Delete only shown for own posts
            if (post.isOwn)
              ListTile(
                leading: Image.asset(AppAssets.delete,
                    width: 22, height: 22,
                    color: scheme.error),
                title: Text('Delete Post',
                    style: TextStyle(color: scheme.error)),
                onTap: () {
                  Navigator.pop(context);
                  setState(() => _posts.removeWhere(
                          (p) => p.id == post.id));
                },
              ),
          ],
        ),
      ),
    );
  }

  // ─────────────────────────────────────────────
  // REPOST BOTTOM SHEET  (Image 8)
  // ─────────────────────────────────────────────
  void _showRepostSheet(BuildContext context, _Post post) {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
          borderRadius:
          BorderRadius.vertical(top: Radius.circular(24))),
      builder: (_) => Padding(
        padding: const EdgeInsets.fromLTRB(20, 16, 20, 32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 40, height: 4,
              margin: const EdgeInsets.only(bottom: 20),
              decoration: BoxDecoration(
                  color: Colors.grey[300],
                  borderRadius: BorderRadius.circular(2)),
            ),
            // Repost with thoughts — AppAssets.write icon
            GestureDetector(
              onTap: () {
                Navigator.pop(context);
                _composeCtrl.clear();
                setState(() {
                  _composeImage = null;
                  _showCompose  = true;
                });
              },
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Image.asset(AppAssets.write,
                      width: 28, height: 28,
                      color: Colors.black87),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text('Repost With your thoughts',
                            style: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 15)),
                        const SizedBox(height: 4),
                        Text(
                          'Create new post with Intern post attached',
                          style: TextStyle(
                              fontSize: 13,
                              color: Colors.grey[600]),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 28),

            // Instant repost — AppAssets.repost icon
            GestureDetector(
              onTap: () {
                Navigator.pop(context);
                setState(() {
                  _posts.insert(
                    0,
                    _Post(
                      id: DateTime.now()
                          .millisecondsSinceEpoch
                          .toString(),
                      authorName: _myName,
                      field:      _myField,
                      dateTime:   'Just now',
                      body:       post.body,
                      imageUrl:   post.imageUrl,
                      imageFile:  post.imageFile,
                      isOwn:      true,
                    ),
                  );
                });
              },
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Image.asset(AppAssets.repost,
                      width: 28, height: 28,
                      color: Colors.black87),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text('Repost',
                            style: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 15)),
                        const SizedBox(height: 4),
                        Text(
                          'Instantly bring Intern post to other feeds',
                          style: TextStyle(
                              fontSize: 13,
                              color: Colors.grey[600]),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ─────────────────────────────────────────────
  // COMMENTS BOTTOM SHEET  (Images 4, 5, 6)
  // ─────────────────────────────────────────────
  void _showCommentsSheet(BuildContext context, _Post post) {
    _commentCtrl.clear();
    // Track which comment is being replied to
    _Comment? replyTarget;

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
          borderRadius:
          BorderRadius.vertical(top: Radius.circular(24))),
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setSheet) {
          final comments =
          _commentsMap.putIfAbsent(post.id, () => []);
          final avatar   = _myAvatar;

          return DraggableScrollableSheet(
            expand: false,
            initialChildSize: 0.7,
            minChildSize: 0.4,
            maxChildSize: 0.95,
            builder: (_, scrollCtrl) => Padding(
              padding: EdgeInsets.only(
                  bottom: MediaQuery.of(ctx).viewInsets.bottom),
              child: Column(
                children: [
                  // drag handle
                  Container(
                    width: 40, height: 4,
                    margin:
                    const EdgeInsets.symmetric(vertical: 12),
                    decoration: BoxDecoration(
                        color: Colors.grey[300],
                        borderRadius: BorderRadius.circular(2)),
                  ),
                  Text('Comments',
                      style: context.textTheme.titleMedium
                          ?.copyWith(fontWeight: FontWeight.bold)),
                  const SizedBox(height: 8),

                  // Comment list
                  Expanded(
                    child: ListView.builder(
                      controller: scrollCtrl,
                      padding: const EdgeInsets.symmetric(
                          horizontal: 16, vertical: 8),
                      itemCount: comments.length,
                      itemBuilder: (_, ci) {
                        final c = comments[ci];
                        return _commentItem(
                          context, c, ci,
                          comments: comments,
                          setSheet: setSheet,
                          post: post,
                          onReply: (tgt) {
                            setSheet(() => replyTarget = tgt);
                            _commentCtrl.clear();
                          },
                        );
                      },
                    ),
                  ),

                  // Reply indicator
                  if (replyTarget != null)
                    Container(
                      color: Colors.grey[100],
                      padding: const EdgeInsets.symmetric(
                          horizontal: 16, vertical: 6),
                      child: Row(
                        children: [
                          Expanded(
                            child: Text(
                              'Replying to ${replyTarget!.author}',
                              style: TextStyle(
                                  fontSize: 12,
                                  color: Colors.grey[600]),
                            ),
                          ),
                          GestureDetector(
                            onTap: () =>
                                setSheet(() => replyTarget = null),
                            child: Icon(Icons.close,
                                size: 16, color: Colors.grey[600]),
                          ),
                        ],
                      ),
                    ),

                  // Comment input
                  Padding(
                    padding:
                    const EdgeInsets.fromLTRB(12, 8, 12, 16),
                    child: Row(
                      children: [
                        CircleAvatar(
                          radius: 20,
                          backgroundColor:
                          context.colorScheme.surfaceVariant,
                          backgroundImage: avatar.isNotEmpty
                              ? NetworkImage(avatar) : null,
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
                              borderRadius:
                              BorderRadius.circular(22),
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
                                      hintStyle: context
                                          .textTheme.bodySmall
                                          ?.copyWith(
                                          color: context
                                              .colorScheme
                                              .onBackground
                                              .withOpacity(0.4)),
                                      border: InputBorder.none,
                                      isDense: true,
                                      contentPadding:
                                      EdgeInsets.zero,
                                    ),
                                  ),
                                ),
                                GestureDetector(
                                  onTap: () {
                                    final txt =
                                    _commentCtrl.text.trim();
                                    if (txt.isEmpty) return;

                                    if (replyTarget != null) {
                                      // Add reply
                                      setSheet(() {
                                        replyTarget!.replies.add(
                                          _Reply(
                                            author:  _myName,
                                            text:    txt,
                                            elapsed: 0,
                                          ),
                                        );
                                        replyTarget = null;
                                      });
                                    } else {
                                      // Add top-level comment
                                      setSheet(() {
                                        comments.add(_Comment(
                                          author:  _myName,
                                          text:    txt,
                                          elapsed: 0,
                                        ));
                                        post.comments++;
                                      });
                                      setState(() {});
                                    }
                                    _commentCtrl.clear();
                                  },
                                  child: Container(
                                    margin: const EdgeInsets.all(4),
                                    width: 38, height: 38,
                                    decoration: BoxDecoration(
                                      color: context.colorScheme.primary,
                                      borderRadius: BorderRadius.circular(10),
                                    ),
                                    padding: const EdgeInsets.all(8),
                                    child: Image.asset(
                                      AppAssets.postSend,
                                      color: Colors.white,
                                    ),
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
            ),
          );
        },
      ),
    );
  }

  // ── Single comment item (Image 5 & 6) ────────────────────────────
  Widget _commentItem(
      BuildContext context,
      _Comment c,
      int idx, {
        required List<_Comment>     comments,
        required StateSetter        setSheet,
        required _Post              post,
        required ValueChanged<_Comment> onReply,
      }) {
    final scheme = context.colorScheme;
    // Show only first reply inline; rest behind "See More Replies"
    final showReplies = c.replies.isNotEmpty;
    final firstReply  = c.replies.isNotEmpty ? c.replies.first : null;

    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // ── Comment row ─────────────────────────────────────────────
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Avatar
              CircleAvatar(
                radius: 20,
                backgroundColor: scheme.surfaceVariant,
                backgroundImage: c.avatarUrl != null
                    ? NetworkImage(c.avatarUrl!) : null,
                child: c.avatarUrl == null
                    ? Image.asset(AppAssets.worker,
                    width: 26, height: 26)
                    : null,
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Name + time
                    Row(
                      children: [
                        Text(c.author,
                            style: context.textTheme.labelMedium
                                ?.copyWith(
                                fontWeight: FontWeight.bold)),
                        const SizedBox(width: 8),
                        Text(_elapsed(c.elapsed),
                            style: context.textTheme.bodySmall),
                      ],
                    ),
                    const SizedBox(height: 3),
                    Text(c.text, style: context.textTheme.bodyMedium),
                    const SizedBox(height: 6),
                    // Like N | Reply N
                    Row(
                      children: [
                        GestureDetector(
                          onTap: () => setSheet(() {
                            c.likedByMe = !c.likedByMe;
                            c.likes += c.likedByMe ? 1 : -1;
                          }),
                          child: Text('Like',
                              style: TextStyle(
                                  fontSize: 13,
                                  fontWeight: FontWeight.w600,
                                  color: c.likedByMe
                                      ? scheme.primary
                                      : Colors.black87)),
                        ),
                        Text('  ${c.likes}',
                            style: const TextStyle(fontSize: 13)),
                        Padding(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 8),
                          child: Container(
                              width: 1, height: 14,
                              color: Colors.grey[400]),
                        ),
                        GestureDetector(
                          onTap: () => onReply(c),
                          child: Text('Reply',
                              style: TextStyle(
                                  fontSize: 13,
                                  fontWeight: FontWeight.w600,
                                  color: c.replies.isNotEmpty
                                      ? scheme.primary
                                      : Colors.black87)),
                        ),
                        Text('  ${c.replies.length}',
                            style: TextStyle(
                                fontSize: 13,
                                color: c.replies.isNotEmpty
                                    ? scheme.primary
                                    : Colors.black87,
                                fontWeight: c.replies.isNotEmpty
                                    ? FontWeight.bold
                                    : FontWeight.normal)),
                      ],
                    ),
                  ],
                ),
              ),
              // Like icon (thumb) — AppAssets.like / AppAssets.likeCount (natural colors)
              GestureDetector(
                onTap: () => setSheet(() {
                  c.likedByMe = !c.likedByMe;
                  c.likes += c.likedByMe ? 1 : -1;
                }),
                child: Image.asset(
                  c.likedByMe ? AppAssets.likeCount : AppAssets.like,
                  width: 24, height: 24,
                  color: c.likedByMe ? scheme.primary : null,
                ),
              ),
            ],
          ),

          // ── First reply (indented) ──────────────────────────────────
          if (firstReply != null) ...[
            const SizedBox(height: 10),
            Padding(
              padding: const EdgeInsets.only(left: 50),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CircleAvatar(
                    radius: 16,
                    backgroundColor: scheme.surfaceVariant,
                    child: Image.asset(AppAssets.worker,
                        width: 22, height: 22),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Text(firstReply.author,
                                style: context.textTheme.labelSmall
                                    ?.copyWith(
                                    fontWeight: FontWeight.bold)),
                            const SizedBox(width: 8),
                            Text(_elapsed(firstReply.elapsed),
                                style: context.textTheme.bodySmall),
                          ],
                        ),
                        const SizedBox(height: 3),
                        Text(firstReply.text,
                            style: context.textTheme.bodySmall),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],

          // ── See More Replies ────────────────────────────────────────
          if (c.replies.length > 1)
            Padding(
              padding: const EdgeInsets.only(left: 50, top: 8),
              child: GestureDetector(
                onTap: () {},
                child: Text('See More Replies',
                    style: TextStyle(
                        color: context.colorScheme.primary,
                        fontWeight: FontWeight.w600,
                        fontSize: 13)),
              ),
            ),
        ],
      ),
    );
  }
}