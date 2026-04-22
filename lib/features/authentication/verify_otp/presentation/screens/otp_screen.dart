// import 'dart:async';
// import 'package:flutter/material.dart';
// import 'package:flutter/services.dart';
// import 'package:go_router/go_router.dart';
// import 'package:upxgen/core/routing/app_router.dart';
// import 'package:upxgen/core/theme/app_theme.dart';
//
// class OtpVerificationScreen extends StatefulWidget {
//   final String mobileNumber;
//
//   const OtpVerificationScreen({super.key, required this.mobileNumber});
//
//   @override
//   State<OtpVerificationScreen> createState() => _OtpVerificationScreenState();
// }
//
// class _OtpVerificationScreenState extends State<OtpVerificationScreen> {
//   final int _otpLength = 4;
//
//   late List<TextEditingController> _otpControllers;
//   late List<FocusNode> _focusNodes;
//
//   bool _isLoading = false;
//   int _remainingSeconds = 57;
//   Timer? _timer;
//
//   @override
//   void initState() {
//     super.initState();
//     _otpControllers = List.generate(_otpLength, (_) => TextEditingController());
//     _focusNodes = List.generate(_otpLength, (_) => FocusNode());
//     _startTimer();
//   }
//
//   @override
//   void dispose() {
//     _timer?.cancel();
//     for (var c in _otpControllers) {
//       c.dispose();
//     }
//     for (var f in _focusNodes) {
//       f.dispose();
//     }
//     super.dispose();
//   }
//
//   void _startTimer() {
//     _timer?.cancel();
//     _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
//       if (_remainingSeconds > 0) {
//         setState(() => _remainingSeconds--);
//       } else {
//         timer.cancel();
//       }
//     });
//   }
//
//   void _resendOTP() {
//     setState(() {
//       _remainingSeconds = 57;
//       for (var c in _otpControllers) {
//         c.clear();
//       }
//     });
//
//     _startTimer();
//
//     ScaffoldMessenger.of(context).showSnackBar(
//       SnackBar(content: Text("OTP resent to ${widget.mobileNumber}")),
//     );
//   }
//
//   void _verifyOTP() async {
//     String otp = _otpControllers.map((c) => c.text).join();
//
//     if (otp.length != _otpLength) {
//       ScaffoldMessenger.of(context).showSnackBar(
//         const SnackBar(content: Text("Please enter complete OTP")),
//       );
//       return;
//     }
//
//     setState(() => _isLoading = true);
//
//     await Future.delayed(const Duration(seconds: 2));
//
//     if (!mounted) return;
//
//     context.go(AppRoutes.intern);
//
//     setState(() => _isLoading = false);
//   }
//
//   String _formatTime(int seconds) {
//     int minutes = seconds ~/ 60;
//     int remaining = seconds % 60;
//     return '${minutes.toString().padLeft(2, '0')}:${remaining.toString().padLeft(2, '0')}';
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       resizeToAvoidBottomInset: true,
//       backgroundColor: context.colorScheme.background,
//
//       appBar: AppBar(
//         backgroundColor: Colors.white,
//         elevation: 0,
//         leading: IconButton(
//           icon: Icon(Icons.arrow_back, color: context.colorScheme.onSurface),
//           onPressed: () => Navigator.pop(context),
//         ),
//       ),
//
//       ///  FIX → Scrollable + full height
//       body: SafeArea(
//         child: LayoutBuilder(
//           builder: (context, constraints) {
//             return SingleChildScrollView(
//               padding: const EdgeInsets.all(24),
//               child: ConstrainedBox(
//                 constraints: BoxConstraints(minHeight: constraints.maxHeight),
//                 child: IntrinsicHeight(
//                   child: Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       const SizedBox(height: 20),
//
//                       /// Title
//                       Text(
//                         'OTP Verification',
//                         style: context.textTheme.headlineLarge?.copyWith(
//                           fontWeight: FontWeight.bold,
//                           color: context.colorScheme.onBackground,
//                         ),
//                       ),
//
//                       const SizedBox(height: 16),
//
//                       /// Description
//                       RichText(
//                         text: TextSpan(
//                           style: context.textTheme.bodyLarge?.copyWith(
//                             color: context.colorScheme.onBackground.withOpacity(
//                               0.6,
//                             ),
//                           ),
//                           children: [
//                             const TextSpan(
//                               text:
//                                   'Enter 4-digit verification code we just sent to your ',
//                             ),
//                             TextSpan(
//                               text: widget.mobileNumber,
//                               style: TextStyle(
//                                 fontWeight: FontWeight.bold,
//                                 color: context.colorScheme.onBackground,
//                               ),
//                             ),
//                             const TextSpan(text: ' mobile number.'),
//                           ],
//                         ),
//                       ),
//
//                       const SizedBox(height: 40),
//
//                       /// OTP BOXES
//                       Row(
//                         mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//                         children: List.generate(_otpLength, (index) {
//                           return SizedBox(
//                             width: 70,
//                             height: 70,
//                             child: TextField(
//                               controller: _otpControllers[index],
//                               focusNode: _focusNodes[index],
//                               textAlign: TextAlign.center,
//                               keyboardType: TextInputType.number,
//                               maxLength: 1,
//                               style: const TextStyle(
//                                 fontSize: 24,
//                                 fontWeight: FontWeight.bold,
//                               ),
//                               decoration: InputDecoration(
//                                 counterText: '',
//                                 filled: true,
//                                 fillColor: Colors.white,
//                                 enabledBorder: OutlineInputBorder(
//                                   borderRadius: BorderRadius.circular(12),
//                                   borderSide: BorderSide(
//                                     color: context.colorScheme.primary,
//                                     width: 2,
//                                   ),
//                                 ),
//                                 focusedBorder: OutlineInputBorder(
//                                   borderRadius: BorderRadius.circular(12),
//                                   borderSide: BorderSide(
//                                     color: context.colorScheme.primary,
//                                     width: 2.5,
//                                   ),
//                                 ),
//                               ),
//                               inputFormatters: [
//                                 FilteringTextInputFormatter.digitsOnly,
//                               ],
//                               onChanged: (value) {
//                                 if (value.isNotEmpty &&
//                                     index < _otpLength - 1) {
//                                   _focusNodes[index + 1].requestFocus();
//                                 } else if (value.isEmpty && index > 0) {
//                                   _focusNodes[index - 1].requestFocus();
//                                 }
//
//                                 if (index == _otpLength - 1 &&
//                                     value.isNotEmpty) {
//                                   String otp = _otpControllers
//                                       .map((c) => c.text)
//                                       .join();
//                                   if (otp.length == _otpLength) {
//                                     _verifyOTP();
//                                   }
//                                 }
//                               },
//                             ),
//                           );
//                         }),
//                       ),
//
//                       const SizedBox(height: 30),
//
//                       /// Timer
//                       Center(
//                         child: RichText(
//                           text: TextSpan(
//                             style: const TextStyle(
//                               fontSize: 16,
//                               color: Colors.black54,
//                             ),
//                             children: [
//                               const TextSpan(text: 'The OTP will expire in '),
//                               TextSpan(
//                                 text: _formatTime(_remainingSeconds),
//                                 style: TextStyle(
//                                   color: context.colorScheme.primary,
//                                   fontWeight: FontWeight.bold,
//                                 ),
//                               ),
//                             ],
//                           ),
//                         ),
//                       ),
//
//                       const SizedBox(height: 16),
//
//                       /// Resend
//                       Center(
//                         child: Row(
//                           mainAxisSize: MainAxisSize.min,
//                           children: [
//                             const Text("Don't receive OTP?"),
//                             TextButton(
//                               onPressed: _remainingSeconds == 0
//                                   ? _resendOTP
//                                   : null,
//                               child: Text(
//                                 'Resend again',
//                                 style: context.textTheme.labelLarge?.copyWith(
//                                   color: _remainingSeconds == 0
//                                       ? context.colorScheme.primary
//                                       : context.colorScheme.outline,
//                                   fontWeight: FontWeight.w600,
//                                 ),
//                               ),
//                             ),
//                           ],
//                         ),
//                       ),
//
//                       const Spacer(),
//
//                       /// VERIFY BUTTON
//                       SizedBox(
//                         width: double.infinity,
//                         height: 56,
//                         child: ElevatedButton(
//                           onPressed: _isLoading ? null : _verifyOTP,
//                           style: ElevatedButton.styleFrom(
//                             backgroundColor: const Color(0xFF1976D2),
//                             shape: RoundedRectangleBorder(
//                               borderRadius: BorderRadius.circular(12),
//                             ),
//                             disabledBackgroundColor: const Color(
//                               0xFF1976D2,
//                             ).withOpacity(0.6),
//                           ),
//                           child: _isLoading
//                               ? const SizedBox(
//                                   width: 24,
//                                   height: 24,
//                                   child: CircularProgressIndicator(
//                                     color: Colors.white,
//                                     strokeWidth: 2.5,
//                                   ),
//                                 )
//                               : const Text(
//                                   'VERIFY',
//                                   style: TextStyle(
//                                     fontSize: 18,
//                                     fontWeight: FontWeight.w600,
//                                     letterSpacing: 1.2,
//                                   ),
//                                 ),
//                         ),
//                       ),
//
//                       const SizedBox(height: 30),
//                     ],
//                   ),
//                 ),
//               ),
//             );
//           },
//         ),
//       ),
//     );
//   }
// }

