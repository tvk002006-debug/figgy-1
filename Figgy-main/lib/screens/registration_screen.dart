import 'package:flutter/material.dart';
import 'package:figgy_app/theme/registration_theme.dart';
import 'package:figgy_app/app/main_wrapper.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:figgy_app/config/api_base_url.dart';
import 'package:figgy_app/screens/reg_steps/step_otp.dart';
import 'package:figgy_app/screens/reg_steps/step_data_fetch.dart';
import 'package:figgy_app/screens/reg_steps/step_profile_confirm.dart';
import 'package:figgy_app/screens/reg_steps/step_kyc.dart';
import 'package:figgy_app/screens/reg_steps/step_wallet.dart';
import 'package:figgy_app/screens/reg_steps/step_plan.dart';
import 'package:figgy_app/screens/reg_steps/step_success.dart';

class RegistrationScreen extends StatefulWidget {
  final int initialStep;
  final bool isReactivation;
  const RegistrationScreen(
      {super.key, this.initialStep = 0, this.isReactivation = false});
  @override
  State<RegistrationScreen> createState() => _RegistrationScreenState();
}

class _RegistrationScreenState extends State<RegistrationScreen> {
  final PageController _pageController = PageController();
  int _currentStep = 0;

  // Worker data (populated via mock/API)
  final TextEditingController _nameCtrl = TextEditingController(text: 'Rahul Sharma');
  final TextEditingController _phoneCtrl = TextEditingController(text: '+91 98765 43210');
  final TextEditingController _deliveriesCtrl = TextEditingController(text: '142');
  final TextEditingController _earningsCtrl = TextEditingController(text: '5000');
  String _platform = 'Swiggy';
  String _zone = 'North';
  double _hours = 8.0;

  // Plan
  String _selectedPlan = 'Silver';

  final String _baseUrl = figgyApiBaseUrl;

  // Total steps: 0=OTP 1=DataFetch 2=ProfileConfirm 3=KYC 4=Plan 5=Activate 6=Success
  static const int _totalSteps = 7;

  static const List<String> _stepTitles = [
    'OTP Verify',
    'Fetching data',
    'Profile',
    'KYC Docs',
    'Choose Plan',
    'Activate Policy',
    'Done',
  ];

  @override
  void initState() {
    super.initState();
    _currentStep = widget.initialStep;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_currentStep > 0) _pageController.jumpToPage(_currentStep);
    });
  }

  @override
  void dispose() {
    _pageController.dispose();
    _nameCtrl.dispose();
    _phoneCtrl.dispose();
    _deliveriesCtrl.dispose();
    _earningsCtrl.dispose();
    super.dispose();
  }

  void _next() {
    if (_currentStep < _totalSteps - 1) {
      setState(() => _currentStep++);
      _pageController.nextPage(
          duration: const Duration(milliseconds: 350), curve: Curves.easeInOut);
    }
  }

  void _prev() {
    if (_currentStep > 0) {
      setState(() => _currentStep--);
      _pageController.previousPage(
          duration: const Duration(milliseconds: 350), curve: Curves.easeInOut);
    } else {
      Navigator.pop(context);
    }
  }


  Future<void> _completeRegistration() async {
    try {
      await http.post(
        Uri.parse('$_baseUrl/api/worker/register'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          'name': _nameCtrl.text,
          'phone': _phoneCtrl.text,
          'platform': _platform,
          'zone': _zone,
          'daily_hours': _hours.toInt(),
          'weekly_deliveries': int.tryParse(_deliveriesCtrl.text) ?? 100,
          'weekly_earnings':
              int.tryParse(_earningsCtrl.text.replaceAll(RegExp(r'[^\d]'), '')) ?? 5000,
          'plan': _selectedPlan,
        }),
      );
    } catch (_) {}
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('has_onboarded', true);
    await prefs.setString('selected_tier', _selectedPlan);
    await prefs.setString('policy_status', 'active');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: PageView(
        controller: _pageController,
        physics: const NeverScrollableScrollPhysics(),
        children: [
          // Step 0: OTP
          StepOtp(
            phone: _phoneCtrl.text,
            onVerified: _next,
          ),
          // Step 1: Data Fetch Animation
          StepDataFetch(
            platform: _platform,
            onFetched: _next,
          ),
          // Step 2: Profile Confirm
          StepProfileConfirm(
            name: _nameCtrl.text,
            phone: _phoneCtrl.text,
            platform: _platform,
            zone: _zone,
            workingHours: _hours,
            deliveries: _deliveriesCtrl.text,
            earnings: _earningsCtrl.text,
            onConfirm: _next,
            onReject: _prev,
          ),
          // Step 3: KYC
          StepKyc(onContinue: _next),
          // Step 4: Plan
          StepPlan(
            onActivate: () => _next(),
          ),
          // Step 5: Activate (formerly Wallet)
          StepWallet(
            name: _nameCtrl.text,
            phone: _phoneCtrl.text,
            onConfirm: () async {
              await _completeRegistration();
              _next();
            },
          ),
          // Step 6: Success
          StepSuccess(
            name: _nameCtrl.text,
            platform: _platform,
            zone: _zone,
            plan: _selectedPlan,
            onDashboard: () {
              Navigator.pushAndRemoveUntil(
                context,
                MaterialPageRoute(builder: (_) => const MainWrapper()),
                (route) => false,
              );
            },
          ),
        ],
      ),
    );
  }

}


// ─── TranslationFlipLabel kept for compatibility ────────────────────────────
class TranslationFlipLabel extends StatefulWidget {
  final String textNative;
  final String textEnglish;
  final TextStyle style;
  const TranslationFlipLabel(
      {super.key,
      required this.textNative,
      required this.textEnglish,
      required this.style});
  @override
  State<TranslationFlipLabel> createState() => _TranslationFlipLabelState();
}

class _TranslationFlipLabelState extends State<TranslationFlipLabel> {
  bool _pressed = false;
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: (_) => setState(() => _pressed = true),
      onTapUp: (_) => setState(() => _pressed = false),
      onTapCancel: () => setState(() => _pressed = false),
      child: AnimatedSwitcher(
        duration: const Duration(milliseconds: 150),
        child: Text(
          _pressed ? widget.textEnglish : widget.textNative,
          key: ValueKey(_pressed),
          style: widget.style,
        ),
      ),
    );
  }
}
