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
      home: const PostPage(),
    );
  }
}

class PostPage extends StatelessWidget {
  const PostPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      // ── Curved AppBar (rounded bottom corners) ─────────────────────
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
                      'Post',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  IconButton(
                    icon: const Icon(Icons.edit_square,
                        color: Colors.white, size: 26),
                    onPressed: () {},
                  ),
                ],
              ),
            ),
          ),
        ),
      ),

      // ── Body ────────────────────────────────────────────────────────
      body: Column(
        children: [
          // Search Bar
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
            child: Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(30),
                border: Border.all(color: Colors.grey.shade300),
                boxShadow: [
                  BoxShadow(
                    color: Colors.grey.shade100,
                    blurRadius: 4,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: Row(
                children: [
                  const SizedBox(width: 14),
                  Icon(Icons.search, color: Colors.grey.shade500),
                  const SizedBox(width: 8),
                  Expanded(
                    child: TextField(
                      decoration: InputDecoration(
                        hintText: 'Search',
                        hintStyle: TextStyle(color: Colors.grey.shade400),
                        border: InputBorder.none,
                        isDense: true,
                        contentPadding:
                            const EdgeInsets.symmetric(vertical: 12),
                      ),
                    ),
                  ),
                  Icon(Icons.mic, color: Colors.grey.shade500),
                  const SizedBox(width: 14),
                ],
              ),
            ),
          ),

          const Divider(height: 1, color: Color(0xFFE0E0E0)),

          // Posts List
          Expanded(
            child: ListView(
              padding: EdgeInsets.zero,
              children: const [
                PostCard(
                  userName: 'Siddhesh Avhad',
                  userRole: 'Diploma in Computer Engineering',
                  timePosted: '29-01-2026 12:49 PM',
                  caption: 'Can anyone explain this???',
                  likeCount: 5,
                  commentCount: 0,
                  imageAsset: null,
                ),
              ],
            ),
          ),
        ],
      ),

      // ── Curved Bottom Navigation Bar (rounded top corners) ──────────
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
            currentIndex: 1,
            selectedFontSize: 12,
            unselectedFontSize: 12,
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
                icon: Icon(Icons.people_outline),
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
            onTap: (index) {},
          ),
        ),
      ),
    );
  }
}

// ── PostCard ────────────────────────────────────────────────────────────────

class PostCard extends StatefulWidget {
  final String userName;
  final String userRole;
  final String timePosted;
  final String caption;
  final int likeCount;
  final int commentCount;
  final String? imageAsset;

  const PostCard({
    super.key,
    required this.userName,
    required this.userRole,
    required this.timePosted,
    required this.caption,
    required this.likeCount,
    required this.commentCount,
    this.imageAsset,
  });

  @override
  State<PostCard> createState() => _PostCardState();
}

class _PostCardState extends State<PostCard> {
  bool _liked = false;
  late int _likeCount;

  @override
  void initState() {
    super.initState();
    _likeCount = widget.likeCount;
  }

