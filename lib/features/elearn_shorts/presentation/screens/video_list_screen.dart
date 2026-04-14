// lib/features/common/elearn/presentation/screens/video_list_screen.dart
//
// Video List screen — matches Kotlin image exactly:
//  • Blue rounded AppBar + back arrow + "Video List"
//  • Vertical list of video thumbnail cards (16:9 ratio, black bg, rounded)
//  • Inside card: slide/thumbnail image with play button overlay, + icon top-right
//    progress dots (▶▶▶) at bottom-left
//  • Below card: bold video title
//  • No bottom nav (standalone screen)

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:upxgen/core/constants/assets.dart';
import 'package:upxgen/core/theme/app_theme.dart';

// ─────────────────────────────────────────────
// MODEL
// ─────────────────────────────────────────────

class _Video {
  final String title;
  final String? thumbnailUrl;
  final String? assetImage;

  const _Video({
    required this.title,
    this.thumbnailUrl,
    this.assetImage,
  });
}

// ─────────────────────────────────────────────
// SCREEN
// ─────────────────────────────────────────────

class VideoListScreen extends StatelessWidget {
  const VideoListScreen({super.key});

  static const _videos = [
    _Video(
      title:        'Machine Vision',
      thumbnailUrl: null,
      assetImage:   null,
    ),
    _Video(
      title:        'Assembly Inspection',
      thumbnailUrl: null,
      assetImage:   null,
    ),
    _Video(
      title:        'Foreign Object Detection',
      thumbnailUrl: null,
      assetImage:   null,
    ),
    _Video(
      title:        'Deep Learning 101',
      thumbnailUrl: null,
      assetImage:   null,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final scheme = context.colorScheme;
    return Scaffold(
      backgroundColor: Colors.white,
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
                IconButton(
                  onPressed: () => context.pop(),
                  icon: Icon(Icons.arrow_back,
                      color: scheme.onPrimary, size: 24),
                  padding: EdgeInsets.zero,
                  constraints: const BoxConstraints(),
                ),
                const SizedBox(width: 8),
                Text('Video List',
                    style: context.textTheme.titleLarge
                        ?.copyWith(color: scheme.onPrimary)),
              ],
            ),
          ),

          // ── Video list ───────────────────────────────────────────────────
          Expanded(
            child: ListView.builder(
              physics: const BouncingScrollPhysics(),
              padding: const EdgeInsets.symmetric(
                  horizontal: 16, vertical: 16),
              itemCount: _videos.length,
              itemBuilder: (_, i) =>
                  _buildVideoCard(context, _videos[i]),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildVideoCard(BuildContext context, _Video v) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // ── Thumbnail card ───────────────────────────────────────────────
          Container(
            width:  double.infinity,
            height: 200,
            decoration: BoxDecoration(
              color: Colors.black,
              borderRadius: BorderRadius.circular(16),
            ),
            clipBehavior: Clip.antiAlias,
            child: Stack(
              fit: StackFit.expand,
              children: [
                // Thumbnail image
                if (v.thumbnailUrl != null)
                  Image.network(
                    v.thumbnailUrl!,
                    fit: BoxFit.cover,
                    errorBuilder: (_, __, ___) =>
                        _thumbnailFallback(v.title),
                  )
                else if (v.assetImage != null)
                  Image.asset(
                    v.assetImage!,
                    fit: BoxFit.cover,
                    errorBuilder: (_, __, ___) =>
                        _thumbnailFallback(v.title),
                  )
                else
                  _thumbnailFallback(v.title),

                // ── + icon top-right ─────────────────────────────────────
                Positioned(
                  top: 10, right: 10,
                  child: Container(
                    width: 28, height: 28,
                    decoration: BoxDecoration(
                      color: Colors.black.withOpacity(0.4),
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(Icons.add,
                        color: Colors.white, size: 18),
                  ),
                ),

                // ── Red play button centre ────────────────────────────────
                Center(
                  child: Container(
                    width: 52, height: 52,
                    decoration: const BoxDecoration(
                      color: Colors.red,
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(Icons.play_arrow_rounded,
                        color: Colors.white, size: 32),
                  ),
                ),

                // ── Progress dots bottom-left (▶▶▶) ──────────────────────
                Positioned(
                  bottom: 10, left: 12,
                  child: Row(
                    children: List.generate(
                      3,
                          (_) => const Padding(
                        padding: EdgeInsets.only(right: 3),
                        child: Icon(Icons.play_arrow,
                            color: Colors.white54, size: 14),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 8),

          // ── Bold title below card ────────────────────────────────────────
          Text(
            v.title,
            style: context.textTheme.labelLarge
                ?.copyWith(fontWeight: FontWeight.bold, fontSize: 15),
          ),
        ],
      ),
    );
  }

  // Fallback — dark card with title text (matches Kotlin slide style)
  Widget _thumbnailFallback(String title) {
    return Container(
      color: const Color(0xFF1A1A2E),
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            title.toUpperCase(),
            style: const TextStyle(
              color: Colors.white,
              fontSize: 22,
              fontWeight: FontWeight.bold,
              letterSpacing: 1,
            ),
          ),
          const SizedBox(height: 6),
          const Text(
            'Leveraging Industry 4.0 Applications\n(IOT & ML)',
            style: TextStyle(color: Colors.white60, fontSize: 12),
          ),
          const SizedBox(height: 10),
          const Text(
            'By UV Knowledge Link Pvt.Ltd.',
            style: TextStyle(
                color: Color(0xFFE53935),
                fontSize: 11,
                fontWeight: FontWeight.w600),
          ),
        ],
      ),
    );
  }
}