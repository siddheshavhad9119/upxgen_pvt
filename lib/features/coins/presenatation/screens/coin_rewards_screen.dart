import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:upxgen/core/constants/assets.dart';
import 'package:upxgen/core/encryption/AES_util.dart';
import 'package:upxgen/core/local/app_prefs.dart';
import 'package:upxgen/core/routing/app_router.dart';
import 'package:upxgen/core/theme/app_theme.dart';
import 'package:upxgen/features/coins/data/models/coin_awards_response.dart';
import 'package:upxgen/features/coins/presenatation/controller/coin_awards_controller.dart';
import 'package:upxgen/features/coins/presenatation/controller/coin_controller.dart';

class CoinRewardsScreen extends ConsumerStatefulWidget {
  const CoinRewardsScreen({super.key});

  @override
  ConsumerState<CoinRewardsScreen> createState() => _CoinRewardsScreenState();
}

class _CoinRewardsScreenState extends ConsumerState<CoinRewardsScreen> {

  String get _userId  => _decrypt(AppPrefs.instance.userId);
  String get _token   => AppPrefs.instance.token;
  String get _key     => AppPrefs.instance.encryptionKey;
  String get _iv      => AppPrefs.instance.encryptionIv;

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

  String _dec(String? value) {
    if (value == null || value.isEmpty) return '';
    try {
      return AESUtil.decrypt(
        base64Encrypted: value,
        base64Key: _key,
        base64Iv: _iv,
      );
    } catch (_) {
      return value;
    }
  }

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => _fetchAll());
  }

  Future<void> _fetchAll() async {
    debugPrint('=== COIN SCREEN DEBUG ===');
    debugPrint('userId : $_userId');
    debugPrint('token  : $_token');
    debugPrint('=========================');
    // Fetch total coins
    await ref.read(coinControllerProvider.notifier)
        .fetchCoinCount(userId: _userId);

    // Fetch awards list (rewards cards)
    await ref.read(coinAwardsControllerProvider.notifier).fetchAwardsData(
      token: _token,
      key:   _key,
      iv:    _iv,
      userId: _userId,
    );

    // ← ADD THESE DEBUG LINES
    final awardsDebug = ref.read(coinAwardsControllerProvider);
    debugPrint('awards isLoading: ${awardsDebug.isLoading}');
    debugPrint('awards error: ${awardsDebug.error}');
    debugPrint('awards data count: ${awardsDebug.valueOrNull?.data?.length}');
    debugPrint('awards data: ${awardsDebug.valueOrNull?.data}');

    // Fetch coin info items (for dialog)
    await ref.read(coinDetailsControllerProvider.notifier).fetchCoinDetails(
      token: _token,
      key:   _key,
      iv:    _iv,
      userId: _userId,
    );
  }

  void _showCoinInfoDialog(BuildContext context, int totalCoins, List<CoinsData> infoItems) {
    final scheme = context.colorScheme;
    showDialog(
      context: context,
      barrierColor: Colors.black54,
      builder: (_) => Dialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        backgroundColor: Colors.white,
        insetPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 60),
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 20, 20, 0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Center(
                child: Text('Coin Information',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.black87)),
              ),
              const SizedBox(height: 16),
              Row(children: [
                Image.asset(AppAssets.coin, width: 24, height: 24),
                const SizedBox(width: 8),
                Text('$totalCoins',
                    style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: scheme.primary)),
              ]),
              const SizedBox(height: 14),
              SizedBox(
                height: 320,
                child: infoItems.isEmpty
                    ? const Center(child: CircularProgressIndicator())
                    : ListView.separated(
                  physics: const BouncingScrollPhysics(),
                  itemCount: infoItems.length,
                  separatorBuilder: (_, __) => const SizedBox(height: 10),
                  itemBuilder: (_, i) {
                    final item = infoItems[i];
                    return Container(
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(12),
                        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.07),
                            blurRadius: 6, offset: const Offset(0, 2))],
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(children: [
                            Image.asset(AppAssets.coin, width: 20, height: 20),
                            const SizedBox(width: 8),
                            Text('Coins: ${_dec(item.coin_value)}',
                                style: TextStyle(fontWeight: FontWeight.w600,
                                    color: scheme.primary, fontSize: 14)),
                          ]),
                          const SizedBox(height: 6),
                          Text(_dec(item.description),
                              style: TextStyle(fontSize: 13, color: Colors.grey[600])),
                        ],
                      ),
                    );
                  },
                ),
              ),
              const SizedBox(height: 14),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () => Navigator.of(context).pop(),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: scheme.primary,
                    foregroundColor: scheme.onPrimary,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    padding: const EdgeInsets.symmetric(vertical: 14),
                  ),
                  child: const Text('Close', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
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

    // Coin count
    final coinState   = ref.watch(coinControllerProvider);
    final totalCoins  = coinState.valueOrNull?.data?.firstOrNull?.totalCoinCount ?? 0;

    // Awards (reward cards)
    final awardsState = ref.watch(coinAwardsControllerProvider);
    final awards      = awardsState.valueOrNull?.data ?? [];

    // Coin details (dialog info items)
    final detailsState = ref.watch(coinDetailsControllerProvider);
    final infoItems    = detailsState.valueOrNull?.data ?? [];

    final isLoading = coinState.isLoading || awardsState.isLoading;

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
              boxShadow: const [BoxShadow(color: Colors.black26, blurRadius: 8, offset: Offset(0, 3))],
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
              Text('Coin Rewards',
                  style: context.textTheme.titleLarge?.copyWith(color: scheme.onPrimary)),
              const Spacer(),
              GestureDetector(
                onTap: () => _showCoinInfoDialog(context, totalCoins, infoItems),
                child: Container(
                  width: 34, height: 34,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(color: scheme.onPrimary, width: 1.5),
                  ),
                  child: Icon(Icons.question_mark, color: scheme.onPrimary, size: 18),
                ),
              ),
              const SizedBox(width: 10),
              GestureDetector(
                onTap: () => context.push(AppRoutes.rewardsHistory),
                child: Container(
                  width: 34, height: 34,
                  color: scheme.primary,
                  child: Padding(
                    padding: const EdgeInsets.all(6),
                    child: Image.asset(AppAssets.history, color: scheme.onPrimary),
                  ),
                ),
              ),
            ]),
          ),

          // ── Content ────────────────────────────────────────────────
          Expanded(
            child: isLoading
                ? const Center(child: CircularProgressIndicator())
                : RefreshIndicator(
              onRefresh: _fetchAll,
              child: SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Coin count row
                    GestureDetector(
                      onTap: () => _showCoinInfoDialog(context, totalCoins, infoItems),
                      child: Row(children: [
                        Image.asset(AppAssets.coin, width: 28, height: 28),
                        const SizedBox(width: 8),
                        Text('$totalCoins',
                            style: TextStyle(fontSize: 22,
                                fontWeight: FontWeight.bold, color: scheme.primary)),
                        const Spacer(),
                        const Icon(Icons.arrow_forward, size: 22, color: Colors.black54),
                      ]),
                    ),
                    const SizedBox(height: 16),

                    // Awards cards from API
                    if (awards.isEmpty)
                      const Center(child: Text('No rewards available'))
                    else
                      ...awards.map((a) => _awardCard(context, a)),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _awardCard(BuildContext context, CoinAwardsData award) {
    final scheme = context.colorScheme;
    // ← ADD these 4 decrypted variables
    final name      = _dec(award.award_name);
    final coins     = _dec(award.award_coins);
    final desc      = _dec(award.award_description);
    final remaining = _dec(award.remaining);
    final awardId  = _dec(award.award_id);   // ← decrypt award_id too
    final status   = _dec(award.coin_status); // ← use coin_status not remaining


    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.07),
            blurRadius: 8, offset: const Offset(0, 2))],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(name,
              style: const TextStyle(fontWeight: FontWeight.bold,
                  fontSize: 15, color: Colors.black87)),
          const SizedBox(height: 8),
          Row(children: [
            Image.asset(AppAssets.coin, width: 20, height: 20),
            const SizedBox(width: 6),
            Text('Coins: ${coins}',
                style: TextStyle(fontWeight: FontWeight.w600,
                    color: scheme.primary, fontSize: 14)),
          ]),
          const SizedBox(height: 8),
          Text(desc,
              style: TextStyle(fontSize: 13, color: Colors.grey[600], height: 1.4)),
          const SizedBox(height: 12),
          Align(
            alignment: Alignment.centerRight,
            child: GestureDetector(
              onTap: () => _redeem(awardId),
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
                decoration: BoxDecoration(
                  color: int.tryParse(status) != null &&
                      int.parse(status) > 0
                      ? scheme.primary
                      : Colors.grey[200],
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text('Redeem',
                    style: TextStyle(
                        fontSize: 14,
                        color: int.tryParse(status) != null &&
                            int.parse(status) > 0
                            ? scheme.onPrimary
                            : Colors.grey[700],
                        fontWeight: FontWeight.w500)),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _redeem(String awardId) async {
    await ref.read(coinAwardsControllerProvider.notifier).redeemCoins(
      token:   _token,
      key:     _key,
      iv:      _iv,
      userId:  _userId,
      awardId: awardId,
    );
    // Refresh after redeem
    _fetchAll();
  }
}