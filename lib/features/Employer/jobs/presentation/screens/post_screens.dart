import 'dart:math' as math;
import 'package:flutter/material.dart';

// ═══════════════════════════════════════════════════════════════════════════════
//  ADD POST SCREEN
// ═══════════════════════════════════════════════════════════════════════════════
class AddPostScreen extends StatefulWidget {
  const AddPostScreen({super.key});

  @override
  State<AddPostScreen> createState() => _AddPostScreenState();
}

class _AddPostScreenState extends State<AddPostScreen> {
  int _selectedIndex = 2;
  static const Color kPrimary = Color(0xFF1565C0);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF2F2F7),
      body: Column(
        children: [
          _buildHeader(),
          Expanded(
            child: SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              padding: const EdgeInsets.fromLTRB(16, 20, 16, 12),
              child: Column(
                children: [
                  // ── Card 1: Interns / Freshers ──────────────────────────
                  _buildCard(
                    backgroundColor: const Color(0xFFFDF6E3),
                    height: 150,
                    child: Row(
                      children: [
                        Expanded(
                          child: Padding(
                            padding: const EdgeInsets.only(left: 8),
                            child: _label('For Interns /\nFreshers'),
                          ),
                        ),
                        SizedBox(
                          width: 150,
                          height: 150,
                          child: CustomPaint(painter: _InternPainter()),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),

                  // ── Card 2: Volunteers ──────────────────────────────────
                  _buildCard(
                    backgroundColor: const Color(0xFFE6F7F2),
                    height: 150,
                    child: Row(
                      children: [
                        SizedBox(
                          width: 150,
                          height: 150,
                          child: CustomPaint(painter: _VolunteerPainter()),
                        ),
                        Expanded(child: _label('For Volunteers')),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),

                  // ── Card 3: Add Challenge (with FAB overlay) ────────────
                  Stack(
                    clipBehavior: Clip.none,
                    children: [
                      _buildCard(
                        backgroundColor: const Color(0xFFE3ECFC),
                        height: 165,
                        child: Row(
                          children: [
                            Expanded(
                              child: Padding(
                                padding: const EdgeInsets.only(left: 8),
                                child: _label('Add Challenge'),
                              ),
                            ),
                            SizedBox(
                              width: 160,
                              height: 165,
                              child: CustomPaint(painter: _ChallengePainter()),
                            ),
                          ],
                        ),
                      ),
                      Positioned(
                        bottom: -26,
                        right: 18,
                        child: _fabCircle(
                          const Icon(
                            Icons.group,
                            color: Colors.white,
                            size: 26,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 36),

                  // ── Card 4: Add Projects ────────────────────────────────
                  _buildCard(
                    backgroundColor: const Color(0xFFEEEEEE),
                    height: 150,
                    child: Stack(
                      children: [
                        Row(
                          children: [
                            SizedBox(
                              width: 150,
                              height: 150,
                              child: CustomPaint(painter: _ProjectPainter()),
                            ),
                            Expanded(child: _label('Add Projects')),
                          ],
                        ),
                        Positioned(top: 12, right: 12, child: _chatbotBubble()),
                      ],
                    ),
                  ),
                  const SizedBox(height: 20),
                ],
              ),
            ),
          ),
        ],
      ),
      bottomNavigationBar: _buildBottomNav(),
    );
  }

  // ─────────────────────────────────────────────────────────────────────────
  //  HEADER
  // ─────────────────────────────────────────────────────────────────────────
  Widget _buildHeader() {
    return Container(
      decoration: const BoxDecoration(
        color: kPrimary,
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(22),
          bottomRight: Radius.circular(22),
        ),
      ),
      child: SafeArea(
        bottom: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 10, 20, 18),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const Icon(Icons.menu, color: Colors.white, size: 26),
              const Expanded(
                child: Center(
                  child: Text(
                    'Add Post',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 22,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
              _fireButton(),
              const SizedBox(width: 14),
              const Icon(
                Icons.notifications_outlined,
                color: Colors.white,
                size: 26,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _fireButton() {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        Container(
          width: 40,
          height: 40,
          decoration: const BoxDecoration(
            color: Colors.orange,
            shape: BoxShape.circle,
          ),
          alignment: Alignment.center,
          child: const Text('🔥', style: TextStyle(fontSize: 20)),
        ),
        Positioned(
          top: -4,
          right: -4,
          child: Container(
            width: 18,
            height: 18,
            decoration: BoxDecoration(
              color: Colors.orange,
              shape: BoxShape.circle,
              border: Border.all(color: kPrimary, width: 2),
            ),
            alignment: Alignment.center,
            child: const Text(
              '1',
              style: TextStyle(
                color: Colors.white,
                fontSize: 9,
                fontWeight: FontWeight.w800,
              ),
            ),
          ),
        ),
      ],
    );
  }

  // ─────────────────────────────────────────────────────────────────────────
  //  BOTTOM NAV
  // ─────────────────────────────────────────────────────────────────────────
  Widget _buildBottomNav() {
    return Container(
      decoration: const BoxDecoration(
        color: kPrimary,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(24),
          topRight: Radius.circular(24),
        ),
        boxShadow: [
          BoxShadow(
            color: Color(0x221565C0),
            blurRadius: 16,
            offset: Offset(0, -4),
          ),
        ],
      ),
      padding: const EdgeInsets.fromLTRB(12, 12, 12, 28),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _navIcon(Icons.home_rounded, 0),
          _navIcon(Icons.article_outlined, 1),
          GestureDetector(
            onTap: () => setState(() => _selectedIndex = 2),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 9),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
              ),
              child: const Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.add, color: kPrimary, size: 20),
                  SizedBox(width: 4),
                  Text(
                    'Add',
                    style: TextStyle(
                      color: kPrimary,
                      fontWeight: FontWeight.w700,
                      fontSize: 14,
                    ),
                  ),
                ],
              ),
            ),
          ),
          _navIcon(Icons.work_outline_rounded, 3),
          _navIcon(Icons.person_outline_rounded, 4),
        ],
      ),
    );
  }

  Widget _navIcon(IconData icon, int index) {
    return GestureDetector(
      onTap: () => setState(() => _selectedIndex = index),
      child: Icon(
        icon,
        color: _selectedIndex == index ? Colors.white : Colors.white54,
        size: 26,
      ),
    );
  }

  // ─────────────────────────────────────────────────────────────────────────
  //  HELPERS
  // ─────────────────────────────────────────────────────────────────────────
  Widget _buildCard({
    required Color backgroundColor,
    required double height,
    required Widget child,
  }) {
    return Container(
      height: height,
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.06),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      clipBehavior: Clip.hardEdge,
      child: child,
    );
  }

  Widget _label(String text) {
    return Text(
      text,
      style: const TextStyle(
        fontSize: 20,
        fontWeight: FontWeight.w800,
        color: Color(0xFF1A1A1A),
        height: 1.35,
      ),
    );
  }

  Widget _fabCircle(Widget child) {
    return Container(
      width: 52,
      height: 52,
      decoration: BoxDecoration(
        color: kPrimary,
        shape: BoxShape.circle,
        boxShadow: [
          BoxShadow(
            color: kPrimary.withOpacity(0.4),
            blurRadius: 14,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: child,
    );
  }

  Widget _chatbotBubble() {
    return Container(
      width: 46,
      height: 46,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 6,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      alignment: Alignment.center,
      child: const Text('🤖', style: TextStyle(fontSize: 26)),
    );
  }
}

// ═══════════════════════════════════════════════════════════════════════════════
//  PAINTER UTILITIES
// ═══════════════════════════════════════════════════════════════════════════════
void _rr(
  Canvas c,
  double x,
  double y,
  double w,
  double h,
  double r,
  Color color,
) {
  c.drawRRect(
    RRect.fromRectAndRadius(Rect.fromLTWH(x, y, w, h), Radius.circular(r)),
    Paint()..color = color,
  );
}

void _oval(Canvas c, double cx, double cy, double w, double h, Color color) {
  c.drawOval(
    Rect.fromCenter(center: Offset(cx, cy), width: w, height: h),
    Paint()..color = color,
  );
}

void _circle(Canvas c, double cx, double cy, double r, Color color) {
  c.drawCircle(Offset(cx, cy), r, Paint()..color = color);
}

void _emoji(
  Canvas c,
  String text,
  double x,
  double y,
  double size, {
  Color? color,
}) {
  final tp = TextPainter(
    text: TextSpan(
      text: text,
      style: TextStyle(fontSize: size, color: color),
    ),
    textDirection: TextDirection.ltr,
  )..layout();
  tp.paint(c, Offset(x, y));
}

void _smile(Canvas c, double cx, double cy, double w, double h, Color color) {
  c.drawArc(
    Rect.fromCenter(center: Offset(cx, cy), width: w, height: h),
    0.15,
    2.85,
    false,
    Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.5
      ..strokeCap = StrokeCap.round,
  );
}

// ═══════════════════════════════════════════════════════════════════════════════
//  INTERN PAINTER
// ═══════════════════════════════════════════════════════════════════════════════
class _InternPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final s = size;
    final cx = s.width * 0.50;
    final cy = s.height;

    // Ground shadow
    _oval(canvas, cx, cy * 0.95, 60, 11, Colors.black.withOpacity(0.08));

    // Legs
    _rr(canvas, cx - 13, cy * 0.66, 10, 26, 5, const Color(0xFF5B9BD5));
    _rr(canvas, cx + 3, cy * 0.66, 10, 26, 5, const Color(0xFF4A8BC5));

    // Shoes
    _oval(canvas, cx - 8, cy * 0.91, 18, 8, const Color(0xFF4CAF50));
    _oval(canvas, cx + 8, cy * 0.91, 18, 8, const Color(0xFF4CAF50));

    // Torso (teal)
    _rr(canvas, cx - 20, cy * 0.40, 40, 30, 10, const Color(0xFF4DB6AC));

    // Left arm + clipboard
    canvas.save();
    canvas.translate(cx - 20, cy * 0.46);
    canvas.rotate(-0.28);
    _rr(canvas, -20, 0, 20, 9, 4, const Color(0xFF4DB6AC));
    canvas.restore();
    _rr(canvas, cx - 45, cy * 0.38, 20, 26, 3, Colors.white);
    _rr(canvas, cx - 42, cy * 0.44, 13, 2, 1, const Color(0xFFCCCCCC));
    _rr(canvas, cx - 42, cy * 0.50, 10, 2, 1, const Color(0xFFCCCCCC));
    _rr(canvas, cx - 42, cy * 0.55, 12, 2, 1, const Color(0xFFCCCCCC));

    // Right arm + laptop
    canvas.save();
    canvas.translate(cx + 20, cy * 0.43);
    canvas.rotate(0.18);
    _rr(canvas, 0, 0, 20, 9, 4, const Color(0xFF4DB6AC));
    canvas.restore();
    _rr(canvas, cx + 22, cy * 0.36, 26, 18, 3, const Color(0xFF78909C));
    _rr(canvas, cx + 24, cy * 0.38, 22, 14, 2, const Color(0xFF90CAF9));
    _rr(canvas, cx + 20, cy * 0.54, 30, 4, 2, const Color(0xFF546E7A));

    // Neck
    _rr(canvas, cx - 6, cy * 0.33, 12, 10, 4, const Color(0xFFFFCC80));

    // Head
    _oval(canvas, cx, cy * 0.23, 34, 36, const Color(0xFFFFCC80));

    // Hair
    final hair = Path()
      ..moveTo(cx - 17, cy * 0.21)
      ..quadraticBezierTo(cx - 8, cy * 0.07, cx, cy * 0.08)
      ..quadraticBezierTo(cx + 8, cy * 0.07, cx + 17, cy * 0.21)
      ..quadraticBezierTo(cx + 6, cy * 0.12, cx, cy * 0.11)
      ..quadraticBezierTo(cx - 6, cy * 0.12, cx - 17, cy * 0.21)
      ..close();
    canvas.drawPath(hair, Paint()..color = const Color(0xFF5D4037));

    // Eyes
    _circle(canvas, cx - 7, cy * 0.22, 2.8, Colors.white);
    _circle(canvas, cx + 7, cy * 0.22, 2.8, Colors.white);
    _circle(canvas, cx - 7, cy * 0.22, 1.4, Colors.black87);
    _circle(canvas, cx + 7, cy * 0.22, 1.4, Colors.black87);

    // Smile
    _smile(canvas, cx, cy * 0.27, 14, 8, const Color(0xFFE57373));

    // Grad cap
    canvas.drawRect(
      Rect.fromCenter(center: Offset(cx, cy * 0.095), width: 30, height: 5),
      Paint()..color = const Color(0xFF37474F),
    );
    _oval(canvas, cx, cy * 0.10, 22, 10, const Color(0xFF455A64));

    // Floating dots
    _circle(
      canvas,
      cx + 42,
      cy * 0.14,
      6,
      const Color(0xFF42A5F5).withOpacity(0.85),
    );
    _circle(
      canvas,
      cx - 36,
      cy * 0.30,
      5,
      const Color(0xFFEF5350).withOpacity(0.80),
    );
    _circle(
      canvas,
      cx + 46,
      cy * 0.52,
      5,
      const Color(0xFF66BB6A).withOpacity(0.80),
    );
    _circle(
      canvas,
      cx - 34,
      cy * 0.60,
      4,
      const Color(0xFFFFA726).withOpacity(0.80),
    );
    _emoji(canvas, '🎓', cx + 28, cy * 0.04, 14);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

// ═══════════════════════════════════════════════════════════════════════════════
//  VOLUNTEER PAINTER
// ═══════════════════════════════════════════════════════════════════════════════
class _VolunteerPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;

    _oval(canvas, w * 0.50, h * 0.95, 80, 12, Colors.black.withOpacity(0.07));

    // Wheelchair person
    _oval(canvas, w * 0.19, h * 0.49, 18, 20, const Color(0xFFFFCC80));
    _rr(canvas, w * 0.11, h * 0.56, 16, 18, 5, const Color(0xFF5B9BD5));
    _rr(canvas, w * 0.10, h * 0.42, 18, 8, 6, const Color(0xFF5D4037));
    _rr(canvas, w * 0.06, h * 0.74, 26, 4, 2, const Color(0xFF78909C));
    _rr(canvas, w * 0.29, h * 0.58, 4, 18, 2, const Color(0xFF78909C));
    canvas.drawCircle(
      Offset(w * 0.16, h * 0.80),
      12,
      Paint()
        ..color = const Color(0xFF546E7A)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2.5,
    );
    canvas.drawCircle(
      Offset(w * 0.30, h * 0.80),
      8,
      Paint()
        ..color = const Color(0xFF546E7A)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2.5,
    );

    // Middle person (blue)
    _standingPerson(canvas, w * 0.47, h * 0.46, h, const Color(0xFF42A5F5));

    // Heart
    _heart(canvas, Offset(w * 0.61, h * 0.52), 16, const Color(0xFFEF5350));

    // Right person
    _standingPerson(canvas, w * 0.79, h * 0.46, h, const Color(0xFFFFAB91));

    // Icons & accents
    _emoji(canvas, '♿', w * 0.14, h * 0.05, 13);
    _emoji(canvas, '♿', w * 0.42, h * 0.03, 11);
    _emoji(canvas, '📍', w * 0.74, h * 0.06, 14);
    _circle(canvas, w * 0.65, h * 0.04, 5, const Color(0xFF66BB6A));
    _circle(canvas, w * 0.88, h * 0.34, 5, const Color(0xFF42A5F5));
    _circle(canvas, w * 0.05, h * 0.36, 5, const Color(0xFFFFA726));
    _leaf(canvas, Offset(w * 0.03, h * 0.54));
    _leaf(canvas, Offset(w * 0.86, h * 0.53));
  }

  void _standingPerson(
    Canvas c,
    double cx,
    double topY,
    double h,
    Color shirtColor,
  ) {
    _rr(c, cx - 8, topY + h * 0.30, 7, 20, 3, const Color(0xFF5B9BD5));
    _rr(c, cx + 1, topY + h * 0.30, 7, 20, 3, const Color(0xFF4A8BC5));
    _rr(c, cx - 12, topY + h * 0.14, 24, 20, 7, shirtColor);
    _oval(c, cx, topY + h * 0.06, 20, 22, const Color(0xFFFFCC80));
    _rr(c, cx - 10, topY, 20, 8, 6, const Color(0xFF5D4037));
    _circle(c, cx - 4, topY + h * 0.07, 1.5, Colors.black54);
    _circle(c, cx + 4, topY + h * 0.07, 1.5, Colors.black54);
  }

  void _heart(Canvas c, Offset center, double r, Color color) {
    final path = Path()
      ..moveTo(center.dx, center.dy + r * 0.7)
      ..cubicTo(
        center.dx - r * 1.2,
        center.dy,
        center.dx - r * 1.2,
        center.dy - r,
        center.dx,
        center.dy - r * 0.3,
      )
      ..cubicTo(
        center.dx + r * 1.2,
        center.dy - r,
        center.dx + r * 1.2,
        center.dy,
        center.dx,
        center.dy + r * 0.7,
      );
    c.drawPath(path, Paint()..color = color);
  }

  void _leaf(Canvas c, Offset o) {
    final path = Path()
      ..moveTo(o.dx, o.dy)
      ..quadraticBezierTo(o.dx + 12, o.dy - 14, o.dx + 18, o.dy)
      ..quadraticBezierTo(o.dx + 12, o.dy + 14, o.dx, o.dy);
    c.drawPath(
      path,
      Paint()..color = const Color(0xFF66BB6A).withOpacity(0.85),
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

// ═══════════════════════════════════════════════════════════════════════════════
//  CHALLENGE PAINTER
// ═══════════════════════════════════════════════════════════════════════════════
class _ChallengePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;
    final cx = w * 0.50;

    _oval(canvas, cx, h * 0.95, 70, 12, Colors.black.withOpacity(0.07));

    // Big mentor – legs (brown)
    _rr(canvas, cx - 13, h * 0.60, 11, 32, 5, const Color(0xFF5D4037));
    _rr(canvas, cx + 2, h * 0.60, 11, 32, 5, const Color(0xFF4E342E));
    _oval(canvas, cx - 8, h * 0.91, 20, 8, const Color(0xFF3E2723));
    _oval(canvas, cx + 8, h * 0.91, 20, 8, const Color(0xFF3E2723));

    // Body (orange)
    _rr(canvas, cx - 20, h * 0.41, 40, 24, 10, const Color(0xFFFF7043));

    // Raised left arm
    canvas.save();
    canvas.translate(cx - 22, h * 0.44);
    canvas.rotate(-0.65);
    _rr(canvas, -22, 0, 22, 9, 4, const Color(0xFFFF7043));
    canvas.restore();

    // Right arm
    _rr(canvas, cx + 20, h * 0.46, 18, 9, 4, const Color(0xFFFF7043));

    // Head
    _oval(canvas, cx, h * 0.30, 32, 34, const Color(0xFFFFCC80));
    _rr(canvas, cx - 16, h * 0.20, 32, 10, 8, const Color(0xFF5D4037));
    _circle(canvas, cx - 6, h * 0.29, 2.0, Colors.black54);
    _circle(canvas, cx + 6, h * 0.29, 2.0, Colors.black54);
    _smile(canvas, cx, h * 0.34, 12, 6, const Color(0xFFE57373));

    // Small kid figure
    _rr(canvas, cx - 38, h * 0.73, 7, 18, 3, const Color(0xFF5B9BD5));
    _rr(canvas, cx - 30, h * 0.73, 7, 18, 3, const Color(0xFF4A8BC5));
    _rr(canvas, cx - 42, h * 0.58, 22, 18, 7, const Color(0xFFFFB74D));
    _oval(canvas, cx - 31, h * 0.50, 18, 20, const Color(0xFFFFCC80));
    _rr(canvas, cx - 40, h * 0.42, 18, 8, 6, const Color(0xFF5D4037));

    // Curved arrows
    _curvedArrow(
      canvas,
      Offset(cx + 28, h * 0.12),
      24,
      const Color(0xFFFFA726),
    );
    _curvedArrow(
      canvas,
      Offset(cx - 12, h * 0.80),
      20,
      const Color(0xFFFFA726),
      flip: true,
    );

    // Lightbulb
    _circle(canvas, cx - 10, h * 0.15, 14, const Color(0xFFFFF9C4));
    _emoji(canvas, '💡', cx - 20, h * 0.07, 16);

    // Book
    _rr(canvas, cx - 52, h * 0.28, 20, 28, 3, const Color(0xFF795548));
    _rr(canvas, cx - 50, h * 0.28, 2, 28, 0, const Color(0xFFA1887F));
    _rr(canvas, cx - 47, h * 0.34, 13, 2, 1, Colors.white.withOpacity(0.4));
    _rr(canvas, cx - 47, h * 0.40, 10, 2, 1, Colors.white.withOpacity(0.4));

    // Leaf
    _leaf(canvas, Offset(cx + 50, h * 0.20));

    // Chat bubble
    _rr(canvas, cx + 40, h * 0.60, 24, 14, 7, const Color(0xFF80CBC4));
    _circle(canvas, cx + 36, h * 0.69, 4, const Color(0xFF80CBC4));
  }

  void _curvedArrow(
    Canvas c,
    Offset center,
    double r,
    Color color, {
    bool flip = false,
  }) {
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 3.5
      ..strokeCap = StrokeCap.round;
    final startAngle = flip ? math.pi : 0.0;
    c.drawArc(
      Rect.fromCenter(center: center, width: r * 2, height: r * 2),
      startAngle,
      2.2,
      false,
      paint,
    );
    final end = startAngle + 2.2;
    final ax = center.dx + r * math.cos(end);
    final ay = center.dy + r * math.sin(end);
    c.drawPath(
      Path()
        ..moveTo(ax, ay)
        ..lineTo(ax - 7, ay - 4)
        ..moveTo(ax, ay)
        ..lineTo(ax - 4, ay + 7),
      paint,
    );
  }

  void _leaf(Canvas c, Offset o) {
    final path = Path()
      ..moveTo(o.dx, o.dy)
      ..quadraticBezierTo(o.dx + 14, o.dy - 14, o.dx + 20, o.dy)
      ..quadraticBezierTo(o.dx + 14, o.dy + 14, o.dx, o.dy);
    c.drawPath(path, Paint()..color = const Color(0xFF66BB6A).withOpacity(0.9));
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

// ═══════════════════════════════════════════════════════════════════════════════
//  PROJECT PAINTER
// ═══════════════════════════════════════════════════════════════════════════════
class _ProjectPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;
    final cx = w * 0.52;

    _oval(canvas, cx, h * 0.95, 62, 12, Colors.black.withOpacity(0.07));

    // Legs (green)
    _rr(canvas, cx - 12, h * 0.65, 10, 28, 5, const Color(0xFF4CAF50));
    _rr(canvas, cx + 2, h * 0.65, 10, 28, 5, const Color(0xFF388E3C));
    _oval(canvas, cx - 7, h * 0.91, 18, 8, const Color(0xFF1B5E20));
    _oval(canvas, cx + 7, h * 0.91, 18, 8, const Color(0xFF1B5E20));

    // Body (yellow hoodie)
    _rr(canvas, cx - 19, h * 0.44, 38, 26, 10, const Color(0xFFFDD835));

    // Left arm + puzzle
    canvas.save();
    canvas.translate(cx - 22, h * 0.50);
    canvas.rotate(-0.28);
    _rr(canvas, -20, 0, 20, 9, 4, const Color(0xFFFDD835));
    canvas.restore();
    _oval(canvas, cx - 43, h * 0.55, 20, 18, const Color(0xFF42A5F5));
    _oval(canvas, cx - 41, h * 0.49, 9, 7, const Color(0xFF42A5F5));

    // Right arm
    canvas.save();
    canvas.translate(cx + 20, h * 0.48);
    canvas.rotate(0.15);
    _rr(canvas, 0, 0, 18, 9, 4, const Color(0xFFFDD835));
    canvas.restore();

    // Neck + head
    _rr(canvas, cx - 6, h * 0.37, 12, 10, 4, const Color(0xFFFFCC80));
    _oval(canvas, cx, h * 0.28, 30, 32, const Color(0xFFFFCC80));
    _rr(canvas, cx - 15, h * 0.18, 30, 9, 8, const Color(0xFF5D4037));
    _circle(canvas, cx - 6, h * 0.27, 2, Colors.black54);
    _circle(canvas, cx + 6, h * 0.27, 2, Colors.black54);
    _smile(canvas, cx, h * 0.32, 12, 7, const Color(0xFFE57373));

    // Gears (top right)
    _gear(canvas, Offset(cx + 30, h * 0.18), 13, const Color(0xFF78909C));
    _gear(canvas, Offset(cx + 46, h * 0.34), 9, const Color(0xFF90A4AE));

    // Document (top left)
    _rr(canvas, cx - 54, h * 0.14, 22, 28, 3, Colors.white);
    _rr(canvas, cx - 51, h * 0.21, 14, 2, 1, const Color(0xFFBBBBBB));
    _rr(canvas, cx - 51, h * 0.27, 11, 2, 1, const Color(0xFFBBBBBB));
    _rr(canvas, cx - 51, h * 0.33, 13, 2, 1, const Color(0xFFBBBBBB));

    // Code tag
    _emoji(
      canvas,
      '</>',
      cx - 16,
      h * 0.80,
      11,
      color: const Color(0xFF546E7A),
    );
  }

  void _gear(Canvas c, Offset center, double r, Color color) {
    c.drawCircle(center, r, Paint()..color = color.withOpacity(0.75));
    c.drawCircle(
      center,
      r * 0.45,
      Paint()..color = Colors.white.withOpacity(0.85),
    );
    final Paint toothPaint = Paint()..color = color.withOpacity(0.75);
    for (int i = 0; i < 6; i++) {
      final angle = i * (math.pi / 3);
      c.drawCircle(
        Offset(
          center.dx + r * 1.1 * math.cos(angle),
          center.dy + r * 1.1 * math.sin(angle),
        ),
        r * 0.28,
        toothPaint,
      );
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
