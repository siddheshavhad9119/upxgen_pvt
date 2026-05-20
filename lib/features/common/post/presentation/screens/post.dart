// lib/features/common/post/presentation/screens/post.dart
//

import 'dart:io';
import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:image_picker/image_picker.dart';
import 'package:upxgen/core/constants/assets.dart';
import 'package:upxgen/core/encryption/AES_util.dart';
import 'package:upxgen/core/local/app_prefs.dart';
import 'package:upxgen/core/theme/app_theme.dart';
import 'package:upxgen/widgets/AppShell/appshell.dart';
import '../controller/story_post_controller.dart';
import '../controller/comments_controller.dart';
import '../../data/models/story_post_response.dart';

// ─────────────────────────────────────────────
// ANIMATED POST CARD WRAPPER
// ─────────────────────────────────────────────
class _AnimatedPostCard extends StatefulWidget {
  final int index;
  final Widget child;
  const _AnimatedPostCard({required this.index, required this.child});

  @override
  State<_AnimatedPostCard> createState() => _AnimatedPostCardState();
}

class _AnimatedPostCardState extends State<_AnimatedPostCard>
    with SingleTickerProviderStateMixin {
  late final AnimationController _ctrl;
  late final Animation<Offset> _slide;
  late final Animation<double> _fade;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 500),
    );
    _slide = Tween<Offset>(
      begin: const Offset(0, 0.18),
      end: Offset.zero,
    ).animate(CurvedAnimation(parent: _ctrl, curve: Curves.easeOutCubic));
    _fade = Tween<double>(
      begin: 0,
      end: 1,
    ).animate(CurvedAnimation(parent: _ctrl, curve: Curves.easeOut));
    Future.delayed(Duration(milliseconds: 80 * widget.index), () {
      if (mounted) _ctrl.forward();
    });
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => FadeTransition(
    opacity: _fade,
    child: SlideTransition(position: _slide, child: widget.child),
  );
}

// ─────────────────────────────────────────────
// LIKE BOUNCE BUTTON
// ─────────────────────────────────────────────
class _LikeBounceButton extends StatefulWidget {
  final bool liked;
  final VoidCallback onTap;
  final String assetLiked;
  final String assetUnliked;
  final Color? activeColor;
  final String label;

  const _LikeBounceButton({
    required this.liked,
    required this.onTap,
    required this.assetLiked,
    required this.assetUnliked,
    required this.label,
    this.activeColor,
  });

  @override
  State<_LikeBounceButton> createState() => _LikeBounceButtonState();
}

class _LikeBounceButtonState extends State<_LikeBounceButton>
    with SingleTickerProviderStateMixin {
  late final AnimationController _ctrl;
  late final Animation<double> _scale;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 300),
    );
    _scale = TweenSequence([
      TweenSequenceItem(tween: Tween(begin: 1.0, end: 1.35), weight: 40),
      TweenSequenceItem(tween: Tween(begin: 1.35, end: 0.90), weight: 30),
      TweenSequenceItem(tween: Tween(begin: 0.90, end: 1.0), weight: 30),
    ]).animate(CurvedAnimation(parent: _ctrl, curve: Curves.easeInOut));
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  void _handle() {
    HapticFeedback.lightImpact();
    _ctrl.forward(from: 0);
    widget.onTap();
  }

  @override
  Widget build(BuildContext context) {
    final color = widget.liked
        ? (widget.activeColor ?? context.colorScheme.primary)
        : context.colorScheme.onBackground.withOpacity(0.6);
    return GestureDetector(
      onTap: _handle,
      child: ScaleTransition(
        scale: _scale,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Image.asset(
              widget.liked ? widget.assetLiked : widget.assetUnliked,
              width: 24,
              height: 24,
              color: widget.liked ? widget.activeColor : null,
            ),
            const SizedBox(height: 3),
            Text(
              widget.label,
              style: TextStyle(
                fontSize: 12,
                color: color,
                fontWeight: widget.liked ? FontWeight.w600 : FontWeight.normal,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────
// SHIMMER LOADER
// ─────────────────────────────────────────────
class _ShimmerBox extends StatefulWidget {
  final double width, height;
  final double radius;
  const _ShimmerBox({
    required this.width,
    required this.height,
    this.radius = 8,
  });

  @override
  State<_ShimmerBox> createState() => _ShimmerBoxState();
}

class _ShimmerBoxState extends State<_ShimmerBox>
    with SingleTickerProviderStateMixin {
  late final AnimationController _ctrl;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1200),
    )..repeat();
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => AnimatedBuilder(
    animation: _ctrl,
    builder: (_, __) => Container(
      width: widget.width,
      height: widget.height,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(widget.radius),
        gradient: LinearGradient(
          begin: Alignment(-1.5 + _ctrl.value * 3, 0),
          end: Alignment(-0.5 + _ctrl.value * 3, 0),
          colors: const [
            Color(0xFFE8E8E8),
            Color(0xFFF5F5F5),
            Color(0xFFE8E8E8),
          ],
        ),
      ),
    ),
  );
}

// ─────────────────────────────────────────────
// RIPPLE SEND BUTTON
// ─────────────────────────────────────────────
class _RippleSendButton extends StatefulWidget {
  final VoidCallback onTap;
  final Widget child;
  const _RippleSendButton({required this.onTap, required this.child});

  @override
  State<_RippleSendButton> createState() => _RippleSendButtonState();
}

class _RippleSendButtonState extends State<_RippleSendButton>
    with SingleTickerProviderStateMixin {
  late final AnimationController _ctrl;
  late final Animation<double> _scale;
  late final Animation<double> _opacity;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 400),
    );
    _scale = Tween(
      begin: 0.8,
      end: 1.6,
    ).animate(CurvedAnimation(parent: _ctrl, curve: Curves.easeOut));
    _opacity = Tween(
      begin: 0.4,
      end: 0.0,
    ).animate(CurvedAnimation(parent: _ctrl, curve: Curves.easeOut));
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  void _handle() {
    _ctrl.forward(from: 0);
    widget.onTap();
  }

  @override
  Widget build(BuildContext context) => GestureDetector(
    onTap: _handle,
    child: AnimatedBuilder(
      animation: _ctrl,
      builder: (_, child) => Stack(
        alignment: Alignment.center,
        children: [
          if (_ctrl.isAnimating)
            Transform.scale(
              scale: _scale.value,
              child: Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: context.colorScheme.primary.withOpacity(
                    _opacity.value,
                  ),
                ),
              ),
            ),
          child!,
        ],
      ),
      child: widget.child,
    ),
  );
}

