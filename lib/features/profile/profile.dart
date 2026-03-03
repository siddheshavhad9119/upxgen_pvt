import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Profile',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        fontFamily: 'Roboto',
        scaffoldBackgroundColor: const Color(0xFFF2F2F2),
      ),
      home: const ProfileScreen(),
    );
  }
}

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  int _selectedNavIndex = 4;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 4, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF2F2F2),
      body: Column(
        children: [
          _buildAppBar(),
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                children: [
                  _buildBannerAndAvatar(),
                  _buildProfileInfo(),
                  _buildTabBar(),
                  const SizedBox(height: 8),
                  _buildInfoEditButton(),
                  const SizedBox(height: 8),
                  _buildPersonalInfoCard(),
                  const SizedBox(height: 12),
                  _buildSkillsQualificationCard(),
                  const SizedBox(height: 12),
                  _buildUploadResumeCard(),
                  const SizedBox(height: 20),
                ],
              ),
            ),
          ),
          _buildBottomNavBar(),
        ],
      ),
    );
  }

  // ─── APP BAR ─────────────────────────────────────────────────────────────────
  Widget _buildAppBar() {
    return Container(
      color: const Color(0xFF1A6FD4),
      child: SafeArea(
        bottom: false,
        child: Container(
          height: 56,
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Row(
            children: const [
              Icon(Icons.menu, color: Colors.white, size: 26),
              SizedBox(width: 20),
              Text(
                'Profile',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 20,
                  fontWeight: FontWeight.w600,
                  letterSpacing: 0.3,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // ─── BANNER + AVATAR ──────────────────────────────────────────────────────────
  Widget _buildBannerAndAvatar() {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        // Banner
        SizedBox(
          height: 150,
          width: double.infinity,
          child: Stack(
            fit: StackFit.expand,
            children: [
              // Keyboard background image
              Image.network(
                'https://images.unsplash.com/photo-1541140532154-b024d705b90a?w=800&q=80',
                fit: BoxFit.cover,
                errorBuilder: (_, __, ___) => Container(
                  color: Colors.grey[300],
                  child: const Icon(
                    Icons.keyboard_alt_outlined,
                    size: 60,
                    color: Colors.grey,
                  ),
                ),
              ),
              // Purple overlay on the left side only
              Positioned(
                left: 0,
                top: 0,
                bottom: 0,
                width: 100,
                child: Container(
                  decoration: const BoxDecoration(
                    gradient: LinearGradient(
                      colors: [Color(0xFF7B2FBE), Colors.transparent],
                      begin: Alignment.centerLeft,
                      end: Alignment.centerRight,
                    ),
                  ),
                ),
              ),
              // Circuit / PCB decorative lines — bottom right corner
              Positioned(
                right: 0,
                bottom: 0,
                width: 220,
                height: 90,
                child: CustomPaint(painter: _CircuitPainter()),
              ),
            ],
          ),
        ),

        // Avatar with progress ring + 40% badge
        Positioned(left: 10, bottom: -72, child: _buildAvatarWithProgress()),
      ],
    );
  }

  Widget _buildAvatarWithProgress() {
    return SizedBox(
      width: 130,
      height: 155,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          // Red arc only on left side — starts bottom, sweeps counter-clockwise up and over
          Positioned(
            top: 0,
            left: 0,
            child: SizedBox(
              width: 115,
              height: 115,
              child: CustomPaint(painter: _LeftArcPainter()),
            ),
          ),
          // Worker illustration — no circle bg, floats directly
          Positioned(
            top: 0,
            left: 5,
            child: SizedBox(
              width: 105,
              height: 105,
              child: CustomPaint(painter: _WorkerPainter()),
            ),
          ),
          // 40% badge — large rounded rectangle below the worker
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: Center(
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 22,
                  vertical: 9,
                ),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.13),
                      blurRadius: 10,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: const Text(
                  '40%',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 18,
                    color: Colors.black87,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ─── PROFILE INFO ─────────────────────────────────────────────────────────────
  Widget _buildProfileInfo() {
    return Container(
      color: Colors.white,
      padding: const EdgeInsets.only(top: 80, left: 16, right: 12, bottom: 10),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Aditya',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Colors.black87,
                  ),
                ),
                SizedBox(height: 3),
                Text(
                  'Information Technology',
                  style: TextStyle(fontSize: 14, color: Colors.black54),
                ),
              ],
            ),
          ),
          Column(
            children: [
              Container(
                width: 34,
                height: 34,
                decoration: BoxDecoration(
                  border: Border.all(
                    color: const Color(0xFF1A6FD4),
                    width: 1.5,
                  ),
                  borderRadius: BorderRadius.circular(6),
                ),
                child: const Icon(
                  Icons.edit_outlined,
                  color: Color(0xFF1A6FD4),
                  size: 18,
                ),
              ),
              const SizedBox(height: 4),
              const Text(
                'Edit',
                style: TextStyle(
                  color: Color(0xFF1A6FD4),
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  // ─── TAB BAR ──────────────────────────────────────────────────────────────────
  Widget _buildTabBar() {
    return Container(
      color: Colors.white,
      child: TabBar(
        controller: _tabController,
        isScrollable: true,
        labelColor: const Color(0xFF1A6FD4),
        unselectedLabelColor: Colors.black45,
        labelStyle: const TextStyle(fontWeight: FontWeight.w700, fontSize: 13),
        unselectedLabelStyle: const TextStyle(
          fontWeight: FontWeight.w400,
          fontSize: 13,
        ),
        indicatorColor: const Color(0xFF1A6FD4),
        indicatorWeight: 2.5,
        tabs: const [
          Tab(text: 'PERSONAL INFO'),
          Tab(text: 'POST'),
          Tab(text: 'SAVE POST'),
          Tab(text: 'CONNECTIONS'),
        ],
      ),
    );
  }

  // ─── EDIT BUTTON BELOW TABS ───────────────────────────────────────────────────
  Widget _buildInfoEditButton() {
    return Padding(
      padding: const EdgeInsets.only(right: 12),
      child: Align(
        alignment: Alignment.centerRight,
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 30,
              height: 30,
              decoration: BoxDecoration(
                border: Border.all(color: const Color(0xFF1A6FD4), width: 1.5),
                borderRadius: BorderRadius.circular(6),
              ),
              child: const Icon(
                Icons.edit_outlined,
                color: Color(0xFF1A6FD4),
                size: 16,
              ),
            ),
            const SizedBox(width: 4),
            const Text(
              'Edit',
              style: TextStyle(
                color: Color(0xFF1A6FD4),
                fontSize: 12,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ─── PERSONAL INFO CARD ───────────────────────────────────────────────────────
  Widget _buildPersonalInfoCard() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.06),
            blurRadius: 6,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        children: [
          _infoRow(Icons.email_outlined, 'adityasalve9999z@gmail.com', false),
          _divider(),
          _infoRow(Icons.phone_android_outlined, '8999483487', false),
          _divider(),
          _infoRow(Icons.person_outline, 'Gender', true),
          _divider(),
          _infoRow(Icons.location_on_outlined, 'Maharashtra', false),
          _divider(),
          _infoRow(Icons.location_on_outlined, 'Nashik', false),
          _divider(),
          _infoRow(Icons.home_outlined, 'Address', true),
          _divider(),
          _zipCodeRow(),
          _divider(),
          _customIconRow(
            Icons.account_balance_outlined,
            'University Name',
            true,
          ),
          _divider(),
          _customIconRow(Icons.business_outlined, 'College Name', true),
          _divider(),
          _infoRow(Icons.school_outlined, 'Current Year', true),
        ],
      ),
    );
  }

  Widget _infoRow(IconData icon, String text, bool isPlaceholder) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      child: Row(
        children: [
          Icon(icon, color: Colors.grey[500], size: 22),
          const SizedBox(width: 16),
          Expanded(
            child: Text(
              text,
              style: TextStyle(
                fontSize: 14.5,
                color: isPlaceholder ? Colors.grey[450] : Colors.black87,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _customIconRow(IconData icon, String text, bool isPlaceholder) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      child: Row(
        children: [
          Icon(icon, color: Colors.grey[500], size: 22),
          const SizedBox(width: 16),
          Expanded(
            child: Text(
              text,
              style: TextStyle(
                fontSize: 14.5,
                color: isPlaceholder ? Colors.grey[450] : Colors.black87,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _zipCodeRow() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      child: Row(
        children: [
          // Custom ZIP CODE box icon
          Container(
            width: 24,
            height: 24,
            decoration: BoxDecoration(
              border: Border.all(color: Colors.grey[400]!, width: 1.2),
              borderRadius: BorderRadius.circular(4),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  'ZIP',
                  style: TextStyle(
                    fontSize: 6,
                    color: Colors.grey[500],
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  'CODE',
                  style: TextStyle(
                    fontSize: 4.5,
                    color: Colors.grey[500],
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 16),
          Text(
            'Pincode',
            style: TextStyle(fontSize: 14.5, color: Colors.grey[450]),
          ),
        ],
      ),
    );
  }

  Widget _divider() {
    return Divider(
      height: 1,
      thickness: 0.5,
      indent: 54,
      endIndent: 16,
      color: Colors.grey[200],
    );
  }

  // ─── SKILLS & QUALIFICATION CARD ──────────────────────────────────────────────
  Widget _buildSkillsQualificationCard() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.06),
            blurRadius: 6,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      padding: const EdgeInsets.fromLTRB(16, 18, 16, 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // ── Skill Section ──
          const Text(
            'Skill',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: Colors.black87,
            ),
          ),
          const SizedBox(height: 10),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(borderRadius: BorderRadius.circular(8)),
            child: CustomPaint(
              painter: _DashedBorderPainter(),
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  vertical: 18,
                  horizontal: 12,
                ),
                child: Row(
                  children: [
                    Container(
                      width: 40,
                      height: 40,
                      decoration: BoxDecoration(
                        color: Colors.grey[100],
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        Icons.lightbulb_outline,
                        color: Colors.grey,
                        size: 22,
                      ),
                    ),
                    const SizedBox(width: 14),
                    Text(
                      'Add your skills',
                      style: TextStyle(fontSize: 14, color: Colors.grey[500]),
                    ),
                  ],
                ),
              ),
            ),
          ),
          const SizedBox(height: 18),

          // ── Qualification Section ──
          const Text(
            'Qualification',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: Colors.black87,
            ),
          ),
          const SizedBox(height: 10),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 13),
            decoration: BoxDecoration(
              color: Colors.grey[50],
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: Colors.grey[200]!, width: 1),
            ),
            child: Row(
              children: [
                Icon(
                  Icons.workspace_premium_outlined,
                  color: Colors.grey[500],
                  size: 20,
                ),
                const SizedBox(width: 12),
                Text(
                  'Computer / IT',
                  style: TextStyle(fontSize: 14, color: Colors.grey[700]),
                ),
              ],
            ),
          ),
          const SizedBox(height: 18),

          // ── Specialization Section ──
          const Text(
            'Specialization',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: Colors.black87,
            ),
          ),
          const SizedBox(height: 10),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 8,
                ),
                decoration: BoxDecoration(
                  color: Colors.grey[200],
                  borderRadius: BorderRadius.circular(22),
                ),
                child: const Text(
                  'Information Technology',
                  style: TextStyle(fontSize: 13.5, color: Colors.black87),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  // ─── UPLOAD RESUME CARD ───────────────────────────────────────────────────────
  Widget _buildUploadResumeCard() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.06),
            blurRadius: 6,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      padding: const EdgeInsets.fromLTRB(16, 18, 16, 18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Upload a Resume',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: Colors.black87,
            ),
          ),
          const SizedBox(height: 14),
          GestureDetector(
            onTap: () {},
            child: Container(
              width: double.infinity,
              height: 110,
              decoration: BoxDecoration(borderRadius: BorderRadius.circular(8)),
              child: CustomPaint(
                painter: _DashedBorderPainter(),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    // PDF icon block
                    SizedBox(
                      width: 52,
                      height: 62,
                      child: Stack(
                        children: [
                          Container(
                            width: 52,
                            height: 62,
                            decoration: BoxDecoration(
                              color: const Color(0xFFFFF3F3),
                              borderRadius: BorderRadius.circular(4),
                              border: Border.all(
                                color: Colors.red[200]!,
                                width: 0.5,
                              ),
                            ),
                          ),
                          const Positioned(
                            top: 8,
                            left: 0,
                            right: 0,
                            child: Icon(
                              Icons.picture_as_pdf,
                              color: Colors.red,
                              size: 28,
                            ),
                          ),
                          Positioned(
                            bottom: 0,
                            left: 0,
                            right: 0,
                            child: Container(
                              decoration: const BoxDecoration(
                                color: Colors.red,
                                borderRadius: BorderRadius.only(
                                  bottomLeft: Radius.circular(4),
                                  bottomRight: Radius.circular(4),
                                ),
                              ),
                              padding: const EdgeInsets.symmetric(vertical: 3),
                              child: const Text(
                                'PDF',
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 11,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 18),
                    const Text(
                      'Upload a resume.',
                      style: TextStyle(fontSize: 15, color: Colors.black54),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ─── BOTTOM NAV BAR ───────────────────────────────────────────────────────────
  Widget _buildBottomNavBar() {
    final items = [
      _NavItem(Icons.home, 'Home'),
      _NavItem(Icons.note_add_outlined, ''),
      _NavItem(Icons.people_outline, ''),
      _NavItem(Icons.work_outline, ''),
      _NavItem(Icons.person, 'Profile'),
    ];

    return Container(
      decoration: const BoxDecoration(
        color: Color(0xFF1A6FD4),
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(22),
          topRight: Radius.circular(22),
        ),
      ),
      child: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 8),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: List.generate(items.length, (i) {
              final selected = _selectedNavIndex == i;
              return GestureDetector(
                onTap: () => setState(() => _selectedNavIndex = i),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      items[i].icon,
                      color: selected
                          ? Colors.white
                          : Colors.white.withOpacity(0.55),
                      size: 27,
                    ),
                    if (items[i].label.isNotEmpty) ...[
                      const SizedBox(height: 2),
                      Text(
                        items[i].label,
                        style: TextStyle(
                          color: selected
                              ? Colors.white
                              : Colors.white.withOpacity(0.55),
                          fontSize: 11,
                        ),
                      ),
                    ],
                  ],
                ),
              );
            }),
          ),
        ),
      ),
    );
  }
}

// ─── CUSTOM PAINTERS ─────────────────────────────────────────────────────────

class _LeftArcPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = size.width / 2 - 5;

    // Only draw the red arc on the LEFT side:
    // Start from bottom (π/2), sweep counter-clockwise (~210°) to upper-right
    // In Flutter: angles go clockwise, so we draw from bottom-right area
    // Arc from ~120° (bottom-left) sweeping ~220° counter-clockwise = startAngle + sweep
    // Visually: thick red arc on left, starting near bottom-left, ending near top-right
    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius),
      3.14159 * 0.65, // start at roughly bottom-left (~117°)
      -3.14159 * 1.22, // sweep counter-clockwise ~220°
      false,
      Paint()
        ..color = const Color(0xFFE53935)
        ..strokeWidth = 5.5
        ..style = PaintingStyle.stroke
        ..strokeCap = StrokeCap.round,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _CircuitPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = const Color(0xFF9B59B6).withOpacity(0.75)
      ..strokeWidth = 1.3
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    final dotPaint = Paint()
      ..color = const Color(0xFF9B59B6).withOpacity(0.85)
      ..style = PaintingStyle.fill;

    // Line 1 — upper track with nodes
    double y1 = size.height * 0.30;
    canvas.drawLine(
      Offset(size.width * 0.05, y1),
      Offset(size.width * 0.35, y1),
      paint,
    );
    canvas.drawLine(
      Offset(size.width * 0.35, y1),
      Offset(size.width * 0.48, y1 + 14),
      paint,
    );
    canvas.drawLine(
      Offset(size.width * 0.48, y1 + 14),
      Offset(size.width * 0.65, y1 + 14),
      paint,
    );
    canvas.drawLine(
      Offset(size.width * 0.65, y1 + 14),
      Offset(size.width * 0.78, y1),
      paint,
    );
    canvas.drawLine(
      Offset(size.width * 0.78, y1),
      Offset(size.width, y1),
      paint,
    );
    // dots on line 1
    canvas.drawCircle(Offset(size.width * 0.05, y1), 3.5, dotPaint);
    canvas.drawCircle(Offset(size.width * 0.35, y1), 3, dotPaint);
    canvas.drawCircle(Offset(size.width * 0.56, y1 + 14), 3, dotPaint);
    canvas.drawCircle(Offset(size.width * 0.78, y1), 3, dotPaint);

    // Line 2 — lower track
    double y2 = size.height * 0.65;
    canvas.drawLine(
      Offset(size.width * 0.10, y2),
      Offset(size.width * 0.28, y2),
      paint,
    );
    canvas.drawLine(
      Offset(size.width * 0.28, y2),
      Offset(size.width * 0.42, y2 - 12),
      paint,
    );
    canvas.drawLine(
      Offset(size.width * 0.42, y2 - 12),
      Offset(size.width * 0.60, y2 - 12),
      paint,
    );
    canvas.drawLine(
      Offset(size.width * 0.60, y2 - 12),
      Offset(size.width * 0.72, y2),
      paint,
    );
    canvas.drawLine(
      Offset(size.width * 0.72, y2),
      Offset(size.width, y2),
      paint,
    );
    // dots on line 2
    canvas.drawCircle(Offset(size.width * 0.10, y2), 3.5, dotPaint);
    canvas.drawCircle(Offset(size.width * 0.28, y2), 3, dotPaint);
    canvas.drawCircle(Offset(size.width * 0.51, y2 - 12), 3, dotPaint);
    canvas.drawCircle(Offset(size.width * 0.72, y2), 3, dotPaint);

    // vertical connector between lines
    double xConn = size.width * 0.56;
    canvas.drawLine(Offset(xConn, y1 + 14), Offset(xConn, y2 - 12), paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _WorkerPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;

    // ── Background circle (white) ──
    canvas.drawCircle(
      Offset(w / 2, h / 2),
      w / 2,
      Paint()..color = Colors.white,
    );

    // ── Hard hat ──
    final hatPaint = Paint()..color = const Color(0xFFF5A623);
    final hatPath = Path();
    hatPath.moveTo(w * 0.22, h * 0.42);
    hatPath.quadraticBezierTo(w * 0.50, h * 0.12, w * 0.78, h * 0.42);
    hatPath.close();
    canvas.drawPath(hatPath, hatPaint);

    // Hat brim
    final brimRect = RRect.fromRectAndRadius(
      Rect.fromLTWH(w * 0.16, h * 0.40, w * 0.68, h * 0.06),
      const Radius.circular(4),
    );
    canvas.drawRRect(brimRect, hatPaint);

    // Hat highlight stripe
    final stripePaint = Paint()
      ..color = const Color(0xFFFFD580)
      ..strokeWidth = 2.5
      ..style = PaintingStyle.stroke;
    canvas.drawLine(
      Offset(w * 0.37, h * 0.27),
      Offset(w * 0.44, h * 0.20),
      stripePaint,
    );

    // ── Face ──
    final skinPaint = Paint()..color = const Color(0xFFFFCC99);
    canvas.drawCircle(Offset(w * 0.50, h * 0.52), w * 0.165, skinPaint);

    // Eyes
    final eyePaint = Paint()..color = const Color(0xFF4A3728);
    canvas.drawCircle(Offset(w * 0.42, h * 0.50), w * 0.025, eyePaint);
    canvas.drawCircle(Offset(w * 0.58, h * 0.50), w * 0.025, eyePaint);

    // Smile
    final smilePaint = Paint()
      ..color = const Color(0xFFCC8866)
      ..strokeWidth = 1.8
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;
    final smilePath = Path();
    smilePath.moveTo(w * 0.42, h * 0.555);
    smilePath.quadraticBezierTo(w * 0.50, h * 0.585, w * 0.58, h * 0.555);
    canvas.drawPath(smilePath, smilePaint);

    // ── Body / overalls ──
    final bodyPaint = Paint()..color = const Color(0xFF2B6CB0);
    final bodyPath = Path();
    bodyPath.moveTo(w * 0.20, h * 1.02);
    bodyPath.lineTo(w * 0.20, h * 0.70);
    bodyPath.quadraticBezierTo(w * 0.30, h * 0.64, w * 0.50, h * 0.66);
    bodyPath.quadraticBezierTo(w * 0.70, h * 0.64, w * 0.80, h * 0.70);
    bodyPath.lineTo(w * 0.80, h * 1.02);
    bodyPath.close();
    canvas.drawPath(bodyPath, bodyPaint);

    // Overalls straps
    final strapPaint = Paint()..color = const Color(0xFF1A4F8A);
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(w * 0.38, h * 0.63, w * 0.08, h * 0.10),
        const Radius.circular(3),
      ),
      strapPaint,
    );
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(w * 0.54, h * 0.63, w * 0.08, h * 0.10),
        const Radius.circular(3),
      ),
      strapPaint,
    );

    // Pocket detail
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(w * 0.40, h * 0.76, w * 0.20, h * 0.10),
        const Radius.circular(3),
      ),
      Paint()..color = const Color(0xFF1A4F8A),
    );

    // ── Arms ──
    final armPaint = Paint()..color = const Color(0xFF2B6CB0);
    // Left arm
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(w * 0.08, h * 0.68, w * 0.13, h * 0.22),
        const Radius.circular(6),
      ),
      armPaint,
    );
    // Right arm
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(w * 0.79, h * 0.68, w * 0.13, h * 0.22),
        const Radius.circular(6),
      ),
      armPaint,
    );

    // Hands
    final handPaint = Paint()..color = const Color(0xFFFFCC99);
    canvas.drawCircle(Offset(w * 0.145, h * 0.915), w * 0.07, handPaint);
    canvas.drawCircle(Offset(w * 0.855, h * 0.915), w * 0.07, handPaint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _DashedBorderPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.grey[350]!
      ..strokeWidth = 1.4
      ..style = PaintingStyle.stroke;

    const double dashW = 6;
    const double gapW = 4;
    const double r = 8;

    final path = Path()
      ..addRRect(
        RRect.fromRectAndRadius(
          Rect.fromLTWH(0, 0, size.width, size.height),
          const Radius.circular(r),
        ),
      );

    for (final metric in path.computeMetrics()) {
      double dist = 0;
      bool draw = true;
      while (dist < metric.length) {
        final len = draw ? dashW : gapW;
        if (draw) canvas.drawPath(metric.extractPath(dist, dist + len), paint);
        dist += len;
        draw = !draw;
      }
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _NavItem {
  final IconData icon;
  final String label;
  _NavItem(this.icon, this.label);
}
