// lib/features/common/challenges/presentation/screens/challenge_list_screen.dart
//
// Image 2 — Challenge List:
//  • Blue rounded AppBar + back arrow + "Challenge List"
//  • Each card:
//    - Square thumbnail image (left)
//    - Bold title (truncated with ...)
//    - Desc below title
//    - Status pill (Upcoming = blue/grey | Live = green text)
//    - Calendar icon + date range
//    - Person icon + count
//    - "View Details" blue text (right)

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:upxgen/core/constants/assets.dart';
import 'package:upxgen/core/routing/app_router.dart';
import 'package:upxgen/core/theme/app_theme.dart';

class _Challenge {
  final String  title, desc, dateRange, status;
  final String? imageUrl, assetImage;
  final int     participants;

  const _Challenge({
    required this.title,
    required this.desc,
    required this.dateRange,
    required this.status,
    this.imageUrl,
    this.assetImage,
    this.participants = 0,
  });
}

class ChallengeListScreen extends StatelessWidget {
  final String challengeType;
  const ChallengeListScreen({
    super.key,
    required this.challengeType,
  });

  static const _challenges = [
    _Challenge(
      title:      'ROHIT',
      desc:       'rohit sharma',
      dateRange:  '22-02-2027 - 09-03-2028',
      status:     'Upcoming',
      assetImage: AppAssets.fallback,
    ),
    _Challenge(
      title:      'Testing challenge...',
      desc:       'Testing challenge Statement',
      dateRange:  '17-04-2026 - 24-04-2026',
      status:     'Upcoming',
    ),
    _Challenge(
      title:      'https://upxgen.com/U...',
      desc:       'https://upxgen.com/UpxgenDev/',
      dateRange:  '01-02-2016 - 02-03-3332',
      status:     'Live',
      assetImage: AppAssets.fallback,
    ),
    _Challenge(
      title:      'https://upxgen.com/U...',
      desc:       'https://upxgen.com/UpxgenDev/',
      dateRange:  '01-02-2016 - 02-03-3332',
      status:     'Live',
      assetImage: AppAssets.fallback,
    ),
    _Challenge(
      title:      'https://upxgen.com/U...',
      desc:       'https://upxgen.com/UpxgenDev/',
      dateRange:  '01-02-2016 - 02-03-3332',
      status:     'Live',
      assetImage: AppAssets.fallback,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final scheme = context.colorScheme;
    return Scaffold(
      backgroundColor: scheme.background,
      body: Column(
        children: [
          _appBar(context, 'Challenge List'),
          Expanded(
            child: ListView.builder(
              physics: const BouncingScrollPhysics(),
              padding: const EdgeInsets.symmetric(
                  horizontal: 16, vertical: 14),
              itemCount: _challenges.length,
              itemBuilder: (_, i) =>
                  _card(context, _challenges[i]),
            ),
          ),
        ],
      ),
    );
  }

  Widget _card(BuildContext context, _Challenge c) {
    final scheme   = context.colorScheme;
    final isLive   = c.status == 'Live';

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
          // ── Top row: image + title + status ──────────────────────────
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Square thumbnail
              ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: c.assetImage != null
                    ? Image.asset(c.assetImage!,
                    width: 60, height: 60, fit: BoxFit.cover,
                    errorBuilder: (_, __, ___) => _imgFallback())
                    : c.imageUrl != null
                    ? Image.network(c.imageUrl!,
                    width: 60, height: 60, fit: BoxFit.cover,
                    errorBuilder: (_, __, ___) => _imgFallback())
                    : _imgFallback(),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(c.title,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: context.textTheme.labelLarge
                            ?.copyWith(fontWeight: FontWeight.bold)),
                    const SizedBox(height: 4),
                    Text(c.desc,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: context.textTheme.bodySmall),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              // Status pill
              Container(
                padding: const EdgeInsets.symmetric(
                    horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: isLive
                      ? Colors.transparent
                      : Colors.grey[200],
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  c.status,
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: isLive
                        ? Colors.green
                        : Colors.grey[600],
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
              Image.asset(AppAssets.history,
                  width: 16, height: 16,
                  color: Colors.grey[500],
                  errorBuilder: (_, __, ___) =>
                      Icon(Icons.calendar_today,
                          size: 16, color: Colors.grey[500])),
              const SizedBox(width: 6),
              Text(c.dateRange,
                  style: context.textTheme.bodySmall
                      ?.copyWith(fontSize: 11)),
              const SizedBox(width: 10),
              // Person icon
              Image.asset(AppAssets.baselinePerson24,
                  width: 16, height: 16,
                  color: Colors.grey[500],
                  errorBuilder: (_, __, ___) =>
                      Icon(Icons.person_outline,
                          size: 16, color: Colors.grey[500])),
              const SizedBox(width: 4),
              Text('${c.participants}',
                  style: context.textTheme.bodySmall),
              const Spacer(),
              // View Details
              GestureDetector(
                onTap: () => context.push(
                  '${AppRoutes.challengeDetail}?title=${Uri.encodeComponent(c.title)}',
                ),
                child: Text('View Details',
                    style: TextStyle(
                        color: context.colorScheme.primary,
                        fontWeight: FontWeight.w600,
                        fontSize: 13)),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _imgFallback() => Container(
    width: 60, height: 60,
    decoration: BoxDecoration(
      color: Colors.grey[200],
      borderRadius: BorderRadius.circular(8),
    ),
    child: Icon(Icons.emoji_events,
        color: Colors.grey[400], size: 30),
  );
}

// ── Shared blue rounded AppBar ────────────────────────────────────────────
Widget _appBar(BuildContext context, String title) {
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
      bottom: 16, left: 8, right: 16,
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
        Text(title,
            style: context.textTheme.titleLarge
                ?.copyWith(color: scheme.onPrimary)),
      ],
    ),
  );
}