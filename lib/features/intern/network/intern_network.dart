import 'package:flutter/material.dart';

void main() {
  runApp(const UpXGenApp());
}

class UpXGenApp extends StatelessWidget {
  const UpXGenApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'UpXGen',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF1565C0)),
        useMaterial3: true,
      ),
      home: const NetworkPage(),
    );
  }
}

class NetworkPage extends StatefulWidget {
  const NetworkPage({super.key});

  @override
  State<NetworkPage> createState() => _NetworkPageState();
}

class _NetworkPageState extends State<NetworkPage>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  int _bottomNavIndex = 2; // Network tab active

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      // ── Curved AppBar ──────────────────────────────────────────────
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(60),
        child: Container(
          decoration: const BoxDecoration(
            color: Color(0xFF1565C0),
            borderRadius: BorderRadius.only(
              bottomLeft: Radius.circular(24),
              bottomRight: Radius.circular(24),
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.black26,
                blurRadius: 8,
                offset: Offset(0, 4),
              ),
            ],
          ),
          child: SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 4),
              child: Row(
                children: [
                  IconButton(
                    icon: const Icon(Icons.menu, color: Colors.white, size: 26),
                    onPressed: () {},
                  ),
                  const Expanded(
                    child: Text(
                      'Network',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  IconButton(
                    icon: const Icon(
                      Icons.group,
                      color: Colors.white,
                      size: 28,
                    ),
                    onPressed: () {},
                  ),
                ],
              ),
            ),
          ),
        ),
      ),

      // ── Body ───────────────────────────────────────────────────────
      body: Column(
        children: [
          // ── Tab Bar ──────────────────────────────────────────────
          Container(
            color: Colors.white,
            child: TabBar(
              controller: _tabController,
              labelColor: const Color(0xFF1565C0),
              unselectedLabelColor: Colors.grey,
              labelStyle: const TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 14,
                letterSpacing: 0.8,
              ),
              unselectedLabelStyle: const TextStyle(
                fontWeight: FontWeight.w500,
                fontSize: 14,
                letterSpacing: 0.8,
              ),
              indicator: const UnderlineTabIndicator(
                borderSide: BorderSide(color: Color(0xFF1565C0), width: 3),
              ),
              tabs: [
                Tab(
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 20,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: _tabController.index == 0
                          ? const Color(0xFFBBD3F5)
                          : Colors.transparent,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: const Text('FRIENDS'),
                  ),
                ),
                const Tab(text: 'MY MENTOR'),
              ],
              onTap: (_) => setState(() {}),
            ),
          ),

          // ── Tab Views ─────────────────────────────────────────────
          Expanded(
            child: TabBarView(
              controller: _tabController,
              children: const [_EmptyNetworkView(), _EmptyNetworkView()],
            ),
          ),
        ],
      ),

      // ── Curved Bottom Navigation Bar ───────────────────────────────
      bottomNavigationBar: ClipRRect(
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(24),
          topRight: Radius.circular(24),
        ),
        child: Container(
          decoration: const BoxDecoration(
            color: Color(0xFF1565C0),
            boxShadow: [
              BoxShadow(
                color: Colors.black26,
                blurRadius: 10,
                offset: Offset(0, -4),
              ),
            ],
          ),
          child: BottomNavigationBar(
            type: BottomNavigationBarType.fixed,
            backgroundColor: Colors.transparent,
            elevation: 0,
            selectedItemColor: Colors.white,
            unselectedItemColor: Colors.white60,
            currentIndex: _bottomNavIndex,
            selectedFontSize: 12,
            unselectedFontSize: 12,
            onTap: (i) => setState(() => _bottomNavIndex = i),
            items: const [
              BottomNavigationBarItem(
                icon: Icon(Icons.home_outlined),
                activeIcon: Icon(Icons.home),
                label: 'Home',
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.post_add),
                label: 'Post',
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.people),
                activeIcon: Icon(Icons.people),
                label: 'Network',
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.work_outline),
                label: 'Jobs',
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.person_outline),
                label: 'Profile',
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ── Empty State View with cartoon illustration ──────────────────────────────

class _EmptyNetworkView extends StatelessWidget {
  const _EmptyNetworkView();

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // Cartoon character holding "Oops! No Data Found" sign
          SizedBox(
            width: 260,
            height: 300,
            child: CustomPaint(painter: _CartoonCharacterPainter()),
          ),
          const SizedBox(height: 16),
        ],
      ),
    );
  }
}

// ── Cartoon Character Painter ───────────────────────────────────────────────

