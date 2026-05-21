// lib/features/common/community/presentation/screens/question_list_page.dart
//
// Matches all 5 Kotlin images exactly:
//
// Image 5 — Empty state:
//   AppBar + noDataFound image + blue ? FAB
//
// Image 2 — Question card after adding:
//   Square image | bold name | company | "just now"
//   Bold question title | "......" desc
//   Like | Dislike | Answer action row
//   "0 Answer  0 Like" right-aligned
//   Blue ? FAB + "Question added successfully!" snackbar with upxgen logo
//
// Image 4 — Add Question dialog (empty):
//   "Add Question" title | circular avatar + name + blue company
//   Question TextField | Description TextField
//   Cancel text btn + "Add question" blue rounded btn
//
// Image 3 — Add Question dialog (filled):
//   Same dialog with text entered
//
// Image 1 — 3-dot bottom sheet:
//   Delete Question (AppAssets.delete icon)
//   Edit Question   (AppAssets.write icon)

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:upxgen/core/constants/assets.dart';
import 'package:upxgen/core/local/app_prefs.dart';
import 'package:upxgen/core/theme/app_theme.dart';

// ─────────────────────────────────────────────
// MODEL
// ─────────────────────────────────────────────

class _Question {
  final String id;
  final String authorName;
  final String company;
  final String? authorAvatar;
  final String dateTime;
  String       title;
  String       desc;
  int          answers;
  int          likes;
  bool         liked;
  bool         disliked;
  final bool   isOwn;

  _Question({
    required this.id,
    required this.authorName,
    required this.company,
    this.authorAvatar,
    required this.dateTime,
    required this.title,
    required this.desc,
    this.answers  = 0,
    this.likes    = 0,
    this.liked    = false,
    this.disliked = false,
    this.isOwn    = false,
  });
}

// ─────────────────────────────────────────────
// QUESTION LIST PAGE
// ─────────────────────────────────────────────

class QuestionListPage extends StatefulWidget {
  final String communityName;
  const QuestionListPage({super.key, required this.communityName});

  @override
  State<QuestionListPage> createState() => _QuestionListPageState();
}

class _QuestionListPageState extends State<QuestionListPage> {
  final List<_Question> _questions = [];

  final _questionCtrl = TextEditingController();
  final _descCtrl     = TextEditingController();

  String get _myName    => AppPrefs.instance.userName.isNotEmpty
      ? AppPrefs.instance.userName : 'Upxgen';
  String get _myCompany => AppPrefs.instance.companyName.isNotEmpty
      ? AppPrefs.instance.companyName : 'UVK technologies Pvt Ltd';
  String get _myAvatar  => AppPrefs.instance.userProfile;

  @override
  void dispose() {
    _questionCtrl.dispose();
    _descCtrl.dispose();
    super.dispose();
  }

