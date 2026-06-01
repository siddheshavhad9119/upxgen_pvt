import 'dart:async';
import 'package:flutter/material.dart';
import 'package:upxgen/core/base_url/base_url_repository.dart';
import 'package:upxgen/core/encryption/key_manager.dart';
import 'package:upxgen/core/utils/role_utils.dart';
import '../core/constants/assets.dart';
import '../core/local/app_prefs.dart';
import '../features/authentication/login/presentation/screen/login_screen.dart';
import 'dotmatrix.dart';
import 'package:go_router/go_router.dart';
import '../core/routing/app_router.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:upxgen/core/network/dio_client.dart';


class SplashScreen extends ConsumerStatefulWidget  {
  const SplashScreen({super.key});

  @override
  ConsumerState<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends ConsumerState<SplashScreen>
    with TickerProviderStateMixin {
  late AnimationController _logoController;
  late Animation<double> _logoScale;
  late Animation<double> _logoOpacity;

  late AnimationController _textController;

  final List<String> _words = ["UpLift", "neXt", "Generation"];
  int _currentWordIndex = 0;

  bool _showDots = false;

  final double _logoVerticalOffset = -40;

  @override
  void initState() {
    super.initState();

    _logoController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 3000),
    );

    _logoScale = Tween<double>(begin: 0.9, end: 1.06).animate(
      CurvedAnimation(
        parent: _logoController,
        curve: Curves.easeOutBack,
      ),
    );

    _logoOpacity =
        Tween<double>(begin: 0, end: 1).animate(_logoController);

    _textController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 350),
    );

    _startSplashSequence();
  }

  Future<void> _startSplashSequence() async {
    // ── Fetch base URL while animation plays ──────────────
    try {
      final config = await ref
          .read(baseUrlRepositoryProvider)
          .getBaseUrl();

      // Apply fetched URL to Dio
      final dio = ref.read(dioClientProvider);
      dio.options.baseUrl = config.baseUrl;

      debugPrint('Base URL set to: ${config.baseUrl}');
    } catch (e) {
      debugPrint('Base URL fetch failed, using default: $e');
      // Continues with hardcoded prod URL as fallback
    }
    // ── 2. Ensure fresh key/IV (AFTER base URL is set) ────  ← ADD THIS
    try {
      await KeyManager.ensureFreshKeys(ref.read(dioClientProvider));
    } catch (e) {
      debugPrint('Key refresh failed on splash: $e');
    }

    await Future.delayed(const Duration(milliseconds: 3000));
    setState(() => _showDots = true);

    await Future.delayed(const Duration(milliseconds: 90));
    _logoController.forward();

    await Future.delayed(const Duration(milliseconds: 1900));

    setState(() => _showDots = false);

    await Future.delayed(const Duration(milliseconds: 220));

    for (int i = 0; i < _words.length; i++) {
      setState(() => _currentWordIndex = i);
      _textController.forward(from: 0);
      await Future.delayed(const Duration(milliseconds: 700));

      _textController.reverse();
      await Future.delayed(const Duration(milliseconds: 250));
    }

    if (!mounted) return;
    // BEFORE (original):
    //context.go(AppRoutes.onboarding);

    // AFTER (patched):
    final prefs = AppPrefs.instance;

    if (!prefs.isLoggedIn) {
      context.go(AppRoutes.onboarding);
      return;
    }

    // Logged in — resolve role same as Kotlin loadPreferences()
    final role = RoleUtils.resolve(
      isLoggedIn: prefs.isLoggedIn,
      roleId:     prefs.roleId,
      appRole:    prefs.appRole,
    );
    context.go(RoleUtils.homeRouteFor(role));
    // final prefs = AppPrefs.instance;
    // if (!prefs.isLoggedIn) {
    //   context.go(AppRoutes.onboarding);   // same as before for new users
    //   return;
    // }
    // final role = RoleUtils.fromString(prefs.appRole);
    // context.go(RoleUtils.homeRouteFor(role));  // logged-in → correct shell

    // Navigator.of(context).pushReplacement(
    //   PageRouteBuilder(
    //     transitionDuration: const Duration(milliseconds: 450),
    //     pageBuilder: (_, __, ___) => const LoginScreen(),
    //     transitionsBuilder: (_, animation, __, child) {
    //       return FadeTransition(opacity: animation, child: child);
    //     },
    //   ),
    // );
  }

  @override
  void dispose() {
    _logoController.dispose();
    _textController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final logoCenterY = size.height / 2 + _logoVerticalOffset;

    final double screenWidth = size.width;
    final double centerX = screenWidth / 2;

    const double logoSize = 120;
    const double dotMatrixWidth = 72;
    const double dotGap = 25;

    return Scaffold(
      backgroundColor: Colors.white,
      body: Stack(
        children: [
          // LEFT DOT MATRIX
          if (_showDots)
            Positioned(
              left: centerX - logoSize / 2 - dotGap - dotMatrixWidth,
              top: logoCenterY - 48,
              child: const SizedBox(
                width: dotMatrixWidth,
                height: 96, // rows=6, gap=14 → totalH=(5*14)=70 + padding
                child: DotMatrix(),
              ),
            ),

          // RIGHT DOT MATRIX
          if (_showDots)
            Positioned(
              left: centerX + logoSize / 2 + dotGap,
              top: logoCenterY - 48,
              child: const SizedBox(
                width: dotMatrixWidth,
                height: 96,
                child: DotMatrix(),
              ),
            ),

          // LOGO + TEXT
          Positioned(
            top: logoCenterY - 50,
            left: 0,
            right: 0,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                FadeTransition(
                  opacity: _logoOpacity,
                  child: ScaleTransition(
                    scale: _logoScale,
                    child: ClipOval(
                      child: SizedBox(
                        height: logoSize,
                        width: logoSize,
                        child: Transform.scale(
                          scale: 1.12,
                          child: Image.asset(
                            AppAssets.logo,
                            width: double.infinity,
                            height: double.infinity,
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 22),
                FadeTransition(
                  opacity: _textController,
                  child: SlideTransition(
                    position: Tween<Offset>(
                      begin: const Offset(0, 0.4),
                      end: Offset.zero,
                    ).animate(_textController),
                    child: _styledWord(_words[_currentWordIndex]),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _styledWord(String word) {
    const primary = Color(0xFF1F9BFF);
    const secondary = Color(0xFFFF2D8D);

    List<TextSpan> spans;

    switch (word) {
      case "UpLift":
        spans = const [
          TextSpan(text: "Up", style: TextStyle(color: primary)),
          TextSpan(text: "Lift", style: TextStyle(color: secondary)),
        ];
        break;
      case "neXt":
        spans = const [
          TextSpan(text: "ne", style: TextStyle(color: secondary)),
          TextSpan(text: "X", style: TextStyle(color: primary)),
          TextSpan(text: "t", style: TextStyle(color: secondary)),
        ];
        break;
      case "Generation":
        spans = const [
          TextSpan(text: "Gen", style: TextStyle(color: primary)),
          TextSpan(text: "eration", style: TextStyle(color: secondary)),
        ];
        break;
      default:
        spans = [TextSpan(text: word)];
    }

    return RichText(
      text: TextSpan(
        style: const TextStyle(
          fontSize: 26,
          fontWeight: FontWeight.w600,
        ),
        children: spans,
      ),
    );
  }
}