  void _toggleLike() {
    setState(() {
      _liked = !_liked;
      _likeCount += _liked ? 1 : -1;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Header Row
        Padding(
          padding: const EdgeInsets.fromLTRB(14, 14, 14, 0),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CircleAvatar(
                radius: 26,
                backgroundColor: Colors.grey.shade300,
                child: ClipOval(
                  child: Container(
                    width: 52,
                    height: 52,
                    color: Colors.grey.shade400,
                    child: const Icon(Icons.person,
                        size: 32, color: Colors.white),
                  ),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      widget.userName,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 15.5,
                        color: Colors.black87,
                      ),
                    ),
                    const SizedBox(height: 1),
                    Text(
                      widget.userRole,
                      style: TextStyle(
                          fontSize: 13, color: Colors.grey.shade600),
                    ),
                    const SizedBox(height: 1),
                    Text(
                      widget.timePosted,
                      style: TextStyle(
                          fontSize: 12, color: Colors.grey.shade500),
                    ),
                  ],
                ),
              ),
              Icon(Icons.more_vert, color: Colors.grey.shade600),
            ],
          ),
        ),

        // Caption
        Padding(
          padding: const EdgeInsets.fromLTRB(14, 10, 14, 10),
          child: Text(
            widget.caption,
            style: const TextStyle(fontSize: 14.5, color: Colors.black87),
          ),
        ),

        // Engineering Drawing (CustomPainter)
        SizedBox(
          width: double.infinity,
          height: 280,
          child: CustomPaint(painter: _EngineeringDrawingPainter()),
        ),

        // Like / Comment count
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(4),
                    decoration: BoxDecoration(
                      color: const Color(0xFF1565C0),
                      borderRadius: BorderRadius.circular(50),
                    ),
                    child: const Icon(Icons.thumb_up,
                        color: Colors.white, size: 14),
                  ),
                  const SizedBox(width: 5),
                  Text(
                    '$_likeCount',
                    style: TextStyle(
                        color: Colors.grey.shade600, fontSize: 13),
                  ),
                ],
              ),
              Text(
                '${widget.commentCount} Comments',
                style:
                    TextStyle(color: Colors.grey.shade600, fontSize: 13),
              ),
            ],
          ),
        ),

        const Divider(height: 1, color: Color(0xFFEEEEEE)),

        // ── Action Buttons (matching image style) ──────────────────────
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 4),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              // Like — hand thumbs-up outline
              _ActionButton(
                icon: _liked
                    ? Icons.thumb_up_alt
                    : Icons.thumb_up_alt_outlined,
                label: 'Like',
                color: _liked
                    ? const Color(0xFF1565C0)
                    : Colors.grey.shade600,
                onTap: _toggleLike,
              ),
              // Comments — speech bubble outline
              _ActionButton(
                icon: Icons.chat_bubble_outline_rounded,
                label: 'Comments',
                color: Colors.grey.shade600,
                onTap: () {},
              ),
              // Repost — two arrows looping (repeat arrows)
              _ActionButton(
                icon: Icons.repeat_rounded,
                label: 'Repost',
                color: Colors.grey.shade600,
                onTap: () {},
              ),
              // Send — paper-plane / cursor style
              _ActionButton(
                icon: Icons.send_rounded,
                label: 'Send',
                color: Colors.grey.shade600,
                onTap: () {},
              ),
            ],
          ),
        ),

        const Divider(height: 1, color: Color(0xFFEEEEEE)),
      ],
    );
  }
}

// ── Action Button ───────────────────────────────────────────────────────────