class _CartoonCharacterPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;

    // ── Colors ──────────────────────────────────────────────────────
    final skinColor = const Color(0xFFF4A261);
    final skinDark = const Color(0xFFE07B39);
    final hairColor = const Color(0xFF1A1A2E);
    final suitColor = const Color(0xFF2C3E6B);
    final suitDark = const Color(0xFF1A2540);
    final shirtColor = Colors.white;
    final tieColor = const Color(0xFF2ECC71);
    final backpackColor = const Color(0xFF48CAE4);
    final shoeColor = const Color(0xFF555555);
    final outlineColor = Colors.black;
    final outlinePaint = Paint()
      ..color = outlineColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.2
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;

    Paint filled(Color c) => Paint()
      ..color = c
      ..style = PaintingStyle.fill;

    // ── LEGS ────────────────────────────────────────────────────────
    // Left leg
    final leftLeg = Path()
      ..moveTo(w * 0.35, h * 0.72)
      ..lineTo(w * 0.30, h * 0.88)
      ..lineTo(w * 0.38, h * 0.88)
      ..lineTo(w * 0.42, h * 0.72)
      ..close();
    canvas.drawPath(leftLeg, filled(suitColor));
    canvas.drawPath(leftLeg, outlinePaint);

    // Right leg
    final rightLeg = Path()
      ..moveTo(w * 0.55, h * 0.72)
      ..lineTo(w * 0.54, h * 0.88)
      ..lineTo(w * 0.62, h * 0.88)
      ..lineTo(w * 0.60, h * 0.72)
      ..close();
    canvas.drawPath(rightLeg, filled(suitDark));
    canvas.drawPath(rightLeg, outlinePaint);

    // ── SHOES ───────────────────────────────────────────────────────
    final leftShoe = RRect.fromRectAndRadius(
      Rect.fromLTWH(w * 0.27, h * 0.88, w * 0.14, h * 0.045),
      const Radius.circular(8),
    );
    canvas.drawRRect(leftShoe, filled(shoeColor));
    canvas.drawRRect(leftShoe, outlinePaint);

    final rightShoe = RRect.fromRectAndRadius(
      Rect.fromLTWH(w * 0.51, h * 0.88, w * 0.14, h * 0.045),
      const Radius.circular(8),
    );
    canvas.drawRRect(rightShoe, filled(shoeColor));
    canvas.drawRRect(rightShoe, outlinePaint);

    // ── BACKPACK ────────────────────────────────────────────────────
    final backpack = RRect.fromRectAndRadius(
      Rect.fromLTWH(w * 0.56, h * 0.30, w * 0.14, h * 0.26),
      const Radius.circular(10),
    );
    canvas.drawRRect(backpack, filled(backpackColor));
    canvas.drawRRect(backpack, outlinePaint);

    // ── BODY / SUIT ─────────────────────────────────────────────────
    final body = RRect.fromRectAndRadius(
      Rect.fromLTWH(w * 0.25, h * 0.44, w * 0.42, h * 0.30),
      const Radius.circular(14),
    );
    canvas.drawRRect(body, filled(suitColor));
    canvas.drawRRect(body, outlinePaint);

    // Shirt / collar area
    final shirt = Path()
      ..moveTo(w * 0.42, h * 0.44)
      ..lineTo(w * 0.38, h * 0.64)
      ..lineTo(w * 0.55, h * 0.64)
      ..lineTo(w * 0.51, h * 0.44)
      ..close();
    canvas.drawPath(shirt, filled(shirtColor));

    // Tie
    final tie = Path()
      ..moveTo(w * 0.44, h * 0.45)
      ..lineTo(w * 0.42, h * 0.63)
      ..lineTo(w * 0.465, h * 0.66)
      ..lineTo(w * 0.49, h * 0.63)
      ..lineTo(w * 0.47, h * 0.45)
      ..close();
    canvas.drawPath(tie, filled(tieColor));
    canvas.drawPath(tie, outlinePaint);

    // Lapels
    final leftLapel = Path()
      ..moveTo(w * 0.42, h * 0.44)
      ..lineTo(w * 0.25, h * 0.46)
      ..lineTo(w * 0.34, h * 0.60)
      ..lineTo(w * 0.38, h * 0.56)
      ..close();
    canvas.drawPath(leftLapel, filled(suitDark));

    final rightLapel = Path()
      ..moveTo(w * 0.51, h * 0.44)
      ..lineTo(w * 0.67, h * 0.46)
      ..lineTo(w * 0.59, h * 0.60)
      ..lineTo(w * 0.55, h * 0.56)
      ..close();
    canvas.drawPath(rightLapel, filled(suitDark));

    // ── LEFT ARM (holding sign) ──────────────────────────────────────
    final leftArm = Path()
      ..moveTo(w * 0.25, h * 0.46)
      ..quadraticBezierTo(w * 0.10, h * 0.52, w * 0.15, h * 0.64)
      ..lineTo(w * 0.22, h * 0.62)
      ..quadraticBezierTo(w * 0.18, h * 0.54, w * 0.30, h * 0.50)
      ..close();
    canvas.drawPath(leftArm, filled(suitColor));
    canvas.drawPath(leftArm, outlinePaint);

    // Left hand
    canvas.drawCircle(
      Offset(w * 0.175, h * 0.635),
      w * 0.04,
      filled(skinColor),
    );
    canvas.drawCircle(Offset(w * 0.175, h * 0.635), w * 0.04, outlinePaint);

    // ── RIGHT ARM ───────────────────────────────────────────────────
    final rightArm = Path()
      ..moveTo(w * 0.67, h * 0.46)
      ..quadraticBezierTo(w * 0.80, h * 0.52, w * 0.78, h * 0.62)
      ..lineTo(w * 0.72, h * 0.60)
      ..quadraticBezierTo(w * 0.74, h * 0.54, w * 0.63, h * 0.50)
      ..close();
    canvas.drawPath(rightArm, filled(suitColor));
    canvas.drawPath(rightArm, outlinePaint);

    // Right hand
    canvas.drawCircle(
      Offset(w * 0.775, h * 0.625),
      w * 0.04,
      filled(skinColor),
    );
    canvas.drawCircle(Offset(w * 0.775, h * 0.625), w * 0.04, outlinePaint);

    // ── SIGN ────────────────────────────────────────────────────────
    final signRect = Rect.fromLTWH(w * 0.22, h * 0.55, w * 0.56, h * 0.20);
    final signRRect = RRect.fromRectAndRadius(
      signRect,
      const Radius.circular(6),
    );
    canvas.drawRRect(signRRect, filled(Colors.white));
    canvas.drawRRect(
      signRRect,
      Paint()
        ..color = Colors.black
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2.5,
    );

    // "oops!" text
    final oopsPainter = TextPainter(
      text: const TextSpan(
        text: 'oops!',
        style: TextStyle(
          color: Colors.black,
          fontSize: 28,
          fontWeight: FontWeight.w900,
          fontStyle: FontStyle.italic,
        ),
      ),
      textDirection: TextDirection.ltr,
    )..layout(maxWidth: signRect.width - 12);
    oopsPainter.paint(
      canvas,
      Offset(
        signRect.left + (signRect.width - oopsPainter.width) / 2,
        signRect.top + 10,
      ),
    );

    // "No Data Found" text
    final subPainter = TextPainter(
      text: const TextSpan(
        text: 'No Data Found',
        style: TextStyle(
          color: Colors.black,
          fontSize: 14,
          fontWeight: FontWeight.bold,
        ),
      ),
      textDirection: TextDirection.ltr,
    )..layout(maxWidth: signRect.width - 12);
    subPainter.paint(
      canvas,
      Offset(
        signRect.left + (signRect.width - subPainter.width) / 2,
        signRect.top + 46,
      ),
    );

    // ── NECK ────────────────────────────────────────────────────────
    final neck = RRect.fromRectAndRadius(
      Rect.fromLTWH(w * 0.43, h * 0.35, w * 0.10, h * 0.10),
      const Radius.circular(5),
    );
    canvas.drawRRect(neck, filled(skinColor));

    // ── HEAD ────────────────────────────────────────────────────────
    canvas.drawOval(
      Rect.fromCenter(
        center: Offset(w * 0.48, h * 0.24),
        width: w * 0.30,
        height: h * 0.22,
      ),
      filled(skinColor),
    );
    canvas.drawOval(
      Rect.fromCenter(
        center: Offset(w * 0.48, h * 0.24),
        width: w * 0.30,
        height: h * 0.22,
      ),
      outlinePaint,
    );

    // ── HAIR ────────────────────────────────────────────────────────
    final hair = Path()
      ..moveTo(w * 0.33, h * 0.22)
      ..quadraticBezierTo(w * 0.34, h * 0.10, w * 0.48, h * 0.10)
      ..quadraticBezierTo(w * 0.64, h * 0.10, w * 0.63, h * 0.22)
      ..quadraticBezierTo(w * 0.60, h * 0.14, w * 0.48, h * 0.13)
      ..quadraticBezierTo(w * 0.36, h * 0.14, w * 0.33, h * 0.22)
      ..close();
    canvas.drawPath(hair, filled(hairColor));

    // Side hair tuft
    final tuft = Path()
      ..moveTo(w * 0.44, h * 0.12)
      ..quadraticBezierTo(w * 0.48, h * 0.07, w * 0.53, h * 0.11)
      ..quadraticBezierTo(w * 0.48, h * 0.09, w * 0.44, h * 0.12)
      ..close();
    canvas.drawPath(tuft, filled(hairColor));

    // ── EAR ────────────────────────────────────────────────────────
    canvas.drawOval(
      Rect.fromCenter(
        center: Offset(w * 0.635, h * 0.245),
        width: w * 0.06,
        height: h * 0.06,
      ),
      filled(skinDark),
    );
    canvas.drawOval(
      Rect.fromCenter(
        center: Offset(w * 0.635, h * 0.245),
        width: w * 0.06,
        height: h * 0.06,
      ),
      outlinePaint,
    );

    // ── GLASSES ─────────────────────────────────────────────────────
    // Left lens
    canvas.drawCircle(
      Offset(w * 0.41, h * 0.245),
      w * 0.065,
      filled(Colors.white.withOpacity(0.5)),
    );
    canvas.drawCircle(
      Offset(w * 0.41, h * 0.245),
      w * 0.065,
      Paint()
        ..color = Colors.black87
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2.2,
    );
    // Right lens
    canvas.drawCircle(
      Offset(w * 0.545, h * 0.245),
      w * 0.065,
      filled(Colors.white.withOpacity(0.5)),
    );
    canvas.drawCircle(
      Offset(w * 0.545, h * 0.245),
      w * 0.065,
      Paint()
        ..color = Colors.black87
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2.2,
    );
    // Bridge
    canvas.drawLine(
      Offset(w * 0.476, h * 0.245),
      Offset(w * 0.48, h * 0.245),
      Paint()
        ..color = Colors.black87
        ..strokeWidth = 2.0,
    );
    // Temple arms
    canvas.drawLine(
      Offset(w * 0.345, h * 0.245),
      Offset(w * 0.33, h * 0.24),
      Paint()
        ..color = Colors.black87
        ..strokeWidth = 2.0,
    );
    canvas.drawLine(
      Offset(w * 0.61, h * 0.245),
      Offset(w * 0.63, h * 0.24),
      Paint()
        ..color = Colors.black87
        ..strokeWidth = 2.0,
    );

    // Pupils
    canvas.drawCircle(
      Offset(w * 0.41, h * 0.245),
      w * 0.025,
      filled(Colors.black87),
    );
    canvas.drawCircle(
      Offset(w * 0.545, h * 0.245),
      w * 0.025,
      filled(Colors.black87),
    );
    // Eye shine
    canvas.drawCircle(
      Offset(w * 0.42, h * 0.238),
      w * 0.010,
      filled(Colors.white),
    );
    canvas.drawCircle(
      Offset(w * 0.555, h * 0.238),
      w * 0.010,
      filled(Colors.white),
    );

    // ── EYEBROWS ────────────────────────────────────────────────────
    final browPaint = Paint()
      ..color = hairColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.5
      ..strokeCap = StrokeCap.round;
    canvas.drawArc(
      Rect.fromCenter(
        center: Offset(w * 0.41, h * 0.21),
        width: w * 0.12,
        height: h * 0.04,
      ),
      3.3,
      2.2,
      false,
      browPaint,
    );
    canvas.drawArc(
      Rect.fromCenter(
        center: Offset(w * 0.545, h * 0.21),
        width: w * 0.12,
        height: h * 0.04,
      ),
      3.3,
      2.2,
      false,
      browPaint,
    );

    // ── SMILE ───────────────────────────────────────────────────────
    canvas.drawArc(
      Rect.fromCenter(
        center: Offset(w * 0.48, h * 0.285),
        width: w * 0.12,
        height: h * 0.04,
      ),
      0.2,
      2.7,
      false,
      Paint()
        ..color = Colors.black87
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2.0
        ..strokeCap = StrokeCap.round,
    );

    // ── NOSE ────────────────────────────────────────────────────────
    canvas.drawCircle(Offset(w * 0.48, h * 0.270), w * 0.018, filled(skinDark));

    // ── ID BADGE ────────────────────────────────────────────────────
    final badge = RRect.fromRectAndRadius(
      Rect.fromLTWH(w * 0.435, h * 0.565, w * 0.055, h * 0.045),
      const Radius.circular(3),
    );
    canvas.drawRRect(badge, filled(Colors.amber));
    canvas.drawRRect(badge, outlinePaint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter old) => false;
}
