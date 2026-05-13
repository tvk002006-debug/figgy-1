import 'package:flutter/material.dart';
import 'package:figgy_app/theme/registration_theme.dart';

class StepWallet extends StatefulWidget {
  final String name;
  final String phone;
  final VoidCallback onConfirm;

  const StepWallet({
    super.key,
    required this.name,
    required this.phone,
    required this.onConfirm,
  });

  @override
  State<StepWallet> createState() => _StepWalletState();
}

class _StepWalletState extends State<StepWallet> {
  final TextEditingController _upiCtrl = TextEditingController();
  bool _isUpiValid = false;

  @override
  void dispose() {
    _upiCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: _buildAppBar(),
      body: Column(
        children: [
          Expanded(
            child: _buildContent(),
          ),
          _buildFooter(),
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
        'WORKER REGISTRATION (4/4)',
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

  Widget _buildContent() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(Icons.check_circle_rounded, color: Color(0xFF10B981), size: 32),
              const SizedBox(width: 16),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Final Step',
                    style: AppTypography.small.copyWith(
                      color: AppColors.textMuted,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  Text(
                    'Activate Policy',
                    style: AppTypography.h1.copyWith(fontSize: 28),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 32),
          Container(
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(24),
              boxShadow: AppStyles.softShadow,
              border: Border.all(color: AppColors.border.withOpacity(0.5)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Smart',
                      style: AppTypography.h2.copyWith(
                        color: AppColors.brandPrimary,
                        fontSize: 22,
                      ),
                    ),
                    Text(
                      '₹68',
                      style: AppTypography.h2.copyWith(fontSize: 22),
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                Text(
                  'GigShield Weekly Insurance',
                  style: AppTypography.bodySmall.copyWith(
                    color: AppColors.textMuted,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 24),
                const Divider(),
                const SizedBox(height: 24),
                Text.rich(
                  TextSpan(
                    text: 'You will be charged ',
                    children: [
                      TextSpan(
                        text: '₹68',
                        style: TextStyle(fontWeight: FontWeight.w900, color: AppColors.textPrimary),
                      ),
                      const TextSpan(text: ' via your saved UPI now. Coverage will start '),
                      const TextSpan(
                        text: 'immediately',
                        style: TextStyle(fontWeight: FontWeight.w900, color: AppColors.textPrimary),
                      ),
                      const TextSpan(text: ' after successful payment.'),
                    ],
                  ),
                  style: AppTypography.bodyMedium.copyWith(
                    color: AppColors.textSecondary,
                    height: 1.5,
                  ),
                ),
                const SizedBox(height: 32),
                Text(
                  'UPI ID',
                  style: AppTypography.bodySmall.copyWith(
                    color: AppColors.textSecondary,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(
                      child: TextField(
                        controller: _upiCtrl,
                        onChanged: (val) => setState(() => _isUpiValid = val.contains('@')),
                        decoration: InputDecoration(
                          hintText: 'mobile@upi',
                          prefixIcon: const Icon(Icons.account_balance_wallet_outlined, size: 20),
                          filled: true,
                          fillColor: const Color(0xFFF9FAFB),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: BorderSide(color: Colors.grey.shade200),
                          ),
                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: BorderSide(color: Colors.grey.shade200),
                          ),
                          contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
                      decoration: BoxDecoration(
                        color: Colors.orange.shade50,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: Colors.orange.shade100),
                      ),
                      child: Text(
                        'TEST ₹1',
                        style: AppTypography.bodySmall.copyWith(
                          color: Colors.orange.shade800,
                          fontWeight: FontWeight.w900,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 32),
                SizedBox(
                  width: double.infinity,
                  height: 56,
                  child: ElevatedButton(
                    onPressed: _isUpiValid ? widget.onConfirm : null,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFFD1D5DB),
                      foregroundColor: Colors.white,
                      disabledBackgroundColor: const Color(0xFFE5E7EB),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                      elevation: 0,
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.shield_rounded, size: 18, color: Colors.white.withOpacity(0.5)),
                        const SizedBox(width: 12),
                        Text(
                          'Pay ₹68 & Activate Now',
                          style: AppTypography.bodyLarge.copyWith(
                            color: Colors.white,
                            fontWeight: FontWeight.w900,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 24),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.lock_outline_rounded, size: 14, color: AppColors.textMuted),
                    const SizedBox(width: 8),
                    Text(
                      'Secure Activation',
                      style: AppTypography.bodySmall.copyWith(
                        color: AppColors.textMuted,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                Center(
                  child: TextButton(
                    onPressed: widget.onConfirm,
                    child: Text(
                      'DEBUG: SKIP TO DASHBOARD',
                      style: AppTypography.bodySmall.copyWith(
                        color: Colors.blue,
                        fontWeight: FontWeight.w800,
                        letterSpacing: 0.5,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFooter() {
    return Container(
      padding: const EdgeInsets.fromLTRB(24, 16, 24, 32),
      child: Column(
        children: [
          Text(
            'By registering, you agree to FIGGY\'s Terms and Privacy Policy.',
            style: AppTypography.bodySmall.copyWith(
              color: AppColors.textMuted,
              fontWeight: FontWeight.w700,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 24),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.verified_user_outlined, color: Colors.grey.shade400, size: 28),
              const SizedBox(width: 24),
              Icon(Icons.shield_outlined, color: Colors.grey.shade400, size: 28),
              const SizedBox(width: 24),
              Icon(Icons.headset_mic_outlined, color: Colors.grey.shade400, size: 28),
            ],
          ),
        ],
      ),
    );
  }
}
