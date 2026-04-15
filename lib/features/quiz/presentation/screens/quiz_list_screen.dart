// lib/features/common/quiz/presentation/screens/quiz_list_screen.dart
//
// Matches Kotlin image exactly:
//  • Blue rounded AppBar + back arrow + "Quiz List"
//  • Vertical list of full-width image cards (200px height, rounded corners)
//  • Each card: full cover image, bold white title bottom-left with
//    semi-transparent dark gradient overlay
//  • Uses network images (quiz themed)

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:upxgen/core/theme/app_theme.dart';

class _Quiz {
  final String  title;
  final String? imageUrl;
  final Color   bgColor;

  const _Quiz({
    required this.title,
    this.imageUrl,
    required this.bgColor,
  });
}

class QuizListScreen extends StatelessWidget {
  const QuizListScreen({super.key});

  static const _quizzes = [
    _Quiz(
      title:    'Quiz Demo 5',
      imageUrl: 'https://images.unsplash.com/photo-1606326608606-aa0b62935f2b?w=800&q=80',
      bgColor:  Color(0xFF1A1A1A),
    ),
    _Quiz(
      title:    'Quiz Demo 4',
      imageUrl: 'https://images.unsplash.com/photo-1633613286848-e6f43bbafb8d?w=800&q=80',
      bgColor:  Color(0xFFB0B8C8),
    ),
    _Quiz(
      title:    'Quiz Demo 3',
      imageUrl: 'https://images.unsplash.com/photo-1434030216411-0b793f4b4173?w=800&q=80',
      bgColor:  Color(0xFFF5F5F5),
    ),
    _Quiz(
      title:    'My Fourth Quiz',
      imageUrl: 'https://images.unsplash.com/photo-1488190211105-8b0e65b80b4e?w=800&q=80',
      bgColor:  Color(0xFFFFE0C0),
    ),
    _Quiz(
      title:    'Flutter Basics',
      imageUrl: 'https://images.unsplash.com/photo-1512941937669-90a1b58e7e9c?w=800&q=80',
      bgColor:  Color(0xFF1B5E20),
    ),
    _Quiz(
      title:    'Data Structures',
      imageUrl: 'https://images.unsplash.com/photo-1555949963-aa79dcee981c?w=800&q=80',
      bgColor:  Color(0xFF4A148C),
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
                Text('Quiz List',
                    style: context.textTheme.titleLarge
                        ?.copyWith(color: scheme.onPrimary)),
              ],
            ),
          ),

          // ── Quiz list ────────────────────────────────────────────────────
          Expanded(
            child: ListView.builder(
              physics: const BouncingScrollPhysics(),
              padding: const EdgeInsets.symmetric(
                  horizontal: 16, vertical: 16),
              itemCount: _quizzes.length,
              itemBuilder: (_, i) =>
                  _buildCard(context, _quizzes[i]),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCard(BuildContext context, _Quiz q) {
    return GestureDetector(
      onTap: () {}, // navigate to quiz detail when ready
      child: Container(
        height: 200,
        margin: const EdgeInsets.only(bottom: 16),
        clipBehavior: Clip.antiAlias,
        decoration: BoxDecoration(
          color: q.bgColor,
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
            // ── Background image ─────────────────────────────────────────
            if (q.imageUrl != null)
              Image.network(
                q.imageUrl!,
                fit: BoxFit.cover,
                errorBuilder: (_, __, ___) =>
                    _colorFallback(q.bgColor, q.title),
              )
            else
              _colorFallback(q.bgColor, q.title),

            // ── Bottom gradient + title ──────────────────────────────────
            Positioned(
              bottom: 0, left: 0, right: 0,
              child: Container(
                padding: const EdgeInsets.fromLTRB(14, 30, 14, 14),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.bottomCenter,
                    end: Alignment.topCenter,
                    colors: [
                      Colors.black.withOpacity(0.7),
                      Colors.transparent,
                    ],
                  ),
                ),
                child: Text(
                  q.title,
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
      ),
    );
  }

  Widget _colorFallback(Color bg, String title) => Container(
    color: bg,
    alignment: Alignment.center,
    child: Text(
      title,
      style: const TextStyle(
          color: Colors.white70,
          fontSize: 24,
          fontWeight: FontWeight.bold),
    ),
  );
}