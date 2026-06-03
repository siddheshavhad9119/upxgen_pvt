// lib/features/community/presentation/screens/community_list_page.dart

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:upxgen/core/routing/app_router.dart';
import 'package:upxgen/core/theme/app_theme.dart';
import 'package:upxgen/features/community/data/models/community_model.dart';
import 'package:upxgen/features/community/data/repository/community_repository.dart';
import 'package:upxgen/features/community/presentation/controller/community_controller.dart';

class CommunityListPage extends ConsumerStatefulWidget {
  const CommunityListPage({super.key});

  @override
  ConsumerState<CommunityListPage> createState() => _CommunityListPageState();
}

class _CommunityListPageState extends ConsumerState<CommunityListPage> {
  String _userId = '';

  /// Community IDs currently undergoing a join / cancel request.
  final Set<String> _busyIds = {};

  // ---------------------------------------------------------------------------
  // Lifecycle
  // ---------------------------------------------------------------------------

  @override
  void initState() {
    super.initState();
    _init();
  }

  Future<void> _init() async {
    final prefs = await SharedPreferences.getInstance();
    // Try both common key names used across the app
    _userId = prefs.getString('user_id') ??
        prefs.getString('userId') ??
        prefs.getString('id') ??
        '';

    debugPrint('🏘️ CommunityListPage userId = $_userId');

    if (_userId.isNotEmpty && mounted) {
      // Always do a fresh fetch when page opens — ensures joined status
      // from the Dashboard or any other screen is immediately reflected.
      _initialLoad();
    }
  }

  /// Full load — called on first open and on pull-to-refresh.
  void _initialLoad() =>
      ref.read(communityListControllerProvider.notifier).load(userId: _userId);

  /// Silent refresh after follow / unfollow — does NOT flash to loading state
  /// so the list stays visible while fresh data is fetched.
  Future<void> _silentRefresh() async {
    try {
      final resp = await ref
          .read(communityRepositoryProvider)
          .getCommunityList(userId: _userId);
      if (mounted) {
        ref.read(communityListControllerProvider.notifier).state =
            AsyncValue.data(resp);
      }
    } catch (e) {
      debugPrint('🏘️ silentRefresh error: $e');
      // best-effort: existing list stays on screen
    }
  }

  // ---------------------------------------------------------------------------
  // Follow / Unfollow
  // ---------------------------------------------------------------------------

