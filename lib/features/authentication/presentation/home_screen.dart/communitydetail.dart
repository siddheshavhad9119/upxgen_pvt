import 'dart:math' as math;
import 'package:flutter/material.dart';

// ═══════════════════════════════════════════════════════
// DATA MODEL
// ═══════════════════════════════════════════════════════

class CommunityItem {
  final String name;
  final String description;

  const CommunityItem({required this.name, required this.description});
}

const List<CommunityItem> _communities = [
  CommunityItem(
    name: 'Civil',
    description:
        'A community focused on civil engineering, including construction, stru…',
  ),
  CommunityItem(
    name: 'Electrical',
    description:
        'A space for discussing electrical engineering, power systems, circuits, ele…',
  ),
  CommunityItem(
    name: 'Mechanical/Automotive/Aviation',
    description:
        'This community is designed for students, freshers, and professionals wh…',
  ),
  CommunityItem(
    name: 'Industry 4.0',
    description:
        'Industry 4.0 is the integration of advanced digital technologies like IoT, A…',
  ),
  CommunityItem(
    name: 'Robotics',
    description:
        'Robotics blends engineering, coding, and AI to design machines that can sense, t…',
  ),
];

// ═══════════════════════════════════════════════════════
// SCREEN 1 — SUB COMMUNITY LIST
// ═══════════════════════════════════════════════════════

class SubCommunityListPage extends StatelessWidget {
  const SubCommunityListPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF2F4F8),
      appBar: AppBar(
        backgroundColor: const Color(0xFF1565C0),
        leading: const BackButton(color: Colors.white),
        title: const Text(
          'Sub Community List',
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            fontSize: 20,
          ),
        ),
        elevation: 0,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 12),
        itemCount: _communities.length,
        itemBuilder: (context, index) {
          final community = _communities[index];
          return _CommunityCard(
            community: community,
            onTap: () {
              Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (_) =>
                      QuestionListPage(communityName: community.name),
                ),
              );
            },
          );
        },
      ),
    );
  }
}

// ── Community Card ──

class _CommunityCard extends StatelessWidget {
  final CommunityItem community;
  final VoidCallback onTap;

  const _CommunityCard({required this.community, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(bottom: 10),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.06),
              blurRadius: 8,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        child: Row(
          children: [
            // Neural network icon box
            Container(
              width: 56,
              height: 56,
              decoration: BoxDecoration(
                color: const Color(0xFF0D1B3E),
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Center(
                child: _NeuralIcon(),
              ),
            ),
            const SizedBox(width: 14),

            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    community.name,
                    style: const TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.bold,
                      color: Colors.black87,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    community.description,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 13,
                      color: Colors.black54,
                      height: 1.4,
                    ),
                  ),
                ],
              ),
            ),

            Container(
              width: 32,
              height: 32,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: Colors.grey.shade300),
              ),
              child: const Icon(
                Icons.chevron_right,
                size: 20,
                color: Colors.black54,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ── Neural network icon via CustomPaint ──

class _NeuralIcon extends StatelessWidget {
  const _NeuralIcon();

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      size: const Size(36, 36),
      painter: _NeuralPainter(),
    );
  }
}

