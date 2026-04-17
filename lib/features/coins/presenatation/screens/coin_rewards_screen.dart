// lib/features/common/coins/presentation/screens/coin_rewards_screen.dart
//
// Image 4 — Coin Rewards screen:
//  • Blue rounded AppBar + back arrow + "Coin Rewards"
//    + ? icon (opens Coin Information dialog)
//    + notes/history icon (opens Rewards History screen)
//  • Coin count row: AppAssets.coin + "130" bold blue + → arrow (opens dialog)
//  • List of reward cards:
//    bold title, coin icon + "Coins: X" blue, desc, "Redeem" grey pill
//
// Image 1 & 2 — Coin Information dialog:
//  • "Coin Information" title
//  • AppAssets.coin + "130" bold blue
//  • Scrollable list of info cards: coin icon + "Coins: X" blue + desc
//  • "Close" full-width blue button
//
// Image 3 — Rewards History screen:
//  • Blue rounded AppBar + back arrow + "Rewards History"
//  • Coin count: AppAssets.coin + "130" bold blue
//  • Empty state: AppAssets.noDataFound

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:upxgen/core/constants/assets.dart';
import 'package:upxgen/core/routing/app_router.dart';
import 'package:upxgen/core/theme/app_theme.dart';
// RewardsHistoryScreen is in rewards_history_screen.dart

// ─────────────────────────────────────────────
// MODELS
// ─────────────────────────────────────────────

class _Reward {
  final String title, desc;
  final int    coins;
  const _Reward({
    required this.title,
    required this.desc,
    required this.coins,
  });
}

class _CoinInfo {
  final int    coins;
  final String desc;
  const _CoinInfo(this.coins, this.desc);
}

// ─────────────────────────────────────────────
// COIN REWARDS SCREEN  (Image 4)
// ─────────────────────────────────────────────

class CoinRewardsScreen extends StatelessWidget {
  const CoinRewardsScreen({super.key});

  static const int _totalCoins = 130;

  static const _rewards = [
    _Reward(
      title: 'Personal one to one talk with  the super mentor for 10 min',
      desc:  'Get a direct 1:1 guidance session with an experienced industry mentor to discuss career goals, skills, and growth strategy.',
      coins: 200,
    ),
    _Reward(
      title: 'Industry live project',
      desc:  'Work on a real-time industry project to gain practical experience, hands-on exposure, and strengthen your portfolio.',
      coins: 400,
    ),
    _Reward(
      title: 'Internship',
      desc:  'Get access to internship opportunities with partner companies to gain real corporate work experience.',
      coins: 500,
    ),
    _Reward(
      title: 'Interview opportunity for a fresher to get job',
      desc:  'Direct interview opportunity with hiring companies to help freshers get placed and start their career journey.',
      coins: 600,
    ),
    _Reward(
      title: 'Mock interview (personal) cv genration and interview guidline',
      desc:  'Personalized mock interview session with CV review and interview guidance from industry experts.',
      coins: 800,
    ),
  ];

  static const _coinInfoItems = [
    _CoinInfo(10,  'Coins credited instantly after successful registration and account verification. One-time reward.'),
    _CoinInfo(20,  'Earn coins after completing all required profile fields (photo, bio, skills, education, etc.). Only applicable once.'),
    _CoinInfo(60,  'Coins given after clearing rounds screening.'),
    _CoinInfo(60,  'Coins given after clearing rounds screening.'),
    _CoinInfo(60,  'Coins given after clearing rounds screening.'),
    _CoinInfo(60,  'Coins given after clearing rounds screening.'),
    _CoinInfo(60,  'Coins given after clearing rounds screening.'),
  ];

  void _showCoinInfoDialog(BuildContext context) {
    final scheme = context.colorScheme;
    showDialog(
      context: context,
      barrierColor: Colors.black54,
      builder: (_) => Dialog(
        shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20)),
        backgroundColor: Colors.white,
        insetPadding: const EdgeInsets.symmetric(
            horizontal: 20, vertical: 60),
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 20, 20, 0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Title
              const Center(
                child: Text('Coin Information',
                    style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.black87)),
              ),
              const SizedBox(height: 16),

