// lib/features/common/community/presentation/screens/sub_community_list_page.dart

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:upxgen/core/constants/assets.dart';
import 'package:upxgen/core/routing/app_router.dart';
import 'package:upxgen/core/theme/app_theme.dart';

class _Sub {
  final String name, desc;
  const _Sub(this.name, this.desc);
}

class SubCommunityListPage extends StatelessWidget {
  const SubCommunityListPage({super.key});

  static const _subs = [
    _Sub('Web Developer',
        'A community for discussing web development, including HTML, CSS,...'),
    _Sub('App Development',
        'A space for discussing mobile app development, including Andro...'),
    _Sub('AI/ML',
        'A community for exploring Artificial Intelligence and Machine ...'),
    _Sub('cybersecurity',
        'A community focused on cybersecurity, ethical hacking, net...'),
    _Sub('Hackathon updates',
        'A space to stay updated on upcoming hackathons, deadlines, ...'),
    _Sub('Resume + GitHub building',
        'A community dedicated to helping students and professionals create...'),
    _Sub('Project sharing',
        'A space to showcase your projects, get feedback, explore others\' work,...'),
  ];

  @override
  Widget build(BuildContext context) {
    final scheme = context.colorScheme;
    return Scaffold(
      backgroundColor: scheme.background,
      body: Column(
        children: [
          // ── AppBar ─────────────────────────────────────────────────────
          Container(
            decoration: BoxDecoration(
              color: scheme.primary,
              borderRadius: const BorderRadius.only(
                bottomLeft:  Radius.circular(24),
                bottomRight: Radius.circular(24),
              ),
              boxShadow: const [
                BoxShadow(color: Colors.black26, blurRadius: 8,
                    offset: Offset(0, 3)),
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
                  icon: Icon(Icons.arrow_back,
                      color: scheme.onPrimary, size: 24),
                  padding: EdgeInsets.zero,
                  constraints: const BoxConstraints(),
                ),
                const SizedBox(width: 8),
                Text('Sub Community List',
                    style: context.textTheme.titleLarge
                        ?.copyWith(color: scheme.onPrimary)),
              ],
            ),
          ),

          // ── List ───────────────────────────────────────────────────────
          Expanded(
            child: ListView.builder(
              physics: const BouncingScrollPhysics(),
              padding: const EdgeInsets.symmetric(
                  horizontal: 16, vertical: 12),
              itemCount: _subs.length,
              itemBuilder: (_, i) => _card(context, _subs[i]),
            ),
          ),
        ],
      ),
    );
  }

  Widget _card(BuildContext context, _Sub sub) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(0.07),
              blurRadius: 8, offset: const Offset(0, 2)),
        ],
      ),
      child: Row(
        children: [
          // Dark square icon using community.jpeg asset
          ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: Image.asset(
              AppAssets.community,
              width: 60, height: 60,
              fit: BoxFit.cover,
              errorBuilder: (_, __, ___) => Container(
                width: 60, height: 60,
                decoration: BoxDecoration(
                  color: const Color(0xFF0D0D2B),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: const Icon(Icons.hub,
                    color: Colors.purpleAccent, size: 30),
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(sub.name,
                    style: context.textTheme.labelLarge
                        ?.copyWith(fontWeight: FontWeight.bold)),
                const SizedBox(height: 4),
                Text(sub.desc,
                    style: context.textTheme.bodySmall,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis),
              ],
            ),
          ),
          const SizedBox(width: 8),
          // Arrow >
          // Arrow >
          GestureDetector(
            onTap: () => context.push(
              '${AppRoutes.questionList}?name=${Uri.encodeComponent(sub.name)}',
            ),
            child: Container(
              width: 32, height: 32,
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
}