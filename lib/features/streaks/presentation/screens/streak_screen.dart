// // // lib/features/streaks/presentation/screens/streak_screen.dart
// // //
// // // UI: exact match to production screenshot
// // //  • Flat blue AppBar (no rounded corners) + back arrow + "Streak Summary"
// // //  • White card: legend (colored squares) + donut chart (centre: count + 🔥 Streak)
// // //    + grey pill "🔥 Streak → Coin 🪙" + red ℹ️ info line
// // //  • Three white row cards: Networking | Quiz | Daily Activity
// // //    each: bold label left | grey rounded pill (count + 🔥) + → right
// // //  • Rule cards from streak_master API: grey-circle fire icon | bold title | desc | count pill
// //
// // import 'dart:math' as math;
// // import 'package:flutter/material.dart';
// // import 'package:flutter_riverpod/flutter_riverpod.dart';
// // import 'package:go_router/go_router.dart';
// // import 'package:upxgen/core/constants/assets.dart';
// // import 'package:upxgen/core/local/app_prefs.dart';
// // import 'package:upxgen/core/theme/app_theme.dart';
// // import 'package:upxgen/features/streaks/presentation/controller/strick_controller.dart';
// // import 'package:upxgen/features/streaks/presentation/controller/streak_controller.dart';
// //
// // class StreakScreen extends ConsumerStatefulWidget {
// //   const StreakScreen({super.key});
// //
// //   @override
// //   ConsumerState<StreakScreen> createState() => _StreakScreenState();
// // }
// //
// // class _StreakScreenState extends ConsumerState<StreakScreen> {
// //   bool _converting = false;
// //
// //   String get _token  => AppPrefs.instance.token;
// //   String get _key    => AppPrefs.instance.encryptionKey;
// //   String get _iv     => AppPrefs.instance.encryptionIv;
// //   String get _userId => AppPrefs.instance.userId;
// //
// //   @override
// //   void initState() {
// //     super.initState();
// //     WidgetsBinding.instance.addPostFrameCallback((_) => _fetch());
// //   }
// //
// //   Future<void> _fetch() async {
// //     await ref.read(strickControllerProvider.notifier).fetchStrickSummary(
// //       token:  _token,
// //       key:    _key,
// //       iv:     _iv,
// //       userId: _userId,
// //     );
// //   }
// //
// //   Future<void> _convertStreakToCoins(String totalStrickCount) async {
// //     if (_converting) return;
// //     setState(() => _converting = true);
// //     await ref.read(streakControllerProvider.notifier).convertStreakToCoins(
// //       token:       _token,
// //       key:         _key,
// //       iv:          _iv,
// //       userId:      _userId,
// //       streakValue: totalStrickCount,
// //     );
// //     setState(() => _converting = false);
// //     final result = ref.read(streakControllerProvider).valueOrNull;
// //     if (!mounted) return;
// //     ScaffoldMessenger.of(context).showSnackBar(
// //       SnackBar(content: Text(result?.message ?? 'Done')),
// //     );
// //     _fetch();
// //   }
// //
// //   @override
// //   Widget build(BuildContext context) {
// //     final scheme   = context.colorScheme;
// //     final state    = ref.watch(strickControllerProvider);
// //     final response = state.valueOrNull;
// //
// //     final strickData = response?.data.firstOrNull;
// //     final totalCount = response?.totalStrickCount ?? '0';
// //     final masters    = response?.streakMaster ?? [];
// //     final totalInt   = int.tryParse(totalCount) ?? 0;
// //
// //     final networkingCount = int.tryParse(strickData?.networking.count    ?? '0') ?? 0;
// //     final quizCount       = int.tryParse(strickData?.quiz.count          ?? '0') ?? 0;
// //     final dailyCount      = int.tryParse(strickData?.dailyActivity.count ?? '0') ?? 0;
// //
// //     // Donut percentages — normalised to 0..1
// //     final netPct  = double.tryParse(strickData?.networking.percentage    ?? '0') ?? 0;
// //     final quizPct = double.tryParse(strickData?.quiz.percentage          ?? '0') ?? 0;
// //     final dayPct  = double.tryParse(strickData?.dailyActivity.percentage ?? '0') ?? 0;
// //     final sum = netPct + quizPct + dayPct;
// //     final double nS = sum > 0 ? netPct  / sum : 0.15;
// //     final double qS = sum > 0 ? quizPct / sum : 0.75;
// //     final double dS = sum > 0 ? dayPct  / sum : 0.10;
// //
// //     return Scaffold(
// //       backgroundColor: const Color(0xFFF2F4F8),
// //       body: Column(
// //         children: [
// //
// //           // ══════════════════════════════════════════════════════════════════
// //           // APP BAR — flat blue rectangle (matches screenshot exactly)
// //           // ══════════════════════════════════════════════════════════════════
// //           Container(
// //             color: scheme.primary,
// //             padding: EdgeInsets.only(
// //               top:    MediaQuery.of(context).padding.top + 12,
// //               bottom: 16,
// //               left:   4,
// //               right:  16,
// //             ),
// //             child: Row(
// //               children: [
// //                 IconButton(
// //                   onPressed: () => context.pop(),
// //                   icon: Icon(Icons.arrow_back, color: scheme.onPrimary, size: 24),
// //                   padding: EdgeInsets.zero,
// //                   constraints: const BoxConstraints(),
// //                 ),
// //                 const SizedBox(width: 6),
// //                 Text(
// //                   'Streak Summary',
// //                   style: context.textTheme.titleLarge?.copyWith(
// //                     color:      scheme.onPrimary,
// //                     fontWeight: FontWeight.bold,
// //                     fontSize:   20,
// //                   ),
// //                 ),
// //               ],
// //             ),
// //           ),
// //
// //           // ══════════════════════════════════════════════════════════════════
// //           // SCROLLABLE BODY
// //           // ══════════════════════════════════════════════════════════════════
// //           Expanded(
// //             child: state.isLoading
// //                 ? const Center(child: CircularProgressIndicator())
// //                 : state.hasError
// //                 ? Center(
// //               child: Column(
// //                 mainAxisSize: MainAxisSize.min,
// //                 children: [
// //                   const Text('Failed to load streaks'),
// //                   const SizedBox(height: 12),
// //                   ElevatedButton.icon(
// //                     onPressed: _fetch,
// //                     icon: const Icon(Icons.refresh),
// //                     label: const Text('Retry'),
// //                   ),
// //                 ],
// //               ),
// //             )
// //                 : RefreshIndicator(
// //               onRefresh: _fetch,
// //               child: SingleChildScrollView(
// //                 physics: const BouncingScrollPhysics(),
// //                 padding: const EdgeInsets.symmetric(
// //                     horizontal: 16, vertical: 20),
// //                 child: Column(
// //                   crossAxisAlignment: CrossAxisAlignment.stretch,
// //                   children: [
// //
// //                     // ── DONUT CHART CARD ─────────────────────────
// //                     _whiteCard(
// //                       padding: const EdgeInsets.fromLTRB(20, 20, 20, 20),
// //                       child: Column(
// //                         crossAxisAlignment: CrossAxisAlignment.start,
// //                         children: [
// //
// //                           // Legend — colored squares
// //                           _legendItem(Colors.red,               'Networking'),
// //                           const SizedBox(height: 8),
// //                           _legendItem(const Color(0xFF2979FF),  'Quiz'),
// //                           const SizedBox(height: 8),
// //                           _legendItem(const Color(0xFF00BFA5),  'Daily Activity'),
// //
// //                           const SizedBox(height: 20),
// //
// //                           // Donut chart centred
// //                           Center(
// //                             child: SizedBox(
// //                               width: 220, height: 220,
// //                               child: Stack(
// //                                 alignment: Alignment.center,
// //                                 children: [
// //                                   CustomPaint(
// //                                     size: const Size(220, 220),
// //                                     painter: _DonutPainter(sections: [
// //                                       _DonutSection(Colors.red,              nS),
// //                                       _DonutSection(const Color(0xFF2979FF), qS),
// //                                       _DonutSection(const Color(0xFF00BFA5), dS),
// //                                     ]),
// //                                   ),
// //                                   // Centre: count + fire + "Streak"
// //                                   Column(
// //                                     mainAxisSize: MainAxisSize.min,
// //                                     children: [
// //                                       Text(
// //                                         '$totalInt',
// //                                         style: const TextStyle(
// //                                           fontSize:   32,
// //                                           fontWeight: FontWeight.bold,
// //                                           color:      Colors.black87,
// //                                           height:     1.1,
// //                                         ),
// //                                       ),
// //                                       Row(
// //                                         mainAxisSize: MainAxisSize.min,
// //                                         children: [
// //                                           Image.asset(AppAssets.fire,
// //                                               width: 20, height: 20),
// //                                           const SizedBox(width: 4),
// //                                           const Text(
// //                                             'Streak',
// //                                             style: TextStyle(
// //                                               fontSize: 15,
// //                                               color:    Colors.black54,
// //                                             ),
// //                                           ),
// //                                         ],
// //                                       ),
// //                                     ],
// //                                   ),
// //                                 ],
// //                               ),
// //                             ),
// //                           ),
// //
// //                           const SizedBox(height: 24),
// //
// //                           // ── Streak → Coin pill ───────────────────
// //                           Center(
// //                             child: GestureDetector(
// //                               onTap: () => _convertStreakToCoins(totalCount),
// //                               child: Container(
// //                                 padding: const EdgeInsets.symmetric(
// //                                     horizontal: 20, vertical: 10),
// //                                 decoration: BoxDecoration(
// //                                   color: const Color(0xFFEEEEEE),
// //                                   borderRadius: BorderRadius.circular(30),
// //                                 ),
// //                                 child: _converting
// //                                     ? const SizedBox(
// //                                     width: 22, height: 22,
// //                                     child: CircularProgressIndicator(strokeWidth: 2))
// //                                     : Row(
// //                                   mainAxisSize: MainAxisSize.min,
// //                                   children: [
// //                                     Image.asset(AppAssets.fire,
// //                                         width: 20, height: 20),
// //                                     const SizedBox(width: 6),
// //                                     const Text(
// //                                       'Streak',
// //                                       style: TextStyle(
// //                                         fontSize:   15,
// //                                         fontWeight: FontWeight.w500,
// //                                         color:      Colors.black87,
// //                                       ),
// //                                     ),
// //                                     const SizedBox(width: 10),
// //                                     const Icon(Icons.arrow_forward,
// //                                         size: 18, color: Colors.black54),
// //                                     const SizedBox(width: 10),
// //                                     const Text(
// //                                       'Coin',
// //                                       style: TextStyle(
// //                                         fontSize:   15,
// //                                         fontWeight: FontWeight.w500,
// //                                         color:      Colors.black87,
// //                                       ),
// //                                     ),
// //                                     const SizedBox(width: 6),
// //                                     Image.asset(AppAssets.coin,
// //                                         width: 22, height: 22),
// //                                   ],
// //                                 ),
// //                               ),
// //                             ),
// //                           ),
// //
// //                           const SizedBox(height: 16),
// //
// //                           // ── Info row ─────────────────────────────
// //                           Row(
// //                             crossAxisAlignment: CrossAxisAlignment.start,
// //                             children: [
// //                               Container(
// //                                 width: 20, height: 20,
// //                                 decoration: const BoxDecoration(
// //                                   color: Colors.red,
// //                                   shape: BoxShape.circle,
// //                                 ),
// //                                 child: const Icon(Icons.info,
// //                                     color: Colors.white, size: 14),
// //                               ),
// //                               const SizedBox(width: 8),
// //                               const Expanded(
// //                                 child: Text(
// //                                   'Earn 50 coins by converting a minimum 7 streak.',
// //                                   style: TextStyle(
// //                                     color:    Colors.black87,
// //                                     fontSize: 13,
// //                                     height:   1.4,
// //                                   ),
// //                                 ),
// //                               ),
// //                             ],
// //                           ),
// //                         ],
// //                       ),
// //                     ),
// //
// //                     const SizedBox(height: 16),
// //
// //                     // ── STREAK ROWS ───────────────────────────────
// //                     _streakRow('Networking',    networkingCount),
// //                     const SizedBox(height: 10),
// //                     _streakRow('Quiz',          quizCount),
// //                     const SizedBox(height: 10),
// //                     _streakRow('Daily Activity', dailyCount),
// //
// //                     const SizedBox(height: 16),
// //
// //                     // ── RULE CARDS from API ───────────────────────
// //                     if (masters.isNotEmpty)
// //                       ...masters.asMap().entries.map((e) {
// //                         final m = e.value;
// //                         return Padding(
// //                           padding: EdgeInsets.only(
// //                               bottom: e.key < masters.length - 1 ? 10 : 0),
// //                           child: _ruleCard(
// //                             title: m.taskName    ?? '',
// //                             desc:  m.description ?? '',
// //                             count: int.tryParse(m.strickValue ?? '1') ?? 1,
// //                           ),
// //                         );
// //                       })
// //                     else ...[
// //                       _ruleCard(
// //                         title: 'Daily full Quiz attempt 1 Streak a day'
// //                             '(even if answers are incorrect)',
// //                         desc: 'Strick awarded for completing the full quiz of '
// //                             'the day. User must attempt all questions. Streak '
// //                             'increases only if completed daily.',
// //                         count: 1,
// //                       ),
// //                       const SizedBox(height: 10),
// //                       _ruleCard(
// //                         title: 'And 3=> answers is correct (for any )',
// //                         desc: 'Bonus strick awarded if user answers at least '
// //                             '3 questions correctly in a quiz attempt.',
// //                         count: 1,
// //                       ),
// //                       const SizedBox(height: 10),
// //                       _ruleCard(
// //                         title: '5 connects(Both side accecpt)',
// //                         desc: 'Strick awarded after completing 5 mutual '
// //                             'connections (both users must accept the connection '
// //                             'request).',
// //                         count: 1,
// //                       ),
// //                     ],
// //
// //                     const SizedBox(height: 24),
// //                   ],
// //                 ),
// //               ),
// //             ),
// //           ),
// //         ],
// //       ),
// //     );
// //   }
// //
// //   // ── Legend item — colored square + label ────────────────────────────────
// //   Widget _legendItem(Color color, String label) {
// //     return Row(
// //       mainAxisSize: MainAxisSize.min,
// //       children: [
// //         Container(
// //           width: 16, height: 16,
// //           decoration: BoxDecoration(
// //             color: color,
// //             borderRadius: BorderRadius.circular(3),
// //           ),
// //         ),
// //         const SizedBox(width: 10),
// //         Text(
// //           label,
// //           style: const TextStyle(
// //             fontSize: 14,
// //             color:    Colors.black87,
// //           ),
// //         ),
// //       ],
// //     );
// //   }
// //
// //   // ── Streak row — bold label + grey pill + arrow ─────────────────────────
// //   Widget _streakRow(String label, int count) {
// //     return _whiteCard(
// //       padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
// //       child: Row(
// //         children: [
// //           Text(
// //             label,
// //             style: const TextStyle(
// //               fontWeight: FontWeight.bold,
// //               fontSize:   16,
// //               color:      Colors.black87,
// //             ),
// //           ),
// //           const Spacer(),
// //           // Grey pill: count + fire icon
// //           Container(
// //             padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
// //             decoration: BoxDecoration(
// //               color:        const Color(0xFFEEEEEE),
// //               borderRadius: BorderRadius.circular(20),
// //             ),
// //             child: Row(
// //               mainAxisSize: MainAxisSize.min,
// //               children: [
// //                 Text(
// //                   '$count',
// //                   style: const TextStyle(
// //                     fontWeight: FontWeight.bold,
// //                     fontSize:   14,
// //                     color:      Colors.black87,
// //                   ),
// //                 ),
// //                 const SizedBox(width: 5),
// //                 Image.asset(AppAssets.fire, width: 18, height: 18),
// //               ],
// //             ),
// //           ),
// //           const SizedBox(width: 12),
// //           const Icon(Icons.arrow_forward, size: 20, color: Colors.black54),
// //         ],
// //       ),
// //     );
// //   }
// //
// //   // ── Rule card — circle-fire icon | title + desc | count pill ───────────
// //   Widget _ruleCard({
// //     required String title,
// //     required String desc,
// //     required int    count,
// //   }) {
// //     return _whiteCard(
// //       padding: const EdgeInsets.all(16),
// //       child: Row(
// //         crossAxisAlignment: CrossAxisAlignment.start,
// //         children: [
// //           // Grey circle with fire icon
// //           Container(
// //             width: 52, height: 52,
// //             decoration: const BoxDecoration(
// //               color: Color(0xFFEEEEEE),
// //               shape: BoxShape.circle,
// //             ),
// //             padding: const EdgeInsets.all(12),
// //             child: Image.asset(AppAssets.fire),
// //           ),
// //           const SizedBox(width: 14),
// //
// //           // Title + desc
// //           Expanded(
// //             child: Column(
// //               crossAxisAlignment: CrossAxisAlignment.start,
// //               children: [
// //                 Text(
// //                   title,
// //                   style: const TextStyle(
// //                     fontWeight: FontWeight.bold,
// //                     fontSize:   14,
// //                     color:      Colors.black87,
// //                     height:     1.3,
// //                   ),
// //                 ),
// //                 const SizedBox(height: 6),
// //                 Text(
// //                   desc,
// //                   style: TextStyle(
// //                     fontSize: 13,
// //                     color:    Colors.grey[600],
// //                     height:   1.4,
// //                   ),
// //                 ),
// //               ],
// //             ),
// //           ),
// //           const SizedBox(width: 10),
// //
// //           // Count pill — top-right aligned
// //           Container(
// //             padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
// //             decoration: BoxDecoration(
// //               color:        const Color(0xFFEEEEEE),
// //               borderRadius: BorderRadius.circular(20),
// //             ),
// //             child: Row(
// //               mainAxisSize: MainAxisSize.min,
// //               children: [
// //                 Text(
// //                   '$count',
// //                   style: const TextStyle(
// //                     fontWeight: FontWeight.bold,
// //                     fontSize:   13,
// //                     color:      Colors.black87,
// //                   ),
// //                 ),
// //                 const SizedBox(width: 4),
// //                 Image.asset(AppAssets.fire, width: 16, height: 16),
// //               ],
// //             ),
// //           ),
// //         ],
// //       ),
// //     );
// //   }
// //
// //   // ── Shared white card shell ─────────────────────────────────────────────
// //   Widget _whiteCard({required Widget child, EdgeInsetsGeometry? padding}) {
// //     return Container(
// //       width:   double.infinity,
// //       padding: padding ?? const EdgeInsets.all(16),
// //       decoration: BoxDecoration(
// //         color:        Colors.white,
// //         borderRadius: BorderRadius.circular(14),
// //         boxShadow: [
// //           BoxShadow(
// //             color:      Colors.black.withOpacity(0.07),
// //             blurRadius: 8,
// //             offset:     const Offset(0, 2),
// //           ),
// //         ],
// //       ),
// //       child: child,
// //     );
// //   }
// // }
// //
// // // ═════════════════════════════════════════════
// // // DONUT CHART PAINTER
// // // ═════════════════════════════════════════════
// //
// // class _DonutSection {
// //   final Color  color;
// //   final double value; // 0.0–1.0
// //   const _DonutSection(this.color, this.value);
// // }
// //
// // class _DonutPainter extends CustomPainter {
// //   final List<_DonutSection> sections;
// //   const _DonutPainter({required this.sections});
// //
// //   @override
// //   void paint(Canvas canvas, Size size) {
// //     final rect   = Rect.fromLTWH(22, 22, size.width - 44, size.height - 44);
// //     const stroke = 36.0;
// //     const gap    = 0.015;
// //
// //     double start = -math.pi / 2;
// //
// //     for (final s in sections) {
// //       final sweep = 2 * math.pi * s.value - gap;
// //       canvas.drawArc(
// //         rect, start, sweep, false,
// //         Paint()
// //           ..color       = s.color
// //           ..strokeWidth = stroke
// //           ..style       = PaintingStyle.stroke
// //           ..strokeCap   = StrokeCap.butt,
// //       );
// //       start += sweep + gap;
// //     }
// //   }
// //
// //   @override
// //   bool shouldRepaint(covariant CustomPainter _) => false;
// // }
//
//
// // lib/features/streaks/presentation/screens/streak_screen.dart
// //
// // UI: exact match to production screenshot
// //  • Flat blue AppBar (no rounded corners) + back arrow + "Streak Summary"
// //  • White card: legend (colored squares) + donut chart (centre: count + 🔥 Streak)
// //    + grey pill "🔥 Streak → Coin 🪙" + red ℹ️ info line
// //  • Three white row cards: Networking | Quiz | Daily Activity
// //    each: bold label left | grey rounded pill (count + 🔥) + → right
// //  • Rule cards from streak_master API: grey-circle fire icon | bold title | desc | count pill
//
// import 'dart:math' as math;
//
// import 'package:flutter/material.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:go_router/go_router.dart';
// import 'package:upxgen/core/constants/assets.dart';
// import 'package:upxgen/core/encryption/AES_util.dart';
// import 'package:upxgen/core/local/app_prefs.dart';
// import 'package:upxgen/core/theme/app_theme.dart';
// import 'package:upxgen/features/streaks/presentation/controller/strick_controller.dart';
// import 'package:upxgen/features/streaks/presentation/controller/streak_controller.dart';
//
// class StreakScreen extends ConsumerStatefulWidget {
//   const StreakScreen({super.key});
//
//   @override
//   ConsumerState<StreakScreen> createState() => _StreakScreenState();
// }
//
// class _StreakScreenState extends ConsumerState<StreakScreen> {
//   bool _converting = false;
//
//   String get _token  => AppPrefs.instance.token;
//   String get _key    => AppPrefs.instance.encryptionKey;
//   String get _iv     => AppPrefs.instance.encryptionIv;
//
//   // userId is stored encrypted — must decrypt before sending to API
//   // (same pattern as home_screen.dart _userId getter)
//   String get _userId {
//     final raw = AppPrefs.instance.userId;
//     if (raw.isEmpty) return '';
//     try {
//       return AESUtil.decrypt(
//         base64Encrypted: raw,
//         base64Key:       _key,
//         base64Iv:        _iv,
//       );
//     } catch (_) {
//       return raw; // already plain (dev/test accounts)
//     }
//   }
//
//   @override
//   void initState() {
//     super.initState();
//     WidgetsBinding.instance.addPostFrameCallback((_) => _fetch());
//   }
//
//   Future<void> _fetch() async {
//     await ref.read(strickControllerProvider.notifier).fetchStrickSummary(
//       token:  _token,
//       key:    _key,
//       iv:     _iv,
//       userId: _userId,
//     );
//   }
//
//   Future<void> _convertStreakToCoins(String totalStrickCount) async {
//     if (_converting) return;
//     setState(() => _converting = true);
//     await ref.read(streakControllerProvider.notifier).convertStreakToCoins(
//       token:       _token,
//       key:         _key,
//       iv:          _iv,
//       userId:      _userId,
//       streakValue: totalStrickCount,
//     );
//     setState(() => _converting = false);
//     final result = ref.read(streakControllerProvider).valueOrNull;
//     if (!mounted) return;
//     ScaffoldMessenger.of(context).showSnackBar(
//       SnackBar(content: Text(result?.message ?? 'Done')),
//     );
//     _fetch();
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     final scheme   = context.colorScheme;
//     final state    = ref.watch(strickControllerProvider);
//     final response = state.valueOrNull;
//
//     final strickData = response?.data.firstOrNull;
//     final totalCount = response?.totalStrickCount ?? '0';
//     final masters    = response?.streakMaster ?? [];
//     final totalInt   = int.tryParse(totalCount) ?? 0;
//
//     final networkingCount = int.tryParse(strickData?.networking.count    ?? '0') ?? 0;
//     final quizCount       = int.tryParse(strickData?.quiz.count          ?? '0') ?? 0;
//     final dailyCount      = int.tryParse(strickData?.dailyActivity.count ?? '0') ?? 0;
//
//     // Donut percentages — normalised to 0..1
//     final netPct  = double.tryParse(strickData?.networking.percentage    ?? '0') ?? 0;
//     final quizPct = double.tryParse(strickData?.quiz.percentage          ?? '0') ?? 0;
//     final dayPct  = double.tryParse(strickData?.dailyActivity.percentage ?? '0') ?? 0;
//     final sum = netPct + quizPct + dayPct;
//     final double nS = sum > 0 ? netPct  / sum : 0.15;
//     final double qS = sum > 0 ? quizPct / sum : 0.75;
//     final double dS = sum > 0 ? dayPct  / sum : 0.10;
//
//     return Scaffold(
//       backgroundColor: const Color(0xFFF2F4F8),
//       body: Column(
//         children: [
//
//           // ══════════════════════════════════════════════════════════════════
//           // APP BAR — flat blue rectangle (matches screenshot exactly)
//           // ══════════════════════════════════════════════════════════════════
//           Container(
//             color: scheme.primary,
//             padding: EdgeInsets.only(
//               top:    MediaQuery.of(context).padding.top + 12,
//               bottom: 16,
//               left:   4,
//               right:  16,
//             ),
//             child: Row(
//               children: [
//                 IconButton(
//                   onPressed: () => context.pop(),
//                   icon: Icon(Icons.arrow_back, color: scheme.onPrimary, size: 24),
//                   padding: EdgeInsets.zero,
//                   constraints: const BoxConstraints(),
//                 ),
//                 const SizedBox(width: 6),
//                 Text(
//                   'Streak Summary',
//                   style: context.textTheme.titleLarge?.copyWith(
//                     color:      scheme.onPrimary,
//                     fontWeight: FontWeight.bold,
//                     fontSize:   20,
//                   ),
//                 ),
//               ],
//             ),
//           ),
//
//           // ══════════════════════════════════════════════════════════════════
//           // SCROLLABLE BODY
//           // ══════════════════════════════════════════════════════════════════
//           Expanded(
//             child: state.isLoading
//                 ? const Center(child: CircularProgressIndicator())
//                 : state.hasError
//                 ? Center(
//               child: Column(
//                 mainAxisSize: MainAxisSize.min,
//                 children: [
//                   const Text('Failed to load streaks'),
//                   const SizedBox(height: 12),
//                   ElevatedButton.icon(
//                     onPressed: _fetch,
//                     icon: const Icon(Icons.refresh),
//                     label: const Text('Retry'),
//                   ),
//                 ],
//               ),
//             )
//                 : RefreshIndicator(
//               onRefresh: _fetch,
//               child: SingleChildScrollView(
//                 physics: const BouncingScrollPhysics(),
//                 padding: const EdgeInsets.symmetric(
//                     horizontal: 16, vertical: 20),
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.stretch,
//                   children: [
//
//                     // ── DONUT CHART CARD ─────────────────────────
//                     _whiteCard(
//                       padding: const EdgeInsets.fromLTRB(20, 20, 20, 20),
//                       child: Column(
//                         crossAxisAlignment: CrossAxisAlignment.start,
//                         children: [
//
//                           // Legend — colored squares
//                           _legendItem(Colors.red,               'Networking'),
//                           const SizedBox(height: 8),
//                           _legendItem(const Color(0xFF2979FF),  'Quiz'),
//                           const SizedBox(height: 8),
//                           _legendItem(const Color(0xFF00BFA5),  'Daily Activity'),
//
//                           const SizedBox(height: 20),
//
//                           // Donut chart centred
//                           Center(
//                             child: SizedBox(
//                               width: 220, height: 220,
//                               child: Stack(
//                                 alignment: Alignment.center,
//                                 children: [
//                                   CustomPaint(
//                                     size: const Size(220, 220),
//                                     painter: _DonutPainter(sections: [
//                                       _DonutSection(Colors.red,              nS),
//                                       _DonutSection(const Color(0xFF2979FF), qS),
//                                       _DonutSection(const Color(0xFF00BFA5), dS),
//                                     ]),
//                                   ),
//                                   // Centre: count + fire + "Streak"
//                                   Column(
//                                     mainAxisSize: MainAxisSize.min,
//                                     children: [
//                                       Text(
//                                         '$totalInt',
//                                         style: const TextStyle(
//                                           fontSize:   32,
//                                           fontWeight: FontWeight.bold,
//                                           color:      Colors.black87,
//                                           height:     1.1,
//                                         ),
//                                       ),
//                                       Row(
//                                         mainAxisSize: MainAxisSize.min,
//                                         children: [
//                                           Image.asset(AppAssets.fire,
//                                               width: 20, height: 20),
//                                           const SizedBox(width: 4),
//                                           const Text(
//                                             'Streak',
//                                             style: TextStyle(
//                                               fontSize: 15,
//                                               color:    Colors.black54,
//                                             ),
//                                           ),
//                                         ],
//                                       ),
//                                     ],
//                                   ),
//                                 ],
//                               ),
//                             ),
//                           ),
//
//                           const SizedBox(height: 24),
//
//                           // ── Streak → Coin pill ───────────────────
//                           Center(
//                             child: GestureDetector(
//                               onTap: () => _convertStreakToCoins(totalCount),
//                               child: Container(
//                                 padding: const EdgeInsets.symmetric(
//                                     horizontal: 20, vertical: 10),
//                                 decoration: BoxDecoration(
//                                   color: const Color(0xFFEEEEEE),
//                                   borderRadius: BorderRadius.circular(30),
//                                 ),
//                                 child: _converting
//                                     ? const SizedBox(
//                                     width: 22, height: 22,
//                                     child: CircularProgressIndicator(strokeWidth: 2))
//                                     : Row(
//                                   mainAxisSize: MainAxisSize.min,
//                                   children: [
//                                     Image.asset(AppAssets.fire,
//                                         width: 20, height: 20),
//                                     const SizedBox(width: 6),
//                                     const Text(
//                                       'Streak',
//                                       style: TextStyle(
//                                         fontSize:   15,
//                                         fontWeight: FontWeight.w500,
//                                         color:      Colors.black87,
//                                       ),
//                                     ),
//                                     const SizedBox(width: 10),
//                                     const Icon(Icons.arrow_forward,
//                                         size: 18, color: Colors.black54),
//                                     const SizedBox(width: 10),
//                                     const Text(
//                                       'Coin',
//                                       style: TextStyle(
//                                         fontSize:   15,
//                                         fontWeight: FontWeight.w500,
//                                         color:      Colors.black87,
//                                       ),
//                                     ),
//                                     const SizedBox(width: 6),
//                                     Image.asset(AppAssets.coin,
//                                         width: 22, height: 22),
//                                   ],
//                                 ),
//                               ),
//                             ),
//                           ),
//
//                           const SizedBox(height: 16),
//
//                           // ── Info row ─────────────────────────────
//                           Row(
//                             crossAxisAlignment: CrossAxisAlignment.start,
//                             children: [
//                               Container(
//                                 width: 20, height: 20,
//                                 decoration: const BoxDecoration(
//                                   color: Colors.red,
//                                   shape: BoxShape.circle,
//                                 ),
//                                 child: const Icon(Icons.info,
//                                     color: Colors.white, size: 14),
//                               ),
//                               const SizedBox(width: 8),
//                               const Expanded(
//                                 child: Text(
//                                   'Earn 50 coins by converting a minimum 7 streak.',
//                                   style: TextStyle(
//                                     color:    Colors.black87,
//                                     fontSize: 13,
//                                     height:   1.4,
//                                   ),
//                                 ),
//                               ),
//                             ],
//                           ),
//                         ],
//                       ),
//                     ),
//
//                     const SizedBox(height: 16),
//
//                     // ── STREAK ROWS ───────────────────────────────
//                     _streakRow('Networking',    networkingCount),
//                     const SizedBox(height: 10),
//                     _streakRow('Quiz',          quizCount),
//                     const SizedBox(height: 10),
//                     _streakRow('Daily Activity', dailyCount),
//
//                     const SizedBox(height: 16),
//
//                     // ── RULE CARDS from API ───────────────────────
//                     if (masters.isNotEmpty)
//                       ...masters.asMap().entries.map((e) {
//                         final m = e.value;
//                         return Padding(
//                           padding: EdgeInsets.only(
//                               bottom: e.key < masters.length - 1 ? 10 : 0),
//                           child: _ruleCard(
//                             title: m.taskName    ?? '',
//                             desc:  m.description ?? '',
//                             count: int.tryParse(m.strickValue ?? '1') ?? 1,
//                           ),
//                         );
//                       })
//                     else ...[
//                       _ruleCard(
//                         title: 'Daily full Quiz attempt 1 Streak a day'
//                             '(even if answers are incorrect)',
//                         desc: 'Strick awarded for completing the full quiz of '
//                             'the day. User must attempt all questions. Streak '
//                             'increases only if completed daily.',
//                         count: 1,
//                       ),
//                       const SizedBox(height: 10),
//                       _ruleCard(
//                         title: 'And 3=> answers is correct (for any )',
//                         desc: 'Bonus strick awarded if user answers at least '
//                             '3 questions correctly in a quiz attempt.',
//                         count: 1,
//                       ),
//                       const SizedBox(height: 10),
//                       _ruleCard(
//                         title: '5 connects(Both side accecpt)',
//                         desc: 'Strick awarded after completing 5 mutual '
//                             'connections (both users must accept the connection '
//                             'request).',
//                         count: 1,
//                       ),
//                     ],
//
//                     const SizedBox(height: 24),
//                   ],
//                 ),
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
//
//   // ── Legend item — colored square + label ────────────────────────────────
//   Widget _legendItem(Color color, String label) {
//     return Row(
//       mainAxisSize: MainAxisSize.min,
//       children: [
//         Container(
//           width: 16, height: 16,
//           decoration: BoxDecoration(
//             color: color,
//             borderRadius: BorderRadius.circular(3),
//           ),
//         ),
//         const SizedBox(width: 10),
//         Text(
//           label,
//           style: const TextStyle(
//             fontSize: 14,
//             color:    Colors.black87,
//           ),
//         ),
//       ],
//     );
//   }
//
//   // ── Streak row — bold label + grey pill + arrow ─────────────────────────
//   Widget _streakRow(String label, int count) {
//     return _whiteCard(
//       padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
//       child: Row(
//         children: [
//           Text(
//             label,
//             style: const TextStyle(
//               fontWeight: FontWeight.bold,
//               fontSize:   16,
//               color:      Colors.black87,
//             ),
//           ),
//           const Spacer(),
//           // Grey pill: count + fire icon
//           Container(
//             padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
//             decoration: BoxDecoration(
//               color:        const Color(0xFFEEEEEE),
//               borderRadius: BorderRadius.circular(20),
//             ),
//             child: Row(
//               mainAxisSize: MainAxisSize.min,
//               children: [
//                 Text(
//                   '$count',
//                   style: const TextStyle(
//                     fontWeight: FontWeight.bold,
//                     fontSize:   14,
//                     color:      Colors.black87,
//                   ),
//                 ),
//                 const SizedBox(width: 5),
//                 Image.asset(AppAssets.fire, width: 18, height: 18),
//               ],
//             ),
//           ),
//           const SizedBox(width: 12),
//           const Icon(Icons.arrow_forward, size: 20, color: Colors.black54),
//         ],
//       ),
//     );
//   }
//
//   // ── Rule card — circle-fire icon | title + desc | count pill ───────────
//   Widget _ruleCard({
//     required String title,
//     required String desc,
//     required int    count,
//   }) {
//     return _whiteCard(
//       padding: const EdgeInsets.all(16),
//       child: Row(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           // Grey circle with fire icon
//           Container(
//             width: 52, height: 52,
//             decoration: const BoxDecoration(
//               color: Color(0xFFEEEEEE),
//               shape: BoxShape.circle,
//             ),
//             padding: const EdgeInsets.all(12),
//             child: Image.asset(AppAssets.fire),
//           ),
//           const SizedBox(width: 14),
//
//           // Title + desc
//           Expanded(
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Text(
//                   title,
//                   style: const TextStyle(
//                     fontWeight: FontWeight.bold,
//                     fontSize:   14,
//                     color:      Colors.black87,
//                     height:     1.3,
//                   ),
//                 ),
//                 const SizedBox(height: 6),
//                 Text(
//                   desc,
//                   style: TextStyle(
//                     fontSize: 13,
//                     color:    Colors.grey[600],
//                     height:   1.4,
//                   ),
//                 ),
//               ],
//             ),
//           ),
//           const SizedBox(width: 10),
//
//           // Count pill — top-right aligned
//           Container(
//             padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
//             decoration: BoxDecoration(
//               color:        const Color(0xFFEEEEEE),
//               borderRadius: BorderRadius.circular(20),
//             ),
//             child: Row(
//               mainAxisSize: MainAxisSize.min,
//               children: [
//                 Text(
//                   '$count',
//                   style: const TextStyle(
//                     fontWeight: FontWeight.bold,
//                     fontSize:   13,
//                     color:      Colors.black87,
//                   ),
//                 ),
//                 const SizedBox(width: 4),
//                 Image.asset(AppAssets.fire, width: 16, height: 16),
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }
//
//   // ── Shared white card shell ─────────────────────────────────────────────
//   Widget _whiteCard({required Widget child, EdgeInsetsGeometry? padding}) {
//     return Container(
//       width:   double.infinity,
//       padding: padding ?? const EdgeInsets.all(16),
//       decoration: BoxDecoration(
//         color:        Colors.white,
//         borderRadius: BorderRadius.circular(14),
//         boxShadow: [
//           BoxShadow(
//             color:      Colors.black.withOpacity(0.07),
//             blurRadius: 8,
//             offset:     const Offset(0, 2),
//           ),
//         ],
//       ),
//       child: child,
//     );
//   }
// }
//
// // ═════════════════════════════════════════════
// // DONUT CHART PAINTER
// // ═════════════════════════════════════════════
//
// class _DonutSection {
//   final Color  color;
//   final double value; // 0.0–1.0
//   const _DonutSection(this.color, this.value);
// }
//
// class _DonutPainter extends CustomPainter {
//   final List<_DonutSection> sections;
//   const _DonutPainter({required this.sections});
//
//   @override
//   void paint(Canvas canvas, Size size) {
//     final rect   = Rect.fromLTWH(22, 22, size.width - 44, size.height - 44);
//     const stroke = 36.0;
//     const gap    = 0.015;
//
//     double start = -math.pi / 2;
//
//     for (final s in sections) {
//       final sweep = 2 * math.pi * s.value - gap;
//       canvas.drawArc(
//         rect, start, sweep, false,
//         Paint()
//           ..color       = s.color
//           ..strokeWidth = stroke
//           ..style       = PaintingStyle.stroke
//           ..strokeCap   = StrokeCap.butt,
//       );
//       start += sweep + gap;
//     }
//   }
//
//   @override
//   bool shouldRepaint(covariant CustomPainter _) => false;
// }

