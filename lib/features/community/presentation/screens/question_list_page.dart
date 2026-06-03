// // lib/features/common/community/presentation/screens/question_list_page.dart
// //
// // Matches all 5 Kotlin images exactly:
// //
// // Image 5 — Empty state:
// //   AppBar + noDataFound image + blue ? FAB
// //
// // Image 2 — Question card after adding:
// //   Square image | bold name | company | "just now"
// //   Bold question title | "......" desc
// //   Like | Dislike | Answer action row
// //   "0 Answer  0 Like" right-aligned
// //   Blue ? FAB + "Question added successfully!" snackbar with upxgen logo
// //
// // Image 4 — Add Question dialog (empty):
// //   "Add Question" title | circular avatar + name + blue company
// //   Question TextField | Description TextField
// //   Cancel text btn + "Add question" blue rounded btn
// //
// // Image 3 — Add Question dialog (filled):
// //   Same dialog with text entered
// //
// // Image 1 — 3-dot bottom sheet:
// //   Delete Question (AppAssets.delete icon)
// //   Edit Question   (AppAssets.write icon)
//
// import 'package:flutter/material.dart';
// import 'package:go_router/go_router.dart';
// import 'package:upxgen/core/constants/assets.dart';
// import 'package:upxgen/core/local/app_prefs.dart';
// import 'package:upxgen/core/theme/app_theme.dart';
//
// // ─────────────────────────────────────────────
// // MODEL
// // ─────────────────────────────────────────────
//
// class _Question {
//   final String id;
//   final String authorName;
//   final String company;
//   final String? authorAvatar;
//   final String dateTime;
//   String       title;
//   String       desc;
//   int          answers;
//   int          likes;
//   bool         liked;
//   bool         disliked;
//   final bool   isOwn;
//
//   _Question({
//     required this.id,
//     required this.authorName,
//     required this.company,
//     this.authorAvatar,
//     required this.dateTime,
//     required this.title,
//     required this.desc,
//     this.answers  = 0,
//     this.likes    = 0,
//     this.liked    = false,
//     this.disliked = false,
//     this.isOwn    = false,
//   });
// }
//
// // ─────────────────────────────────────────────
// // QUESTION LIST PAGE
// // ─────────────────────────────────────────────
//
// class QuestionListPage extends StatefulWidget {
//   final String communityName;
//   const QuestionListPage({super.key, required this.communityName});
//
//   @override
//   State<QuestionListPage> createState() => _QuestionListPageState();
// }
//
// class _QuestionListPageState extends State<QuestionListPage> {
//   final List<_Question> _questions = [];
//
//   final _questionCtrl = TextEditingController();
//   final _descCtrl     = TextEditingController();
//
//   String get _myName    => AppPrefs.instance.userName.isNotEmpty
//       ? AppPrefs.instance.userName : 'Upxgen';
//   String get _myCompany => AppPrefs.instance.companyName.isNotEmpty
//       ? AppPrefs.instance.companyName : 'UVK technologies Pvt Ltd';
//   String get _myAvatar  => AppPrefs.instance.userProfile;
//
//   @override
//   void dispose() {
//     _questionCtrl.dispose();
//     _descCtrl.dispose();
//     super.dispose();
//   }
//
//   // ── Success snackbar with upxgen logo (Image 2) ───────────────────────────
//   void _showSuccessSnackbar(String msg) {
//     ScaffoldMessenger.of(context).showSnackBar(
//       SnackBar(
//         content: Row(
//           children: [
//             CircleAvatar(
//               radius: 16,
//               backgroundColor: const Color(0xFF1565C0),
//               child: Image.asset(
//                 AppAssets.upexgenLogoClean,
//                 width: 22, height: 22,
//                 errorBuilder: (_, __, ___) => const Text('up',
//                     style: TextStyle(
//                         color: Colors.white,
//                         fontSize: 9,
//                         fontWeight: FontWeight.bold)),
//               ),
//             ),
//             const SizedBox(width: 12),
//             Text(msg, style: const TextStyle(color: Colors.black87)),
//           ],
//         ),
//         backgroundColor: Colors.white,
//         behavior:        SnackBarBehavior.floating,
//         margin:          const EdgeInsets.fromLTRB(12, 0, 12, 12),
//         shape: RoundedRectangleBorder(
//             borderRadius: BorderRadius.circular(12)),
//         duration: const Duration(seconds: 3),
//       ),
//     );
//   }
//
//   // ── Add Question dialog (Image 3 & 4) ────────────────────────────────────
//   void _showAddDialog({_Question? editing}) {
//     _questionCtrl.text = editing?.title ?? '';
//     _descCtrl.text     = editing?.desc  ?? '';
//
//     showDialog(
//       context: context,
//       barrierColor: Colors.black54,
//       builder: (ctx) => Dialog(
//         shape: RoundedRectangleBorder(
//             borderRadius: BorderRadius.circular(16)),
//         backgroundColor: Colors.white,
//         insetPadding: EdgeInsets.only(
//           left: 24, right: 24,
//           top: 40,
//           bottom: MediaQuery.of(context).viewInsets.bottom + 40,
//         ),
//         child: Padding(
//           padding: const EdgeInsets.fromLTRB(20, 20, 20, 20),
//           child: SingleChildScrollView(
//             child: Column(
//               mainAxisSize: MainAxisSize.min,
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 // Title
//                 const Center(
//                   child: Text('Add Question',
//                       style: TextStyle(
//                           fontSize: 17,
//                           fontWeight: FontWeight.bold,
//                           color: Colors.black87)),
//                 ),
//                 const SizedBox(height: 16),
//
//                 // User row — circular avatar + name + blue company
//                 Row(
//                   children: [
//                     CircleAvatar(
//                       radius: 22,
//                       backgroundColor: Colors.grey[300],
//                       backgroundImage: _myAvatar.isNotEmpty
//                           ? NetworkImage(_myAvatar) : null,
//                       child: _myAvatar.isEmpty
//                           ? Image.asset(AppAssets.worker,
//                           width: 28, height: 28)
//                           : null,
//                     ),
//                     const SizedBox(width: 10),
//                     Column(
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       children: [
//                         Text(_myName,
//                             style: const TextStyle(
//                                 fontSize: 15,
//                                 fontWeight: FontWeight.bold,
//                                 color: Colors.black87)),
//                         Text(_myCompany,
//                             style: const TextStyle(
//                                 fontSize: 13,
//                                 color: Color(0xFF1565C0),
//                                 fontWeight: FontWeight.w500)),
//                       ],
//                     ),
//                   ],
//                 ),
//                 const SizedBox(height: 14),
//
//                 // Question field
//                 TextField(
//                   controller: _questionCtrl,
//                   maxLines: 4,
//                   decoration: InputDecoration(
//                     hintText:
//                     "Start your question with 'What', 'How', 'Why', etc.",
//                     hintStyle: const TextStyle(
//                         color: Colors.black38, fontSize: 13),
//                     contentPadding: const EdgeInsets.all(12),
//                     border: OutlineInputBorder(
//                       borderRadius: BorderRadius.circular(8),
//                       borderSide: BorderSide(color: Colors.grey.shade300),
//                     ),
//                     enabledBorder: OutlineInputBorder(
//                       borderRadius: BorderRadius.circular(8),
//                       borderSide: BorderSide(color: Colors.grey.shade300),
//                     ),
//                     focusedBorder: OutlineInputBorder(
//                       borderRadius: BorderRadius.circular(8),
//                       borderSide:
//                       const BorderSide(color: Color(0xFF1565C0)),
//                     ),
//                   ),
//                 ),
//                 const SizedBox(height: 12),
//
//                 // Description field
//                 TextField(
//                   controller: _descCtrl,
//                   maxLines: 4,
//                   decoration: InputDecoration(
//                     hintText: 'Enter Description',
//                     hintStyle: const TextStyle(
//                         color: Colors.black38, fontSize: 13),
//                     contentPadding: const EdgeInsets.all(12),
//                     border: OutlineInputBorder(
//                       borderRadius: BorderRadius.circular(8),
//                       borderSide: BorderSide(color: Colors.grey.shade300),
//                     ),
//                     enabledBorder: OutlineInputBorder(
//                       borderRadius: BorderRadius.circular(8),
//                       borderSide: BorderSide(color: Colors.grey.shade300),
//                     ),
//                     focusedBorder: OutlineInputBorder(
//                       borderRadius: BorderRadius.circular(8),
//                       borderSide:
//                       const BorderSide(color: Color(0xFF1565C0)),
//                     ),
//                   ),
//                 ),
//                 const SizedBox(height: 20),
//
//                 // Cancel + Add question
//                 Row(
//                   mainAxisAlignment: MainAxisAlignment.end,
//                   children: [
//                     TextButton(
//                       onPressed: () => Navigator.of(ctx).pop(),
//                       child: const Text('Cancel',
//                           style: TextStyle(
//                               fontSize: 15, color: Colors.black54)),
//                     ),
//                     const SizedBox(width: 8),
//                     ElevatedButton(
//                       onPressed: () {
//                         final q = _questionCtrl.text.trim();
//                         if (q.isEmpty) return;
//                         Navigator.of(ctx).pop();
//                         setState(() {
//                           if (editing != null) {
//                             editing.title = q;
//                             editing.desc  = _descCtrl.text.trim();
//                           } else {
//                             _questions.insert(
//                               0,
//                               _Question(
//                                 id:         DateTime.now()
//                                     .millisecondsSinceEpoch
//                                     .toString(),
//                                 authorName: _myName,
//                                 company:    _myCompany,
//                                 authorAvatar: _myAvatar.isNotEmpty
//                                     ? _myAvatar : null,
//                                 dateTime:   'just now',
//                                 title:      q,
//                                 desc:       _descCtrl.text.trim().isEmpty
//                                     ? '......'
//                                     : _descCtrl.text.trim(),
//                                 isOwn:      true,
//                               ),
//                             );
//                           }
//                         });
//                         _showSuccessSnackbar('Question added successfully!');
//                       },
//                       style: ElevatedButton.styleFrom(
//                         backgroundColor: const Color(0xFF1565C0),
//                         shape: RoundedRectangleBorder(
//                             borderRadius: BorderRadius.circular(8)),
//                         padding: const EdgeInsets.symmetric(
//                             horizontal: 20, vertical: 12),
//                       ),
//                       child: const Text('Add question',
//                           style: TextStyle(
//                               fontSize: 14,
//                               fontWeight: FontWeight.bold,
//                               color: Colors.white)),
//                     ),
//                   ],
//                 ),
//               ],
//             ),        // Column
//           ),        // SingleChildScrollView
//         ),
//       ),
//     );
//   }
//
//   // ── 3-dot bottom sheet (Image 1) ─────────────────────────────────────────
//   void _showQuestionMenu(_Question q) {
//     showModalBottomSheet(
//       context: context,
//       shape: const RoundedRectangleBorder(
//           borderRadius:
//           BorderRadius.vertical(top: Radius.circular(24))),
//       builder: (_) => Padding(
//         padding: const EdgeInsets.symmetric(vertical: 12),
//         child: Column(
//           mainAxisSize: MainAxisSize.min,
//           children: [
//             // drag handle
//             Container(
//               width: 40, height: 4,
//               margin: const EdgeInsets.only(bottom: 16),
//               decoration: BoxDecoration(
//                   color: Colors.grey[300],
//                   borderRadius: BorderRadius.circular(2)),
//             ),
//             // Delete Question
//             ListTile(
//               leading: Image.asset(
//                 AppAssets.delete,
//                 width: 28, height: 28,
//               ),
//               title: const Text('Delete Question',
//                   style: TextStyle(fontSize: 16)),
//               onTap: () {
//                 Navigator.pop(context);
//                 setState(() =>
//                     _questions.removeWhere((e) => e.id == q.id));
//               },
//             ),
//             const SizedBox(height: 8),
//             // Edit Question
//             ListTile(
//               leading: Image.asset(
//                 AppAssets.write,
//                 width: 28, height: 28,
//               ),
//               title: const Text('Edit Question',
//                   style: TextStyle(fontSize: 16)),
//               onTap: () {
//                 Navigator.pop(context);
//                 _showAddDialog(editing: q);
//               },
//             ),
//             const SizedBox(height: 8),
//           ],
//         ),
//       ),
//     );
//   }
//
//   // ── BUILD ─────────────────────────────────────────────────────────────────
//   @override
//   Widget build(BuildContext context) {
//     final scheme = context.colorScheme;
//     return Scaffold(
//       backgroundColor: Colors.white,
//       body: Column(
//         children: [
//           // ── AppBar ───────────────────────────────────────────────────────
//           Container(
//             decoration: BoxDecoration(
//               color: scheme.primary,
//               borderRadius: const BorderRadius.only(
//                 bottomLeft:  Radius.circular(24),
//                 bottomRight: Radius.circular(24),
//               ),
//               boxShadow: const [
//                 BoxShadow(color: Colors.black26,
//                     blurRadius: 8, offset: Offset(0, 3)),
//               ],
//             ),
//             padding: EdgeInsets.only(
//               top:    MediaQuery.of(context).padding.top + 12,
//               bottom: 16, left: 8, right: 16,
//             ),
//             child: Row(
//               children: [
//                 IconButton(
//                   onPressed: () => context.pop(),
//                   icon: Icon(Icons.arrow_back,
//                       color: scheme.onPrimary, size: 24),
//                   padding: EdgeInsets.zero,
//                   constraints: const BoxConstraints(),
//                 ),
//                 const SizedBox(width: 8),
//                 Text('Question List',
//                     style: context.textTheme.titleLarge
//                         ?.copyWith(color: scheme.onPrimary)),
//               ],
//             ),
//           ),
//
//           // ── Body ─────────────────────────────────────────────────────────
//           Expanded(
//             child: _questions.isEmpty
//                 ? _emptyState()
//                 : ListView.builder(
//               physics: const BouncingScrollPhysics(),
//               padding: const EdgeInsets.symmetric(
//                   horizontal: 14, vertical: 14),
//               itemCount: _questions.length,
//               itemBuilder: (_, i) =>
//                   _questionCard(context, _questions[i]),
//             ),
//           ),
//         ],
//       ),
//
//       // ── Blue ? FAB (bottom-right) ─────────────────────────────────────
//       floatingActionButton: FloatingActionButton(
//         onPressed: () => _showAddDialog(),
//         backgroundColor: scheme.primary,
//         shape: const CircleBorder(),
//         child: Image.asset(
//           AppAssets.queAdd,
//           width: 28, height: 28,
//           color: Colors.white,
//           errorBuilder: (_, __, ___) =>
//           const Icon(Icons.question_mark,
//               color: Colors.white, size: 26),
//         ),
//       ),
//     );
//   }
//
//   // ── Empty state (Image 5) ─────────────────────────────────────────────────
//   Widget _emptyState() => Center(
//     child: Image.asset(
//       AppAssets.noDataFound,
//       width: 300,
//       fit: BoxFit.contain,
//     ),
//   );
//
//   // ── Question card (Image 2) ───────────────────────────────────────────────
//   Widget _questionCard(BuildContext context, _Question q) {
//     final scheme = context.colorScheme;
//     return Container(
//       margin: const EdgeInsets.only(bottom: 14),
//       padding: const EdgeInsets.all(14),
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.circular(16),
//         boxShadow: [
//           BoxShadow(
//               color: Colors.black.withOpacity(0.08),
//               blurRadius: 8,
//               offset: const Offset(0, 2)),
//         ],
//       ),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           // ── Header row ────────────────────────────────────────────────
//           Row(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               // Square avatar
//               ClipRRect(
//                 borderRadius: BorderRadius.circular(8),
//                 child: q.authorAvatar != null
//                     ? Image.network(q.authorAvatar!,
//                     width: 56, height: 56, fit: BoxFit.cover,
//                     errorBuilder: (_, __, ___) =>
//                         _avatarFallback())
//                     : _avatarFallback(),
//               ),
//               const SizedBox(width: 12),
//               Expanded(
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Text(q.authorName,
//                         style: context.textTheme.labelLarge
//                             ?.copyWith(fontWeight: FontWeight.bold)),
//                     Text(q.company,
//                         style: context.textTheme.bodySmall
//                             ?.copyWith(color: Colors.grey[600])),
//                     Text(q.dateTime,
//                         style: context.textTheme.bodySmall
//                             ?.copyWith(color: Colors.grey[500])),
//                   ],
//                 ),
//               ),
//               // 3-dot — only own questions
//               if (q.isOwn)
//                 GestureDetector(
//                   onTap: () => _showQuestionMenu(q),
//                   child: Image.asset(
//                     AppAssets.dots,
//                     width: 20, height: 20,
//                   ),
//                 ),
//             ],
//           ),
//
//           const SizedBox(height: 10),
//
//           // ── Bold question title ───────────────────────────────────────
//           Text(q.title,
//               style: context.textTheme.labelLarge
//                   ?.copyWith(fontWeight: FontWeight.bold, fontSize: 15)),
//           const SizedBox(height: 4),
//
//           // ── Description ───────────────────────────────────────────────
//           Text(q.desc,
//               style: context.textTheme.bodySmall
//                   ?.copyWith(color: Colors.grey[500])),
//
//           const SizedBox(height: 12),
//
//           // ── Like | Dislike | Answer action row ────────────────────────
//           Row(
//             children: [
//               _actionBtn(
//                 assetIcon: q.liked
//                     ? AppAssets.likeCount : AppAssets.like,
//                 label: 'Like',
//                 color: q.liked ? scheme.primary : null,
//                 onTap: () => setState(() {
//                   q.liked    = !q.liked;
//                   q.disliked = false;
//                   q.likes   += q.liked ? 1 : -1;
//                 }),
//               ),
//               const SizedBox(width: 20),
//               _actionBtn(
//                 assetIcon: q.disliked
//                     ? AppAssets.dislike : AppAssets.dislike,
//                 label: 'Dislike',
//                 color: q.disliked ? Colors.red : null,
//                 onTap: () => setState(() {
//                   q.disliked = !q.disliked;
//                   q.liked    = false;
//                 }),
//               ),
//               const SizedBox(width: 20),
//               _actionBtn(
//                 assetIcon: AppAssets.answer,
//                 label: 'Answer',
//                 onTap: () {},
//               ),
//             ],
//           ),
//
//           const SizedBox(height: 8),
//
//           // ── "0 Answer  0 Like" right-aligned ─────────────────────────
//           Align(
//             alignment: Alignment.centerRight,
//             child: Text(
//               '${q.answers} Answer   ${q.likes} Like',
//               style: context.textTheme.bodySmall
//                   ?.copyWith(color: Colors.grey[600]),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
//
//   Widget _actionBtn({
//     required String       assetIcon,
//     required String       label,
//     Color?                color,
//     required VoidCallback onTap,
//   }) {
//     return GestureDetector(
//       onTap: onTap,
//       child: Row(
//         mainAxisSize: MainAxisSize.min,
//         children: [
//           Image.asset(assetIcon,
//               width: 22, height: 22,
//               color: color),
//           const SizedBox(width: 5),
//           Text(label,
//               style: TextStyle(
//                   fontSize: 13,
//                   color: color ?? Colors.black87,
//                   fontWeight: FontWeight.w500)),
//         ],
//       ),
//     );
//   }
//
//   Widget _avatarFallback() => Container(
//     width: 56, height: 56,
//     decoration: BoxDecoration(
//       color: Colors.grey[200],
//       borderRadius: BorderRadius.circular(8),
//     ),
//     child: Icon(Icons.person, color: Colors.grey[400], size: 30),
//   );
// }


// lib/features/community/presentation/screens/question_list_page.dart

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:upxgen/core/constants/assets.dart';
import 'package:upxgen/core/local/app_prefs.dart';
import 'package:upxgen/core/theme/app_theme.dart';
import 'package:upxgen/features/community/data/models/community_model.dart';
import 'package:upxgen/features/community/data/repository/community_repository.dart';
import 'package:upxgen/features/community/presentation/controller/community_controller.dart';

class QuestionListPage extends ConsumerStatefulWidget {
  const QuestionListPage({super.key});

  @override
  ConsumerState<QuestionListPage> createState() => _QuestionListPageState();
}

class _QuestionListPageState extends ConsumerState<QuestionListPage> {
  // ── Route params (read from GoRouter extra map) ──────────────────────────
  String _communityId    = '';
  String _subCommunityId = '';
  String _subName        = '';
  String _userId         = '';

  // ── Per-question busy sets ───────────────────────────────────────────────
  /// Questions currently awaiting a like/unlike API response.
  final Set<String> _likingIds = {};

  /// Local-only dislike tracking — no API backing for dislike.
  final Set<String> _dislikedIds = {};

  // ── Dialog controllers ───────────────────────────────────────────────────
  final _questionCtrl = TextEditingController();
  final _descCtrl     = TextEditingController();

  // ── AppPrefs shortcuts ───────────────────────────────────────────────────
  String get _myName    => AppPrefs.instance.userName.isNotEmpty
      ? AppPrefs.instance.userName
      : 'Upxgen';
  String get _myCompany => AppPrefs.instance.companyName.isNotEmpty
      ? AppPrefs.instance.companyName
      : 'UVK Technologies Pvt Ltd';
  String get _myAvatar  => AppPrefs.instance.userProfile;

  // ── Lifecycle ────────────────────────────────────────────────────────────

  @override
  void initState() {
    super.initState();
    // postFrameCallback → GoRouterState is available after first build
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      final extra = GoRouterState.of(context).extra;
      if (extra is Map) {
        _communityId    = extra['communityId']    as String? ?? '';
        _subCommunityId = extra['subCommunityId'] as String? ?? '';
        _subName        = extra['subName']        as String? ?? '';
      }
      _initUserId();
    });
  }

  Future<void> _initUserId() async {
    final prefs = await SharedPreferences.getInstance();
    _userId = prefs.getString('user_id') ??
        prefs.getString('userId') ??
        prefs.getString('id') ??
        '';
    debugPrint(
      '❓ QuestionList userId=$_userId '
          'communityId=$_communityId '
          'subCommunityId=$_subCommunityId',
    );
    if (mounted) _load();
  }

  /// Full load — triggers the loading spinner (used on first open & retry).
  void _load() {
    if (_communityId.isEmpty || _subCommunityId.isEmpty) return;
    ref.read(questionListControllerProvider.notifier).load(
      communityId:    _communityId,
      subCommunityId: _subCommunityId,
    );
  }

  /// Silent refresh — fetches fresh data directly via repo and patches the
  /// controller state without touching the loading flag, so the list stays
  /// visible while the new data arrives (same pattern as CommunityListPage).
  Future<void> _silentRefresh() async {
    try {
      final resp = await ref
          .read(communityRepositoryProvider)
          .getQuestionList(
        communityId:    _communityId,
        subCommunityId: _subCommunityId,
      );
      if (mounted) {
        ref.read(questionListControllerProvider.notifier).state =
            AsyncValue.data(resp);
      }
    } catch (e) {
      debugPrint('❓ QuestionList silentRefresh error: $e');
    }
  }

  @override
  void dispose() {
    _questionCtrl.dispose();
    _descCtrl.dispose();
    super.dispose();
  }

  // ── Like / Unlike ────────────────────────────────────────────────────────

  Future<void> _toggleLike(QuestionData q) async {
    if (_userId.isEmpty || _likingIds.contains(q.id)) return;

    // Optimistically clear dislike if active
    setState(() {
      _likingIds.add(q.id);
      _dislikedIds.remove(q.id);
    });

    try {
      // isLike == '1' → already liked → send action '0' to unlike, and vice-versa
      final action = q.isLike == '1' ? '0' : '1';
      await ref
          .read(communityRepositoryProvider)
          .questionLike(
        userId:         _userId,
        action:         action,
        questionId:     q.id,
        communityId:    _communityId,
        subCommunityId: _subCommunityId,
      );
      await _silentRefresh();
    } catch (e) {
      debugPrint('❓ toggleLike error: $e');
      if (mounted) _showErrorSnackbar(e.toString());
    } finally {
      if (mounted) setState(() => _likingIds.remove(q.id));
    }
  }

  // ── Add / Edit dialog ────────────────────────────────────────────────────

  void _showAddDialog({QuestionData? editing}) {
    _questionCtrl.text = editing?.question    ?? '';
    _descCtrl.text     = editing?.description ?? '';

    showDialog(
      context: context,
      barrierColor: Colors.black54,
      builder: (ctx) => Dialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        backgroundColor: Colors.white,
        insetPadding: EdgeInsets.only(
          left:   24,
          right:  24,
          top:    40,
          bottom: MediaQuery.of(context).viewInsets.bottom + 40,
        ),
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 20, 20, 20),
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // ── Title ────────────────────────────────────────────────
                Center(
                  child: Text(
                    editing != null ? 'Edit Question' : 'Add Question',
                    style: const TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.bold,
                        color: Colors.black87),
                  ),
                ),
                const SizedBox(height: 16),

                // ── User row (circular avatar + name + blue company) ──────
                Row(
                  children: [
                    CircleAvatar(
                      radius: 22,
                      backgroundImage: _myAvatar.isNotEmpty
                          ? NetworkImage(_avatarUrl(_myAvatar))
                          : null,
                      backgroundColor: Colors.grey[300],
                      child: _myAvatar.isEmpty
                          ? const Icon(Icons.person, color: Colors.white)
                          : null,
                    ),
                    const SizedBox(width: 10),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(_myName,
                            style: const TextStyle(
                                fontWeight: FontWeight.bold, fontSize: 14)),
                        Text(_myCompany,
                            style: const TextStyle(
                                color: Color(0xFF1565C0),
                                fontSize: 12,
                                fontWeight: FontWeight.w500)),
                      ],
                    ),
                  ],
                ),
                const SizedBox(height: 14),

                // ── Question field ───────────────────────────────────────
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
                        borderSide:
                        BorderSide(color: Colors.grey.shade300)),
                    enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                        borderSide:
                        BorderSide(color: Colors.grey.shade300)),
                    focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                        borderSide: const BorderSide(
                            color: Color(0xFF1565C0))),
                  ),
                ),
                const SizedBox(height: 12),

                // ── Description field ────────────────────────────────────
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
                        borderSide:
                        BorderSide(color: Colors.grey.shade300)),
                    enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                        borderSide:
                        BorderSide(color: Colors.grey.shade300)),
                    focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                        borderSide: const BorderSide(
                            color: Color(0xFF1565C0))),
                  ),
                ),
                const SizedBox(height: 20),

                // ── Cancel + Add/Save ────────────────────────────────────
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
                      onPressed: () async {
                        final title = _questionCtrl.text.trim();
                        if (title.isEmpty) return;
                        Navigator.of(ctx).pop();
                        if (editing != null) {
                          await _doUpdateQuestion(
                              editing, title, _descCtrl.text.trim());
                        } else {
                          await _doAddQuestion(
                              title, _descCtrl.text.trim());
                        }
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF1565C0),
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8)),
                        padding: const EdgeInsets.symmetric(
                            horizontal: 20, vertical: 12),
                      ),
                      child: Text(
                        editing != null ? 'Save' : 'Add question',
                        style: const TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.bold,
                            color: Colors.white),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Future<void> _doAddQuestion(String title, String content) async {
    if (_userId.isEmpty) return;
    try {
      await ref.read(communityRepositoryProvider).addQuestion(
        userId:         _userId,
        title:          title,
        content:        content,
        communityId:    _communityId,
        subCommunityId: _subCommunityId,
      );
      await _silentRefresh();
      _showSuccessSnackbar('Question added successfully!');
    } catch (e) {
      _showErrorSnackbar(e.toString());
    }
  }

  Future<void> _doUpdateQuestion(
      QuestionData q, String title, String content) async {
    if (_userId.isEmpty) return;
    try {
      await ref.read(communityRepositoryProvider).updateQuestion(
        userId:         _userId,
        questionId:     q.id,
        communityId:    _communityId,
        subCommunityId: _subCommunityId,
        title:          title,
        content:        content,
      );
      await _silentRefresh();
      _showSuccessSnackbar('Question updated successfully!');
    } catch (e) {
      _showErrorSnackbar(e.toString());
    }
  }

  // ── 3-dot bottom sheet ───────────────────────────────────────────────────

  void _showQuestionMenu(QuestionData q) {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(24))),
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
            ListTile(
              leading: Image.asset(AppAssets.delete, width: 28, height: 28),
              title: const Text('Delete Question',
                  style: TextStyle(fontSize: 16)),
              onTap: () async {
                Navigator.pop(context);
                await _doDeleteQuestion(q);
              },
            ),
            const SizedBox(height: 8),
            ListTile(
              leading: Image.asset(AppAssets.write, width: 28, height: 28),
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

  Future<void> _doDeleteQuestion(QuestionData q) async {
    if (_userId.isEmpty) return;
    try {
      await ref.read(communityRepositoryProvider).deleteQuestion(
        userId:         _userId,
        questionId:     q.id,
        communityId:    _communityId,
        subCommunityId: _subCommunityId,
      );
      await _silentRefresh();
      _showSuccessSnackbar('Question deleted successfully!');
    } catch (e) {
      _showErrorSnackbar(e.toString());
    }
  }

  // ── Snackbars ────────────────────────────────────────────────────────────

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
        behavior: SnackBarBehavior.floating,
        margin: const EdgeInsets.fromLTRB(12, 0, 12, 12),
        shape:
        RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        duration: const Duration(seconds: 3),
      ),
    );
  }

  void _showErrorSnackbar(String msg) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(msg),
        backgroundColor: Colors.red[700],
        behavior: SnackBarBehavior.floating,
        margin: const EdgeInsets.all(12),
        shape:
        RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
    );
  }

  // ── Helpers ──────────────────────────────────────────────────────────────

  /// Ensures image URLs are absolute.
  String _avatarUrl(String raw) {
    if (raw.isEmpty) return '';
    if (raw.startsWith('http')) return raw;
    return 'https://upxgen.com/$raw';
  }

  // ── BUILD ────────────────────────────────────────────────────────────────

  @override
  Widget build(BuildContext context) {
    final scheme     = context.colorScheme;
    final asyncState = ref.watch(questionListControllerProvider);

    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        children: [
          // ── AppBar ────────────────────────────────────────────────────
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
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text('Question List',
                          style: context.textTheme.titleLarge
                              ?.copyWith(color: scheme.onPrimary)),
                      // Sub-community name as subtitle
                      if (_subName.isNotEmpty)
                        Text(
                          _subName,
                          style: context.textTheme.bodySmall?.copyWith(
                              color: scheme.onPrimary.withOpacity(0.75)),
                          overflow: TextOverflow.ellipsis,
                        ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          // ── Body ──────────────────────────────────────────────────────
          Expanded(
            child: asyncState.when(
              data: (response) {
                if (response == null) {
                  return const Center(child: CircularProgressIndicator());
                }
                final list = response.data;
                if (list.isEmpty) return _emptyState();
                return RefreshIndicator(
                  onRefresh: () async => _load(),
                  child: ListView.builder(
                    physics: const BouncingScrollPhysics(),
                    padding: const EdgeInsets.symmetric(
                        horizontal: 14, vertical: 14),
                    itemCount: list.length,
                    itemBuilder: (_, i) =>
                        _questionCard(context, list[i]),
                  ),
                );
              },
              loading: () =>
              const Center(child: CircularProgressIndicator()),
              error: (err, _) => Center(
                child: Padding(
                  padding: const EdgeInsets.all(24),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(Icons.cloud_off_outlined,
                          size: 56, color: Colors.grey),
                      const SizedBox(height: 12),
                      Text(err.toString(),
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                              color: Colors.grey, fontSize: 14)),
                      const SizedBox(height: 16),
                      ElevatedButton.icon(
                        onPressed: _load,
                        icon: const Icon(Icons.refresh),
                        label: const Text('Retry'),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),

      // ── Blue ? FAB ────────────────────────────────────────────────────
      floatingActionButton: FloatingActionButton(
        onPressed: () => _showAddDialog(),
        backgroundColor: scheme.primary,
        shape: const CircleBorder(),
        child: Image.asset(
          AppAssets.queAdd,
          width: 28, height: 28,
          color: Colors.white,
          errorBuilder: (_, __, ___) =>
          const Icon(Icons.question_mark, color: Colors.white, size: 26),
        ),
      ),
    );
  }

  // ── Empty state ──────────────────────────────────────────────────────────
  Widget _emptyState() => Center(
    child: Image.asset(AppAssets.noDataFound,
        width: 300, fit: BoxFit.contain),
  );

  // ── Question card ────────────────────────────────────────────────────────
  Widget _questionCard(BuildContext context, QuestionData q) {
    final scheme     = context.colorScheme;
    final isLiked    = q.isLike == '1';
    final isDisliked = _dislikedIds.contains(q.id);
    final isLiking   = _likingIds.contains(q.id);
    final isOwn      = q.userId == _userId;
    final avatarUrl  = _avatarUrl(q.userImage);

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
                child: avatarUrl.isNotEmpty
                    ? Image.network(
                  avatarUrl,
                  width: 56, height: 56, fit: BoxFit.cover,
                  errorBuilder: (_, __, ___) => _avatarFallback(),
                )
                    : _avatarFallback(),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(q.userName,
                        style: context.textTheme.labelLarge
                            ?.copyWith(fontWeight: FontWeight.bold)),
                    Text(q.designation,
                        style: context.textTheme.bodySmall
                            ?.copyWith(color: Colors.grey[600])),
                    Text(q.questionAddedTime,
                        style: context.textTheme.bodySmall
                            ?.copyWith(color: Colors.grey[500])),
                  ],
                ),
              ),
              // 3-dot menu — only for own questions
              if (isOwn)
                GestureDetector(
                  onTap: () => _showQuestionMenu(q),
                  child: Image.asset(AppAssets.dots,
                      width: 20, height: 20),
                ),
            ],
          ),

          const SizedBox(height: 10),

          // ── Bold question title ───────────────────────────────────────
          Text(q.question,
              style: context.textTheme.labelLarge?.copyWith(
                  fontWeight: FontWeight.bold, fontSize: 15)),
          const SizedBox(height: 4),

          // ── Description ───────────────────────────────────────────────
          Text(q.description,
              style: context.textTheme.bodySmall
                  ?.copyWith(color: Colors.grey[500])),

          const SizedBox(height: 12),

          // ── Like | Dislike | Answer ───────────────────────────────────
          Row(
            children: [
              // Like — shows per-question spinner while API in-flight
              isLiking
                  ? const SizedBox(
                  width: 22, height: 22,
                  child: CircularProgressIndicator(strokeWidth: 2))
                  : _actionBtn(
                assetIcon: isLiked
                    ? AppAssets.likeCount
                    : AppAssets.like,
                label: 'Like',
                color: isLiked ? scheme.primary : null,
                onTap: () => _toggleLike(q),
              ),
              const SizedBox(width: 20),
              // Dislike — local-only toggle (no API endpoint)
              _actionBtn(
                assetIcon: AppAssets.dislike,
                label: 'Dislike',
                color: isDisliked ? Colors.red : null,
                onTap: () => setState(() => isDisliked
                    ? _dislikedIds.remove(q.id)
                    : _dislikedIds.add(q.id)),
              ),
              const SizedBox(width: 20),
              _actionBtn(
                assetIcon: AppAssets.answer,
                label: 'Answer',
                onTap: () {
                  // TODO: navigate to answer screen, pass q.id + communityId + subCommunityId
                },
              ),
            ],
          ),

          const SizedBox(height: 8),

          // ── "X Answer  Y Like" right-aligned ─────────────────────────
          Align(
            alignment: Alignment.centerRight,
            child: Text(
              '${q.answerCount} Answer   ${q.likeCount} Like',
              style: context.textTheme.bodySmall
                  ?.copyWith(color: Colors.grey[600]),
            ),
          ),
        ],
      ),
    );
  }

  Widget _actionBtn({
    required String assetIcon,
    required String label,
    Color? color,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Image.asset(assetIcon, width: 22, height: 22, color: color),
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
        borderRadius: BorderRadius.circular(8)),
    child: Icon(Icons.person, color: Colors.grey[400], size: 30),
  );
}