class _NeuralPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final cx = size.width / 2;
    final cy = size.height / 2;
    final r = size.width * 0.38;

    // 6 perimeter nodes + 1 centre
    final nodes = <Offset>[
      Offset(cx, cy),
      for (var i = 0; i < 6; i++)
        Offset(
          cx + r * math.cos((i * 60 - 90) * math.pi / 180),
          cy + r * math.sin((i * 60 - 90) * math.pi / 180),
        ),
    ];

    final linePaint = Paint()
      ..color = Colors.cyanAccent.withOpacity(0.55)
      ..strokeWidth = 1.2
      ..style = PaintingStyle.stroke;

    // Centre → perimeter
    for (var i = 1; i < nodes.length; i++) {
      canvas.drawLine(nodes[0], nodes[i], linePaint);
    }
    // Ring: perimeter → next perimeter
    for (var i = 1; i < nodes.length; i++) {
      final next = i % (nodes.length - 1) + 1;
      canvas.drawLine(nodes[i], nodes[next], linePaint);
    }

    // Coloured dots
    final dotColors = [
      Colors.white,
      Colors.purpleAccent,
      Colors.blueAccent,
      Colors.cyanAccent,
      Colors.greenAccent,
      Colors.yellowAccent,
      Colors.pinkAccent,
    ];
    for (var i = 0; i < nodes.length; i++) {
      canvas.drawCircle(
        nodes[i],
        i == 0 ? 4.0 : 2.8,
        Paint()
          ..color = dotColors[i]
          ..style = PaintingStyle.fill,
      );
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

// ═══════════════════════════════════════════════════════
// SCREEN 2 — QUESTION LIST
// ═══════════════════════════════════════════════════════

class QuestionListPage extends StatelessWidget {
  final String communityName;

  const QuestionListPage({super.key, required this.communityName});

  void _showAddQuestionDialog(BuildContext context) {
    showDialog(
      context: context,
      barrierDismissible: true,
      builder: (_) => const AddQuestionDialog(),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: const Color(0xFF1565C0),
        leading: const BackButton(color: Colors.white),
        title: const Text(
          'Question List',
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            fontSize: 20,
          ),
        ),
        elevation: 0,
      ),
      body: const Center(
        child: _NoDataWidget(),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _showAddQuestionDialog(context),
        backgroundColor: const Color(0xFF1565C0),
        shape: const CircleBorder(),
        child: const Icon(
          Icons.question_mark_rounded,
          color: Colors.white,
          size: 28,
        ),
      ),
    );
  }
}

// ── "No Data Found" illustration ──

class _NoDataWidget extends StatelessWidget {
  const _NoDataWidget();

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        // ── Head + Hair + Glasses ──
        SizedBox(
          width: 70,
          height: 80,
          child: Stack(
            alignment: Alignment.center,
            children: [
              // Head skin
              Positioned(
                bottom: 0,
                child: Container(
                  width: 70,
                  height: 75,
                  decoration: BoxDecoration(
                    color: const Color(0xFFF4C08D),
                    borderRadius: BorderRadius.circular(35),
                  ),
                ),
              ),
              // Hair
              Positioned(
                top: 0,
                child: Container(
                  width: 70,
                  height: 34,
                  decoration: const BoxDecoration(
                    color: Color(0xFF1A1A2E),
                    borderRadius: BorderRadius.vertical(
                      top: Radius.circular(35),
                    ),
                  ),
                ),
              ),
              // Glasses
              Positioned(
                top: 38,
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    _Glass(),
                    const SizedBox(width: 6),
                    _Glass(),
                  ],
                ),
              ),
            ],
          ),
        ),

        // ── Torso + Sign held up ──
        Row(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Left arm / gap
            const SizedBox(width: 20),

            // Body
            Container(
              width: 80,
              height: 90,
              decoration: const BoxDecoration(
                color: Color(0xFF1A237E),
              ),
              child: Center(
                child: Container(
                  width: 14,
                  height: 44,
                  decoration: BoxDecoration(
                    color: const Color(0xFF00796B),
                    borderRadius: BorderRadius.circular(3),
                  ),
                ),
              ),
            ),

            // Sign (to the right of body, arms holding it)
            const SizedBox(width: 4),
            Container(
              width: 110,
              height: 70,
              margin: const EdgeInsets.only(top: 10),
              decoration: BoxDecoration(
                color: Colors.white,
                border: Border.all(color: Colors.black87, width: 1.5),
              ),
              child: const Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      'oops!',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Colors.black,
                      ),
                    ),
                    Text(
                      'No Data Found',
                      style: TextStyle(
                        fontSize: 12,
                        color: Colors.black87,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(width: 10),
          ],
        ),

        // ── Legs ──
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            _Leg(),
            const SizedBox(width: 20),
            _Leg(),
          ],
        ),

        const SizedBox(height: 4),
      ],
    );
  }
}

