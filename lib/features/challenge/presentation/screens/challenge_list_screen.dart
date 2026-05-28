// lib/features/challenge/presentation/screens/challenge_list_screen.dart

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:upxgen/core/constants/assets.dart';
import 'package:upxgen/core/routing/app_router.dart';
import 'package:upxgen/core/theme/app_theme.dart';
import 'package:upxgen/core/encryption/AES_util.dart';
import 'package:upxgen/core/local/app_prefs.dart';
import 'package:upxgen/features/challenge/data/models/challenge_list_models.dart';
import 'package:upxgen/features/challenge/presentation/controller/challenge_list_controller.dart';

class ChallengeListScreen extends ConsumerStatefulWidget {
  final String challengeType;
  final String challengeTypeId;
  
  const ChallengeListScreen({
    super.key,
    required this.challengeType,
    required this.challengeTypeId,
  });

  @override
  ConsumerState<ChallengeListScreen> createState() => _ChallengeListScreenState();
}

class _ChallengeListScreenState extends ConsumerState<ChallengeListScreen> {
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

  // ── Encrypt userId before sending to API ───────────────────────────────
  String get _encryptedUserId {
    final raw = AppPrefs.instance.userId;
    if (raw.isEmpty) return '';
    try {
      return AESUtil.encrypt(
        data: raw,
        base64Key: AppPrefs.instance.encryptionKey,
        base64Iv: AppPrefs.instance.encryptionIv,
      );
    } catch (_) {
      return raw;
    }
  }

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => _fetchChallenges());
  }

  void _fetchChallenges() {
    ref.read(challengeListControllerProvider.notifier).load(
          challengeTypeId: widget.challengeTypeId,
          userId: _encryptedUserId,
        );
  }

  Future<void> _refresh() async {
    _fetchChallenges();
  }

  @override
  Widget build(BuildContext context) {
    final scheme = context.colorScheme;
    final asyncList = ref.watch(challengeListControllerProvider);

    return Scaffold(
      backgroundColor: scheme.background,
      body: Column(
        children: [
          _appBar(context, widget.challengeType.isNotEmpty ? widget.challengeType : 'Challenge List'),
          Expanded(
            child: asyncList.when(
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
                        'Error loading challenges: $err',
                        textAlign: TextAlign.center,
                        style: context.textTheme.bodyMedium?.copyWith(color: scheme.error),
                      ),
                      const SizedBox(height: 16),
                      ElevatedButton(
                        onPressed: _fetchChallenges,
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
                final categories = response?.data ?? [];
                final List<ChallengeItem> challenges = [];
                for (final cat in categories) {
                  if (cat.challenges.isNotEmpty) {
                    challenges.addAll(cat.challenges);
                  }
                }

                if (challenges.isEmpty) {
                  return Center(
                    child: SingleChildScrollView(
                      physics: const AlwaysScrollableScrollPhysics(),
                      child: Padding(
                        padding: const EdgeInsets.all(24.0),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Image.asset(
                              AppAssets.noDataFound,
                              width: 200,
                              height: 200,
                              fit: BoxFit.contain,
                              errorBuilder: (_, __, ___) => Icon(
                                Icons.emoji_events_outlined,
                                color: scheme.primary.withOpacity(0.5),
                                size: 80,
                              ),
                            ),
                            const SizedBox(height: 16),
                            Text(
                              'No Challenges Posted Yet',
                              style: context.textTheme.titleMedium?.copyWith(
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              'Be the first to check back later or pull down to refresh.',
                              textAlign: TextAlign.center,
                              style: context.textTheme.bodySmall?.copyWith(
                                color: Colors.grey[600],
                              ),
                            ),
                            const SizedBox(height: 20),
                            ElevatedButton(
                              onPressed: _fetchChallenges,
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
                    itemCount: challenges.length,
                    itemBuilder: (_, i) => _card(context, challenges[i]),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _card(BuildContext context, ChallengeItem c) {
    final scheme = context.colorScheme;
    
    // Decrypt display parameters safely
    final title = _dec(c.title);
    final desc = _dec(c.proposedProblemStatement?.isNotEmpty == true 
        ? c.proposedProblemStatement 
        : c.proposedProblemDescription);
    final startDate = _dec(c.startDate);
    final endDate = _dec(c.endDate);
    final liveStatus = _dec(c.liveStatus);
    final appliedUsersCount = _dec(c.appliedUsersCount);
    final imageUrl = _dec(c.userImage);

    // Format dates range safely
    final dateRange = (startDate != '—' || endDate != '—') 
        ? '$startDate - $endDate' 
        : 'Open timeline';

    final participants = int.tryParse(appliedUsersCount) ?? 0;

    // Status pill style definitions
    final normalizedStatus = liveStatus.toLowerCase();
    final isLive = normalizedStatus == 'live';
    final isUpcoming = normalizedStatus == 'upcoming';
    
    final pillBg = isLive 
        ? Colors.green.withOpacity(0.1) 
        : (isUpcoming ? Colors.blue.withOpacity(0.1) : Colors.grey[200]);
    final pillTextColor = isLive 
        ? Colors.green 
        : (isUpcoming ? Colors.blue : Colors.grey[600]);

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
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // ── Top row: image + title + status ──────────────────────────
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Square thumbnail
              ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: _buildThumbnail(imageUrl, 60),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: context.textTheme.labelLarge?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      desc,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: context.textTheme.bodySmall,
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              // Status pill
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: pillBg,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  liveStatus,
                  style: TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.bold,
                    color: pillTextColor,
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 10),
          Divider(height: 1, color: Colors.grey[200]),
          const SizedBox(height: 10),

          // ── Bottom row: calendar + date | person + count | View Details ──
          Row(
            children: [
              // Calendar icon
              Image.asset(
                AppAssets.history,
                width: 16,
                height: 16,
                color: Colors.grey[500],
                errorBuilder: (_, __, ___) => Icon(
                  Icons.calendar_today,
                  size: 16,
                  color: Colors.grey[500],
                ),
              ),
              const SizedBox(width: 6),
              Expanded(
                child: Text(
                  dateRange,
                  overflow: TextOverflow.ellipsis,
                  style: context.textTheme.bodySmall?.copyWith(fontSize: 11),
                ),
              ),
              const SizedBox(width: 10),
              // Person icon
              Image.asset(
                AppAssets.baselinePerson24,
                width: 16,
                height: 16,
                color: Colors.grey[500],
                errorBuilder: (_, __, ___) => Icon(
                  Icons.person_outline,
                  size: 16,
                  color: Colors.grey[500],
                ),
              ),
              const SizedBox(width: 4),
              Text(
                '$participants',
                style: context.textTheme.bodySmall,
              ),
              const SizedBox(width: 12),
              // View Details
              GestureDetector(
                onTap: () => context.push(
                  '${AppRoutes.challengeDetail}?title=${Uri.encodeComponent(title)}&id=${Uri.encodeComponent(c.id ?? '')}',
                ),
                child: Text(
                  'View Details',
                  style: TextStyle(
                    color: scheme.primary,
                    fontWeight: FontWeight.bold,
                    fontSize: 13,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildThumbnail(String? imageUrl, double size) {
    if (imageUrl != null && imageUrl.isNotEmpty && imageUrl.startsWith('http')) {
      return Image.network(
        imageUrl,
        width: size,
        height: size,
        fit: BoxFit.cover,
        errorBuilder: (_, __, ___) => _imgFallback(),
      );
    }
    return _imgFallback();
  }

  Widget _imgFallback() => Container(
        width: 60,
        height: 60,
        decoration: BoxDecoration(
          color: Colors.grey[100],
          borderRadius: BorderRadius.circular(8),
        ),
        child: Icon(Icons.emoji_events, color: Colors.grey[400], size: 30),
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
        Expanded(
          child: Text(
            title,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: context.textTheme.titleLarge?.copyWith(color: scheme.onPrimary),
          ),
        ),
      ],
    ),
  );
}