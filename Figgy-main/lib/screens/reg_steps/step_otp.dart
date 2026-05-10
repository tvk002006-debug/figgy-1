import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:figgy_app/theme/registration_theme.dart';

class StepOtp extends StatefulWidget {
  final String phone;
  final VoidCallback onVerified;
  const StepOtp({super.key, required this.phone, required this.onVerified});

  @override
  State<StepOtp> createState() => _StepOtpState();
}

class _StepOtpState extends State<StepOtp> {
  final TextEditingController _phoneCtrl = TextEditingController();
  final List<TextEditingController> _otpCtrl =
      List.generate(6, (_) => TextEditingController());
  final List<FocusNode> _focusNodes = List.generate(6, (_) => FocusNode());

  bool _isVerifying = false;
  bool _otpSent = false;
  int _countdown = 30;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _phoneCtrl.text = widget.phone.isNotEmpty ? widget.phone : '+91 98765 43210';
  }

  @override
  void dispose() {
    _timer?.cancel();
    _phoneCtrl.dispose();
    for (final c in _otpCtrl) c.dispose();
    for (final f in _focusNodes) f.dispose();
    super.dispose();
  }

  void _sendOtp() {
    setState(() {
      _otpSent = true;
      _countdown = 30;
    });
    _startCountdown();
    // Auto-fill mock OTP for demo
    final mock = ['8', '4', '2', '1', '', ''];
    for (int i = 0; i < 6; i++) {
      _otpCtrl[i].text = mock[i];
    }
  }

  void _startCountdown() {
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 1), (t) {
      if (_countdown <= 1) {
        t.cancel();
        if (mounted) setState(() => _countdown = 0);
      } else {
        if (mounted) setState(() => _countdown--);
      }
    });
  }

  void _verify() async {
    final otp = _otpCtrl.map((c) => c.text).join().replaceAll('-', '');
    if (!_otpSent) {
      _sendOtp();
      return;
    }
    if (otp.length < 4) {
      ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Enter the OTP to continue')));
      return;
    }
    setState(() => _isVerifying = true);
    await Future.delayed(const Duration(seconds: 1));
    if (mounted) {
      setState(() => _isVerifying = false);
      widget.onVerified();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // ── FIGGY logo row ───────────────────────────────
                    Row(children: [
                      Container(
                        width: 38,
                        height: 38,
                        decoration: BoxDecoration(
                          color: AppColors.brandPrimary,
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: const Center(
                          child: Text('F',
                              style: TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.w900,
                                  fontSize: 20)),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Text('FIGGY',
                          style: TextStyle(
                              color: AppColors.brandPrimary,
                              fontWeight: FontWeight.w900,
                              fontSize: 18,
                              letterSpacing: 1.2)),
                    ]),
                    const SizedBox(height: 28),

                    // ── Title ────────────────────────────────────────
                    const Text('One number.',
                        style: TextStyle(
                            fontSize: 28,
                            fontWeight: FontWeight.w900,
                            color: Color(0xFF111827),
                            height: 1.1)),
                    Text('Full protection.',
                        style: TextStyle(
                            fontSize: 28,
                            fontWeight: FontWeight.w900,
                            color: AppColors.brandPrimary,
                            height: 1.2)),
                    const SizedBox(height: 12),
                    const Text(
                      "Enter your Swiggy-registered mobile. We'll pull everything automatically.",
                      style: TextStyle(
                          fontSize: 14,
                          color: Color(0xFF6B7280),
                          height: 1.5),
                    ),
                    const SizedBox(height: 28),

                    // ── Card ─────────────────────────────────────────
                    Container(
                      padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(16),
                        boxShadow: [
                          BoxShadow(
                              color: Colors.black.withOpacity(0.06),
                              blurRadius: 16,
                              offset: const Offset(0, 4))
                        ],
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Mobile number label
                          Row(children: [
                            Icon(Icons.phone_outlined,
                                size: 16, color: AppColors.brandPrimary),
                            const SizedBox(width: 6),
                            const Text('Mobile number',
                                style: TextStyle(
                                    fontSize: 13,
                                    fontWeight: FontWeight.w600,
                                    color: Color(0xFF374151))),
                          ]),
                          const SizedBox(height: 10),

                          // Phone input
                          TextFormField(
                            controller: _phoneCtrl,
                            keyboardType: TextInputType.phone,
                            style: const TextStyle(
                                fontSize: 15,
                                fontWeight: FontWeight.w600,
                                color: Color(0xFF111827)),
                            decoration: InputDecoration(
                              filled: true,
                              fillColor: Colors.white,
                              prefixIcon: Padding(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 12, vertical: 14),
                                child: Container(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 6, vertical: 2),
                                  decoration: BoxDecoration(
                                    color: const Color(0xFF138808),
                                    borderRadius: BorderRadius.circular(4),
                                  ),
                                  child: const Text('IN',
                                      style: TextStyle(
                                          color: Colors.white,
                                          fontSize: 11,
                                          fontWeight: FontWeight.w700)),
                                ),
                              ),
                              contentPadding: const EdgeInsets.symmetric(
                                  horizontal: 16, vertical: 16),
                              enabledBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(10),
                                  borderSide: const BorderSide(
                                      color: Color(0xFFE5E7EB))),
                              focusedBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(10),
                                  borderSide: BorderSide(
                                      color: AppColors.brandPrimary,
                                      width: 2)),
                            ),
                          ),

                          if (_otpSent) ...[
                            const SizedBox(height: 20),
                            const Text('Enter OTP sent to this number',
                                style: TextStyle(
                                    fontSize: 12,
                                    color: Color(0xFF6B7280))),
                            const SizedBox(height: 12),

                            // OTP boxes
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: List.generate(6, (i) => _otpBox(i)),
                            ),
                            const SizedBox(height: 12),

                            // Resend countdown
                            Center(
                              child: _countdown > 0
                                  ? Text(
                                      'Resend in ${_countdown}s',
                                      style: const TextStyle(
                                          fontSize: 12,
                                          color: Color(0xFF9CA3AF)),
                                    )
                                  : GestureDetector(
                                      onTap: () {
                                        _sendOtp();
                                      },
                                      child: Text('Resend OTP',
                                          style: TextStyle(
                                              fontSize: 12,
                                              color: AppColors.brandPrimary,
                                              fontWeight: FontWeight.w600)),
                                    ),
                            ),
                          ],
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),

            // ── Bottom button + footer ────────────────────────────
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
              child: Column(children: [
                SizedBox(
                  width: double.infinity,
                  height: 54,
                  child: ElevatedButton(
                    onPressed: _isVerifying ? null : _verify,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF111827),
                      disabledBackgroundColor: const Color(0xFF6B7280),
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12)),
                      elevation: 0,
                    ),
                    child: _isVerifying
                        ? const SizedBox(
                            width: 22,
                            height: 22,
                            child: CircularProgressIndicator(
                                color: Colors.white, strokeWidth: 2))
                        : Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                _otpSent
                                    ? 'Verify & continue'
                                    : 'Send OTP',
                                style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 16,
                                    fontWeight: FontWeight.w700),
                              ),
                              const SizedBox(width: 8),
                              const Icon(Icons.arrow_forward,
                                  color: Colors.white, size: 18),
                            ],
                          ),
                  ),
                ),
                const SizedBox(height: 10),
                const Text('your data is encrypted',
                    style: TextStyle(
                        fontSize: 11,
                        color: Color(0xFF9CA3AF))),
              ]),
            ),
          ],
        ),
      ),
    );
  }

  Widget _otpBox(int index) {
    final bool hasValue = _otpCtrl[index].text.isNotEmpty;
    return SizedBox(
      width: 50,
      height: 58,
      child: TextFormField(
        controller: _otpCtrl[index],
        focusNode: _focusNodes[index],
        maxLength: 1,
        keyboardType: TextInputType.number,
        textAlign: TextAlign.center,
        inputFormatters: [FilteringTextInputFormatter.digitsOnly],
        style: TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.w800,
            color: AppColors.brandPrimary),
        decoration: InputDecoration(
          counterText: '',
          hintText: '–',
          hintStyle: const TextStyle(
              color: Color(0xFF9CA3AF), fontSize: 18),
          filled: true,
          fillColor: hasValue
              ? AppColors.brandPrimary.withOpacity(0.05)
              : Colors.white,
          contentPadding: EdgeInsets.zero,
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
            borderSide: BorderSide(
                color: hasValue
                    ? AppColors.brandPrimary
                    : const Color(0xFFE5E7EB),
                width: hasValue ? 2 : 1.5),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
            borderSide:
                BorderSide(color: AppColors.brandPrimary, width: 2),
          ),
        ),
        onChanged: (val) {
          setState(() {});
          if (val.isNotEmpty && index < 5) {
            _focusNodes[index + 1].requestFocus();
          } else if (val.isEmpty && index > 0) {
            _focusNodes[index - 1].requestFocus();
          }
        },
      ),
    );
  }
}
