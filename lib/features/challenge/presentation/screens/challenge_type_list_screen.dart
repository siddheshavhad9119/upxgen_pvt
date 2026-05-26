// lib/features/challenge/presentation/screens/challenge_type_list_screen.dart

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:upxgen/core/constants/assets.dart';
import 'package:upxgen/core/routing/app_router.dart';
import 'package:upxgen/core/theme/app_theme.dart';
import 'package:upxgen/core/encryption/AES_util.dart';
import 'package:upxgen/core/local/app_prefs.dart';
import 'package:upxgen/features/challenge/data/models/challenge_models.dart';
import 'package:upxgen/features/challenge/presentation/controller/challenge_controller.dart';

class ChallengeTypeListScreen extends ConsumerStatefulWidget {
  const ChallengeTypeListScreen({super.key});

  @override
  ConsumerState<ChallengeTypeListScreen> createState() => _ChallengeTypeListScreenState();
}

class _ChallengeTypeListScreenState extends ConsumerState<ChallengeTypeListScreen> {
  // ── Decrypt response field for display ─────────────────────────────────
  String _dec(String? value) {
    if (value == null || value.isEmpty) return '—';
    try {
      return AESUtil.decrypt(
        base64Encrypted: value,
        base64Key: AppPrefs.instance.encryptionKey,
        base64Iv: AppPrefs.instance.encryptionIv,
      );
    } catch (_) {
      return value;
    }
  }

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.read(challengeTypeControllerProvider.notifier).load();
    });
  }

  Future<void> _refresh() async {
    await ref.read(challengeTypeControllerProvider.notifier).load();
  }

  @override
  Widget build(BuildContext context) {
    final scheme = context.colorScheme;
    final asyncTypes = ref.watch(challengeTypeControllerProvider);

    return Scaffold(
      backgroundColor: scheme.background,
      body: Column(
        children: [
          _appBar(context, 'Challenge Type List'),
          Expanded(
            child: asyncTypes.when(
              loading: () => const Center(child: CircularProgressIndicator()),
              error: (err, stack) => Center(
                child: Padding(
                  padding: const EdgeInsets.all(24.0),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.error_outline, color: scheme.error, size: 48),
                      const SizedBox(height: 16),
                      Text(
                        'Error loading challenge types: $err',
                        textAlign: TextAlign.center,
                        style: context.textTheme.bodyMedium?.copyWith(color: scheme.error),
                      ),
                      const SizedBox(height: 16),
                      ElevatedButton(
                        onPressed: _refresh,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: scheme.primary,
                          foregroundColor: scheme.onPrimary,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        child: const Text('Retry'),
                      ),
                    ],
                  ),
                ),
              ),
              data: (response) {
                final typesList = response?.data ?? [];
                if (typesList.isEmpty) {
                  return Center(
                    child: SingleChildScrollView(
                      physics: const AlwaysScrollableScrollPhysics(),
                      child: Padding(
                        padding: const EdgeInsets.all(24.0),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              Icons.emoji_events_outlined,
                              color: scheme.primary.withOpacity(0.5),
                              size: 64,
                            ),
                            const SizedBox(height: 16),
                            Text(
                              'No Challenge Types Available',
                              style: context.textTheme.titleMedium?.copyWith(
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              'Please check back later or pull down to refresh.',
                              textAlign: TextAlign.center,
                              style: context.textTheme.bodySmall?.copyWith(
                                color: Colors.grey[600],
                              ),
                            ),
                            const SizedBox(height: 20),
                            ElevatedButton(
                              onPressed: _refresh,
                              style: ElevatedButton.styleFrom(
                                backgroundColor: scheme.primary,
                                foregroundColor: scheme.onPrimary,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(12),
                                ),
                              ),
                              child: const Text('Refresh'),
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
                }
                return RefreshIndicator(
                  onRefresh: _refresh,
                  child: ListView.builder(
                    physics: const BouncingScrollPhysics(
                      parent: AlwaysScrollableScrollPhysics(),
                    ),
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                    itemCount: typesList.length,
                    itemBuilder: (_, i) => _card(context, typesList[i]),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _card(BuildContext context, ChallengeData t) {
    final title = _dec(t.typeName);
    final desc = _dec(t.description);
    final imageUrl = _dec(t.image);
    final typeId = t.id?.toString() ?? '';

    return GestureDetector(
      onTap: () => context.push(
        '${AppRoutes.challengeList}?type=${Uri.encodeComponent(title)}&typeId=${Uri.encodeComponent(typeId)}',
      ),
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.07),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Square image
                ClipRRect(
                  borderRadius: BorderRadius.circular(10),
                  child: _buildImage(imageUrl, 70),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Text(
                    title,
                    style: context.textTheme.labelLarge?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            Text(
              desc,
              style: context.textTheme.bodySmall,
              maxLines: 4,
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildImage(String? imageUrl, double size) {
    if (imageUrl != null && imageUrl.isNotEmpty && imageUrl.startsWith('http')) {
      return Image.network(
        imageUrl,
        width: size,
        height: size,
        fit: BoxFit.cover,
        errorBuilder: (_, __, ___) => _fallback(size),
      );
    }
    return _fallback(size);
  }

  Widget _fallback(double size) => Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          color: const Color(0xFF1565C0).withOpacity(0.12),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Image.asset(
          AppAssets.challenge,
          width: size * 0.6,
          height: size * 0.6,
          errorBuilder: (_, __, ___) => Icon(
            Icons.emoji_events,
            size: size * 0.5,
            color: const Color(0xFF1565C0),
          ),
        ),
      );
}

// ── Shared blue rounded AppBar ────────────────────────────────────────────
Widget _appBar(BuildContext context, String title) {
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
      left: 8,
      right: 16,
    ),
    child: Row(
      children: [
        IconButton(
          onPressed: () => context.pop(),
          icon: Icon(Icons.arrow_back, color: scheme.onPrimary, size: 24),
          padding: EdgeInsets.zero,
          constraints: const BoxConstraints(),
        ),
        const SizedBox(width: 8),
        Text(
          title,
          style: context.textTheme.titleLarge?.copyWith(color: scheme.onPrimary),
        ),
      ],
    ),
  );
}