  Future<void> _toggleFollow(CommunityData community) async {
    if (_userId.isEmpty || _busyIds.contains(community.id)) return;

    setState(() => _busyIds.add(community.id));

    try {
      final repo = ref.read(communityRepositoryProvider);
      final isCurrentlyJoined = community.isCommunityJoin != 0;

      debugPrint(
        '🏘️ toggleFollow id=${community.id} '
            'isCommunityJoin=${community.isCommunityJoin} '
            'isCurrentlyJoined=$isCurrentlyJoined',
      );

      if (isCurrentlyJoined) {
        await repo.cancelCommunity(userId: _userId, communityId: community.id);
      } else {
        await repo.joinCommunity(userId: _userId, communityId: community.id);
      }

      // Await the refresh so the per-card spinner stays until the
      // new button label (Follow ↔ Unfollow) is painted.
      await _silentRefresh();
    } catch (e) {
      debugPrint('🏘️ toggleFollow error: $e');
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(e.toString()),
            backgroundColor: Colors.red[700],
            behavior: SnackBarBehavior.floating,
            margin: const EdgeInsets.all(12),
            shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12)),
          ),
        );
      }
    } finally {
      if (mounted) setState(() => _busyIds.remove(community.id));
    }
  }

  // ---------------------------------------------------------------------------
  // Toast for arrow-tap on a non-joined community
  // ---------------------------------------------------------------------------

  void _showJoinFirstToast() {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Row(
          children: [
            CircleAvatar(
              radius: 14,
              backgroundColor: const Color(0xFF1565C0),
              child: const Text(
                'up',
                style: TextStyle(
                    color: Colors.white,
                    fontSize: 9,
                    fontWeight: FontWeight.bold),
              ),
            ),
            const SizedBox(width: 10),
            const Expanded(
              child: Text(
                'Please Join Or Follow The Community First To View The Details.',
                style: TextStyle(fontSize: 13, color: Colors.black87),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ),
        backgroundColor: Colors.white,
        behavior: SnackBarBehavior.floating,
        margin: const EdgeInsets.all(12),
        shape:
        RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        duration: const Duration(seconds: 3),
      ),
    );
  }

  // ---------------------------------------------------------------------------
  // Build
  // ---------------------------------------------------------------------------

  @override
  Widget build(BuildContext context) {
    final scheme = context.colorScheme;
    final asyncState = ref.watch(communityListControllerProvider);

    return Scaffold(
      backgroundColor: scheme.background,
      body: Column(
        children: [
          // ── AppBar ──────────────────────────────────────────────────────────
          Container(
            decoration: BoxDecoration(
              color: scheme.primary,
              borderRadius: const BorderRadius.only(
                bottomLeft: Radius.circular(24),
                bottomRight: Radius.circular(24),
              ),
              boxShadow: const [
                BoxShadow(
                    color: Colors.black26,
                    blurRadius: 8,
                    offset: Offset(0, 3)),
              ],
            ),
            padding: EdgeInsets.only(
              top: MediaQuery.of(context).padding.top + 12,
              bottom: 16,
              left: 8,
              right: 16,
            ),
            child: Row(
              children: [
                IconButton(
                  onPressed: () => context.pop(),
                  icon: Icon(Icons.arrow_back,
                      color: scheme.onPrimary, size: 24),
                  padding: EdgeInsets.zero,
                  constraints: const BoxConstraints(),
                ),
                const SizedBox(width: 8),
                Text(
                  'Community List',
                  style: context.textTheme.titleLarge
                      ?.copyWith(color: scheme.onPrimary),
                ),
              ],
            ),
          ),

          // ── Body ────────────────────────────────────────────────────────────
          Expanded(
            child: asyncState.when(
              data: (response) {
                if (response == null) {
                  return const Center(child: CircularProgressIndicator());
                }

                // join_community_list returns items under 'data'
                // join_community returns items under 'community_data'
                final list = response.communityData.isNotEmpty
                    ? response.communityData
                    : response.data;

                debugPrint(
                  '🏘️ rendering ${list.length} communities — '
                      'isCommunityJoin values: ${list.map((c) => '${c.title.split(' ').first}:${c.isCommunityJoin}').join(', ')}',
                );

                if (list.isEmpty) {
                  return RefreshIndicator(
                    onRefresh: () async => _initialLoad(),
                    child: ListView(
                      children: const [
                        SizedBox(height: 200),
                        Center(child: Text('No communities found.')),
                      ],
                    ),
                  );
                }

                return RefreshIndicator(
                  onRefresh: () async => _initialLoad(),
                  child: ListView.builder(
                    physics: const BouncingScrollPhysics(),
                    padding: const EdgeInsets.symmetric(
                        horizontal: 16, vertical: 12),
                    itemCount: list.length,
                    itemBuilder: (_, i) {
                      final community = list[i];
                      return _CommunityCard(
                        community: community,
                        isBusy: _busyIds.contains(community.id),
                        onFollowToggle: () => _toggleFollow(community),
                        onArrowTap: () {
                          if (community.isCommunityJoin == 0) {
                            _showJoinFirstToast();
                          } else {
                            //context.push(AppRoutes.communityDetail);
                            context.push(
                              AppRoutes.communityDetail,
                              extra: community,
                            );
                          }
                        },
                      );
                    },
                  ),
                );
              },

              loading: () =>
              const Center(child: CircularProgressIndicator()),

              error: (err, _) => Center(
                child: Padding(
                  padding: const EdgeInsets.all(24),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(Icons.cloud_off_outlined,
                          size: 56, color: Colors.grey),
                      const SizedBox(height: 12),
                      Text(
                        err.toString(),
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                            color: Colors.grey, fontSize: 14),
                      ),
                      const SizedBox(height: 16),
                      ElevatedButton.icon(
                        onPressed: _initialLoad,
                        icon: const Icon(Icons.refresh),
                        label: const Text('Retry'),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// =============================================================================
// Community Card
// =============================================================================

class _CommunityCard extends StatelessWidget {
  const _CommunityCard({
    required this.community,
    required this.isBusy,
    required this.onFollowToggle,
    required this.onArrowTap,
  });

  final CommunityData community;
  final bool isBusy;
  final VoidCallback onFollowToggle;
  final VoidCallback onArrowTap;

  // isCommunityJoin == 1 means joined; any non-zero value is treated as joined
  bool get _isJoined => community.isCommunityJoin != 0;

  String get _imageUrl {
    final img = community.image;
    if (img.startsWith('http')) return img;
    return 'https://upxgen.com/$img';
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
              color: Colors.black.withOpacity(0.07),
              blurRadius: 8,
              offset: const Offset(0, 2)),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // ── image · title + desc · arrow ────────────────────────────────
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Community image
              ClipRRect(
                borderRadius: BorderRadius.circular(10),
                child: community.image.isNotEmpty
                    ? Image.network(
                  _imageUrl,
                  width: 64,
                  height: 64,
                  fit: BoxFit.cover,
                  errorBuilder: (_, __, ___) => _imgFallback(),
                  loadingBuilder: (_, child, prog) =>
                  prog == null ? child : _imgFallback(),
                )
                    : _imgFallback(),
              ),
              const SizedBox(width: 12),

              // Title + description
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      community.title,
                      style: context.textTheme.labelLarge
                          ?.copyWith(fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      community.description,
                      style: context.textTheme.bodySmall,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),

              // Arrow — navigates to detail only if joined
              GestureDetector(
                onTap: onArrowTap,
                child: Container(
                  width: 32,
                  height: 32,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: _isJoined
                        ? Colors.green.withOpacity(0.08)
                        : Colors.transparent,
                    border: Border.all(
                        color:
                        _isJoined ? Colors.green[300]! : Colors.grey[300]!),
                  ),
                  child: Icon(
                    Icons.chevron_right,
                    color: _isJoined ? Colors.green[600] : Colors.grey[500],
                    size: 20,
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 10),

          // ── members count · Follow/Unfollow button ───────────────────────
          Row(
            children: [
              Icon(Icons.person_outline, size: 16, color: Colors.grey[500]),
              const SizedBox(width: 4),
              Text(
                '${community.joinCount} Members',
                style: context.textTheme.bodySmall,
              ),
              const Spacer(),

              // Per-card spinner while the request is in-flight
              if (isBusy)
                const SizedBox(
                  width: 90,
                  height: 34,
                  child: Center(
                    child: SizedBox(
                      width: 20,
                      height: 20,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    ),
                  ),
                )
              else
                InkWell(
                  onTap: onFollowToggle,
                  borderRadius: BorderRadius.circular(22),
                  child: _isJoined
                      ? _outlineBtn('Unfollow', Colors.green)
                      : _filledBtn(
                      'Follow', context.colorScheme.primary),
                ),
            ],
          ),
        ],
      ),
    );
  }

  // ── helpers ─────────────────────────────────────────────────────────────────

  Widget _imgFallback() => Container(
    width: 64,
    height: 64,
    decoration: BoxDecoration(
        color: Colors.grey[200],
        borderRadius: BorderRadius.circular(10)),
    child: Icon(Icons.people, color: Colors.grey[400], size: 32),
  );

  Widget _filledBtn(String label, Color bg) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
    decoration: BoxDecoration(
        color: bg, borderRadius: BorderRadius.circular(22)),
    child: Text(label,
        style: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.w600,
            fontSize: 13)),
  );

  Widget _outlineBtn(String label, Color border) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
    decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: border, width: 1.5)),
    child: Text(label,
        style: TextStyle(
            color: border,
            fontWeight: FontWeight.w600,
            fontSize: 13)),
  );
}