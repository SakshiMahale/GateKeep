import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../app/theme.dart';
import '../../app/router.dart';
import '../../core/constants/app_constants.dart';
import '../../core/widgets/custom_button.dart';
import '../../services/auth_service.dart';

class OTPPage extends StatefulWidget {
  final Map<String, dynamic> arguments;

  const OTPPage({
    super.key,
    required this.arguments,
  });

  @override
  State<OTPPage> createState() => _OTPPageState();
}

class _OTPPageState extends State<OTPPage> {
  final AuthService _authService = AuthService();

  final List<TextEditingController> _otpControllers = List.generate(
    AppConstants.otpLength,
    (_) => TextEditingController(),
  );

  final List<FocusNode> _focusNodes = List.generate(
    AppConstants.otpLength,
    (_) => FocusNode(),
  );

  bool _isLoading = false;
  bool _isResending = false;

  late String _phoneNumber;
  late String _verificationId;

  @override
  void initState() {
    super.initState();
    _phoneNumber = widget.arguments['phoneNumber'] ?? '';
    _verificationId = widget.arguments['verificationId'] ?? '';
  }

  @override
  void dispose() {
    for (final c in _otpControllers) {
      c.dispose();
    }
    for (final f in _focusNodes) {
      f.dispose();
    }
    super.dispose();
  }

  String get _otpCode => _otpControllers.map((c) => c.text).join();

  bool get _isOtpComplete => _otpCode.length == AppConstants.otpLength;

  void _handleOtpChange(int index, String value) {
    if (value.isNotEmpty && index < AppConstants.otpLength - 1) {
      _focusNodes[index + 1].requestFocus();
    }

    if (_isOtpComplete) {
      _verifyOTP();
    }

    setState(() {});
  }

  // ================= VERIFY OTP =================
  Future<void> _verifyOTP() async {
    if (!_isOtpComplete) return;

    setState(() => _isLoading = true);

    try {
      await _authService.verifyOTP(
        verificationId: _verificationId,
        otp: _otpCode,
      );

      if (mounted) {
        Navigator.pushNamedAndRemoveUntil(
          context,
          AppRouter.roleRouting,
          (route) => false,
        );
      }
    } catch (e) {
      setState(() => _isLoading = false);

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Invalid OTP'),
            backgroundColor: AppTheme.error,
          ),
        );
      }
    }
  }

  // ================= RESEND OTP =================
  Future<void> _resendOTP() async {
    setState(() => _isResending = true);

    try {
      await _authService.sendOTP(
        phoneNumber: _phoneNumber,
        codeSent: (verificationId) {
          setState(() {
            _verificationId = verificationId;
            _isResending = false;
          });

          if (mounted) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text('OTP sent successfully'),
                backgroundColor: AppTheme.success,
              ),
            );
          }
        },
        verificationFailed: (error) {
          setState(() => _isResending = false);

          if (mounted) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(error),
                backgroundColor: AppTheme.error,
              ),
            );
          }
        },
      );
    } catch (e) {
      setState(() => _isResending = false);

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Failed to resend OTP'),
            backgroundColor: AppTheme.error,
          ),
        );
      }
    }
  }

  // ================= UI =================
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.offWhite,
      appBar: AppBar(
        title: const Text('Verify OTP'),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(AppConstants.spacingL),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const SizedBox(height: AppConstants.spacingXL),
                Center(
                  child: Container(
                    width: 80,
                    height: 80,
                    decoration: BoxDecoration(
                      color: AppTheme.primaryGreen.withOpacity(0.1),
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      Icons.sms,
                      size: 40,
                      color: AppTheme.primaryGreen,
                    ),
                  ),
                ),
                const SizedBox(height: AppConstants.spacingL),
                Text(
                  'Enter Verification Code',
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.headlineMedium,
                ),
                const SizedBox(height: AppConstants.spacingS),
                Text(
                  'We sent a code to +91 $_phoneNumber',
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: AppTheme.textSecondary,
                      ),
                ),
                const SizedBox(height: AppConstants.spacingXL),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: List.generate(
                    AppConstants.otpLength,
                    (i) => _buildOtpBox(i),
                  ),
                ),
                const SizedBox(height: AppConstants.spacingXL),
                CustomButton(
                  text: 'Verify & Continue',
                  onPressed: () {
                    if (_isOtpComplete) {
                      _verifyOTP();
                    }
                  },
                  isLoading: _isLoading,
                  backgroundColor: _isOtpComplete
                      ? AppTheme.primaryGreen
                      : AppTheme.mediumGray,
                ),
                const SizedBox(height: AppConstants.spacingL),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      "Didn't receive the code? ",
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                    TextButton(
                      onPressed: _isResending ? null : _resendOTP,
                      child: _isResending
                          ? const SizedBox(
                              width: 16,
                              height: 16,
                              child: CircularProgressIndicator(strokeWidth: 2),
                            )
                          : const Text('Resend'),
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

  Widget _buildOtpBox(int index) {
    return SizedBox(
      width: 50,
      height: 60,
      child: TextField(
        controller: _otpControllers[index],
        focusNode: _focusNodes[index],
        textAlign: TextAlign.center,
        keyboardType: TextInputType.number,
        maxLength: 1,
        inputFormatters: [FilteringTextInputFormatter.digitsOnly],
        decoration: InputDecoration(
          counterText: '',
          filled: true,
          fillColor: AppTheme.white,
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(AppConstants.radiusM),
            borderSide: const BorderSide(color: AppTheme.lightGray, width: 2),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(AppConstants.radiusM),
            borderSide:
                const BorderSide(color: AppTheme.primaryGreen, width: 2),
          ),
        ),
        onChanged: (v) => _handleOtpChange(index, v),
      ),
    );
  }
}