///new
///
// lib/features/authentication/verify_otp/presentation/screens/otp_screen.dart
//
// After OTP verify success → reads appRole from AppPrefs (saved by OtpRepository)
// → routes to correct shell via RoleUtils.

import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';
import 'package:upxgen/core/local/app_prefs.dart';
import 'package:upxgen/core/routing/app_router.dart';
import 'package:upxgen/core/theme/app_theme.dart';
import 'package:upxgen/core/utils/role_utils.dart';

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
    _otpControllers =
        List.generate(_otpLength, (_) => TextEditingController());
    _focusNodes = List.generate(_otpLength, (_) => FocusNode());
    _startTimer();
  }

  @override
  void dispose() {
    _timer?.cancel();
    for (var c in _otpControllers) { c.dispose(); }
    for (var f in _focusNodes)     { f.dispose(); }
    super.dispose();
  }

  void _startTimer() {
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 1), (t) {
      if (_remainingSeconds > 0) {
        setState(() => _remainingSeconds--);
      } else {
        t.cancel();
      }
    });
  }

  void _resendOTP() {
    setState(() {
      _remainingSeconds = 57;
      for (var c in _otpControllers) { c.clear(); }
    });
    _startTimer();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('OTP resent to ${widget.mobileNumber}')),
    );
  }

  // ── OTP verify + role-aware routing ───────────────────────────────────────
  void _verifyOTP() async {
    final otp = _otpControllers.map((c) => c.text).join();

    if (otp.length != _otpLength) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please enter complete OTP')),
      );
      return;
    }

    setState(() => _isLoading = true);

    try {
      // TODO: replace with real API call via OtpRepository.verifyOtp()
      // On success, OtpRepository.verifyOtp() calls AppPrefs.saveLoginSession()
      // which stores appRole, roleId, isLoggedIn = true automatically.
      await Future.delayed(const Duration(seconds: 2)); // remove when using real API

      if (!mounted) return;

      // ── Read role that was saved by OtpRepository after successful verify ──
      final prefs = AppPrefs.instance;
      // final role  = RoleUtils.fromString(prefs.appRole);
      //
      // // ── Navigate to correct shell ──────────────────────────────────────────
      // // homeRouteFor:
      // //   intern   → /intern
      // //   employer → /employer
      // //   mentor   → /intern (mentor reuses intern shell, reads role from prefs)
      // Mirrors Kotlin loadPreferences():
      //   if (isuserlgin) → when (roleId) { "2"→employer "3"→intern "4"→mentor }
      //   else            → LanguagePref.getAppRole() string
      final role = RoleUtils.resolve(
        isLoggedIn: prefs.isLoggedIn,  // true after saveLoginSession()
        roleId:     prefs.roleId,      // "2"/"3"/"4" from API response
        appRole:    prefs.appRole,     // fallback if roleId not set
      );
      context.go(RoleUtils.homeRouteFor(role));

    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(e.toString())),
        );
      }
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  String _formatTime(int seconds) {
    final m = seconds ~/ 60;
    final s = seconds % 60;
    return '${m.toString().padLeft(2, '0')}:${s.toString().padLeft(2, '0')}';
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
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            return SingleChildScrollView(
              padding: const EdgeInsets.all(24),
              child: ConstrainedBox(
                constraints:
                BoxConstraints(minHeight: constraints.maxHeight - 48),
                child: IntrinsicHeight(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Title
                      Text('OTP Verification',
                          style: context.textTheme.headlineSmall),
                      const SizedBox(height: 8),
                      Text(
                        'Enter the 4-digit code sent to\n${widget.mobileNumber}',
                        style: context.textTheme.bodyMedium?.copyWith(
                            color: context.colorScheme.onBackground
                                .withOpacity(0.6)),
                      ),
                      const SizedBox(height: 36),

                      // OTP boxes
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: List.generate(_otpLength, (i) {
                          return Container(
                            width: 56,
                            height: 56,
                            margin: EdgeInsets.only(
                                right: i < _otpLength - 1 ? 12 : 0),
                            decoration: BoxDecoration(
                              border: Border.all(
                                color: _otpControllers[i].text.isNotEmpty
                                    ? context.colorScheme.primary
                                    : context.colorScheme.outline,
                                width: 1.5,
                              ),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: TextField(
                              controller: _otpControllers[i],
                              focusNode: _focusNodes[i],
                              textAlign: TextAlign.center,
                              keyboardType: TextInputType.number,
                              inputFormatters: [
                                FilteringTextInputFormatter.digitsOnly,
                                LengthLimitingTextInputFormatter(1),
                              ],
                              style: context.textTheme.titleLarge
                                  ?.copyWith(fontWeight: FontWeight.bold),
                              decoration: const InputDecoration(
                                border: InputBorder.none,
                                counterText: '',
                              ),
                              onChanged: (val) {
                                setState(() {});
                                if (val.isNotEmpty &&
                                    i < _otpLength - 1) {
                                  _focusNodes[i + 1].requestFocus();
                                } else if (val.isEmpty && i > 0) {
                                  _focusNodes[i - 1].requestFocus();
                                }
                              },
                            ),
                          );
                        }),
                      ),

                      const SizedBox(height: 32),

                      // Timer + resend
                      Center(
                        child: _remainingSeconds > 0
                            ? Text(
                          'Resend OTP in ${_formatTime(_remainingSeconds)}',
                          style: context.textTheme.bodyMedium?.copyWith(
                              color: context.colorScheme.onBackground
                                  .withOpacity(0.5)),
                        )
                            : GestureDetector(
                          onTap: _resendOTP,
                          child: Text('Resend OTP',
                              style: context.textTheme.bodyMedium
                                  ?.copyWith(
                                  color:
                                  context.colorScheme.primary,
                                  fontWeight: FontWeight.w600)),
                        ),
                      ),

                      const Spacer(),

                      // Verify button
                      SizedBox(
                        width: double.infinity,
                        height: 54,
                        child: _isLoading
                            ? const Center(child: CircularProgressIndicator())
                            : ElevatedButton(
                          onPressed: _verifyOTP,
                          style: ElevatedButton.styleFrom(
                            backgroundColor:
                            context.colorScheme.primary,
                            shape: RoundedRectangleBorder(
                                borderRadius:
                                BorderRadius.circular(12)),
                          ),
                          child: const Text('Verify OTP',
                              style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold)),
                        ),
                      ),
                      const SizedBox(height: 16),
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