// ─────────────────────────────────────────────
// POST PAGE  (ConsumerStatefulWidget)
// ─────────────────────────────────────────────
class PostPage extends ConsumerStatefulWidget {
  const PostPage({super.key});

  @override
  ConsumerState<PostPage> createState() => _PostPageState();
}

class _PostPageState extends ConsumerState<PostPage>
    with TickerProviderStateMixin {
  final _searchCtrl = TextEditingController();
  final _composeCtrl = TextEditingController();
  final _imagePicker = ImagePicker();

  File? _composeImage;
  bool _showCompose = false;

  late final AnimationController _composeAnim;
  late final Animation<double> _composeScale;
  late final Animation<double> _composeFade;

  late final AnimationController _fabPulse;
  late final Animation<double> _fabScale;

  // ── Prefs ──────────────────────────────────────────────────────────────────
  // String get _myName => AppPrefs.instance.userName.isNotEmpty
  //     ? AppPrefs.instance.userName
  //     : 'You';
  // String get _myAvatar => AppPrefs.instance.userProfile;
  // String get _myField => AppPrefs.instance.designationName.isNotEmpty
  //     ? AppPrefs.instance.designationName
  //     : 'Software Engineering';

  String _decrypt(String value) {
    if (value.isEmpty) return '';
    try {
      return AESUtil.decrypt(
        base64Encrypted: value,
        base64Key: AppPrefs.instance.encryptionKey,
        base64Iv: AppPrefs.instance.encryptionIv,
      );
    } catch (_) {
      return value; // already plain text, return as-is
    }
  }


  String get _myAvatar {
    final raw = AppPrefs.instance.userProfile;
    if (raw.isEmpty) return '';
    if (raw.startsWith('http')) return raw;
    // Decrypt if it looks encrypted (contains = signs and long base64)
    String filename = raw;
    if (raw.length > 50 && raw.contains('=')) {
      try {
        filename = AESUtil.decrypt(
          base64Encrypted: raw,
          base64Key: AppPrefs.instance.encryptionKey,
          base64Iv: AppPrefs.instance.encryptionIv,
        );
      } catch (_) {
        filename = raw;
      }
    }
    if (filename.isEmpty) return '';
    return 'https://upxgen.com/UpxgenDev/uploads/profile_image/$filename';
  }

  String _decryptIfNeeded(String raw) {
    if (raw.isEmpty) return '';
    if (raw.length > 30 && raw.endsWith('=')) {
      try {
        return AESUtil.decrypt(
          base64Encrypted: raw,
          base64Key: AppPrefs.instance.encryptionKey,
          base64Iv: AppPrefs.instance.encryptionIv,
        );
      } catch (_) {}
    }
    return raw;
  }

  String get _myName {
    final raw = AppPrefs.instance.userName;
    final dec = _decryptIfNeeded(raw);
    return dec.isNotEmpty ? dec : 'You';
  }

  String get _myField {
    final raw = AppPrefs.instance.designationName;
    final dec = _decryptIfNeeded(raw);
    return dec.isNotEmpty ? dec : 'Software Engineering';
  }


  @override
  void initState() {
    super.initState();
    _composeAnim = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 380),
    );
    _composeScale = CurvedAnimation(
      parent: _composeAnim,
      curve: Curves.elasticOut,
      reverseCurve: Curves.easeInCubic,
    );
    _composeFade = CurvedAnimation(parent: _composeAnim, curve: Curves.easeOut);

    _fabPulse = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 900),
    )..repeat(reverse: true);
    _fabScale = Tween(
      begin: 1.0,
      end: 1.08,
    ).animate(CurvedAnimation(parent: _fabPulse, curve: Curves.easeInOut));
  }

  @override
  void dispose() {
    _searchCtrl.dispose();
    _composeCtrl.dispose();
    _composeAnim.dispose();
    _fabPulse.dispose();
    super.dispose();
  }

  // ── Compose ────────────────────────────────────────────────────────────────
  void _openCompose() {
    _composeCtrl.clear();
    setState(() {
      _composeImage = null;
      _showCompose = true;
    });
    _composeAnim.forward(from: 0);
    HapticFeedback.mediumImpact();
  }

  void _closeCompose() {
    _composeAnim.reverse().then((_) {
      if (mounted) setState(() => _showCompose = false);
    });
  }

  Future<void> _submitCompose() async {
    final txt = _composeCtrl.text.trim();
    if (txt.isEmpty && _composeImage == null) return;

    HapticFeedback.mediumImpact();
    _closeCompose();

    await ref
        .read(storyPostControllerProvider.notifier)
        .createPost(
          body: txt,
          image: _composeImage,
          authorName: _myName,
          field: _myField,
        );

    _composeCtrl.clear();
    setState(() => _composeImage = null);
  }

  // ─────────────────────────────────────────────
  // BUILD
  // ─────────────────────────────────────────────
  @override
  Widget build(BuildContext context) {
    final postState = ref.watch(storyPostControllerProvider);

    return Stack(
      children: [
        Column(
          children: [
            _buildAppBar(context),
            _buildSearchBar(context),
            Expanded(
              child: postState.isLoading
                  ? _buildShimmerList()
                  : postState.error != null && postState.posts.isEmpty
                  ? _buildError(postState.error!)
                  : RefreshIndicator(
                      color: context.colorScheme.primary,
                      onRefresh: () => ref
                          .read(storyPostControllerProvider.notifier)
                          .fetchPosts(),
                      child: ListView.separated(
                        physics: const BouncingScrollPhysics(
                          parent: AlwaysScrollableScrollPhysics(),
                        ),
                        padding: const EdgeInsets.only(bottom: 24),
                        itemCount: postState.posts.length,
                        separatorBuilder: (_, __) => Divider(
                          height: 1,
                          color: context.colorScheme.outlineVariant,
                        ),
                        itemBuilder: (_, i) => _AnimatedPostCard(
                          index: i,
                          child: _buildPostCard(context, postState.posts[i]),
                        ),
                      ),
                    ),
            ),
          ],
        ),
        if (_showCompose) _buildComposeOverlay(context),
      ],
    );
  }

  // ── Shimmer loading list ───────────────────────────────────────────────────
  Widget _buildShimmerList() => ListView.separated(
    padding: const EdgeInsets.all(16),
    itemCount: 4,
    separatorBuilder: (_, __) => const SizedBox(height: 16),
    itemBuilder: (_, __) => Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            _ShimmerBox(width: 48, height: 48, radius: 24),
            const SizedBox(width: 12),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _ShimmerBox(width: 140, height: 14),
                const SizedBox(height: 6),
                _ShimmerBox(width: 100, height: 12),
              ],
            ),
          ],
        ),
        const SizedBox(height: 12),
        _ShimmerBox(width: double.infinity, height: 16),
        const SizedBox(height: 6),
        _ShimmerBox(width: double.infinity, height: 16),
        const SizedBox(height: 6),
        _ShimmerBox(width: 200, height: 16),
      ],
    ),
  );

  Widget _buildError(String error) => Center(
    child: Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(Icons.error_outline, color: context.colorScheme.error, size: 48),
        const SizedBox(height: 12),
        Text('Something went wrong', style: context.textTheme.titleMedium),
        const SizedBox(height: 8),
        ElevatedButton(
          onPressed: () =>
              ref.read(storyPostControllerProvider.notifier).fetchPosts(),
          child: const Text('Retry'),
        ),
      ],
    ),
  );

  // ── APP BAR ───────────────────────────────────────────────────────────────
  Widget _buildAppBar(BuildContext context) {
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
            'Post',
            style: context.textTheme.titleLarge?.copyWith(
              color: scheme.onPrimary,
            ),
          ),
          const Spacer(),
          ScaleTransition(
            scale: _fabScale,
            child: GestureDetector(
              onTap: _openCompose,
              child: Image.asset(
                AppAssets.write,
                width: 28,
                height: 28,
                color: scheme.onPrimary,
              ),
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
              // child: TextField(
              //   controller: _searchCtrl,
              //   decoration: InputDecoration(
              //     hintText: 'Search...',
              //     hintStyle: context.textTheme.bodyMedium?.copyWith(
              //       color: context.colorScheme.onBackground.withOpacity(0.4),
              //     ),
              //     border: InputBorder.none,
              //     isDense: true,
              //     contentPadding: EdgeInsets.zero,
              //   ),
              // ),
              child: TextField(
                controller: _searchCtrl,
                onSubmitted: (val) => ref
                    .read(storyPostControllerProvider.notifier)
                    .fetchPosts(keywords: val.trim()),
                textInputAction: TextInputAction.search,
                decoration: InputDecoration(
                  hintText: 'Search...',
                  hintStyle: context.textTheme.bodyMedium?.copyWith(
                    color: context.colorScheme.onBackground.withOpacity(0.4),
                  ),
                  border: InputBorder.none,
                  isDense: true,
                  contentPadding: EdgeInsets.zero,
                ),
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

  // ── POST CARD ─────────────────────────────────────────────────────────────
  Widget _buildPostCard(BuildContext context, StoryPostResponse post) {
    final scheme = context.colorScheme;
    final expanded = ValueNotifier(false);

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                decoration: (post.isOwn ?? false)
                    ? BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(color: scheme.primary, width: 2),
                      )
                    : null,
                child: CircleAvatar(
                  radius: 24,
                  backgroundColor: scheme.surfaceVariant,
                  backgroundImage: post.authorAvatar != null
                      ? NetworkImage(post.authorAvatar!)
                      : null,
                  child: post.authorAvatar == null
                      ? Image.asset(AppAssets.worker, width: 32, height: 32)
                      : null,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      post.authorName ?? '',
                      style: context.textTheme.labelLarge?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      post.field ?? '',
                      style: context.textTheme.bodySmall?.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    Text(
                      post.dateTime ?? '',
                      style: context.textTheme.bodySmall,
                    ),
                  ],
                ),
              ),
              GestureDetector(
                onTap: () => _showPostMenu(context, post),
                child: Image.asset(AppAssets.dots, width: 20, height: 20),
              ),
            ],
          ),

          const SizedBox(height: 10),

          // Body
          ValueListenableBuilder<bool>(
            valueListenable: expanded,
            builder: (_, isExp, __) => AnimatedSize(
              duration: const Duration(milliseconds: 250),
              curve: Curves.easeOutCubic,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    post.body ?? '',
                    style: context.textTheme.bodyMedium,
                    maxLines: isExp ? null : 4,
                    overflow: isExp
                        ? TextOverflow.visible
                        : TextOverflow.ellipsis,
                  ),
                  if (!isExp && (post.body?.length ?? 0) > 120)
                    GestureDetector(
                      onTap: () => expanded.value = true,
                      child: Text(
                        'Read More',
                        style: context.textTheme.labelMedium?.copyWith(
                          color: scheme.primary,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                ],
              ),
            ),
          ),

          // Image
          if (post.imageUrl != null) ...[
            const SizedBox(height: 10),
            TweenAnimationBuilder<double>(
              tween: Tween(begin: 0, end: 1),
              duration: const Duration(milliseconds: 400),
              builder: (_, v, child) => Opacity(opacity: v, child: child),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(0),
                child: Image.network(
                  post.imageUrl!,
                  width: double.infinity,
                  fit: BoxFit.cover,
                  loadingBuilder: (_, child, progress) => progress == null
                      ? child
                      : _ShimmerBox(
                          width: double.infinity,
                          height: 200,
                          radius: 0,
                        ),
                  errorBuilder: (_, __, ___) =>
                      Container(height: 180, color: scheme.surfaceVariant),
                ),
              ),
            ),
          ],

          const SizedBox(height: 10),

          // Like + comment count row
          Row(
            children: [
              Image.asset(AppAssets.likeCount, width: 18, height: 18),
              const SizedBox(width: 4),
              // TweenAnimationBuilder<int>(
              //   tween: IntTween(begin: 0, end: post.likes ?? 0),
              //   duration: const Duration(milliseconds: 600),
              //   curve: Curves.easeOutCubic,
              //   builder: (_, val, __) =>
              //       Text('$val', style: context.textTheme.bodySmall),
              // ),
              TweenAnimationBuilder<int>(
                key: ValueKey('likes_${post.id}_${post.likes}'),
                tween: IntTween(begin: post.likes, end: post.likes),
                duration: const Duration(milliseconds: 400),
                curve: Curves.easeOutCubic,
                builder: (_, val, __) =>
                    Text('$val', style: context.textTheme.bodySmall),
              ),
              const Spacer(),
              Text(
                '${post.comments ?? 0} Comments',
                style: context.textTheme.bodySmall,
              ),
            ],
          ),

          Divider(color: scheme.outlineVariant, height: 16),

          // Action bar
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              _LikeBounceButton(
                liked: post.liked ?? false,
                assetLiked: AppAssets.likeCount,
                assetUnliked: AppAssets.like,
                label: 'Like',
                activeColor: scheme.primary,
                onTap: () => ref
                    .read(storyPostControllerProvider.notifier)
                    .toggleLike(post.id!),
              ),
              _actionBtn(
                context,
                assetIcon: AppAssets.comment,
                label: 'Comments',
                onTap: () => _showCommentsSheet(context, post),
              ),
              _actionBtn(
                context,
                assetIcon: AppAssets.repost,
                label: 'Repost',
                onTap: () => _showRepostSheet(context, post),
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

  Widget _actionBtn(
    BuildContext context, {
    String? assetIcon,
    IconData? icon,
    required String label,
    Color? color,
    required VoidCallback onTap,
  }) {
    final labelColor =
        color ?? context.colorScheme.onBackground.withOpacity(0.65);
    return GestureDetector(
      onTap: () {
        HapticFeedback.selectionClick();
        onTap();
      },
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (assetIcon != null)
            Image.asset(assetIcon, width: 24, height: 24, color: color)
          else if (icon != null)
            Icon(icon, size: 24, color: labelColor),
          const SizedBox(height: 3),
          Text(
            label,
            style: context.textTheme.bodySmall?.copyWith(
              color: labelColor,
              fontSize: 12,
            ),
          ),
        ],
      ),
    );
  }

  // ── COMPOSE OVERLAY ───────────────────────────────────────────────────────
  Widget _buildComposeOverlay(BuildContext context) {
    final scheme = context.colorScheme;
    final avatar = _myAvatar;

    return GestureDetector(
      onTap: _closeCompose,
      child: FadeTransition(
        opacity: _composeFade,
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 4, sigmaY: 4),
          child: Container(
            color: Colors.black.withOpacity(0.35),
            child: Center(
              child: GestureDetector(
                onTap: () {},
                child: ScaleTransition(
                  scale: _composeScale,
                  child: Container(
                    margin: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 40,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(20),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.18),
                          blurRadius: 32,
                          offset: const Offset(0, 8),
                        ),
                      ],
                    ),
                    child: StatefulBuilder(
                      builder: (ctx, setDialog) => SingleChildScrollView(
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            // Header
                            Padding(
                              padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
                              child: Row(
                                children: [
                                  CircleAvatar(
                                    radius: 22,
                                    backgroundColor: scheme.surfaceVariant,
                                    backgroundImage: avatar.isNotEmpty
                                        ? NetworkImage(avatar)
                                        : null,
                                    child: avatar.isEmpty
                                        ? Image.asset(
                                            AppAssets.worker,
                                            width: 30,
                                            height: 30,
                                          )
                                        : null,
                                  ),
                                  const SizedBox(width: 12),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          _myName,
                                          style: context.textTheme.labelLarge
                                              ?.copyWith(
                                                fontWeight: FontWeight.bold,
                                              ),
                                        ),
                                        Text(
                                          _myField,
                                          style: context.textTheme.bodySmall,
                                        ),
                                      ],
                                    ),
                                  ),
                                  _RippleSendButton(
                                    onTap: _submitCompose,
                                    child: Image.asset(
                                      AppAssets.postSend,
                                      width: 44,
                                      height: 44,
                                    ),
                                  ),
                                ],
                              ),
                            ),

                            const SizedBox(height: 12),

                            // Text field
                            Padding(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 16,
                              ),
                              child: Container(
                                decoration: BoxDecoration(
                                  color: scheme.surface,
                                  borderRadius: BorderRadius.circular(24),
                                  border: Border.all(
                                    color: scheme.outlineVariant,
                                  ),
                                ),
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 16,
                                  vertical: 4,
                                ),
                                child: TextField(
                                  controller: _composeCtrl,
                                  maxLines: 4,
                                  minLines: 2,
                                  decoration: InputDecoration(
                                    hintText:
                                        'Add a description to your post...',
                                    hintStyle: context.textTheme.bodyMedium
                                        ?.copyWith(
                                          color: scheme.onBackground
                                              .withOpacity(0.4),
                                        ),
                                    border: InputBorder.none,
                                    isDense: true,
                                  ),
                                ),
                              ),
                            ),

                            // Image preview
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
                                  Positioned(
                                    top: 8,
                                    right: 8,
                                    child: GestureDetector(
                                      onTap: () =>
                                          setDialog(() => _composeImage = null),
                                      child: Container(
                                        width: 28,
                                        height: 28,
                                        decoration: const BoxDecoration(
                                          color: Colors.black54,
                                          shape: BoxShape.circle,
                                        ),
                                        child: const Icon(
                                          Icons.close,
                                          color: Colors.white,
                                          size: 16,
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ] else
                              const SizedBox(height: 180),

                            // Camera / Gallery
                            Padding(
                              padding: const EdgeInsets.fromLTRB(
                                16,
                                12,
                                16,
                                20,
                              ),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  GestureDetector(
                                    onTap: () async {
                                      final f = await _imagePicker.pickImage(
                                        source: ImageSource.camera,
                                      );
                                      if (f != null) {
                                        setDialog(
                                          () => _composeImage = File(f.path),
                                        );
                                      }
                                    },
                                    child: Image.asset(AppAssets.camera),
                                  ),
                                  const SizedBox(width: 16),
                                  GestureDetector(
                                    onTap: () async {
                                      final f = await _imagePicker.pickImage(
                                        source: ImageSource.gallery,
                                      );
                                      if (f != null) {
                                        setDialog(
                                          () => _composeImage = File(f.path),
                                        );
                                      }
                                    },
                                    child: Image.asset(AppAssets.gallery),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  // ── 3-DOT MENU ────────────────────────────────────────────────────────────
  void _showPostMenu(BuildContext context, StoryPostResponse post) {
    HapticFeedback.selectionClick();
    final scheme = context.colorScheme;
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (_) => Padding(
        padding: const EdgeInsets.symmetric(vertical: 8),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 40,
              height: 4,
              margin: const EdgeInsets.only(bottom: 12),
              decoration: BoxDecoration(
                color: Colors.grey[300],
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            ListTile(
              leading: Image.asset(AppAssets.save, width: 22, height: 22),
              title: const Text('Save'),
              onTap: () {
                HapticFeedback.selectionClick();
                Navigator.pop(context);
              },
            ),
            ListTile(
              leading: Image.asset(AppAssets.share, width: 22, height: 22),
              title: const Text('Share'),
              onTap: () {
                HapticFeedback.selectionClick();
                Navigator.pop(context);
              },
            ),
            if (post.isOwn ?? false)
              ListTile(
                leading: Image.asset(
                  AppAssets.delete,
                  width: 22,
                  height: 22,
                  color: scheme.error,
                ),
                title: Text(
                  'Delete Post',
                  style: TextStyle(color: scheme.error),
                ),
                onTap: () {
                  HapticFeedback.heavyImpact();
                  Navigator.pop(context);
                  ref
                      .read(storyPostControllerProvider.notifier)
                      .deletePost(post.id!);
                },
              ),
          ],
        ),
      ),
    );
  }

  // ── REPOST SHEET ──────────────────────────────────────────────────────────
  void _showRepostSheet(BuildContext context, StoryPostResponse post) {
    HapticFeedback.selectionClick();
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (_) => Padding(
        padding: const EdgeInsets.fromLTRB(20, 16, 20, 32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 40,
              height: 4,
              margin: const EdgeInsets.only(bottom: 20),
              decoration: BoxDecoration(
                color: Colors.grey[300],
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            GestureDetector(
              onTap: () {
                HapticFeedback.mediumImpact();
                Navigator.pop(context);
                _openCompose();
              },
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Image.asset(
                    AppAssets.write,
                    width: 28,
                    height: 28,
                    color: Colors.black87,
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Repost With your thoughts',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 15,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'Create new post with Intern post attached',
                          style: TextStyle(
                            fontSize: 13,
                            color: Colors.grey[600],
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 28),
            GestureDetector(
              onTap: () {
                HapticFeedback.mediumImpact();
                Navigator.pop(context);
                ref
                    .read(storyPostControllerProvider.notifier)
                    .repost(
                      originalPost: post,
                      myName: _myName,
                      myField: _myField,
                    );
              },
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Image.asset(
                    AppAssets.repost,
                    width: 28,
                    height: 28,
                    color: Colors.black87,
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Repost',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 15,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'Instantly bring Intern post to other feeds',
                          style: TextStyle(
                            fontSize: 13,
                            color: Colors.grey[600],
                          ),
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

  // ── COMMENTS SHEET ────────────────────────────────────────────────────────
  void _showCommentsSheet(BuildContext context, StoryPostResponse post) {
    HapticFeedback.selectionClick();
    final commentCtrl = TextEditingController();
    StoryCommentResponse? replyTarget;

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (ctx) => ProviderScope(
        child: Consumer(
          builder: (ctx, ref, _) {
            final commentsState = ref.watch(
              commentsControllerProvider(post.id!),
            );
            final controller = ref.read(
              commentsControllerProvider(post.id!).notifier,
            );

            return StatefulBuilder(
              builder: (ctx, setSheet) {
                return DraggableScrollableSheet(
                  expand: false,
                  initialChildSize: 0.7,
                  minChildSize: 0.4,
                  maxChildSize: 0.95,
                  builder: (_, scrollCtrl) => Padding(
                    padding: EdgeInsets.only(
                      bottom: MediaQuery.of(ctx).viewInsets.bottom,
                    ),
                    child: Column(
                      children: [
                        // Handle
                        Container(
                          width: 40,
                          height: 4,
                          margin: const EdgeInsets.symmetric(vertical: 12),
                          decoration: BoxDecoration(
                            color: Colors.grey[300],
                            borderRadius: BorderRadius.circular(2),
                          ),
                        ),
                        Text(
                          'Comments',
                          style: context.textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 8),

                        // Comments list
                        Expanded(
                          child: commentsState.isLoading
                              ? const Center(child: CircularProgressIndicator())
                              : commentsState.comments.isEmpty
                              ? Center(
                                  child: Text(
                                    'Be the first to comment!',
                                    style: TextStyle(color: Colors.grey[400]),
                                  ),
                                )
                              : ListView.builder(
                                  controller: scrollCtrl,
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 16,
                                    vertical: 8,
                                  ),
                                  itemCount: commentsState.comments.length,
                                  itemBuilder: (_, ci) => _commentItem(
                                    context,
                                    commentsState.comments[ci],
                                    setSheet: setSheet,
                                    controller: controller,
                                    onReply: (tgt) =>
                                        setSheet(() => replyTarget = tgt),
                                  ),
                                ),
                        ),

                        // Reply banner
                        AnimatedSwitcher(
                          duration: const Duration(milliseconds: 200),
                          child: replyTarget != null
                              ? Container(
                                  key: const ValueKey('reply-banner'),
                                  color: Colors.grey[100],
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 16,
                                    vertical: 6,
                                  ),
                                  child: Row(
                                    children: [
                                      Expanded(
                                        child: Text(
                                          'Replying to ${replyTarget!.author}',
                                          style: TextStyle(
                                            fontSize: 12,
                                            color: Colors.grey[600],
                                          ),
                                        ),
                                      ),
                                      GestureDetector(
                                        onTap: () =>
                                            setSheet(() => replyTarget = null),
                                        child: Icon(
                                          Icons.close,
                                          size: 16,
                                          color: Colors.grey[600],
                                        ),
                                      ),
                                    ],
                                  ),
                                )
                              : const SizedBox.shrink(
                                  key: ValueKey('no-reply'),
                                ),
                        ),

                        // Input
                        Padding(
                          padding: const EdgeInsets.fromLTRB(12, 8, 12, 16),
                          child: Row(
                            children: [
                              CircleAvatar(
                                radius: 20,
                                backgroundColor:
                                    context.colorScheme.surfaceVariant,
                                backgroundImage: _myAvatar.isNotEmpty
                                    ? NetworkImage(_myAvatar)
                                    : null,
                                child: _myAvatar.isEmpty
                                    ? Image.asset(
                                        AppAssets.worker,
                                        width: 28,
                                        height: 28,
                                      )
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
                                      color: context.colorScheme.outlineVariant,
                                    ),
                                  ),
                                  child: Row(
                                    children: [
                                      const SizedBox(width: 14),
                                      Expanded(
                                        child: TextField(
                                          controller: commentCtrl,
                                          decoration: InputDecoration(
                                            hintText: 'Write a comment...',
                                            hintStyle: context
                                                .textTheme
                                                .bodySmall
                                                ?.copyWith(
                                                  color: context
                                                      .colorScheme
                                                      .onBackground
                                                      .withOpacity(0.4),
                                                ),
                                            border: InputBorder.none,
                                            isDense: true,
                                            contentPadding: EdgeInsets.zero,
                                          ),
                                        ),
                                      ),
                                      _RippleSendButton(
                                        onTap: () async {
                                          final txt = commentCtrl.text.trim();
                                          if (txt.isEmpty) return;
                                          HapticFeedback.lightImpact();
                                          commentCtrl.clear();

                                          if (replyTarget != null) {
                                            await controller.addReply(
                                              commentId: replyTarget!.id!,
                                              text: txt,
                                              authorName: _myName,
                                            );
                                            setSheet(() => replyTarget = null);
                                          } else {
                                            await controller.addComment(
                                              text: txt,
                                              authorName: _myName,
                                            );
                                            ref
                                                .read(
                                                  storyPostControllerProvider
                                                      .notifier,
                                                )
                                                .incrementCommentCount(
                                                  post.id!,
                                                );
                                          }
                                        },
                                        child: Container(
                                          margin: const EdgeInsets.all(4),
                                          width: 38,
                                          height: 38,
                                          decoration: BoxDecoration(
                                            color: context.colorScheme.primary,
                                            borderRadius: BorderRadius.circular(
                                              10,
                                            ),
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
            );
          },
        ),
      ),
    );
  }

  // ── Comment item ──────────────────────────────────────────────────────────
  Widget _commentItem(
    BuildContext context,
    StoryCommentResponse c, {
    required StateSetter setSheet,
    required CommentsController controller,
    required ValueChanged<StoryCommentResponse> onReply,
  }) {
    final scheme = context.colorScheme;
    final firstReply = (c.replies?.isNotEmpty ?? false)
        ? c.replies!.first
        : null;

    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CircleAvatar(
                radius: 20,
                backgroundColor: scheme.surfaceVariant,
                backgroundImage: c.authorAvatar != null
                    ? NetworkImage(c.authorAvatar!)
                    : null,
                child: c.authorAvatar == null
                    ? Image.asset(AppAssets.worker, width: 26, height: 26)
                    : null,
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Text(
                          c.author ?? '',
                          style: context.textTheme.labelMedium?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(width: 8),
                        Text(
                          _elapsed(c.elapsed ?? 0),
                          style: context.textTheme.bodySmall,
                        ),
                      ],
                    ),
                    const SizedBox(height: 3),
                    Text(c.text ?? '', style: context.textTheme.bodyMedium),
                    const SizedBox(height: 6),
                    Row(
                      children: [
                        GestureDetector(
                          onTap: () {
                            HapticFeedback.lightImpact();
                            controller.toggleCommentLike(c.id!);
                          },
                          child: Text(
                            'Like',
                            style: TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.w600,
                              color: (c.likedByMe ?? false)
                                  ? scheme.primary
                                  : Colors.black87,
                            ),
                          ),
                        ),
                        Text(
                          '  ${c.likes ?? 0}',
                          style: const TextStyle(fontSize: 13),
                        ),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 8),
                          child: Container(
                            width: 1,
                            height: 14,
                            color: Colors.grey[400],
                          ),
                        ),
                        GestureDetector(
                          onTap: () {
                            HapticFeedback.selectionClick();
                            onReply(c);
                          },
                          child: Text(
                            'Reply',
                            style: TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.w600,
                              color: (c.replies?.isNotEmpty ?? false)
                                  ? scheme.primary
                                  : Colors.black87,
                            ),
                          ),
                        ),
                        Text(
                          '  ${c.replies?.length ?? 0}',
                          style: TextStyle(
                            fontSize: 13,
                            color: (c.replies?.isNotEmpty ?? false)
                                ? scheme.primary
                                : Colors.black87,
                            fontWeight: (c.replies?.isNotEmpty ?? false)
                                ? FontWeight.bold
                                : FontWeight.normal,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              GestureDetector(
                onTap: () {
                  HapticFeedback.lightImpact();
                  controller.toggleCommentLike(c.id!);
                },
                child: Image.asset(
                  (c.likedByMe ?? false) ? AppAssets.likeCount : AppAssets.like,
                  width: 24,
                  height: 24,
                  color: (c.likedByMe ?? false) ? scheme.primary : null,
                ),
              ),
            ],
          ),

          // First reply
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
                    child: Image.asset(AppAssets.worker, width: 22, height: 22),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Text(
                              firstReply.author ?? '',
                              style: context.textTheme.labelSmall?.copyWith(
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(width: 8),
                            Text(
                              _elapsed(firstReply.elapsed ?? 0),
                              style: context.textTheme.bodySmall,
                            ),
                          ],
                        ),
                        const SizedBox(height: 3),
                        Text(
                          firstReply.text ?? '',
                          style: context.textTheme.bodySmall,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],

          // See More Replies
          if ((c.replies?.length ?? 0) > 1)
            Padding(
              padding: const EdgeInsets.only(left: 50, top: 8),
              child: Text(
                'See More Replies',
                style: TextStyle(
                  color: context.colorScheme.primary,
                  fontWeight: FontWeight.w600,
                  fontSize: 13,
                ),
              ),
            ),
        ],
      ),
    );
  }

  String _elapsed(int seconds) {
    if (seconds < 60) return '${seconds}s';
    if (seconds < 3600) return '${seconds ~/ 60}m';
    return '${seconds ~/ 3600}h';
  }
}