  // ── Success snackbar with upxgen logo (Image 2) ───────────────────────────
  void _showSuccessSnackbar(String msg) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Row(
          children: [
            CircleAvatar(
              radius: 16,
              backgroundColor: const Color(0xFF1565C0),
              child: Image.asset(
                AppAssets.upexgenLogoClean,
                width: 22, height: 22,
                errorBuilder: (_, __, ___) => const Text('up',
                    style: TextStyle(
                        color: Colors.white,
                        fontSize: 9,
                        fontWeight: FontWeight.bold)),
              ),
            ),
            const SizedBox(width: 12),
            Text(msg, style: const TextStyle(color: Colors.black87)),
          ],
        ),
        backgroundColor: Colors.white,
        behavior:        SnackBarBehavior.floating,
        margin:          const EdgeInsets.fromLTRB(12, 0, 12, 12),
        shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12)),
        duration: const Duration(seconds: 3),
      ),
    );
  }

  // ── Add Question dialog (Image 3 & 4) ────────────────────────────────────
  void _showAddDialog({_Question? editing}) {
    _questionCtrl.text = editing?.title ?? '';
    _descCtrl.text     = editing?.desc  ?? '';

    showDialog(
      context: context,
      barrierColor: Colors.black54,
      builder: (ctx) => Dialog(
        shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16)),
        backgroundColor: Colors.white,
        insetPadding: EdgeInsets.only(
          left: 24, right: 24,
          top: 40,
          bottom: MediaQuery.of(context).viewInsets.bottom + 40,
        ),
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 20, 20, 20),
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Title
                const Center(
                  child: Text('Add Question',
                      style: TextStyle(
                          fontSize: 17,
                          fontWeight: FontWeight.bold,
                          color: Colors.black87)),
                ),
                const SizedBox(height: 16),

                // User row — circular avatar + name + blue company
                Row(
                  children: [
                    CircleAvatar(
                      radius: 22,
                      backgroundColor: Colors.grey[300],
                      backgroundImage: _myAvatar.isNotEmpty
                          ? NetworkImage(_myAvatar) : null,
                      child: _myAvatar.isEmpty
                          ? Image.asset(AppAssets.worker,
                          width: 28, height: 28)
                          : null,
                    ),
                    const SizedBox(width: 10),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(_myName,
                            style: const TextStyle(
                                fontSize: 15,
                                fontWeight: FontWeight.bold,
                                color: Colors.black87)),
                        Text(_myCompany,
                            style: const TextStyle(
                                fontSize: 13,
                                color: Color(0xFF1565C0),
                                fontWeight: FontWeight.w500)),
                      ],
                    ),
                  ],
                ),
                const SizedBox(height: 14),

                // Question field
                TextField(
                  controller: _questionCtrl,
                  maxLines: 4,
                  decoration: InputDecoration(
                    hintText:
                    "Start your question with 'What', 'How', 'Why', etc.",
                    hintStyle: const TextStyle(
                        color: Colors.black38, fontSize: 13),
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
                      borderSide:
                      const BorderSide(color: Color(0xFF1565C0)),
                    ),
                  ),
                ),
                const SizedBox(height: 12),

                // Description field
                TextField(
                  controller: _descCtrl,
                  maxLines: 4,
                  decoration: InputDecoration(
                    hintText: 'Enter Description',
                    hintStyle: const TextStyle(
                        color: Colors.black38, fontSize: 13),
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
                      borderSide:
                      const BorderSide(color: Color(0xFF1565C0)),
                    ),
                  ),
                ),
                const SizedBox(height: 20),

                // Cancel + Add question
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    TextButton(
                      onPressed: () => Navigator.of(ctx).pop(),
                      child: const Text('Cancel',
                          style: TextStyle(
                              fontSize: 15, color: Colors.black54)),
                    ),
                    const SizedBox(width: 8),
                    ElevatedButton(
                      onPressed: () {
                        final q = _questionCtrl.text.trim();
                        if (q.isEmpty) return;
                        Navigator.of(ctx).pop();
                        setState(() {
                          if (editing != null) {
                            editing.title = q;
                            editing.desc  = _descCtrl.text.trim();
                          } else {
                            _questions.insert(
                              0,
                              _Question(
                                id:         DateTime.now()
                                    .millisecondsSinceEpoch
                                    .toString(),
                                authorName: _myName,
                                company:    _myCompany,
                                authorAvatar: _myAvatar.isNotEmpty
                                    ? _myAvatar : null,
                                dateTime:   'just now',
                                title:      q,
                                desc:       _descCtrl.text.trim().isEmpty
                                    ? '......'
                                    : _descCtrl.text.trim(),
                                isOwn:      true,
                              ),
                            );
                          }
                        });
                        _showSuccessSnackbar('Question added successfully!');
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF1565C0),
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8)),
                        padding: const EdgeInsets.symmetric(
                            horizontal: 20, vertical: 12),
                      ),
                      child: const Text('Add question',
                          style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.bold,
                              color: Colors.white)),
                    ),
                  ],
                ),
              ],
            ),        // Column
          ),        // SingleChildScrollView
        ),
      ),
    );
  }

  // ── 3-dot bottom sheet (Image 1) ─────────────────────────────────────────
  void _showQuestionMenu(_Question q) {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
          borderRadius:
          BorderRadius.vertical(top: Radius.circular(24))),
      builder: (_) => Padding(
        padding: const EdgeInsets.symmetric(vertical: 12),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // drag handle
            Container(
              width: 40, height: 4,
              margin: const EdgeInsets.only(bottom: 16),
              decoration: BoxDecoration(
                  color: Colors.grey[300],
                  borderRadius: BorderRadius.circular(2)),
            ),
            // Delete Question
            ListTile(
              leading: Image.asset(
                AppAssets.delete,
                width: 28, height: 28,
              ),
              title: const Text('Delete Question',
                  style: TextStyle(fontSize: 16)),
              onTap: () {
                Navigator.pop(context);
                setState(() =>
                    _questions.removeWhere((e) => e.id == q.id));
              },
            ),
            const SizedBox(height: 8),
            // Edit Question
            ListTile(
              leading: Image.asset(
                AppAssets.write,
                width: 28, height: 28,
              ),
              title: const Text('Edit Question',
                  style: TextStyle(fontSize: 16)),
              onTap: () {
                Navigator.pop(context);
                _showAddDialog(editing: q);
              },
            ),
            const SizedBox(height: 8),
          ],
        ),
      ),
    );
  }

  // ── BUILD ─────────────────────────────────────────────────────────────────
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
                Text('Question List',
                    style: context.textTheme.titleLarge
                        ?.copyWith(color: scheme.onPrimary)),
              ],
            ),
          ),

          // ── Body ─────────────────────────────────────────────────────────
          Expanded(
            child: _questions.isEmpty
                ? _emptyState()
                : ListView.builder(
              physics: const BouncingScrollPhysics(),
              padding: const EdgeInsets.symmetric(
                  horizontal: 14, vertical: 14),
              itemCount: _questions.length,
              itemBuilder: (_, i) =>
                  _questionCard(context, _questions[i]),
            ),
          ),
        ],
      ),

      // ── Blue ? FAB (bottom-right) ─────────────────────────────────────
      floatingActionButton: FloatingActionButton(
        onPressed: () => _showAddDialog(),
        backgroundColor: scheme.primary,
        shape: const CircleBorder(),
        child: Image.asset(
          AppAssets.queAdd,
          width: 28, height: 28,
          color: Colors.white,
          errorBuilder: (_, __, ___) =>
          const Icon(Icons.question_mark,
              color: Colors.white, size: 26),
        ),
      ),
    );
  }

  // ── Empty state (Image 5) ─────────────────────────────────────────────────
  Widget _emptyState() => Center(
    child: Image.asset(
      AppAssets.noDataFound,
      width: 300,
      fit: BoxFit.contain,
    ),
  );

  // ── Question card (Image 2) ───────────────────────────────────────────────
  Widget _questionCard(BuildContext context, _Question q) {
    final scheme = context.colorScheme;
    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
              color: Colors.black.withOpacity(0.08),
              blurRadius: 8,
              offset: const Offset(0, 2)),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // ── Header row ────────────────────────────────────────────────
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Square avatar
              ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: q.authorAvatar != null
                    ? Image.network(q.authorAvatar!,
                    width: 56, height: 56, fit: BoxFit.cover,
                    errorBuilder: (_, __, ___) =>
                        _avatarFallback())
                    : _avatarFallback(),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(q.authorName,
                        style: context.textTheme.labelLarge
                            ?.copyWith(fontWeight: FontWeight.bold)),
                    Text(q.company,
                        style: context.textTheme.bodySmall
                            ?.copyWith(color: Colors.grey[600])),
                    Text(q.dateTime,
                        style: context.textTheme.bodySmall
                            ?.copyWith(color: Colors.grey[500])),
                  ],
                ),
              ),
              // 3-dot — only own questions
              if (q.isOwn)
                GestureDetector(
                  onTap: () => _showQuestionMenu(q),
                  child: Image.asset(
                    AppAssets.dots,
                    width: 20, height: 20,
                  ),
                ),
            ],
          ),

          const SizedBox(height: 10),

          // ── Bold question title ───────────────────────────────────────
          Text(q.title,
              style: context.textTheme.labelLarge
                  ?.copyWith(fontWeight: FontWeight.bold, fontSize: 15)),
          const SizedBox(height: 4),

          // ── Description ───────────────────────────────────────────────
          Text(q.desc,
              style: context.textTheme.bodySmall
                  ?.copyWith(color: Colors.grey[500])),

          const SizedBox(height: 12),

          // ── Like | Dislike | Answer action row ────────────────────────
          Row(
            children: [
              _actionBtn(
                assetIcon: q.liked
                    ? AppAssets.likeCount : AppAssets.like,
                label: 'Like',
                color: q.liked ? scheme.primary : null,
                onTap: () => setState(() {
                  q.liked    = !q.liked;
                  q.disliked = false;
                  q.likes   += q.liked ? 1 : -1;
                }),
              ),
              const SizedBox(width: 20),
              _actionBtn(
                assetIcon: q.disliked
                    ? AppAssets.dislike : AppAssets.dislike,
                label: 'Dislike',
                color: q.disliked ? Colors.red : null,
                onTap: () => setState(() {
                  q.disliked = !q.disliked;
                  q.liked    = false;
                }),
              ),
              const SizedBox(width: 20),
              _actionBtn(
                assetIcon: AppAssets.answer,
                label: 'Answer',
                onTap: () {},
              ),
            ],
          ),

          const SizedBox(height: 8),

          // ── "0 Answer  0 Like" right-aligned ─────────────────────────
          Align(
            alignment: Alignment.centerRight,
            child: Text(
              '${q.answers} Answer   ${q.likes} Like',
              style: context.textTheme.bodySmall
                  ?.copyWith(color: Colors.grey[600]),
            ),
          ),
        ],
      ),
    );
  }

  Widget _actionBtn({
    required String       assetIcon,
    required String       label,
    Color?                color,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Image.asset(assetIcon,
              width: 22, height: 22,
              color: color),
          const SizedBox(width: 5),
          Text(label,
              style: TextStyle(
                  fontSize: 13,
                  color: color ?? Colors.black87,
                  fontWeight: FontWeight.w500)),
        ],
      ),
    );
  }

  Widget _avatarFallback() => Container(
    width: 56, height: 56,
    decoration: BoxDecoration(
      color: Colors.grey[200],
      borderRadius: BorderRadius.circular(8),
    ),
    child: Icon(Icons.person, color: Colors.grey[400], size: 30),
  );
}