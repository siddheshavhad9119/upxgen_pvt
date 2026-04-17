// lib/features/common/coins/presentation/screens/rewards_history_screen.dart
//
// Image 3 — Rewards History:
//  • Blue rounded AppBar + back arrow + "Rewards History"
//  • AppAssets.coin + "130" bold blue coin count
//  • Empty state: AppAssets.noDataFound centered

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:upxgen/core/constants/assets.dart';
import 'package:upxgen/core/theme/app_theme.dart';

class RewardsHistoryScreen extends StatelessWidget {
  const RewardsHistoryScreen({super.key});

  static const int _totalCoins = 130;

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
                Text('Rewards History',
                    style: context.textTheme.titleLarge
                        ?.copyWith(color: scheme.onPrimary)),
              ],
            ),
          ),

          // ── Coin count ─────────────────────────────────────────────────
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
            child: Row(
              children: [
                Image.asset(AppAssets.coin,
                    width: 26, height: 26),
                const SizedBox(width: 8),
                Text('$_totalCoins',
                    style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        color: scheme.primary)),
              ],
            ),
          ),

          // ── Empty state ────────────────────────────────────────────────
          Expanded(
            child: Center(
              child: Image.asset(
                AppAssets.noDataFound,
                width: 280,
                fit: BoxFit.contain,
              ),
            ),
          ),
        ],
      ),
    );
  }
}