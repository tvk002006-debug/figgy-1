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
      backgroundColor: Colors.white,
      appBar: _buildAppBar(),
      body: Column(
        children: [
          Expanded(
            child: _buildContent(24),
          ),
          _buildBottomAction(),
        ],
      ),
    );
  }

  PreferredSizeWidget _buildAppBar() {
    return AppBar(
      backgroundColor: Colors.white,
      elevation: 0,
      leading: IconButton(
        icon: const Icon(Icons.arrow_back_ios_new_rounded, color: Colors.black, size: 20),
        onPressed: () => Navigator.maybePop(context),
      ),
      title: Text(
        'WORKER REGISTRATION (3/4)',
        style: AppTypography.small.copyWith(
          color: AppColors.textSecondary,
          fontWeight: FontWeight.w800,
          letterSpacing: 1.0,
        ),
      ),
      centerTitle: true,
      actions: [
        Padding(
          padding: const EdgeInsets.only(right: 16),
          child: CircleAvatar(
            radius: 16,
            backgroundColor: Colors.orange.shade50,
            child: const Icon(Icons.person, color: Colors.orange, size: 20),
          ),
        ),
      ],
    );
  }

  Widget _buildContent(double horizontalPadding) {
    return SingleChildScrollView(
      padding: EdgeInsets.symmetric(horizontal: horizontalPadding, vertical: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildAIRecommendation(),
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
          const SizedBox(height: 24),
        ],
      ),
    );
  }

  Widget _buildAIRecommendation() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
      decoration: BoxDecoration(
        color: const Color(0xFFE3F2FD),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          const Icon(Icons.auto_awesome_rounded, color: Color(0xFF2196F3), size: 24),
          const SizedBox(width: 16),
          Expanded(
            child: Text(
              'AI recommends the Smart Tier based on your $_selectedZone zone weather forecast.',
              style: AppTypography.bodySmall.copyWith(
                color: const Color(0xFF2196F3),
                fontWeight: FontWeight.w800,
                height: 1.4,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTierCard(String title, int price, String covers, String payout, String desc, {bool isRecommended = false}) {
    bool isSelected = _selectedTier == title;
    return InkWell(
      onTap: () => setState(() => _selectedTier = title),
      borderRadius: BorderRadius.circular(20),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.all(24),
        decoration: BoxDecoration(
          color: isSelected ? const Color(0xFFF9FAFB) : Colors.white,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: isSelected ? AppColors.brandPrimary : AppColors.border,
            width: isSelected ? 2 : 1,
          ),
          boxShadow: isSelected ? null : AppStyles.softShadow,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    Icon(
                      isSelected ? Icons.radio_button_checked : Icons.radio_button_off,
                      color: isSelected ? AppColors.brandPrimary : AppColors.textMuted,
                      size: 28,
                    ),
                    const SizedBox(width: 16),
                    Text(title, style: AppTypography.h2.copyWith(fontSize: 20)),
                  ],
                ),
                Text(
                  '₹$price/wk',
                  style: AppTypography.h2.copyWith(
                    color: AppColors.brandPrimary,
                    fontSize: 20,
                  ),
                ),
              ],
            ),
            if (isRecommended)
              Container(
                margin: const EdgeInsets.only(top: 8, left: 44),
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: Colors.orange.shade50,
                  borderRadius: BorderRadius.circular(6),
                ),
                child: Text(
                  'RECOMMENDED',
                  style: AppTypography.small.copyWith(
                    color: Colors.orange.shade800,
                    fontWeight: FontWeight.w900,
                    fontSize: 11,
                  ),
                ),
              ),
            Padding(
              padding: const EdgeInsets.only(left: 44, top: 16),
              child: Text(
                desc,
                style: AppTypography.bodyMedium.copyWith(
                  color: AppColors.textSecondary,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(left: 44, top: 16),
              child: Row(
                children: [
                  const Icon(Icons.umbrella_rounded, size: 18, color: Color(0xFF374151)),
                  const SizedBox(width: 8),
                  Text(
                    covers,
                    style: AppTypography.bodySmall.copyWith(
                      color: AppColors.textMuted,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(width: 16),
                  const Icon(Icons.payments_rounded, size: 18, color: Color(0xFF10B981)),
                  const SizedBox(width: 8),
                  Text(
                    payout,
                    style: AppTypography.bodySmall.copyWith(
                      color: const Color(0xFF10B981),
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }

  Widget _buildBottomAction() {
    return Container(
      padding: const EdgeInsets.fromLTRB(24, 16, 24, 32),
      decoration: const BoxDecoration(
        color: Colors.white,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          SizedBox(
            width: double.infinity,
            height: 64,
            child: ElevatedButton(
              onPressed: () => _showTermsBottomSheet(),
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.brandPrimary,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                elevation: 0,
              ),
              child: _isLoading
                  ? const CircularProgressIndicator(color: Colors.white)
                  : Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Icon(Icons.arrow_forward_rounded, size: 24),
                        const SizedBox(width: 12),
                        Text(
                          'CONTINUE TO TERMS',
                          style: AppTypography.bodyLarge.copyWith(
                            color: Colors.white,
                            fontWeight: FontWeight.w900,
                            letterSpacing: 1.0,
                            fontSize: 18,
                          ),
                        ),
                      ],
                    ),
            ),
          ),
          const SizedBox(height: 24),
          Text(
            'By registering, you agree to FIGGY\'s Terms and Privacy Policy.',
            style: AppTypography.bodySmall.copyWith(
              color: AppColors.textMuted,
              fontWeight: FontWeight.w700,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  void _showTermsBottomSheet() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => Container(
        height: MediaQuery.of(context).size.height * 0.85,
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(32)),
        ),
        child: Column(
          children: [
            const SizedBox(height: 12),
            Container(
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: Colors.grey.shade300,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            const SizedBox(height: 24),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'GIGSHIELD PARAMETRIC INSURANCE TERMS AND CONDITIONS',
                          style: AppTypography.h3.copyWith(
                            fontSize: 16,
                            fontWeight: FontWeight.w900,
                            letterSpacing: 0.2,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Row(
                          children: [
                            Text(
                              'Effective Date: March 2026',
                              style: AppTypography.bodySmall.copyWith(
                                color: AppColors.textMuted,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            const Spacer(),
                            Text(
                              'Version: 1.0',
                              style: AppTypography.bodySmall.copyWith(
                                color: AppColors.textMuted,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 16),
                  IconButton(
                    onPressed: () => Navigator.pop(context),
                    icon: const Icon(Icons.close, color: AppColors.textSecondary),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            const Divider(height: 1),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildTermsSection('1. DEFINITIONS AND INTERPRETATION', 
                      '1.1 "GigShield" refers to the digital platform, inclusive of its mobile application and associated backend infrastructure, providing parametric insurance-linked services to registered independent contractors.\n\n1.2 "Policyholder" refers to the individual registered user who has successfully completed the onboarding process and whose premium payment has been confirmed for the active Coverage Period.\n\n1.3 "Policy" or "Certificate of Insurance" refers to the specific weekly parametric coverage terms and conditions outlined herein, which constitute the entire agreement between the Service Provider and the Policyholder.\n\n1.4 "Parametric Trigger" refers to the specific, predefined environmental and meteorological thresholds (including but not limited to rainfall volume, ambient temperature, and air quality index) which, when verified by independent data sources, initiate an automated payout process without further intervention.\n\n1.5 "Coverage Period" refers to the specific duration of seven (7) consecutive calendar days, commencing precisely at the time of policy activation following verified premium receipt.'),
                    const SizedBox(height: 24),
                    _buildTermsSection('2. NATURE OF THE PARAMETRIC PRODUCT', 
                      '2.1 GigShield is strictly a parametric financial protection product designed specifically to mitigate the risk of lost earnings due to severe external environmental factors. It operates on a fixed-payout model based on objective data triggers.'),
                  ],
                ),
              ),
            ),
            Container(
              padding: const EdgeInsets.fromLTRB(24, 16, 24, 32),
              child: SizedBox(
                width: double.infinity,
                height: 60,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.pop(context);
                    widget.onActivate();
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF22C55E),
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                    elevation: 0,
                  ),
                  child: Text(
                    'I agree',
                    style: AppTypography.bodyLarge.copyWith(
                      color: Colors.white,
                      fontWeight: FontWeight.w900,
                      fontSize: 18,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTermsSection(String title, String content) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: AppTypography.bodyLarge.copyWith(
            fontWeight: FontWeight.w900,
            fontSize: 14,
            color: AppColors.textPrimary,
          ),
        ),
        const SizedBox(height: 12),
        Text(
          content,
          style: AppTypography.bodyMedium.copyWith(
            color: AppColors.textSecondary,
            height: 1.6,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }
}
