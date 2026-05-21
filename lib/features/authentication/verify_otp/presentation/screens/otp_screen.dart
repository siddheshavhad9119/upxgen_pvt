import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';
import 'package:upxgen/core/local/app_prefs.dart';
import 'package:upxgen/core/theme/app_theme.dart';
import 'package:upxgen/core/utils/role_utils.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:upxgen/features/authentication/verify_otp/presentation/controller/otp_controller.dart';

class OtpVerificationScreen extends ConsumerStatefulWidget  {
  final String mobileNumber;

  const OtpVerificationScreen({super.key, required this.mobileNumber});

  @override
  ConsumerState<OtpVerificationScreen> createState() => _OtpVerificationScreenState();
}

class _OtpVerificationScreenState extends ConsumerState<OtpVerificationScreen> {
  static const int _otpLength = 4;
  static const int _timerSeconds = 57;

  static const EventChannel _smsChannel = EventChannel(
    'com.upxgen.app/sms_otp',
  );

  late final List<TextEditingController> _controllers;
  late final List<FocusNode> _focusNodes;

  bool _isLoading = false;
  bool _isVerifying = false;
  int _remainingSeconds = _timerSeconds;
  Timer? _timer;

  StreamSubscription<dynamic>? _smsSub;

  // ── Lifecycle ──────────────────────────────────────────────────────────────
  @override
  void initState() {
    super.initState();
    _controllers = List.generate(_otpLength, (_) => TextEditingController());
    _focusNodes = List.generate(_otpLength, (_) => FocusNode());
    _startTimer();
    _startSmsListener();
  }

  @override
  void dispose() {
    _timer?.cancel();
    _smsSub?.cancel();
    for (final c in _controllers) c.dispose();
    for (final f in _focusNodes) f.dispose();
    super.dispose();
  }

  // ── SMS Auto-read ──────────────────────────────────────────────────────────
  void _startSmsListener() {
    try {
      _smsSub = _smsChannel.receiveBroadcastStream().listen((event) {
        if (event is String) _handleAutoOtp(event);
      }, onError: (_) {});
    } catch (_) {}
  }

  void _handleAutoOtp(String otp) {
    final digits = otp.replaceAll(RegExp(r'\D'), '');
    if (digits.length < _otpLength) return;

    final code = digits.substring(0, _otpLength);
    for (int i = 0; i < _otpLength; i++) {
      _controllers[i].text = code[i];
    }
    _focusNodes[_otpLength - 1].requestFocus();
    setState(() {});

    // Only auto-verify if timer is still running
    // FIX: guard _isVerifying AND _remainingSeconds BEFORE scheduling
    if (!_isVerifying && _remainingSeconds > 0) {
      Future.delayed(const Duration(milliseconds: 400), _verifyOTP);
    }
  }