class _ActionButton extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color color;
  final VoidCallback onTap;

  const _ActionButton({
    required this.icon,
    required this.label,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(8),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 8),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, color: color, size: 24),
            const SizedBox(height: 4),
            Text(
              label,
              style: TextStyle(
                color: color,
                fontSize: 12,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ── Engineering Drawing Painter ─────────────────────────────────────────────

class _EngineeringDrawingPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    // Faint background grid
    final grid = Paint()
      ..color = Colors.grey.shade200
      ..strokeWidth = 0.7
      ..style = PaintingStyle.stroke;
    for (double x = 0; x < size.width; x += 20) {
      canvas.drawLine(Offset(x, 0), Offset(x, size.height), grid);
    }
    for (double y = 0; y < size.height; y += 20) {
      canvas.drawLine(Offset(0, y), Offset(size.width, y), grid);
    }

    final stroke = Paint()
      ..color = Colors.grey.shade700
      ..strokeWidth = 1.5
      ..style = PaintingStyle.stroke;
    final fill = Paint()
      ..color = Colors.grey.shade200
      ..style = PaintingStyle.fill;

    final cx = size.width / 2;
    final cy = size.height / 2;

    // Base plate
    canvas.drawRect(Rect.fromLTWH(cx - 100, cy + 40, 200, 50), fill);
    canvas.drawRect(Rect.fromLTWH(cx - 100, cy + 40, 200, 50), stroke);

    // Left pillar
    canvas.drawRect(Rect.fromLTWH(cx - 100, cy - 60, 55, 100), fill);
    canvas.drawRect(Rect.fromLTWH(cx - 100, cy - 60, 55, 100), stroke);

    // Right pillar
    canvas.drawRect(Rect.fromLTWH(cx + 45, cy - 60, 55, 100), fill);
    canvas.drawRect(Rect.fromLTWH(cx + 45, cy - 60, 55, 100), stroke);

    // Top connecting bar
    canvas.drawRect(Rect.fromLTWH(cx - 100, cy - 60, 200, 30), fill);
    canvas.drawRect(Rect.fromLTWH(cx - 100, cy - 60, 200, 30), stroke);

    // Main bore (outer circle)
    canvas.drawCircle(Offset(cx, cy - 10), 40, fill);
    canvas.drawCircle(Offset(cx, cy - 10), 40, stroke);
    // Inner bore
    canvas.drawCircle(
        Offset(cx, cy - 10),
        20,
        Paint()
          ..color = Colors.grey.shade400
          ..style = PaintingStyle.fill);
    canvas.drawCircle(Offset(cx, cy - 10), 20, stroke);

    // Bolt holes
    for (final dx in [-70.0, 70.0]) {
      canvas.drawCircle(Offset(cx + dx, cy + 65), 8, fill);
      canvas.drawCircle(Offset(cx + dx, cy + 65), 8, stroke);
    }

    // Dimension lines
    final dimPaint = Paint()
      ..color = Colors.black45
      ..strokeWidth = 0.8
      ..style = PaintingStyle.stroke;
    const ts = TextStyle(color: Colors.black54, fontSize: 10);

    void drawDim(Offset a, Offset b, String txt, {bool horiz = true}) {
      canvas.drawLine(a, b, dimPaint);
      const arr = 6.0;
      if (horiz) {
        canvas.drawLine(a, Offset(a.dx + arr, a.dy - 3), dimPaint);
        canvas.drawLine(a, Offset(a.dx + arr, a.dy + 3), dimPaint);
        canvas.drawLine(b, Offset(b.dx - arr, b.dy - 3), dimPaint);
        canvas.drawLine(b, Offset(b.dx - arr, b.dy + 3), dimPaint);
      } else {
        canvas.drawLine(a, Offset(a.dx - 3, a.dy + arr), dimPaint);
        canvas.drawLine(a, Offset(a.dx + 3, a.dy + arr), dimPaint);
        canvas.drawLine(b, Offset(b.dx - 3, b.dy - arr), dimPaint);
        canvas.drawLine(b, Offset(b.dx + 3, b.dy - arr), dimPaint);
      }
      final tp = TextPainter(
          text: TextSpan(text: txt, style: ts),
          textDirection: TextDirection.ltr)
        ..layout();
      final mid = Offset((a.dx + b.dx) / 2, (a.dy + b.dy) / 2);
      tp.paint(
          canvas, Offset(mid.dx - tp.width / 2, mid.dy - tp.height - 2));
    }

    drawDim(
        Offset(cx - 100, cy + 108), Offset(cx + 100, cy + 108), '200');
    drawDim(Offset(cx + 115, cy + 90), Offset(cx + 115, cy - 60), '150',
        horiz: false);
    canvas.drawLine(
        Offset(cx, cy - 10), Offset(cx + 55, cy - 55), dimPaint);
    final rTp = TextPainter(
        text: const TextSpan(text: 'R40', style: ts),
        textDirection: TextDirection.ltr)
      ..layout();
    rTp.paint(canvas, Offset(cx + 57, cy - 63));
  }

  @override
  bool shouldRepaint(covariant CustomPainter old) => false;
}