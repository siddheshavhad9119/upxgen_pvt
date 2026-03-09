import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';
import 'package:upxgen/core/routing/app_router.dart';
import 'package:upxgen/core/theme/app_theme.dart';

class OtpVerificationScreen extends StatefulWidget {
  final String mobileNumber;

  const OtpVerificationScreen({super.key, required this.mobileNumber});

  @override
  State<OtpVerificationScreen> createState() => _OtpVerificationScreenState();
}

class _OtpVerificationScreenState extends State<OtpVerificationScreen> {
  final int _otpLength = 4;

  late List<TextEditingController> _otpControllers;
  late List<FocusNode> _focusNodes;

  bool _isLoading = false;
  int _remainingSeconds = 57;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _otpControllers = List.generate(_otpLength, (_) => TextEditingController());
    _focusNodes = List.generate(_otpLength, (_) => FocusNode());
    _startTimer();
  }

  @override
  void dispose() {
    _timer?.cancel();
    for (var c in _otpControllers) {
      c.dispose();
    }
    for (var f in _focusNodes) {
      f.dispose();
    }
    super.dispose();
  }

  void _startTimer() {
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_remainingSeconds > 0) {
        setState(() => _remainingSeconds--);
      } else {
        timer.cancel();
      }
    });
  }

  void _resendOTP() {
    setState(() {
      _remainingSeconds = 57;
      for (var c in _otpControllers) {
        c.clear();
      }
    });

    _startTimer();

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text("OTP resent to ${widget.mobileNumber}")),
    );
  }

  void _verifyOTP() async {
    String otp = _otpControllers.map((c) => c.text).join();

    if (otp.length != _otpLength) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Please enter complete OTP")),
      );
      return;
    }

    setState(() => _isLoading = true);

    await Future.delayed(const Duration(seconds: 2));

    if (!mounted) return;

    context.go(AppRoutes.employer);

    setState(() => _isLoading = false);
  }

  String _formatTime(int seconds) {
    int minutes = seconds ~/ 60;
    int remaining = seconds % 60;
    return '${minutes.toString().padLeft(2, '0')}:${remaining.toString().padLeft(2, '0')}';
  }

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

      /// ⭐ FIX → Scrollable + full height
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            return SingleChildScrollView(
              padding: const EdgeInsets.all(24),
              child: ConstrainedBox(
                constraints: BoxConstraints(minHeight: constraints.maxHeight),
                child: IntrinsicHeight(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(height: 20),

                      /// Title
                      Text(
                        'OTP Verification',
                        style: context.textTheme.headlineLarge?.copyWith(
                          fontWeight: FontWeight.bold,
                          color: context.colorScheme.onBackground,
                        ),
                      ),

                      const SizedBox(height: 16),

                      /// Description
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

                      /// OTP BOXES
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: List.generate(_otpLength, (index) {
                          return SizedBox(
                            width: 70,
                            height: 70,
                            child: TextField(
                              controller: _otpControllers[index],
                              focusNode: _focusNodes[index],
                              textAlign: TextAlign.center,
                              keyboardType: TextInputType.number,
                              maxLength: 1,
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
                                    color: context.colorScheme.primary,
                                    width: 2,
                                  ),
                                ),
                                focusedBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(12),
                                  borderSide: BorderSide(
                                    color: context.colorScheme.primary,
                                    width: 2.5,
                                  ),
                                ),
                              ),
                              inputFormatters: [
                                FilteringTextInputFormatter.digitsOnly,
                              ],
                              onChanged: (value) {
                                if (value.isNotEmpty &&
                                    index < _otpLength - 1) {
                                  _focusNodes[index + 1].requestFocus();
                                } else if (value.isEmpty && index > 0) {
                                  _focusNodes[index - 1].requestFocus();
                                }

                                if (index == _otpLength - 1 &&
                                    value.isNotEmpty) {
                                  String otp = _otpControllers
                                      .map((c) => c.text)
                                      .join();
                                  if (otp.length == _otpLength) {
                                    _verifyOTP();
                                  }
                                }
                              },
                            ),
                          );
                        }),
                      ),

                      const SizedBox(height: 30),

                      /// Timer
                      Center(
                        child: RichText(
                          text: TextSpan(
                            style: const TextStyle(
                              fontSize: 16,
                              color: Colors.black54,
                            ),
                            children: [
                              const TextSpan(text: 'The OTP will expire in '),
                              TextSpan(
                                text: _formatTime(_remainingSeconds),
                                style: TextStyle(
                                  color: context.colorScheme.primary,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),

                      const SizedBox(height: 16),

                      /// Resend
                      Center(
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const Text("Don't receive OTP?"),
                            TextButton(
                              onPressed: _remainingSeconds == 0
                                  ? _resendOTP
                                  : null,
                              child: Text(
                                'Resend again',
                                style: context.textTheme.labelLarge?.copyWith(
                                  color: _remainingSeconds == 0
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

                      /// VERIFY BUTTON
                      SizedBox(
                        width: double.infinity,
                        height: 56,
                        child: ElevatedButton(
                          onPressed: _isLoading ? null : _verifyOTP,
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