  // ── Timer ──────────────────────────────────────────────────────────────────
  void _startTimer() {
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 1), (t) {
      if (!mounted) {
        t.cancel();
        return;
      }

      if (_remainingSeconds > 0) {
        setState(() => _remainingSeconds--);
      } else {
        t.cancel();
        // FIX 3: when timer expires, always unblock resend
        // even if a failed verify left _isVerifying = true
        setState(() {
          _remainingSeconds = 0; // ensure UI shows 00:00, not stale value
          _isVerifying = false;
          _isLoading = false;
        });
      }
    });
  }

  // ── Resend ─────────────────────────────────────────────────────────────────
  void _resendOTP() {
    setState(() {
      _remainingSeconds = _timerSeconds;
      _isVerifying = false;
      _isLoading = false;
      for (final c in _controllers) c.clear();
    });
    _focusNodes[0].requestFocus();
    _startTimer();
    _startSmsListener();

    // TODO: call OtpRepository.sendOtp(widget.mobileNumber)
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('OTP resent to ${widget.mobileNumber}')),
    );
  }

  // ── Verify + Validate + Route ──────────────────────────────────────────────
  // Future<void> _verifyOTP() async {
  //   // FIX 2: double-trigger guard — check FIRST before anything else
  //   if (_isVerifying) return;
  //
  //   // FIX 2: re-read OTP fresh here (not from a closure captured 300ms ago)
  //   final otp = _controllers.map((c) => c.text).join();
  //
  //   // Validate: all digits entered
  //   if (otp.length != _otpLength) {
  //     ScaffoldMessenger.of(context).showSnackBar(
  //       const SnackBar(content: Text('Please enter complete OTP')),
  //     );
  //     return;
  //   }
  //
  //   // FIX 1: Validate timer — reject if OTP has expired
  //   if (_remainingSeconds == 0) {
  //     ScaffoldMessenger.of(context).showSnackBar(
  //       const SnackBar(
  //         content: Text('OTP expired. Please request a new one.'),
  //         backgroundColor: Colors.redAccent,
  //         duration: Duration(seconds: 3),
  //       ),
  //     );
  //     return;
  //   }
  //
  //   setState(() {
  //     _isLoading = true;
  //     _isVerifying = true;
  //   });
  //
  //   try {
  //     // TODO: Replace with real API call:
  //     // await OtpRepository.instance.verifyOtp(
  //     //   mobile: widget.mobileNumber, otp: otp);
  //     // On success, OtpRepository saves:
  //     //   AppPrefs.instance.saveLoginSession(
  //     //     isLoggedIn: true, roleId: apiRoleId, appRole: apiAppRole)
  //     await Future.delayed(
  //       const Duration(seconds: 2),
  //     ); // ← remove with real API
  //
  //     if (!mounted) return;
  //
  //     final prefs = AppPrefs.instance;
  //     final role = RoleUtils.resolve(
  //       isLoggedIn: prefs.isLoggedIn,
  //       roleId: prefs.roleId,
  //       appRole: prefs.appRole,
  //     );
  //
  //     context.go(RoleUtils.homeRouteFor(role));
  //   } catch (e) {
  //     if (mounted) {
  //       // FIX 3: reset _isVerifying on failure so user can try again
  //       setState(() {
  //         _isVerifying = false;
  //         _isLoading = false;
  //       });
  //       ScaffoldMessenger.of(
  //         context,
  //       ).showSnackBar(SnackBar(content: Text(e.toString())));
  //     }
  //   } finally {
  //     if (mounted) setState(() => _isLoading = false);
  //   }
  // }

  Future<void> _verifyOTP() async {
    if (_isVerifying) return;

    final otp = _controllers.map((c) => c.text).join();
    if (otp.length != _otpLength) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please enter complete OTP')),
      );
      return;
    }
    if (_remainingSeconds == 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('OTP expired. Please request a new one.'),
          backgroundColor: Colors.redAccent,
        ),
      );
      return;
    }

    setState(() {
      _isLoading = true;
      _isVerifying = true;
    });

    try {
      final prefs = AppPrefs.instance;

      await ref.read(otpControllerProvider.notifier).verifyOtp(
        token: prefs.token,
        key: prefs.encryptionKey,
        iv: prefs.encryptionIv,
        mobileNo: widget.mobileNumber,
        otp: otp,
      );

      final otpState = ref.read(otpControllerProvider);
      if (otpState is AsyncError) {
        throw otpState.error ?? Exception('OTP verification failed');
      }

      if (!mounted) return;

      // Session is saved inside OtpRepository.verifyOtp — read fresh values
      final role = RoleUtils.resolve(
        isLoggedIn: prefs.isLoggedIn,
        roleId: prefs.roleId,
        appRole: prefs.appRole,
      );
      context.go(RoleUtils.homeRouteFor(role));
    } catch (e) {
      if (mounted) {
        setState(() {
          _isVerifying = false;
          _isLoading = false;
        });
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(e.toString())),
        );
      }
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  // ── Helpers ────────────────────────────────────────────────────────────────
  String _formatTime(int s) =>
      '${(s ~/ 60).toString().padLeft(2, '0')}:'
      '${(s % 60).toString().padLeft(2, '0')}';

  // Always reads fresh value — not a cached closure
  String get _currentOtp => _controllers.map((c) => c.text).join();

  bool get _isTimerExpired => _remainingSeconds == 0;

  // ── UI ─────────────────────────────────────────────────────────────────────
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: true,
      backgroundColor: context.colorScheme.background,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: context.colorScheme.onSurface),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            return SingleChildScrollView(
              padding: const EdgeInsets.all(24),
              child: ConstrainedBox(
                constraints: BoxConstraints(
                  minHeight: constraints.maxHeight - 48,
                ),
                child: IntrinsicHeight(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(height: 20),

                      // Title
                      Text(
                        'OTP Verification',
                        style: context.textTheme.headlineLarge?.copyWith(
                          fontWeight: FontWeight.bold,
                          color: context.colorScheme.onBackground,
                        ),
                      ),

                      const SizedBox(height: 16),

                      // Description
                      RichText(
                        text: TextSpan(
                          style: context.textTheme.bodyLarge?.copyWith(
                            color: context.colorScheme.onBackground.withOpacity(
                              0.6,
                            ),
                          ),
                          children: [
                            const TextSpan(
                              text:
                                  'Enter 4-digit verification code we just sent to your ',
                            ),
                            TextSpan(
                              text: widget.mobileNumber,
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                color: context.colorScheme.onBackground,
                              ),
                            ),
                            const TextSpan(text: ' mobile number.'),
                          ],
                        ),
                      ),

                      const SizedBox(height: 40),

                      // ── OTP Boxes ────────────────────────────────────────────
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: List.generate(_otpLength, (i) {
                          return SizedBox(
                            width: 70,
                            height: 70,
                            child: TextField(
                              controller: _controllers[i],
                              focusNode: _focusNodes[i],
                              textAlign: TextAlign.center,
                              keyboardType: TextInputType.number,
                              maxLength: 1,
                              enabled: !_isLoading,
                              style: const TextStyle(
                                fontSize: 24,
                                fontWeight: FontWeight.bold,
                              ),
                              decoration: InputDecoration(
                                counterText: '',
                                filled: true,
                                fillColor: Colors.white,
                                enabledBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(12),
                                  borderSide: BorderSide(
                                    // FIX: red border when timer expired
                                    color: _isTimerExpired
                                        ? Colors.redAccent
                                        : _controllers[i].text.isNotEmpty
                                        ? context.colorScheme.primary
                                        : context.colorScheme.primary
                                              .withOpacity(0.4),
                                    width: 2,
                                  ),
                                ),
                                focusedBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(12),
                                  borderSide: BorderSide(
                                    color: _isTimerExpired
                                        ? Colors.redAccent
                                        : context.colorScheme.primary,
                                    width: 2.5,
                                  ),
                                ),
                                disabledBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(12),
                                  borderSide: BorderSide(
                                    color: context.colorScheme.primary,
                                    width: 2,
                                  ),
                                ),
                              ),
                              inputFormatters: [
                                FilteringTextInputFormatter.digitsOnly,
                              ],
                              onChanged: (val) {
                                setState(() {});

                                if (val.isNotEmpty && i < _otpLength - 1) {
                                  _focusNodes[i + 1].requestFocus();
                                } else if (val.isEmpty && i > 0) {
                                  _focusNodes[i - 1].requestFocus();
                                }

                                // FIX 2: only schedule if NOT already verifying
                                // AND timer is still alive
                                if (_currentOtp.length == _otpLength &&
                                    !_isVerifying &&
                                    !_isTimerExpired) {
                                  Future.delayed(
                                    const Duration(milliseconds: 300),
                                    _verifyOTP, // _verifyOTP re-validates freshly
                                  );
                                }
                              },
                            ),
                          );
                        }),
                      ),

                      const SizedBox(height: 30),

                      // ── Timer ────────────────────────────────────────────────
                      Center(
                        child: _isTimerExpired
                            // FIX 1: show clear expired message when time is up
                            ? const Text(
                                'OTP expired. Request a new one.',
                                style: TextStyle(
                                  fontSize: 16,
                                  color: Colors.redAccent,
                                  fontWeight: FontWeight.w600,
                                ),
                              )
                            : RichText(
                                text: TextSpan(
                                  style: const TextStyle(
                                    fontSize: 16,
                                    color: Colors.black54,
                                  ),
                                  children: [
                                    const TextSpan(
                                      text: 'The OTP will expire in ',
                                    ),
                                    TextSpan(
                                      text: _formatTime(_remainingSeconds),
                                      style: TextStyle(
                                        // Turns red in last 10 seconds as warning
                                        color: _remainingSeconds <= 10
                                            ? Colors.redAccent
                                            : context.colorScheme.primary,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                      ),

                      const SizedBox(height: 16),

                      // ── Resend ───────────────────────────────────────────────
                      Center(
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const Text(
                              "Don't receive OTP?",
                              style: TextStyle(fontWeight: FontWeight.bold),
                            ),
                            TextButton(
                              // FIX 3: enabled only when timer=0 AND not loading
                              onPressed: (_isTimerExpired && !_isLoading)
                                  ? _resendOTP
                                  : null,
                              child: Text(
                                'Resend again',
                                style: context.textTheme.labelLarge?.copyWith(
                                  color: (_isTimerExpired && !_isLoading)
                                      ? context.colorScheme.primary
                                      : context.colorScheme.outline,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),

                      const Spacer(),

                      // ── Verify Button ────────────────────────────────────────
                      SizedBox(
                        width: double.infinity,
                        height: 56,
                        child: ElevatedButton(
                          // FIX 1: also disable button when timer expired
                          onPressed: (_isLoading || _isTimerExpired)
                              ? null
                              : _verifyOTP,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFF1976D2),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                            disabledBackgroundColor: const Color(
                              0xFF1976D2,
                            ).withOpacity(0.6),
                          ),
                          child: _isLoading
                              ? const SizedBox(
                                  width: 24,
                                  height: 24,
                                  child: CircularProgressIndicator(
                                    color: Colors.white,
                                    strokeWidth: 2.5,
                                  ),
                                )
                              : const Text(
                                  'VERIFY',
                                  style: TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.w600,
                                    letterSpacing: 1.2,
                                  ),
                                ),
                        ),
                      ),

                      const SizedBox(height: 30),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
