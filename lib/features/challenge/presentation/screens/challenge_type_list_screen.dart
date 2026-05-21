// lib/features/common/challenges/presentation/screens/challenge_type_list_screen.dart
//
// Image 3 — Challenge Type List:
//  • Blue rounded AppBar + back arrow + "Challenge Type List"
//  • Each card: square image (network/asset), bold title, desc below
//  • Tap card → ChallengeListScreen

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:upxgen/core/constants/assets.dart';
import 'package:upxgen/core/routing/app_router.dart';
import 'package:upxgen/core/theme/app_theme.dart';

class _ChallengeType {
  final String  title, desc;
  final String? imageUrl;
  final String? assetImage;
  const _ChallengeType({
    required this.title,
    required this.desc,
    this.imageUrl,
    this.assetImage,
  });
}

class ChallengeTypeListScreen extends StatelessWidget {
  const ChallengeTypeListScreen({super.key});

  static const _types = [
    _ChallengeType(
      title:    'IT / Software / Coding',
      desc:     'This challenge is designed for students, freshers, and professionals who want to test, improve, and showcase their coding and software development skills. ...',
      imageUrl: 'https://images.unsplash.com/photo-1555066931-4365d14bab8c?w=200&q=80',
    ),
    _ChallengeType(
      title:    'Electrical & Electronic',
      desc:     'Challenges focused on electrical systems, electronic components, circuit design, troubleshooting, safety practices, and efficient power usage in industrial or practical en...',
      imageUrl: 'https://images.unsplash.com/photo-1518770660439-4636190af475?w=200&q=80',
    ),
    _ChallengeType(
      title:    'Mechanical / Automotive',
      desc:     'This challenge is designed for students, freshers, and professionals in the Mechanical and Automotive engineering domain who want to test, improve, and showcase their technical skills,...',
      assetImage: AppAssets.upexgenLogoClean,
    ),
    _ChallengeType(
      title:    'Aviation / Defence',
      desc:     'Challenges aimed at maintaining product or service quality through inspections, testing, compliance with standards, defect reduction, and continuous improvement processes.',
      assetImage: AppAssets.upexgenLogoClean,
    ),
    _ChallengeType(
      title:    'Data Science / AI / ML',
      desc:     'Prove your analytical skills with real-world data problems and machine learning challenges.',
      imageUrl: null,
    ),
    _ChallengeType(
      title:    'Civil Engineering',
      desc:     'Challenges in construction, structural design, materials, and infrastructure management.',
      imageUrl: null,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final scheme = context.colorScheme;
    return Scaffold(
      backgroundColor: scheme.background,
      body: Column(
        children: [
          _appBar(context, 'Challenge Type List'),
          Expanded(
            child: ListView.builder(
              physics: const BouncingScrollPhysics(),
              padding: const EdgeInsets.symmetric(
                  horizontal: 16, vertical: 14),
              itemCount: _types.length,
              itemBuilder: (_, i) => _card(context, _types[i]),
            ),
          ),
        ],
      ),
    );
  }

  Widget _card(BuildContext context, _ChallengeType t) {
    return GestureDetector(
      onTap: () => context.push(
        '${AppRoutes.challengeList}?type=${Uri.encodeComponent(t.title)}',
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
                offset: const Offset(0, 2)),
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
                  child: _buildImage(t, 70),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Text(t.title,
                      style: context.textTheme.labelLarge
                          ?.copyWith(fontWeight: FontWeight.bold)),
                ),
              ],
            ),
            const SizedBox(height: 10),
            Text(t.desc,
                style: context.textTheme.bodySmall,
                maxLines: 4,
                overflow: TextOverflow.ellipsis),
          ],
        ),
      ),
    );
  }

  Widget _buildImage(_ChallengeType t, double size) {
    if (t.imageUrl != null) {
      return Image.network(t.imageUrl!,
          width: size, height: size, fit: BoxFit.cover,
          errorBuilder: (_, __, ___) => _fallback(size));
    }
    if (t.assetImage != null) {
      return Image.asset(t.assetImage!,
          width: size, height: size, fit: BoxFit.cover,
          errorBuilder: (_, __, ___) => _fallback(size));
    }
    return _fallback(size);
  }

  Widget _fallback(double size) => Container(
    width: size, height: size,
    decoration: BoxDecoration(
      color: const Color(0xFF1565C0).withOpacity(0.12),
      borderRadius: BorderRadius.circular(10),
    ),
    child: Image.asset(AppAssets.challenge,
        width: size * 0.6, height: size * 0.6,
        errorBuilder: (_, __, ___) =>
            Icon(Icons.emoji_events, size: size * 0.5,
                color: const Color(0xFF1565C0))),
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