// lib/features/streaks/presentation/screens/streak_screen.dart
//
// UI: exact match to production screenshot
//  • Flat blue AppBar (no rounded corners) + back arrow + "Streak Summary"
//  • White card: legend (colored squares) + donut chart (centre: count + 🔥 Streak)
//    + grey pill "🔥 Streak → Coin 🪙" + red ℹ️ info line
//  • Three white row cards: Networking | Quiz | Daily Activity
//    each: bold label left | grey rounded pill (count + 🔥) + → right
//  • Rule cards from streak_master API: grey-circle fire icon | bold title | desc | count pill

import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:upxgen/core/constants/assets.dart';
import 'package:upxgen/core/encryption/AES_util.dart';
import 'package:upxgen/core/local/app_prefs.dart';
import 'package:upxgen/core/theme/app_theme.dart';

import 'package:upxgen/features/streaks/presentation/controller/strick_controller.dart';
import 'package:upxgen/features/streaks/presentation/controller/streak_controller.dart';

class StreakScreen extends ConsumerStatefulWidget {
  const StreakScreen({super.key});

  @override
  ConsumerState<StreakScreen> createState() => _StreakScreenState();
}

class _StreakScreenState extends ConsumerState<StreakScreen> {
  bool _converting = false;

  String get _token  => AppPrefs.instance.token;
  String get _key    => AppPrefs.instance.encryptionKey;
  String get _iv     => AppPrefs.instance.encryptionIv;

