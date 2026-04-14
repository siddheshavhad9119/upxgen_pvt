// lib/features/common/competitions/presentation/screens/competitions_screen.dart
//
// Competitions "View All" screen — matches Kotlin image exactly:
//  • Blue AppBar with back arrow + "Competitions" title (NO hamburger, no shell)
//  • Vertical scrollable list of full-width image cards
//  • Each card: network/asset image filling card, title label at bottom-left
//    with semi-transparent dark overlay
//  • Rounded corners on each card
//  • Uses assets/hackathon.jpeg for HackaThon (from AppAssets)

import 'package:flutter/material.dart';
import 'package:upxgen/core/constants/assets.dart';
import 'package:upxgen/core/theme/app_theme.dart';

// ─────────────────────────────────────────────
// MODEL
// ─────────────────────────────────────────────

class _CompetitionItem {
  final String  title;
  final String? imageUrl;   // network image
  final String? assetImage; // local asset fallback
  final Color   bgColor;

  const _CompetitionItem({
    required this.title,
    this.imageUrl,
    this.assetImage,
    required this.bgColor,
  });
}

// ─────────────────────────────────────────────
// SCREEN
// ─────────────────────────────────────────────

class CompetitionsScreen extends StatelessWidget {
  const CompetitionsScreen({super.key});

  // In real app these come from API; for now use local assets + colors
  static final _items = [
    _CompetitionItem(
      title:      'HackaThon',
      assetImage: AppAssets.hackathon,   // assets/hackathon.jpeg
      bgColor:    const Color(0xFFF5E6CC),
    ),
    _CompetitionItem(
      title:      'CAD WAR',
      assetImage: null,
      bgColor:    const Color(0xFFE8EAF6),
    ),
    _CompetitionItem(
      title:      'EVThon',
      assetImage: null,
      bgColor:    const Color(0xFF0D0D1A),
    ),
    _CompetitionItem(
      title:      'Designation',
      assetImage: null,
      bgColor:    const Color(0xFFE3F2FD),
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final scheme = context.colorScheme;

    return Scaffold(
      backgroundColor: scheme.background,
      body: Column(
        children: [
          // ── AppBar ───────────────────────────────────────────────────────
          Container(
            decoration: BoxDecoration(
              color: scheme.primary,
              borderRadius: const BorderRadius.only(
                bottomLeft:  Radius.circular(24),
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
              top:    MediaQuery.of(context).padding.top + 12,
              bottom: 16,
              left:   8,
              right:  16,
            ),
            child: Row(
              children: [
                // Back arrow
                IconButton(
                  onPressed: () => Navigator.of(context).pop(),
                  icon: Icon(Icons.arrow_back,
                      color: scheme.onPrimary, size: 24),
                  padding: EdgeInsets.zero,
                  constraints: const BoxConstraints(),
                ),
                const SizedBox(width: 8),
                Text('Competitions',
                    style: context.textTheme.titleLarge
                        ?.copyWith(color: scheme.onPrimary)),
              ],
            ),
          ),

          // ── Competition list ─────────────────────────────────────────────
          Expanded(
            child: ListView.builder(
              physics: const BouncingScrollPhysics(),
              padding: const EdgeInsets.symmetric(
                  horizontal: 16, vertical: 16),
              itemCount: _items.length,
              itemBuilder: (_, i) => _buildCard(context, _items[i]),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCard(BuildContext context, _CompetitionItem item) {
    return Container(
      height: 200,
      margin: const EdgeInsets.only(bottom: 16),
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        color: item.bgColor,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
              color: Colors.black.withOpacity(0.12),
              blurRadius: 8,
              offset: const Offset(0, 3)),
        ],
      ),
      child: Stack(
        fit: StackFit.expand,
        children: [
          // ── Background image ────────────────────────────────────────────
          if (item.imageUrl != null)
            Image.network(
              item.imageUrl!,
              fit: BoxFit.cover,
              errorBuilder: (_, __, ___) =>
                  _colorFallback(item.bgColor, item.title),
            )
          else if (item.assetImage != null)
            Image.asset(
              item.assetImage!,
              fit: BoxFit.cover,
              errorBuilder: (_, __, ___) =>
                  _colorFallback(item.bgColor, item.title),
            )
          else
            _colorFallback(item.bgColor, item.title),

          // ── Bottom title overlay ─────────────────────────────────────────
          Positioned(
            bottom: 0, left: 0, right: 0,
            child: Container(
              padding: const EdgeInsets.symmetric(
                  horizontal: 14, vertical: 12),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.bottomCenter,
                  end: Alignment.topCenter,
                  colors: [
                    Colors.black.withOpacity(0.65),
                    Colors.transparent,
                  ],
                ),
              ),
              child: Text(
                item.title,
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _colorFallback(Color bg, String title) {
    return Container(
      color: bg,
      child: Center(
        child: Text(
          title,
          style: const TextStyle(
            fontSize: 28,
            fontWeight: FontWeight.bold,
            color: Colors.white70,
          ),
        ),
      ),
    );
  }
}