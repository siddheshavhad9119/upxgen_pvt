// lib/features/common/community/presentation/screens/community_list_page.dart

import 'package:flutter/material.dart';
import 'package:upxgen/core/theme/app_theme.dart';
import 'package:upxgen/core/routing/app_router.dart';
import 'package:go_router/go_router.dart';

class _Community {
  final String  name, desc;
  final String? imageUrl;
  int           members;
  bool          following;

  _Community({
    required this.name,
    required this.desc,
    this.imageUrl,
    required this.members,
    this.following = false,
  });
}

class CommunityListPage extends StatefulWidget {
  const CommunityListPage({super.key});

  @override
  State<CommunityListPage> createState() => _CommunityListPageState();
}

class _CommunityListPageState extends State<CommunityListPage> {

  final List<_Community> _list = [
    _Community(
      name:      'Engineering Community',
      desc:      'A space for all engineers: share concepts, clear doubts, collaborat...',
      imageUrl:  'https://images.unsplash.com/photo-1581091226825-a6a2a5aee158?w=200&q=80',
      members:   6,
      following: false,
    ),
    _Community(
      name:      'Tech & Coding Community',
      desc:      'Web/App dev, AI/ML, cybersecurity, DSA & hackathon updates + GitHu...',
      imageUrl:  'https://images.unsplash.com/photo-1517694712202-14dd9538aa97?w=200&q=80',
      members:   5,
      following: true,
    ),
    _Community(
      name:      'Management & Business Community',
      desc:      'BBA/MBA students & entrepreneurs discussing startups, marketing, fin...',
      imageUrl:  'https://images.unsplash.com/photo-1486406146926-c627a92ad1ab?w=200&q=80',
      members:   4,
      following: true,
    ),
    _Community(
      name:      'Study Abroad Community',
      desc:      'For IELTS/TOEFL/SAT prep, visa guidance, country groups, scholar...',
      imageUrl:  'https://images.unsplash.com/photo-1523050854058-8df90110c9f1?w=200&q=80',
      members:   2,
      following: true,
    ),
    _Community(
      name:      'Skill-Building Community',
      desc:      'Communication, leadership, confidence, productivity & mindset...',
      imageUrl:  'https://images.unsplash.com/photo-1552664730-d307ca884978?w=200&q=80',
      members:   0,
      following: false,
    ),
  ];

  void _showToast() {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Row(
          children: [
            CircleAvatar(
              radius: 14,
              backgroundColor: const Color(0xFF1565C0),
              child: const Text('up',
                  style: TextStyle(
                      color: Colors.white,
                      fontSize: 9,
                      fontWeight: FontWeight.bold)),
            ),
            const SizedBox(width: 10),
            const Expanded(
              child: Text(
                'Please Join Or Follow The Community First To View The Deta...',
                style: TextStyle(fontSize: 13, color: Colors.black87),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ),
        backgroundColor: Colors.white,
        behavior:        SnackBarBehavior.floating,
        margin:          const EdgeInsets.all(12),
        shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12)),
        duration: const Duration(seconds: 3),
      ),
    );
  }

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
                Text('Community List',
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
              itemCount: _list.length,
              itemBuilder: (_, i) => _card(context, _list[i]),
            ),
          ),
        ],
      ),
    );
  }

  Widget _card(BuildContext context, _Community c) {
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
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Square image
              ClipRRect(
                borderRadius: BorderRadius.circular(10),
                child: c.imageUrl != null
                    ? Image.network(c.imageUrl!,
                    width: 64, height: 64, fit: BoxFit.cover,
                    errorBuilder: (_, __, ___) => _imgFallback())
                    : _imgFallback(),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(c.name,
                        style: context.textTheme.labelLarge
                            ?.copyWith(fontWeight: FontWeight.bold)),
                    const SizedBox(height: 4),
                    Text(c.desc,
                        style: context.textTheme.bodySmall,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              // Arrow >
              GestureDetector(
                onTap: () {
                  if (!c.following) {
                    _showToast();
                  } else {
                    context.push(AppRoutes.communityDetail);
                  }
                },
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

          const SizedBox(height: 10),

          Row(
            children: [
              Icon(Icons.person_outline,
                  size: 16, color: Colors.grey[500]),
              const SizedBox(width: 6),
              Text('${c.members} Members',
                  style: context.textTheme.bodySmall),
              const Spacer(),
              GestureDetector(
                onTap: () => setState(() {
                  c.following = !c.following;
                  c.members  += c.following ? 1 : -1;
                }),
                child: c.following
                    ? _outlineBtn('Unfollow', Colors.green)
                    : _filledBtn('Follow',
                    context.colorScheme.primary),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _imgFallback() => Container(
    width: 64, height: 64,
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