  // userId is stored encrypted — must decrypt before sending to API
  // (same pattern as home_screen.dart _userId getter)
  String get _userId {
    final raw = AppPrefs.instance.userId;
    if (raw.isEmpty) return '';
    try {
      return AESUtil.decrypt(
        base64Encrypted: raw,
        base64Key:       _key,
        base64Iv:        _iv,
      );
    } catch (_) {
      return raw; // already plain (dev/test accounts)
    }
  }

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => _fetch());
  }

  Future<void> _fetch() async {
    await ref.read(strickControllerProvider.notifier).fetchStrickSummary(
      token:  _token,
      key:    _key,
      iv:     _iv,
      userId: _userId,
    );
  }

  Future<void> _convertStreakToCoins(String totalStrickCount) async {
    if (_converting) return;
    setState(() => _converting = true);
    await ref.read(streakControllerProvider.notifier).convertStreakToCoins(
      token:       _token,
      key:         _key,
      iv:          _iv,
      userId:      _userId,
      streakValue: totalStrickCount,
    );
    setState(() => _converting = false);
    final result = ref.read(streakControllerProvider).valueOrNull;
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(result?.message ?? 'Done')),
    );
    _fetch();
  }

  @override
  Widget build(BuildContext context) {
    final scheme   = context.colorScheme;
    final state    = ref.watch(strickControllerProvider);
    final response = state.valueOrNull;

    final strickData = response?.data.firstOrNull;
    final totalCount = response?.totalStrickCount ?? '0';
    final masters    = response?.streakMaster ?? [];
    final totalInt   = int.tryParse(totalCount) ?? 0;

    final networkingCount = int.tryParse(strickData?.networking.count    ?? '0') ?? 0;
    final quizCount       = int.tryParse(strickData?.quiz.count          ?? '0') ?? 0;
    final dailyCount      = int.tryParse(strickData?.dailyActivity.count ?? '0') ?? 0;

    // Donut percentages — normalised to 0..1
    final netPct  = double.tryParse(strickData?.networking.percentage    ?? '0') ?? 0;
    final quizPct = double.tryParse(strickData?.quiz.percentage          ?? '0') ?? 0;
    final dayPct  = double.tryParse(strickData?.dailyActivity.percentage ?? '0') ?? 0;
    final sum = netPct + quizPct + dayPct;
    final double nS = sum > 0 ? netPct  / sum : 0.15;
    final double qS = sum > 0 ? quizPct / sum : 0.75;
    final double dS = sum > 0 ? dayPct  / sum : 0.10;

    return Scaffold(
      backgroundColor: const Color(0xFFF2F4F8),
      body: Column(
        children: [

          // ══════════════════════════════════════════════════════════════════
          // APP BAR — flat blue rectangle (matches screenshot exactly)
          // ══════════════════════════════════════════════════════════════════
          Container(
            color: scheme.primary,
            padding: EdgeInsets.only(
              top:    MediaQuery.of(context).padding.top + 12,
              bottom: 16,
              left:   4,
              right:  16,
            ),
            child: Row(
              children: [
                IconButton(
                  onPressed: () => context.pop(),
                  icon: Icon(Icons.arrow_back, color: scheme.onPrimary, size: 24),
                  padding: EdgeInsets.zero,
                  constraints: const BoxConstraints(),
                ),
                const SizedBox(width: 6),
                Text(
                  'Streak Summary',
                  style: context.textTheme.titleLarge?.copyWith(
                    color:      scheme.onPrimary,
                    fontWeight: FontWeight.bold,
                    fontSize:   20,
                  ),
                ),
              ],
            ),
          ),

          // ══════════════════════════════════════════════════════════════════
          // SCROLLABLE BODY
          // ══════════════════════════════════════════════════════════════════
          Expanded(
            child: state.isLoading
                ? const Center(child: CircularProgressIndicator())
                : state.hasError
                ? Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Text('Failed to load streaks'),
                  const SizedBox(height: 12),
                  ElevatedButton.icon(
                    onPressed: _fetch,
                    icon: const Icon(Icons.refresh),
                    label: const Text('Retry'),
                  ),
                ],
              ),
            )
                : RefreshIndicator(
              onRefresh: _fetch,
              child: SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
                padding: const EdgeInsets.symmetric(
                    horizontal: 16, vertical: 20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [

                    // ── DONUT CHART CARD ─────────────────────────
                    _whiteCard(
                      padding: const EdgeInsets.fromLTRB(20, 20, 20, 20),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [

                          // Legend — colored squares
                          _legendItem(Colors.red,               'Networking'),
                          const SizedBox(height: 8),
                          _legendItem(const Color(0xFF2979FF),  'Quiz'),
                          const SizedBox(height: 8),
                          _legendItem(const Color(0xFF00BFA5),  'Daily Activity'),

                          const SizedBox(height: 20),

                          // Donut chart centred
                          Center(
                            child: SizedBox(
                              width: 220, height: 220,
                              child: Stack(
                                alignment: Alignment.center,
                                children: [
                                  CustomPaint(
                                    size: const Size(220, 220),
                                    painter: _DonutPainter(sections: [
                                      _DonutSection(Colors.red,              nS),
                                      _DonutSection(const Color(0xFF2979FF), qS),
                                      _DonutSection(const Color(0xFF00BFA5), dS),
                                    ]),
                                  ),
                                  // Centre: count + fire + "Streak"
                                  Column(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Text(
                                        '$totalInt',
                                        style: const TextStyle(
                                          fontSize:   32,
                                          fontWeight: FontWeight.bold,
                                          color:      Colors.black87,
                                          height:     1.1,
                                        ),
                                      ),
                                      Row(
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          Image.asset(AppAssets.fire,
                                              width: 20, height: 20),
                                          const SizedBox(width: 4),
                                          const Text(
                                            'Streak',
                                            style: TextStyle(
                                              fontSize: 15,
                                              color:    Colors.black54,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ),

                          const SizedBox(height: 24),

                          // ── Streak → Coin pill ───────────────────
                          Center(
                            child: GestureDetector(
                              onTap: () => _convertStreakToCoins(totalCount),
                              child: Container(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 20, vertical: 10),
                                decoration: BoxDecoration(
                                  color: const Color(0xFFEEEEEE),
                                  borderRadius: BorderRadius.circular(30),
                                ),
                                child: _converting
                                    ? const SizedBox(
                                    width: 22, height: 22,
                                    child: CircularProgressIndicator(strokeWidth: 2))
                                    : Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Image.asset(AppAssets.fire,
                                        width: 20, height: 20),
                                    const SizedBox(width: 6),
                                    const Text(
                                      'Streak',
                                      style: TextStyle(
                                        fontSize:   15,
                                        fontWeight: FontWeight.w500,
                                        color:      Colors.black87,
                                      ),
                                    ),
                                    const SizedBox(width: 10),
                                    const Icon(Icons.arrow_forward,
                                        size: 18, color: Colors.black54),
                                    const SizedBox(width: 10),
                                    const Text(
                                      'Coin',
                                      style: TextStyle(
                                        fontSize:   15,
                                        fontWeight: FontWeight.w500,
                                        color:      Colors.black87,
                                      ),
                                    ),
                                    const SizedBox(width: 6),
                                    Image.asset(AppAssets.coin,
                                        width: 22, height: 22),
                                  ],
                                ),
                              ),
                            ),
                          ),

                          const SizedBox(height: 16),

                          // ── Info row ─────────────────────────────
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Container(
                                width: 20, height: 20,
                                decoration: const BoxDecoration(
                                  color: Colors.red,
                                  shape: BoxShape.circle,
                                ),
                                child: const Icon(Icons.info,
                                    color: Colors.white, size: 14),
                              ),
                              const SizedBox(width: 8),
                              const Expanded(
                                child: Text(
                                  'Earn 50 coins by converting a minimum 7 streak.',
                                  style: TextStyle(
                                    color:    Colors.black87,
                                    fontSize: 13,
                                    height:   1.4,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 16),

                    // ── STREAK ROWS ───────────────────────────────
                    _streakRow('Networking',    networkingCount),
                    const SizedBox(height: 10),
                    _streakRow('Quiz',          quizCount),
                    const SizedBox(height: 10),
                    _streakRow('Daily Activity', dailyCount),

                    const SizedBox(height: 16),

                    // ── RULE CARDS from API ───────────────────────
                    if (masters.isNotEmpty)
                      ...masters.asMap().entries.map((e) {
                        final m = e.value;
                        return Padding(
                          padding: EdgeInsets.only(
                              bottom: e.key < masters.length - 1 ? 10 : 0),
                          child: _ruleCard(
                            title: m.taskName    ?? '',
                            desc:  m.description ?? '',
                            count: int.tryParse(m.strickValue ?? '1') ?? 1,
                          ),
                        );
                      })
                    else ...[
                      _ruleCard(
                        title: 'Daily full Quiz attempt 1 Streak a day'
                            '(even if answers are incorrect)',
                        desc: 'Strick awarded for completing the full quiz of '
                            'the day. User must attempt all questions. Streak '
                            'increases only if completed daily.',
                        count: 1,
                      ),
                      const SizedBox(height: 10),
                      _ruleCard(
                        title: 'And 3=> answers is correct (for any )',
                        desc: 'Bonus strick awarded if user answers at least '
                            '3 questions correctly in a quiz attempt.',
                        count: 1,
                      ),
                      const SizedBox(height: 10),
                      _ruleCard(
                        title: '5 connects(Both side accecpt)',
                        desc: 'Strick awarded after completing 5 mutual '
                            'connections (both users must accept the connection '
                            'request).',
                        count: 1,
                      ),
                    ],

                    const SizedBox(height: 24),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ── Legend item — colored square + label ────────────────────────────────
  Widget _legendItem(Color color, String label) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 16, height: 16,
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(3),
          ),
        ),
        const SizedBox(width: 10),
        Text(
          label,
          style: const TextStyle(
            fontSize: 14,
            color:    Colors.black87,
          ),
        ),
      ],
    );
  }

  // ── Streak row — bold label + grey pill + arrow ─────────────────────────
  Widget _streakRow(String label, int count) {
    return _whiteCard(
      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
      child: Row(
        children: [
          Text(
            label,
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              fontSize:   16,
              color:      Colors.black87,
            ),
          ),
          const Spacer(),
          // Grey pill: count + fire icon
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color:        const Color(0xFFEEEEEE),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  '$count',
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize:   14,
                    color:      Colors.black87,
                  ),
                ),
                const SizedBox(width: 5),
                Image.asset(AppAssets.fire, width: 18, height: 18),
              ],
            ),
          ),
          const SizedBox(width: 12),
          const Icon(Icons.arrow_forward, size: 20, color: Colors.black54),
        ],
      ),
    );
  }

  // ── Rule card — circle-fire icon | title + desc | count pill ───────────
  Widget _ruleCard({
    required String title,
    required String desc,
    required int    count,
  }) {
    return _whiteCard(
      padding: const EdgeInsets.all(16),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Grey circle with fire icon
          Container(
            width: 52, height: 52,
            decoration: const BoxDecoration(
              color: Color(0xFFEEEEEE),
              shape: BoxShape.circle,
            ),
            padding: const EdgeInsets.all(12),
            child: Image.asset(AppAssets.fire),
          ),
          const SizedBox(width: 14),

          // Title + desc
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize:   14,
                    color:      Colors.black87,
                    height:     1.3,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  desc,
                  style: TextStyle(
                    fontSize: 13,
                    color:    Colors.grey[600],
                    height:   1.4,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 10),

          // Count pill — top-right aligned
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
            decoration: BoxDecoration(
              color:        const Color(0xFFEEEEEE),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  '$count',
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize:   13,
                    color:      Colors.black87,
                  ),
                ),
                const SizedBox(width: 4),
                Image.asset(AppAssets.fire, width: 16, height: 16),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ── Shared white card shell ─────────────────────────────────────────────
  Widget _whiteCard({required Widget child, EdgeInsetsGeometry? padding}) {
    return Container(
      width:   double.infinity,
      padding: padding ?? const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color:        Colors.white,
        borderRadius: BorderRadius.circular(14),
        boxShadow: [
          BoxShadow(
            color:      Colors.black.withOpacity(0.07),
            blurRadius: 8,
            offset:     const Offset(0, 2),
          ),
        ],
      ),
      child: child,
    );
  }
}

// ═════════════════════════════════════════════
// DONUT CHART PAINTER
// ═════════════════════════════════════════════

class _DonutSection {
  final Color  color;
  final double value; // 0.0–1.0
  const _DonutSection(this.color, this.value);
}

class _DonutPainter extends CustomPainter {
  final List<_DonutSection> sections;
  const _DonutPainter({required this.sections});

  @override
  void paint(Canvas canvas, Size size) {
    final rect   = Rect.fromLTWH(22, 22, size.width - 44, size.height - 44);
    const stroke = 36.0;
    const gap    = 0.015;

    double start = -math.pi / 2;

    for (final s in sections) {
      final sweep = 2 * math.pi * s.value - gap;
      canvas.drawArc(
        rect, start, sweep, false,
        Paint()
          ..color       = s.color
          ..strokeWidth = stroke
          ..style       = PaintingStyle.stroke
          ..strokeCap   = StrokeCap.butt,
      );
      start += sweep + gap;
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter _) => false;
}