              // Coin count
              Row(
                children: [
                  Image.asset(AppAssets.coin,
                      width: 24, height: 24),
                  const SizedBox(width: 8),
                  Text('$_totalCoins',
                      style: TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                          color: scheme.primary)),
                ],
              ),

              const SizedBox(height: 14),

              // Scrollable info cards
              SizedBox(
                height: 320,
                child: ListView.separated(
                  physics: const BouncingScrollPhysics(),
                  itemCount: _coinInfoItems.length,
                  separatorBuilder: (_, __) =>
                  const SizedBox(height: 10),
                  itemBuilder: (_, i) {
                    final item = _coinInfoItems[i];
                    return Container(
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(12),
                        boxShadow: [
                          BoxShadow(
                              color: Colors.black.withOpacity(0.07),
                              blurRadius: 6,
                              offset: const Offset(0, 2)),
                        ],
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Image.asset(AppAssets.coin,
                                  width: 20, height: 20),
                              const SizedBox(width: 8),
                              Text('Coins: ${item.coins}',
                                  style: TextStyle(
                                      fontWeight: FontWeight.w600,
                                      color: scheme.primary,
                                      fontSize: 14)),
                            ],
                          ),
                          const SizedBox(height: 6),
                          Text(item.desc,
                              style: TextStyle(
                                  fontSize: 13,
                                  color: Colors.grey[600])),
                        ],
                      ),
                    );
                  },
                ),
              ),

              const SizedBox(height: 14),

              // Close button
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () => Navigator.of(context).pop(),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: scheme.primary,
                    foregroundColor: scheme.onPrimary,
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12)),
                    padding:
                    const EdgeInsets.symmetric(vertical: 14),
                  ),
                  child: const Text('Close',
                      style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600)),
                ),
              ),
              const SizedBox(height: 16),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final scheme = context.colorScheme;

    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        children: [
          // ── AppBar ─────────────────────────────────────────────────────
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
                Text('Coin Rewards',
                    style: context.textTheme.titleLarge
                        ?.copyWith(color: scheme.onPrimary)),
                const Spacer(),

                // ? icon → Coin Information dialog
                GestureDetector(
                  onTap: () => _showCoinInfoDialog(context),
                  child: Container(
                    width: 34, height: 34,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(
                          color: scheme.onPrimary, width: 1.5),
                    ),
                    child: Icon(Icons.question_mark,
                        color: scheme.onPrimary, size: 18),
                  ),
                ),
                const SizedBox(width: 10),

                // Notes/History icon → Rewards History screen
                GestureDetector(
                  onTap: () =>
                      context.push(AppRoutes.rewardsHistory),
                  child: Container(
                    width: 34, height: 34,
                    decoration: BoxDecoration(
                      color: scheme.primary,
                      //shape: BoxShape.circle,
                      //border: Border.all(color: scheme.onPrimary, width: 1.5),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(6),
                      child: Image.asset(
                        AppAssets.history,
                        color: scheme.onPrimary,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),

          // ── Content ────────────────────────────────────────────────────
          Expanded(
            child: SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Coin count row + arrow → opens dialog
                  GestureDetector(
                    onTap: () => _showCoinInfoDialog(context),
                    child: Row(
                      children: [
                        Image.asset(AppAssets.coin,
                            width: 28, height: 28),
                        const SizedBox(width: 8),
                        Text('$_totalCoins',
                            style: TextStyle(
                                fontSize: 22,
                                fontWeight: FontWeight.bold,
                                color: scheme.primary)),
                        const Spacer(),
                        const Icon(Icons.arrow_forward,
                            size: 22, color: Colors.black54),
                      ],
                    ),
                  ),

                  const SizedBox(height: 16),

                  // Reward cards
                  ..._rewards.map((r) => _rewardCard(context, r)),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _rewardCard(BuildContext context, _Reward r) {
    final scheme = context.colorScheme;
    return Container(
      margin: const EdgeInsets.only(bottom: 14),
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
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Title
          Text(r.title,
              style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 15,
                  color: Colors.black87)),
          const SizedBox(height: 8),

          // Coin icon + "Coins: X"
          Row(
            children: [
              Image.asset(AppAssets.coin,
                  width: 20, height: 20),
              const SizedBox(width: 6),
              Text('Coins: ${r.coins}',
                  style: TextStyle(
                      fontWeight: FontWeight.w600,
                      color: scheme.primary,
                      fontSize: 14)),
            ],
          ),
          const SizedBox(height: 8),

          // Desc
          Text(r.desc,
              style: TextStyle(
                  fontSize: 13,
                  color: Colors.grey[600],
                  height: 1.4)),
          const SizedBox(height: 12),

          // Redeem grey pill (right-aligned)
          Align(
            alignment: Alignment.centerRight,
            child: Container(
              padding: const EdgeInsets.symmetric(
                  horizontal: 20, vertical: 8),
              decoration: BoxDecoration(
                color: Colors.grey[200],
                borderRadius: BorderRadius.circular(20),
              ),
              child: Text('Redeem',
                  style: TextStyle(
                      fontSize: 14,
                      color: Colors.grey[700],
                      fontWeight: FontWeight.w500)),
            ),
          ),
        ],
      ),
    );
  }
}

// RewardsHistoryScreen is in rewards_history_screen.dart