class _Glass extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: 22,
      height: 15,
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.25),
        borderRadius: BorderRadius.circular(4),
        border: Border.all(color: Colors.black87, width: 1.4),
      ),
    );
  }
}

class _Leg extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(width: 22, height: 40, color: const Color(0xFF37474F)),
        Container(
          width: 28,
          height: 10,
          decoration: BoxDecoration(
            color: const Color(0xFF212121),
            borderRadius: BorderRadius.circular(4),
          ),
        ),
      ],
    );
  }
}

// ═══════════════════════════════════════════════════════
// SCREEN 3 — ADD QUESTION DIALOG
// ═══════════════════════════════════════════════════════

class AddQuestionDialog extends StatefulWidget {
  const AddQuestionDialog({super.key});

  @override
  State<AddQuestionDialog> createState() => _AddQuestionDialogState();
}

class _AddQuestionDialogState extends State<AddQuestionDialog> {
  final TextEditingController _questionController = TextEditingController();
  final TextEditingController _descriptionController = TextEditingController();

  @override
  void dispose() {
    _questionController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  void _onAddQuestion() {
    final question = _questionController.text.trim();
    if (question.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please enter a question.'),
          backgroundColor: Colors.redAccent,
          behavior: SnackBarBehavior.floating,
        ),
      );
      return;
    }
    Navigator.of(context).pop();
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Question added successfully!'),
        backgroundColor: Color(0xFF1565C0),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      backgroundColor: Colors.white,
      insetPadding: const EdgeInsets.symmetric(horizontal: 28, vertical: 40),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(20, 20, 20, 20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Title
            const Center(
              child: Text(
                'Add Question',
                style: TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
              ),
            ),
            const SizedBox(height: 16),

            // User row
            Row(
              children: [
                Container(
                  width: 44,
                  height: 44,
                  decoration: BoxDecoration(
                    color: const Color(0xFFE0E0E0),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: const Icon(
                    Icons.person,
                    size: 30,
                    color: Color(0xFFE07010),
                  ),
                ),
                const SizedBox(width: 10),
                const Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Aditya',
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.bold,
                        color: Colors.black87,
                      ),
                    ),
                    Text(
                      'Information Technology',
                      style: TextStyle(
                        fontSize: 13,
                        color: Color(0xFF1565C0),
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 14),

            // Question field
            TextField(
              controller: _questionController,
              maxLines: 3,
              decoration: InputDecoration(
                hintText:
                    "Start your question with 'What', 'How', 'Why', etc.",
                hintStyle:
                    const TextStyle(color: Colors.black38, fontSize: 13),
                contentPadding: const EdgeInsets.all(12),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                  borderSide: BorderSide(color: Colors.grey.shade300),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                  borderSide: BorderSide(color: Colors.grey.shade300),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                  borderSide: const BorderSide(color: Color(0xFF1565C0)),
                ),
              ),
            ),
            const SizedBox(height: 12),

            // Description field
            TextField(
              controller: _descriptionController,
              maxLines: 4,
              decoration: InputDecoration(
                hintText: 'Enter Description',
                hintStyle:
                    const TextStyle(color: Colors.black38, fontSize: 13),
                contentPadding: const EdgeInsets.all(12),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                  borderSide: BorderSide(color: Colors.grey.shade300),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                  borderSide: BorderSide(color: Colors.grey.shade300),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                  borderSide: const BorderSide(color: Color(0xFF1565C0)),
                ),
              ),
            ),
            const SizedBox(height: 20),

            // Buttons
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                TextButton(
                  onPressed: () => Navigator.of(context).pop(),
                  child: const Text(
                    'Cancel',
                    style: TextStyle(
                      fontSize: 15,
                      color: Colors.black54,
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                ElevatedButton(
                  onPressed: _onAddQuestion,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF1565C0),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 20,
                      vertical: 12,
                    ),
                    elevation: 2,
                  ),
                  child: const Text(
                    'Add question',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
