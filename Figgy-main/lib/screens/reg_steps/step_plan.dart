import 'package:flutter/material.dart';
import 'package:figgy_app/theme/registration_theme.dart';

class StepPlan extends StatefulWidget {
  final VoidCallback onActivate;
  final bool isReactivation;

  const StepPlan({super.key, required this.onActivate, this.isReactivation = false});

  @override
  State<StepPlan> createState() => _StepPlanState();
}

class _StepPlanState extends State<StepPlan> {
  String _selectedTier = 'Smart';
  final String _selectedZone = 'North';
  bool _isLoading = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: _buildStep3(20),
    );
  }

  Widget _buildStep3(double horizontalPadding) {
    return SingleChildScrollView(
      padding: EdgeInsets.symmetric(horizontal: horizontalPadding, vertical: 32),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Secure your coverage',
              style: AppTypography.h1.copyWith(color: AppColors.textPrimary)),
          const SizedBox(height: 8),
          Text(
            'Complete registration with Razorpay and activate your insurance plan instantly.',
            style: AppTypography.bodyMedium.copyWith(color: AppColors.textSecondary, height: 1.6),
          ),
          const SizedBox(height: 24),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            decoration: BoxDecoration(color: Colors.blue.withValues(alpha: 26), borderRadius: BorderRadius.circular(12)),
            child: Row(
              children: [
                const Icon(Icons.auto_awesome_rounded, color: Colors.blue),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    '${_t('ai_rec')} $_selectedZone ${_t('ai_rec2')}',
                    style: AppTypography.small.copyWith(color: Colors.blue, fontWeight: FontWeight.w800),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),
          _buildTierCard('Lite', 49, 'Rain only', 'Max ₹800/day', 'Budget coverage for low risk zones.'),
          const SizedBox(height: 16),
          _buildTierCard(
            'Smart',
            68,
            'Rain, Heat & AQI',
            'Max ₹1,200/day',
            'Comprehensive AI-optimized defaults. Recommended.',
            isRecommended: true,
          ),
          const SizedBox(height: 16),
          _buildTierCard('Elite', 99, 'All + Micro Triggers', 'Max ₹1,500/day', 'Max payout coverage with weekly bonuses.'),
          const SizedBox(height: 48),
          const SizedBox(height: 48),
          SizedBox(
            width: double.infinity,
            height: 60,
            child: ElevatedButton(
              onPressed: widget.isReactivation ? _initiatePayment : _nextStep,
              style: ElevatedButton.styleFrom(
                backgroundColor: widget.isReactivation ? AppColors.success : AppColors.brandPrimary,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                elevation: 0,
              ),
              child: _isLoading
                  ? const SizedBox(
                      height: 24,
                      width: 24,
                      child: CircularProgressIndicator(color: Colors.white, strokeWidth: 3),
                    )
                  : Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(widget.isReactivation ? Icons.bolt_rounded : Icons.arrow_forward_rounded, color: Colors.white),
                        const SizedBox(width: 12),
                        Text(
                          widget.isReactivation ? 'ONE-TAP ACTIVATE' : _t('continue_terms'),
                          style: AppTypography.bodyLarge.copyWith(color: Colors.white, fontWeight: FontWeight.w900, letterSpacing: 1.0),
                        ),
                      ],
                    ),
            ),
          ),
          const SizedBox(height: 32),
          _buildFooter(),
        ],
      ),
    );
  }

  Widget _buildTierCard(String title, int price, String covers, String payout, String desc, {bool isRecommended = false}) {
    bool isSelected = _selectedTier == title;
    return InkWell(
      onTap: () => setState(() => _selectedTier = title),
      borderRadius: BorderRadius.circular(16),
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: isSelected ? AppColors.brandPrimary.withValues(alpha: 13) : AppColors.surface,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: isSelected ? AppColors.brandPrimary : AppColors.border, width: isSelected ? 2 : 1),
          boxShadow: AppStyles.softShadow,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    Icon(isSelected ? Icons.radio_button_checked : Icons.radio_button_off,
                        color: isSelected ? AppColors.brandPrimary : AppColors.textMuted),
                    const SizedBox(width: 16),
                    Text(title, style: AppTypography.h3),
                  ],
                ),
                Text('₹$price/wk', style: AppTypography.h3.copyWith(color: AppColors.brandPrimary)),
              ],
            ),
            if (isRecommended)
              Container(
                margin: const EdgeInsets.only(top: 12, left: 40),
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(color: Colors.orange.withValues(alpha: 26), borderRadius: BorderRadius.circular(6)),
                child: Text('RECOMMENDED', style: AppTypography.small.copyWith(color: Colors.orange, fontWeight: FontWeight.w900, fontSize: 10)),
              ),
            Padding(
              padding: const EdgeInsets.only(left: 40, top: 12),
              child: Text(desc, style: AppTypography.small.copyWith(color: AppColors.textSecondary, height: 1.4)),
            ),
            Padding(
              padding: const EdgeInsets.only(left: 40, top: 12),
              child: Row(
                children: [
                  const Icon(Icons.umbrella_rounded, size: 16, color: AppColors.textPrimary),
                  const SizedBox(width: 6),
                  Text(covers, style: AppTypography.small.copyWith(fontWeight: FontWeight.w700)),
                  const SizedBox(width: 16),
                  const Icon(Icons.payments_rounded, size: 16, color: Colors.green),
                  const SizedBox(width: 6),
                  Text(payout, style: AppTypography.small.copyWith(fontWeight: FontWeight.w700, color: Colors.green)),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }

  Widget _buildFooter() {
    return Padding(
      padding: const EdgeInsets.only(top: 12),
      child: Text(
        'By registering, you agree to FIGGY\'s Terms and Privacy Policy.',
        style: AppTypography.small.copyWith(color: AppColors.textSecondary),
        textAlign: TextAlign.center,
      ),
    );
  }

  Future<void> _initiatePayment() async {
    setState(() => _isLoading = true);
    await Future.delayed(const Duration(milliseconds: 800));
    setState(() => _isLoading = false);
    widget.onActivate();
  }

  void _nextStep() {
    widget.onActivate();
  }

  String _t(String key) {
    switch (key) {
      case 'ai_rec':
        return 'AI recommends the Smart Tier based on your';
      case 'ai_rec2':
        return 'weather forecast.';
      case 'continue_terms':
        return 'CONTINUE TO TERMS';
      default:
        return key;
    }
  }
}
