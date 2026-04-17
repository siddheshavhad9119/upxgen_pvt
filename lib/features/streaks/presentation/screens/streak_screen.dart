// lib/features/common/streak/presentation/screens/streak_screen.dart
//
// Matches Kotlin image exactly:
//  • Blue rounded AppBar + back arrow + "Streak Summary"
//  • Card 1: Donut chart (Networking=red, Quiz=blue, Daily Activity=green)
//    Centre: "7 🔥 Streak"
//    Legend: colored squares + labels
//    "🔥 Streak → Coin 🪙" pill button
//    ℹ️ red info text: "Earn 50 coins by converting a minimum 7 streak."
//  • Streak rows: Networking | Quiz | Daily Activity
//    each: bold label + grey pill (count + 🔥) + arrow
//  • Streak rule cards: fire icon circle + bold title + desc + grey pill (count 🔥)

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:upxgen/core/constants/assets.dart';
import 'package:upxgen/core/theme/app_theme.dart';
import 'dart:math' as math;

class StreakScreen extends StatelessWidget {
  const StreakScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final scheme = context.colorScheme;
    return Scaffold(
      backgroundColor: const Color(0xFFF2F4F8),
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
                BoxShadow(color: Colors.black26,
                    blurRadius: 8, offset: Offset(0, 3)),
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
                Text('Streak Summary',
                    style: context.textTheme.titleLarge
                        ?.copyWith(color: scheme.onPrimary)),
              ],
            ),
          ),

          // ── Scrollable content ───────────────────────────────────────────
          Expanded(
            child: SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  // ── Donut chart card ─────────────────────────────────────
                  _card(
                    child: Column(
                      children: [
                        // Legend
                        _legend(),
                        const SizedBox(height: 16),

                        // Donut chart
                        SizedBox(
                          width: 200, height: 200,
                          child: Stack(
                            alignment: Alignment.center,
                            children: [
                              CustomPaint(
                                size: const Size(200, 200),
                                painter: _DonutPainter(
                                  sections: const [
                                    _DonutSection(Colors.red, 0.15),    // Networking
                                    _DonutSection(Color(0xFF1565C0), 0.75), // Quiz
                                    _DonutSection(Colors.green, 0.10),  // Daily
                                  ],
                                ),
                              ),
                              // Centre text
                              Column(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  const Text('7',
                                      style: TextStyle(
                                          fontSize: 28,
                                          fontWeight: FontWeight.bold,
                                          color: Colors.black87)),
                                  Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Image.asset(AppAssets.fire,
                                          width: 18, height: 18),
                                      const SizedBox(width: 4),
                                      const Text('Streak',
                                          style: TextStyle(
                                              fontSize: 14,
                                              color: Colors.black54)),
                                    ],
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),

                        const SizedBox(height: 20),

                        // Streak → Coin pill
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 16, vertical: 8),
                          decoration: BoxDecoration(
                            color: Colors.grey[200],
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Image.asset(AppAssets.fire,
                                  width: 18, height: 18),
                              const SizedBox(width: 6),
                              const Text('Streak',
                                  style: TextStyle(
                                      fontWeight: FontWeight.w500,
                                      fontSize: 14)),
                              const SizedBox(width: 8),
                              const Icon(Icons.arrow_forward,
                                  size: 16, color: Colors.black54),
                              const SizedBox(width: 8),
                              const Text('Coin',
                                  style: TextStyle(
                                      fontWeight: FontWeight.w500,
                                      fontSize: 14)),
                              const SizedBox(width: 6),
                              Image.asset(AppAssets.coin,
                                  width: 18, height: 18),
                            ],
                          ),
                        ),

                        const SizedBox(height: 14),

                        // Info text
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Icon(Icons.info,
                                color: Colors.red, size: 18),
                            const SizedBox(width: 8),
                            const Expanded(
                              child: Text(
                                'Earn 50 coins by converting a minimum 7 streak.',
                                style: TextStyle(
                                    color: Colors.red, fontSize: 13),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 14),

                  // ── Streak rows ──────────────────────────────────────────
                  _streakRow(context, 'Networking',    1),
                  const SizedBox(height: 10),
                  _streakRow(context, 'Quiz',          6),
                  const SizedBox(height: 10),
                  _streakRow(context, 'Daily Activity', 0),

                  const SizedBox(height: 14),

                  // ── Streak rule cards ────────────────────────────────────
                  _ruleCard(
                    title: 'Daily full Quiz attempt 1 Streak a day'
                        '(even if answers are incorrect)',
                    desc:  'Strick awarded for completing the full quiz of the day. '
                        'User must attempt all questions. Streak increases only if '
                        'completed daily.',
                    count: 1,
                  ),
                  const SizedBox(height: 10),
                  _ruleCard(
                    title: 'And 3=> answers is correct (for any )',
                    desc:  'Bonus strick awarded if user answers at least 3 questions '
                        'correctly in a quiz attempt.',
                    count: 1,
                  ),
                  const SizedBox(height: 10),
                  _ruleCard(
                    title: '5 connects(Both side accecpt)',
                    desc:  'Strick awarded after completing 5 mutual connections '
                        '(both users must accept the connection request).',
                    count: 1,
                  ),

                  const SizedBox(height: 20),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ── Legend ───────────────────────────────────────────────────────────────
  Widget _legend() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _legendItem(Colors.red,               'Networking'),
        const SizedBox(height: 6),
        _legendItem(const Color(0xFF1565C0),  'Quiz'),
        const SizedBox(height: 6),
        _legendItem(Colors.green,             'Daily Activity'),
      ],
    );
  }

  Widget _legendItem(Color color, String label) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(width: 14, height: 14, color: color),
        const SizedBox(width: 8),
        Text(label,
            style: const TextStyle(
                fontSize: 13, color: Colors.black87)),
      ],
    );
  }

  // ── Streak row ───────────────────────────────────────────────────────────
  Widget _streakRow(BuildContext context, String label, int count) {
    return Container(
      padding: const EdgeInsets.symmetric(
          horizontal: 16, vertical: 14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
              color: Colors.black.withOpacity(0.06),
              blurRadius: 6,
              offset: const Offset(0, 2)),
        ],
      ),
      child: Row(
        children: [
          Text(label,
              style: const TextStyle(
                  fontWeight: FontWeight.bold, fontSize: 15)),
          const Spacer(),
          // Grey pill: count + fire icon
          Container(
            padding: const EdgeInsets.symmetric(
                horizontal: 10, vertical: 5),
            decoration: BoxDecoration(
              color: Colors.grey[200],
              borderRadius: BorderRadius.circular(20),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text('$count',
                    style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 13)),
                const SizedBox(width: 4),
                Image.asset(AppAssets.fire,
                    width: 16, height: 16),
              ],
            ),
          ),
          const SizedBox(width: 10),
          const Icon(Icons.arrow_forward,
              size: 20, color: Colors.black54),
        ],
      ),
    );
  }

  // ── Rule card ────────────────────────────────────────────────────────────
  Widget _ruleCard({
    required String title,
    required String desc,
    required int    count,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
              color: Colors.black.withOpacity(0.06),
              blurRadius: 6,
              offset: const Offset(0, 2)),
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Fire icon in grey circle
          Container(
            width: 48, height: 48,
            decoration: BoxDecoration(
              color: Colors.grey[200],
              shape: BoxShape.circle,
            ),
            padding: const EdgeInsets.all(10),
            child: Image.asset(AppAssets.fire),
          ),
          const SizedBox(width: 14),

          // Title + desc
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title,
                    style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 14,
                        color: Colors.black87)),
                const SizedBox(height: 6),
                Text(desc,
                    style: TextStyle(
                        fontSize: 13,
                        color: Colors.grey[600],
                        height: 1.4)),
              ],
            ),
          ),
          const SizedBox(width: 10),

          // Count pill
          Container(
            padding: const EdgeInsets.symmetric(
                horizontal: 8, vertical: 5),
            decoration: BoxDecoration(
              color: Colors.grey[200],
              borderRadius: BorderRadius.circular(20),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text('$count',
                    style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 12)),
                const SizedBox(width: 3),
                Image.asset(AppAssets.fire,
                    width: 14, height: 14),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _card({required Widget child}) => Container(
    width: double.infinity,
    padding: const EdgeInsets.all(16),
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
    child: child,
  );
}

// ─────────────────────────────────────────────
// DONUT CHART PAINTER
// ─────────────────────────────────────────────

class _DonutSection {
  final Color  color;
  final double value; // 0.0 to 1.0
  const _DonutSection(this.color, this.value);
}

class _DonutPainter extends CustomPainter {
  final List<_DonutSection> sections;
  const _DonutPainter({required this.sections});

  @override
  void paint(Canvas canvas, Size size) {
    final rect   = Rect.fromLTWH(20, 20,
        size.width - 40, size.height - 40);
    const stroke = 30.0;
    const gap    = 0.02; // small gap between sections

    double start = -math.pi / 2; // start from top

    for (final s in sections) {
      final sweep = 2 * math.pi * s.value - gap;
      canvas.drawArc(
        rect,
        start,
        sweep,
        false,
        Paint()
          ..color      = s.color
          ..strokeWidth = stroke
          ..style      = PaintingStyle.stroke
          ..strokeCap  = StrokeCap.butt,
      );
      start += sweep + gap;
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter _) => false;
}