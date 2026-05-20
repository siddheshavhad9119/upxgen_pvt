// // lib/features/common/coins/presentation/screens/rewards_history_screen.dart
// //
// // Image 3 — Rewards History:
// //  • Blue rounded AppBar + back arrow + "Rewards History"
// //  • AppAssets.coin + "130" bold blue coin count
// //  • Empty state: AppAssets.noDataFound centered
//
// import 'package:flutter/material.dart';
// import 'package:go_router/go_router.dart';
// import 'package:upxgen/core/constants/assets.dart';
// import 'package:upxgen/core/theme/app_theme.dart';
//
// class RewardsHistoryScreen extends StatelessWidget {
//   const RewardsHistoryScreen({super.key});
//
//   static const int _totalCoins = 130;
//
//   @override
//   Widget build(BuildContext context) {
//     final scheme = context.colorScheme;
//     return Scaffold(
//       backgroundColor: Colors.white,
//       body: Column(
//         children: [
//           // ── AppBar ─────────────────────────────────────────────────────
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
//                 Text('Rewards History',
//                     style: context.textTheme.titleLarge
//                         ?.copyWith(color: scheme.onPrimary)),
//               ],
//             ),
//           ),
//
//           // ── Coin count ─────────────────────────────────────────────────
//           Padding(
//             padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
//             child: Row(
//               children: [
//                 Image.asset(AppAssets.coin,
//                     width: 26, height: 26),
//                 const SizedBox(width: 8),
//                 Text('$_totalCoins',
//                     style: TextStyle(
//                         fontSize: 22,
//                         fontWeight: FontWeight.bold,
//                         color: scheme.primary)),
//               ],
//             ),
//           ),
//
//           // ── Empty state ────────────────────────────────────────────────
//           Expanded(
//             child: Center(
//               child: Image.asset(
//                 AppAssets.noDataFound,
//                 width: 280,
//                 fit: BoxFit.contain,
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:upxgen/core/constants/assets.dart';
import 'package:upxgen/core/encryption/AES_util.dart';
import 'package:upxgen/core/local/app_prefs.dart';
import 'package:upxgen/core/theme/app_theme.dart';
import 'package:upxgen/features/coins/data/models/coin_awards_response.dart';
import 'package:upxgen/features/coins/presenatation/controller/coin_awards_controller.dart';
import 'package:upxgen/features/coins/presenatation/controller/coin_controller.dart';

class RewardsHistoryScreen extends ConsumerStatefulWidget {
  const RewardsHistoryScreen({super.key});

  @override
  ConsumerState<RewardsHistoryScreen> createState() => _RewardsHistoryScreenState();
}

class _RewardsHistoryScreenState extends ConsumerState<RewardsHistoryScreen> {

  String get _userId => _decrypt(AppPrefs.instance.userId);
  String get _token  => AppPrefs.instance.token;
  String get _key    => AppPrefs.instance.encryptionKey;
  String get _iv     => AppPrefs.instance.encryptionIv;

  String _decrypt(String value) {
    if (value.isEmpty) return '';
    try {
      return AESUtil.decrypt(
        base64Encrypted: value,
        base64Key: _key,
        base64Iv: _iv,
      );
    } catch (_) { return value; }
  }

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => _fetchAll());
  }

  Future<void> _fetchAll() async {
    // Coin count
    await ref.read(coinControllerProvider.notifier)
        .fetchCoinCount(userId: _userId);

    // Redeem history
    await ref.read(redeemHistoryControllerProvider.notifier).fetchRedeemHistory(
      token:  _token,
      key:    _key,
      iv:     _iv,
      userId: _userId,
    );
  }

  @override
  Widget build(BuildContext context) {
    final scheme = context.colorScheme;

    final coinState  = ref.watch(coinControllerProvider);
    final totalCoins = coinState.valueOrNull?.data?.firstOrNull?.totalCoinCount ?? 0;

    final historyState = ref.watch(redeemHistoryControllerProvider);
    final history      = historyState.valueOrNull?.data ?? [];
    final isLoading    = coinState.isLoading || historyState.isLoading;

    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        children: [
          // ── AppBar ─────────────────────────────────────────────────
          Container(
            decoration: BoxDecoration(
              color: scheme.primary,
              borderRadius: const BorderRadius.only(
                bottomLeft:  Radius.circular(24),
                bottomRight: Radius.circular(24),
              ),
              boxShadow: const [BoxShadow(color: Colors.black26,
                  blurRadius: 8, offset: Offset(0, 3))],
            ),
            padding: EdgeInsets.only(
              top: MediaQuery.of(context).padding.top + 12,
              bottom: 16, left: 8, right: 16,
            ),
            child: Row(children: [
              IconButton(
                onPressed: () => context.pop(),
                icon: Icon(Icons.arrow_back, color: scheme.onPrimary, size: 24),
                padding: EdgeInsets.zero,
                constraints: const BoxConstraints(),
              ),
              const SizedBox(width: 8),
              Text('Rewards History',
                  style: context.textTheme.titleLarge?.copyWith(color: scheme.onPrimary)),
            ]),
          ),

          // ── Coin count ─────────────────────────────────────────────
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
            child: Row(children: [
              Image.asset(AppAssets.coin, width: 26, height: 26),
              const SizedBox(width: 8),
              Text('$totalCoins',
                  style: TextStyle(fontSize: 22,
                      fontWeight: FontWeight.bold, color: scheme.primary)),
            ]),
          ),

          // ── History list or empty ───────────────────────────────────
          Expanded(
            child: isLoading
                ? const Center(child: CircularProgressIndicator())
                : history.isEmpty
                ? Center(child: Image.asset(AppAssets.noDataFound,
                width: 280, fit: BoxFit.contain))
                : RefreshIndicator(
              onRefresh: _fetchAll,
              child: ListView.builder(
                padding: const EdgeInsets.all(16),
                physics: const BouncingScrollPhysics(),
                itemCount: history.length,
                itemBuilder: (_, i) => _historyCard(context, history[i]),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _historyCard(BuildContext context, RedeemHistoryData item) {
    final scheme = context.colorScheme;
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.07),
            blurRadius: 6, offset: const Offset(0, 2))],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(item.award_name,
              style: const TextStyle(fontWeight: FontWeight.bold,
                  fontSize: 14, color: Colors.black87)),
          const SizedBox(height: 6),
          Text(item.award_description,
              style: TextStyle(fontSize: 12, color: Colors.grey[600])),
          const SizedBox(height: 8),
          Row(children: [
            Image.asset(AppAssets.coin, width: 16, height: 16),
            const SizedBox(width: 4),
            Text(item.redeem_coins,
                style: TextStyle(fontWeight: FontWeight.w600,
                    color: scheme.primary, fontSize: 13)),
            const Spacer(),
            Text(item.redeem_date,
                style: TextStyle(fontSize: 11, color: Colors.grey[500])),
          ]),
        ],
      ),
    );
  }
}