// lib/features/community/presentation/screens/sub_community_list_page.dart

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:upxgen/core/constants/assets.dart';
import 'package:upxgen/core/routing/app_router.dart';
import 'package:upxgen/core/theme/app_theme.dart';
import 'package:upxgen/features/community/data/models/community_model.dart';
import 'package:upxgen/features/community/presentation/controller/community_controller.dart';

class SubCommunityListPage extends ConsumerStatefulWidget {
  const SubCommunityListPage({super.key});

  @override
  ConsumerState<SubCommunityListPage> createState() =>
      _SubCommunityListPageState();
}

class _SubCommunityListPageState extends ConsumerState<SubCommunityListPage> {
  CommunityData? _community;

  @override
  void initState() {
    super.initState();
    // postFrameCallback → safe to modify Riverpod providers after first build
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      final extra = GoRouterState.of(context).extra;
      setState(() => _community = extra is CommunityData ? extra : null);
      debugPrint(
        '📂 SubCommunity → communityId=${_community?.id} '
            'title=${_community?.title}',
      );
      _load();
    });
  }

  void _load() {
    final id = _community?.id ?? '';
    if (id.isEmpty) return;
    ref
        .read(subCommunityListControllerProvider.notifier)
        .load(communityId: id);
  }

  void _openQuestionList(SubCommunityData sub) {
    context.push(
      AppRoutes.questionList,
      extra: {
        'communityId': _community?.id ?? '',
        'subCommunityId': sub.id,
        'subName': sub.title,
        'communityTitle': _community?.title ?? '',
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final scheme = context.colorScheme;
    final asyncState = ref.watch(subCommunityListControllerProvider);

    return Scaffold(
      backgroundColor: scheme.background,
      body: Column(
        children: [
          // ── AppBar ────────────────────────────────────────────────────────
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
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        'Sub Community List',
                        style: context.textTheme.titleLarge
                            ?.copyWith(color: scheme.onPrimary),
                      ),
                      if ((_community?.title ?? '').isNotEmpty)
                        Text(
                          _community!.title,
                          style: context.textTheme.bodySmall?.copyWith(
                            color: scheme.onPrimary.withOpacity(0.75),
                          ),
                          overflow: TextOverflow.ellipsis,
                        ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          // ── Body ──────────────────────────────────────────────────────────
          Expanded(
            child: asyncState.when(
              data: (response) {
                if (response == null) {
                  return const Center(child: CircularProgressIndicator());
                }

                final list = response.data;

                if (list.isEmpty) {
                  return RefreshIndicator(
                    onRefresh: () async => _load(),
                    child: ListView(children: const [
                      SizedBox(height: 200),
                      Center(child: Text('No sub-communities found.')),
                    ]),
                  );
                }

                return RefreshIndicator(
                  onRefresh: () async => _load(),
                  child: ListView.builder(
                    physics: const BouncingScrollPhysics(),
                    padding: const EdgeInsets.symmetric(
                        horizontal: 16, vertical: 12),
                    itemCount: list.length,
                    itemBuilder: (_, i) => _SubCard(
                      sub: list[i],
                      onTap: () => _openQuestionList(list[i]),
                    ),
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
                      Text(err.toString(),
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                              color: Colors.grey, fontSize: 14)),
                      const SizedBox(height: 16),
                      ElevatedButton.icon(
                        onPressed: _load,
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
// Sub-Community Card
// =============================================================================

class _SubCard extends StatelessWidget {
  const _SubCard({required this.sub, required this.onTap});

  final SubCommunityData sub;
  final VoidCallback onTap;

  String get _imageUrl {
    final img = sub.image.trim();
    if (img.isEmpty) return '';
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
      child: Row(
        children: [
          // ── Image: API image if available, else assets/community.jpeg ──
          ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: _imageUrl.isNotEmpty
                ? Image.network(
              _imageUrl,
              width: 60,
              height: 60,
              fit: BoxFit.cover,
              // While loading, show the asset placeholder
              loadingBuilder: (_, child, progress) =>
              progress == null ? child : _assetPlaceholder(),
              // On error, fall back to asset placeholder
              errorBuilder: (_, __, ___) => _assetPlaceholder(),
            )
                : _assetPlaceholder(),
          ),
          const SizedBox(width: 12),

          // ── Title + description ────────────────────────────────────────
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  sub.title,
                  style: context.textTheme.labelLarge
                      ?.copyWith(fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 4),
                Text(
                  sub.description,
                  style: context.textTheme.bodySmall,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),

          // ── Arrow ──────────────────────────────────────────────────────
          GestureDetector(
            onTap: onTap,
            child: Container(
              width: 32,
              height: 32,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: Colors.grey[300]!),
              ),
              child: Icon(Icons.chevron_right,
                  color: Colors.grey[600], size: 20),
            ),
          ),
        ],
      ),
    );
  }

  // community.jpeg from assets — same placeholder the original static UI used
  Widget _assetPlaceholder() => Image.asset(
    AppAssets.community,
    width: 60,
    height: 60,
    fit: BoxFit.cover,
    errorBuilder: (_, __, ___) => Container(
      width: 60,
      height: 60,
      decoration: BoxDecoration(
        color: const Color(0xFF0D0D2B),
        borderRadius: BorderRadius.circular(10),
      ),
      child:
      const Icon(Icons.hub, color: Colors.purpleAccent, size: 30),
    ),
  );
}